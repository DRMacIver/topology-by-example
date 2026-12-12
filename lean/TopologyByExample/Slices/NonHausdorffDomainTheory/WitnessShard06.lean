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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.JiaDcpo
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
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
import TopologyByExample.Theorems.ParaClosures
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Refinements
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
Generated witness proof shard 06 for explicit study spaces.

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
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp7 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp12 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))
private noncomputable abbrev sp13 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp31 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp32 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp33 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp34 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp35 := TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp36 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp38 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp39 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp40 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp41 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp42 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp45 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp46 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp47 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp48 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp49 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp51 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp52 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp53 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp56 := TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))
private noncomputable abbrev sp57 := (TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp58 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp59 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp61 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp63 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp65 := (TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp66 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp67 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp68 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp69 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp70 := TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp71 := (TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp72 := (TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp73 := TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp74 := TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp75 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)
private noncomputable abbrev sp76 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp77 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp78 := TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)
private noncomputable abbrev sp79 := TopologyByExample.OpenExtension (TopologyByExample.KTopology)
private noncomputable abbrev sp80 := TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)
private noncomputable abbrev sp81 := (TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp82 := (ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp83 := (ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty TopologyByExample.Telophase := by
  have h2 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h4 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h4
private theorem fact2 : ¬(TopologyByExample.TDSpace (sp72)) :=
  have _h3 : Nonempty TopologyByExample.Telophase := condition0
  have _h5 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact150 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(T1Space (sp72)) :=
  have _h8 : Nonempty TopologyByExample.Telophase := condition0
  have _h9 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared01.fact660 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp72)) :=
  have _h12 : Nonempty TopologyByExample.Telophase := condition0
  have _h13 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic88 _ _ _ Shared01.fact651 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(T2Space (sp72)) :=
  have _h16 : Nonempty TopologyByExample.Telophase := condition0
  have _h17 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared01.fact661 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : TopologyByExample.DSpace (sp72) :=
  propLogic46 _ _ _ Shared03.fact423 Shared02.fact143 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(TopologyByExample.WellFilteredSpace (sp72)) :=
  have _h22 : Nonempty TopologyByExample.Telophase := condition0
  have _h23 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic86 _ _ _ _ _ Shared02.fact147 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : ¬(TopologyByExample.SoberSpace (sp72)) :=
  have _h26 : Nonempty TopologyByExample.Telophase := condition0
  have _h27 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact148 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp72)) :=
  have _h30 : Nonempty TopologyByExample.Telophase := condition0
  have _h31 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact118 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  have _h34 : Nonempty TopologyByExample.Telophase := condition0
  have _h35 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic91 _ _ _ _ _ Shared02.fact1412 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp72)) :=
  have _h38 : Nonempty TopologyByExample.Telophase := condition0
  have _h39 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact123 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(TopologyByExample.CSpace (sp72)) :=
  have _h42 : Nonempty TopologyByExample.Telophase := condition0
  have _h43 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact122 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  have _h46 : Nonempty TopologyByExample.Telophase := condition0
  have _h47 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact120 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact14 : ¬(CompactSpace (sp72)) :=
  have _h50 : Nonempty TopologyByExample.Telophase := condition0
  have _h51 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact129 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact15 : ¬(LocallyCompactSpace (sp72)) :=
  have _h54 : Nonempty TopologyByExample.Telophase := condition0
  have _h55 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic88 _ _ _ Shared02.fact121 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact16 : ¬(PrespectralSpace (sp72)) :=
  have _h58 : Nonempty TopologyByExample.Telophase := condition0
  have _h59 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact131 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp72)) :=
  have _h62 : Nonempty TopologyByExample.Telophase := condition0
  have _h63 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic85 _ _ _ _ _ Shared03.fact401 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact18 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  have _h66 : Nonempty TopologyByExample.Telophase := condition0
  have _h67 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact140 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp72)) :=
  have _h70 : Nonempty TopologyByExample.Telophase := condition0
  have _h71 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared01.fact662 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact20 : ¬(Finite (sp72)) :=
  have _h74 : Nonempty TopologyByExample.Telophase := condition0
  have _h75 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact134 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact21 : ¬(Countable (sp72)) :=
  have _h78 : Nonempty TopologyByExample.Telophase := condition0
  have _h79 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic68 _ _ _ Shared03.fact419 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact22 : ¬(FirstCountableTopology (sp72)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition0
  propLogic14 _ _ Shared02.fact117 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : ¬(SecondCountableTopology (sp72)) :=
  have _h85 : Nonempty TopologyByExample.Telophase := condition0
  propLogic14 _ _ Shared02.fact145 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(BaireSpace (sp72)) :=
  have _h88 : Nonempty TopologyByExample.Telophase := condition0
  have _h89 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic90 _ _ _ _ _ _ _ Shared01.fact642 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact25 : T0Space (sp72) :=
  propLogic46 _ _ _ Shared03.fact457 Shared02.fact152 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact26 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic20 _ _ _ Shared03.fact1741 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact27 : ¬(T1Space (sp34)) :=
  propLogic20 _ _ _ Shared02.fact1387 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic20 _ _ _ Shared01.fact1331 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact29 : ¬(T2Space (sp34)) :=
  propLogic20 _ _ _ Shared01.fact1338 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact30 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic20 _ _ _ Shared03.fact895 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic20 _ _ _ Shared03.fact933 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic20 _ _ _ Shared03.fact923 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact33 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic20 _ _ _ Shared03.fact1726 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact34 : TopologyByExample.ScottTopologySpace (sp68) :=
  propLogic70 _ _ _ Shared02.fact142 Shared03.fact911 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact35 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic24 _ _ _ Shared03.fact907 fact34 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact36 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic20 _ _ _ Shared03.fact1729 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact37 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact122 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact38 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic30 _ _ _ fact37 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact39 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact120 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact40 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic30 _ _ _ fact39 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact41 : ¬(CompactSpace (sp34)) :=
  propLogic20 _ _ _ Shared03.fact1733 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact42 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact121 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact43 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic30 _ _ _ fact42 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact44 : ¬(PrespectralSpace (sp34)) :=
  propLogic20 _ _ _ Shared03.fact1728 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact45 : ¬(TopologyByExample.CoherentSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact890 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact46 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic30 _ _ _ fact45 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact47 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic20 _ _ _ Shared01.fact1333 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact48 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic20 _ _ _ Shared01.fact1339 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact49 : ¬(Finite (sp34)) :=
  propLogic20 _ _ _ Shared01.fact1327 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact50 : ¬(Countable (sp34)) :=
  propLogic20 _ _ _ Shared03.fact1725 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact51 : ¬(FirstCountableTopology (sp68)) :=
  propLogic29 _ _ _ Shared02.fact117 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact52 : ¬(FirstCountableTopology (sp34)) :=
  propLogic30 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact53 : ¬(SecondCountableTopology (sp68)) :=
  propLogic29 _ _ _ Shared02.fact145 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact54 : ¬(SecondCountableTopology (sp34)) :=
  propLogic30 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact55 : ¬(BaireSpace (sp34)) :=
  propLogic20 _ _ _ Shared03.fact922 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact56 : T0Space (sp68) :=
  propLogic70 _ _ _ Shared02.fact152 Shared03.fact928 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact57 : T0Space (sp34) :=
  propLogic24 _ _ _ Shared03.fact926 fact56 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact58 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic68 _ _ _ Shared02.fact150 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact59 : ¬(T1Space (sp52)) :=
  propLogic68 _ _ _ Shared01.fact660 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact60 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic68 _ _ _ Shared01.fact651 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact61 : ¬(T2Space (sp52)) :=
  propLogic68 _ _ _ Shared01.fact661 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact62 : TopologyByExample.DSpace (sp52) :=
  propLogic71 _ _ _ Shared02.fact143 Shared03.fact1238 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic68 _ _ _ Shared02.fact147 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact64 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic68 _ _ _ Shared02.fact148 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact65 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic68 _ _ _ Shared02.fact118 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact66 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic71 _ _ _ Shared02.fact142 Shared03.fact1244 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic68 _ _ _ Shared02.fact123 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact68 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic68 _ _ _ Shared02.fact122 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact69 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic68 _ _ _ Shared02.fact120 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact70 : ¬(CompactSpace (sp52)) :=
  propLogic68 _ _ _ Shared02.fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact71 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic68 _ _ _ Shared02.fact121 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact72 : ¬(PrespectralSpace (sp52)) :=
  propLogic68 _ _ _ Shared02.fact131 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact73 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic69 _ _ _ Shared03.fact1233 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic68 _ _ _ Shared02.fact140 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic68 _ _ _ Shared01.fact662 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact76 : ¬(Finite (sp52)) :=
  propLogic68 _ _ _ Shared02.fact134 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact77 : ¬(Countable (sp52)) :=
  propLogic69 _ _ _ Shared03.fact1237 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact78 : ¬(FirstCountableTopology (sp52)) :=
  propLogic68 _ _ _ Shared02.fact117 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact79 : ¬(SecondCountableTopology (sp52)) :=
  propLogic68 _ _ _ Shared02.fact145 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact80 : ¬(BaireSpace (sp52)) :=
  propLogic68 _ _ _ Shared01.fact642 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact81 : T0Space (sp52) :=
  propLogic71 _ _ _ Shared02.fact152 Shared03.fact1248 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition82 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h208 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h208
private theorem fact83 : ¬(TopologyByExample.TDSpace (sp71)) :=
  have _h207 : Nonempty TopologyByExample.Telophase := condition0
  have _h209 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic69 _ _ _ Shared01.fact633 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact84 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic69 _ _ _ fact83 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact85 : ¬(T1Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic9 _ _ Shared01.fact626 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact86 : ¬(T1Space (sp71)) :=
  have _h216 : Nonempty TopologyByExample.Telophase := condition0
  have _h217 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic69 _ _ _ fact85 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact87 : ¬(T1Space (sp41)) :=
  propLogic69 _ _ _ fact86 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact88 : ¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ Shared01.fact635 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact89 : ¬(TopologyByExample.KCSpace (sp71)) :=
  have _h224 : Nonempty TopologyByExample.Telophase := condition0
  have _h225 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic88 _ _ _ fact88 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact90 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic69 _ _ _ fact89 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact91 : ¬(T2Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic9 _ _ fact85 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact92 : ¬(T2Space (sp71)) :=
  have _h232 : Nonempty TopologyByExample.Telophase := condition0
  have _h233 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic69 _ _ _ fact91 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact93 : ¬(T2Space (sp41)) :=
  propLogic69 _ _ _ fact92 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact94 : ¬(TopologyByExample.DSpace (sp71)) :=
  have _h238 : Nonempty TopologyByExample.Telophase := condition0
  have _h239 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic69 _ _ _ Shared01.fact626 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact95 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic69 _ _ _ fact94 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact96 : ¬(TopologyByExample.WellFilteredSpace (sp71)) :=
  have _h244 : Nonempty TopologyByExample.Telophase := condition0
  have _h245 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic86 _ _ _ _ _ Shared01.fact635 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact97 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic69 _ _ _ fact96 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact98 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  have _h250 : Nonempty TopologyByExample.Telophase := condition0
  have _h251 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic69 _ _ _ Shared01.fact632 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact99 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic69 _ _ _ fact98 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact100 : ¬(AlexandrovDiscrete (sp71)) :=
  have _h256 : Nonempty TopologyByExample.Telophase := condition0
  have _h257 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic69 _ _ _ Shared01.fact618 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact101 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic69 _ _ _ fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact102 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  have _h262 : Nonempty TopologyByExample.Telophase := condition0
  have _h263 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic86 _ _ _ _ _ Shared01.fact631 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact103 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic69 _ _ _ fact102 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact104 : ¬(TopologyByExample.BSpace (sp71)) :=
  have _h268 : Nonempty TopologyByExample.Telophase := condition0
  have _h269 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic69 _ _ _ Shared01.fact620 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact105 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic69 _ _ _ fact104 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact106 : ¬(TopologyByExample.CSpace (sp71)) :=
  have _h274 : Nonempty TopologyByExample.Telophase := condition0
  have _h275 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic69 _ _ _ Shared01.fact619 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact107 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic69 _ _ _ fact106 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact108 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic46 _ _ _ Shared03.fact412 Shared01.fact624 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact109 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic71 _ _ _ Shared03.fact1798 fact108 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact110 : ¬(CompactSpace (sp71)) :=
  have _h284 : Nonempty TopologyByExample.Telophase := condition0
  have _h285 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic69 _ _ _ Shared01.fact622 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact111 : ¬(CompactSpace (sp41)) :=
  propLogic69 _ _ _ fact110 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact112 : ¬(LocallyCompactSpace (sp71)) :=
  have _h290 : Nonempty TopologyByExample.Telophase := condition0
  have _h291 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic88 _ _ _ Shared01.fact617 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact113 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic69 _ _ _ fact112 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact114 : ¬(PrespectralSpace (sp71)) :=
  have _h296 : Nonempty TopologyByExample.Telophase := condition0
  have _h297 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic69 _ _ _ Shared01.fact623 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact115 : ¬(PrespectralSpace (sp41)) :=
  propLogic69 _ _ _ fact114 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact116 : ¬(TopologyByExample.CoherentSpace (sp71)) :=
  have _h302 : Nonempty TopologyByExample.Telophase := condition0
  have _h303 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic85 _ _ _ _ _ Shared03.fact401 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact117 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic69 _ _ _ fact116 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact118 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  have _h308 : Nonempty TopologyByExample.Telophase := condition0
  have _h309 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic69 _ _ _ Shared01.fact630 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact119 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic69 _ _ _ fact118 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact120 : LindelofSpace TopologyByExample.HofmannLawsonSpace :=
  propLogic1 _ _ Shared01.fact628 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact121 : ¬(ParacompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_paracompactSpace
private theorem fact122 : ¬(TopologyByExample.StronglyParacompactSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic9 _ _ fact121 (fun _ ↦ «conditional_rule.strongly-paracompact-implies-paracompact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact123 : ¬(TopologyByExample.UltraparacompactSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic9 _ _ fact122 (fun _ ↦ «conditional_rule.ultraparacompact-implies-strongly-paracompact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact124 : ¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic12 _ _ _ fact120 fact123 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact125 : ¬(ZeroDimensionalSpace (sp71)) :=
  have _h322 : Nonempty TopologyByExample.Telophase := condition0
  have _h323 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic69 _ _ _ fact124 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact126 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic69 _ _ _ fact125 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact127 : ¬(Finite (sp71)) :=
  have _h328 : Nonempty TopologyByExample.Telophase := condition0
  have _h329 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic69 _ _ _ Shared01.fact627 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact128 : ¬(Finite (sp41)) :=
  propLogic69 _ _ _ fact127 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact129 : ¬(Countable (sp71)) :=
  have _h334 : Nonempty TopologyByExample.Telophase := condition0
  have _h335 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic69 _ _ _ Shared01.fact625 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact130 : ¬(Countable (sp41)) :=
  propLogic69 _ _ _ fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact131 : ¬(FirstCountableTopology (sp41)) :=
  propLogic68 _ _ _ Shared02.fact1171 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact132 : ¬(SecondCountableTopology (sp41)) :=
  propLogic68 _ _ _ Shared02.fact1472 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact133 : ¬(BaireSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_baireSpace
private theorem fact134 : ¬(BaireSpace (sp71)) :=
  have _h344 : Nonempty TopologyByExample.Telophase := condition0
  have _h345 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic90 _ _ _ _ _ _ _ fact133 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact135 : ¬(BaireSpace (sp41)) :=
  propLogic69 _ _ _ fact134 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact136 : T0Space (sp71) :=
  propLogic46 _ _ _ Shared03.fact457 Shared01.fact634 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact137 : T0Space (sp41) :=
  propLogic71 _ _ _ Shared03.fact1803 fact136 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact138 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic22 _ _ fact2 («conditional_rule.open-extension-t-d» (X := (sp72)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition139 : Nonempty (sp72) := by
  have h356 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h356
  have h357 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h357
  have h355 : Nonempty (sp72) := inferInstance
  exact h355
private theorem fact140 : ¬(T1Space (sp51)) :=
  have _h358 : Nonempty (sp72) := condition139
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp72)))
private theorem fact141 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h361 : Nonempty (sp72) := condition139
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp72)))
private theorem fact142 : ¬(T2Space (sp51)) :=
  have _h364 : Nonempty (sp72) := condition139
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp72)))
private theorem fact143 : TopologyByExample.DSpace (sp51) :=
  propLogic25 _ _ fact6 («conditional_rule.open-extension-d-space» (X := (sp72)))
private theorem fact144 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic22 _ _ fact7 («conditional_rule.open-extension-well-filtered» (X := (sp72)))
private theorem fact145 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic22 _ _ fact8 («conditional_rule.open-extension-sober» (X := (sp72)))
private theorem fact146 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic22 _ _ fact9 («conditional_rule.open-extension-alexandrov» (X := (sp72)))
private theorem fact147 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic22 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp72)))
private theorem fact148 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic22 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp72)))
private theorem fact149 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic22 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp72)))
private theorem fact150 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic22 _ _ fact13 («conditional_rule.open-extension-core-compact» (X := (sp72)))
private theorem fact151 : CompactSpace (sp51) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp72)))
private theorem fact152 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic22 _ _ fact15 («conditional_rule.open-extension-locally-compact» (X := (sp72)))
private theorem fact153 : ¬(PrespectralSpace (sp51)) :=
  propLogic22 _ _ fact16 («conditional_rule.open-extension-compact-open-basis» (X := (sp72)))
private theorem fact154 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic22 _ _ fact17 («conditional_rule.open-extension-coherent» (X := (sp72)))
private theorem fact155 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic22 _ _ fact18 («conditional_rule.open-extension-noetherian» (X := (sp72)))
private theorem fact156 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h393 : Nonempty (sp72) := condition139
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp72)))
private theorem fact157 : ¬(Finite (sp51)) :=
  propLogic22 _ _ fact20 («conditional_rule.open-extension-finite» (X := (sp72)))
private theorem fact158 : ¬(Countable (sp51)) :=
  propLogic22 _ _ fact21 («conditional_rule.open-extension-countable» (X := (sp72)))
private theorem fact159 : ¬(FirstCountableTopology (sp51)) :=
  propLogic22 _ _ fact22 («conditional_rule.open-extension-first-countable» (X := (sp72)))
private theorem fact160 : ¬(SecondCountableTopology (sp51)) :=
  propLogic22 _ _ fact23 («conditional_rule.open-extension-second-countable» (X := (sp72)))
private theorem fact161 : ¬(BaireSpace (sp51)) :=
  propLogic22 _ _ fact24 («conditional_rule.open-extension-baire» (X := (sp72)))
private theorem fact162 : T0Space (sp51) :=
  propLogic25 _ _ fact25 («conditional_rule.open-extension-t0» (X := (sp72)))
private theorem fact163 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic22 _ _ fact26 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition164 : Nonempty TopologyByExample.RealScottSpace := by
  have h411 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition165 : Nonempty (sp34) := by
  have h412 : Nonempty TopologyByExample.RealScottSpace := condition164
  let : Nonempty TopologyByExample.RealScottSpace := h412
  have h410 : Nonempty (sp34) := inferInstance
  exact h410
private theorem fact166 : ¬(T1Space (sp12)) :=
  have _h413 : Nonempty (sp34) := condition165
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact167 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h416 : Nonempty (sp34) := condition165
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact168 : ¬(T2Space (sp12)) :=
  have _h419 : Nonempty (sp34) := condition165
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact169 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic22 _ _ fact30 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact170 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic22 _ _ fact31 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact171 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic22 _ _ fact32 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact172 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic22 _ _ fact33 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact173 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic25 _ _ fact35 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact174 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic22 _ _ fact36 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact175 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic22 _ _ fact38 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact176 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic22 _ _ fact40 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact177 : CompactSpace (sp12) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact178 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic22 _ _ fact43 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact179 : ¬(PrespectralSpace (sp12)) :=
  propLogic22 _ _ fact44 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact180 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic22 _ _ fact46 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact181 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic22 _ _ fact47 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact182 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h448 : Nonempty (sp34) := condition165
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact183 : ¬(Finite (sp12)) :=
  propLogic22 _ _ fact49 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact184 : ¬(Countable (sp12)) :=
  propLogic22 _ _ fact50 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact185 : ¬(FirstCountableTopology (sp12)) :=
  propLogic22 _ _ fact52 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact186 : ¬(SecondCountableTopology (sp12)) :=
  propLogic22 _ _ fact54 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact187 : ¬(BaireSpace (sp12)) :=
  propLogic22 _ _ fact55 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact188 : T0Space (sp12) :=
  propLogic25 _ _ fact57 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact189 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic22 _ _ fact58 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition190 : Nonempty (sp52) := by
  have h466 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h466
  have h465 : Nonempty (sp52) := inferInstance
  exact h465
private theorem fact191 : ¬(T1Space (sp25)) :=
  have _h467 : Nonempty (sp52) := condition190
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact192 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h470 : Nonempty (sp52) := condition190
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact193 : ¬(T2Space (sp25)) :=
  have _h473 : Nonempty (sp52) := condition190
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact194 : TopologyByExample.DSpace (sp25) :=
  propLogic25 _ _ fact62 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact195 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic22 _ _ fact63 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact196 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic22 _ _ fact64 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact197 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic22 _ _ fact65 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact198 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic25 _ _ fact66 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact199 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic22 _ _ fact67 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact200 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic22 _ _ fact68 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact201 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic22 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact202 : CompactSpace (sp25) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact203 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic22 _ _ fact71 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact204 : ¬(PrespectralSpace (sp25)) :=
  propLogic22 _ _ fact72 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact205 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic22 _ _ fact73 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact206 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic22 _ _ fact74 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact207 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h502 : Nonempty (sp52) := condition190
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact208 : ¬(Finite (sp25)) :=
  propLogic22 _ _ fact76 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact209 : ¬(Countable (sp25)) :=
  propLogic22 _ _ fact77 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact210 : ¬(FirstCountableTopology (sp25)) :=
  propLogic22 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact211 : ¬(SecondCountableTopology (sp25)) :=
  propLogic22 _ _ fact79 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact212 : ¬(BaireSpace (sp25)) :=
  propLogic22 _ _ fact80 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact213 : T0Space (sp25) :=
  propLogic25 _ _ fact81 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact214 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic22 _ _ fact84 («conditional_rule.open-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition215 : Nonempty TopologyByExample.SpecRealSpace := by
  have h520 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition216 : Nonempty (sp41) := by
  have h521 : Nonempty TopologyByExample.SpecRealSpace := condition215
  let : Nonempty TopologyByExample.SpecRealSpace := h521
  have h519 : Nonempty (sp41) := inferInstance
  exact h519
private theorem fact217 : ¬(T1Space (sp18)) :=
  have _h522 : Nonempty (sp41) := condition216
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp41)))
private theorem fact218 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h525 : Nonempty (sp41) := condition216
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp41)))
private theorem fact219 : ¬(T2Space (sp18)) :=
  have _h528 : Nonempty (sp41) := condition216
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp41)))
private theorem fact220 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic22 _ _ fact95 («conditional_rule.open-extension-d-space» (X := (sp41)))
private theorem fact221 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic22 _ _ fact97 («conditional_rule.open-extension-well-filtered» (X := (sp41)))
private theorem fact222 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic22 _ _ fact99 («conditional_rule.open-extension-sober» (X := (sp41)))
private theorem fact223 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic22 _ _ fact101 («conditional_rule.open-extension-alexandrov» (X := (sp41)))
private theorem fact224 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic22 _ _ fact103 («conditional_rule.open-extension-scott» (X := (sp41)))
private theorem fact225 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic22 _ _ fact105 («conditional_rule.open-extension-b-space» (X := (sp41)))
private theorem fact226 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic22 _ _ fact107 («conditional_rule.open-extension-c-space» (X := (sp41)))
private theorem fact227 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic25 _ _ fact109 («conditional_rule.open-extension-core-compact» (X := (sp41)))
private theorem fact228 : CompactSpace (sp18) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp41)))
private theorem fact229 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic22 _ _ fact113 («conditional_rule.open-extension-locally-compact» (X := (sp41)))
private theorem fact230 : ¬(PrespectralSpace (sp18)) :=
  propLogic22 _ _ fact115 («conditional_rule.open-extension-compact-open-basis» (X := (sp41)))
private theorem fact231 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic22 _ _ fact117 («conditional_rule.open-extension-coherent» (X := (sp41)))
private theorem fact232 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic22 _ _ fact119 («conditional_rule.open-extension-noetherian» (X := (sp41)))
private theorem fact233 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h557 : Nonempty (sp41) := condition216
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact234 : ¬(Finite (sp18)) :=
  propLogic22 _ _ fact128 («conditional_rule.open-extension-finite» (X := (sp41)))
private theorem fact235 : ¬(Countable (sp18)) :=
  propLogic22 _ _ fact130 («conditional_rule.open-extension-countable» (X := (sp41)))
private theorem fact236 : ¬(FirstCountableTopology (sp18)) :=
  propLogic22 _ _ fact131 («conditional_rule.open-extension-first-countable» (X := (sp41)))
private theorem fact237 : ¬(SecondCountableTopology (sp18)) :=
  propLogic22 _ _ fact132 («conditional_rule.open-extension-second-countable» (X := (sp41)))
private theorem fact238 : ¬(BaireSpace (sp18)) :=
  propLogic22 _ _ fact135 («conditional_rule.open-extension-baire» (X := (sp41)))
private theorem fact239 : T0Space (sp18) :=
  propLogic25 _ _ fact137 («conditional_rule.open-extension-t0» (X := (sp41)))
private theorem fact240 : ¬(TopologyByExample.TDSpace (sp82)) :=
  propLogic69 _ _ _ Shared02.fact150 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact241 : ¬(T1Space (sp82)) :=
  propLogic69 _ _ _ Shared01.fact660 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact242 : ¬(TopologyByExample.KCSpace (sp82)) :=
  propLogic69 _ _ _ Shared01.fact651 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact243 : ¬(T2Space (sp82)) :=
  propLogic69 _ _ _ Shared01.fact661 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact244 : TopologyByExample.DSpace (sp82) :=
  propLogic71 _ _ _ Shared03.fact330 Shared02.fact143 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact245 : ¬(TopologyByExample.WellFilteredSpace (sp82)) :=
  propLogic69 _ _ _ Shared02.fact147 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact246 : ¬(TopologyByExample.SoberSpace (sp82)) :=
  propLogic69 _ _ _ Shared02.fact148 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact247 : ¬(AlexandrovDiscrete (sp82)) :=
  propLogic69 _ _ _ Shared02.fact118 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact248 : ¬(TopologyByExample.ScottTopologySpace (sp82)) :=
  propLogic68 _ _ _ Shared03.fact354 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact249 : ¬(TopologyByExample.BSpace (sp82)) :=
  propLogic69 _ _ _ Shared02.fact123 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact250 : ¬(TopologyByExample.CSpace (sp82)) :=
  propLogic69 _ _ _ Shared02.fact122 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact251 : ¬(TopologyByExample.CoreCompactSpace (sp82)) :=
  propLogic69 _ _ _ Shared02.fact120 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact252 : ¬(CompactSpace (sp82)) :=
  propLogic69 _ _ _ Shared02.fact129 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact253 : ¬(LocallyCompactSpace (sp82)) :=
  propLogic69 _ _ _ Shared02.fact121 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact254 : ¬(PrespectralSpace (sp82)) :=
  propLogic69 _ _ _ Shared02.fact131 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact255 : TopologyByExample.CoherentSpace (sp82) :=
  propLogic71 _ _ _ Shared01.fact846 Shared02.fact127 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact256 : ¬(TopologicalSpace.NoetherianSpace (sp82)) :=
  propLogic69 _ _ _ Shared02.fact140 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact257 : ¬(ZeroDimensionalSpace (sp82)) :=
  propLogic69 _ _ _ Shared01.fact662 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact258 : ¬(Finite (sp82)) :=
  propLogic69 _ _ _ Shared02.fact134 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact259 : ¬(Countable (sp82)) :=
  propLogic68 _ _ _ Shared03.fact326 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact260 : ¬(FirstCountableTopology (sp82)) :=
  propLogic69 _ _ _ Shared02.fact117 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact261 : ¬(SecondCountableTopology (sp82)) :=
  propLogic69 _ _ _ Shared02.fact145 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact262 : ¬(BaireSpace (sp82)) :=
  propLogic69 _ _ _ Shared01.fact642 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact263 : T0Space (sp82) :=
  propLogic71 _ _ _ Shared03.fact373 Shared02.fact152 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact264 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic69 _ _ _ Shared02.fact150 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact265 : ¬(T1Space (sp66)) :=
  propLogic69 _ _ _ Shared01.fact660 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact266 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic69 _ _ _ Shared01.fact651 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact267 : ¬(T2Space (sp66)) :=
  propLogic69 _ _ _ Shared01.fact661 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact268 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic68 _ _ _ Shared03.fact895 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact269 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic69 _ _ _ Shared02.fact147 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact270 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic69 _ _ _ Shared02.fact148 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact271 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic69 _ _ _ Shared02.fact118 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact272 : TopologyByExample.ScottTopologySpace (sp66) :=
  propLogic71 _ _ _ Shared03.fact907 Shared02.fact142 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact273 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic69 _ _ _ Shared02.fact123 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact274 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic69 _ _ _ Shared02.fact122 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact275 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic69 _ _ _ Shared02.fact120 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact276 : ¬(CompactSpace (sp66)) :=
  propLogic69 _ _ _ Shared02.fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact277 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic69 _ _ _ Shared02.fact121 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact278 : ¬(PrespectralSpace (sp66)) :=
  propLogic69 _ _ _ Shared02.fact131 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact279 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic71 _ _ _ Shared03.fact936 Shared02.fact127 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact280 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic69 _ _ _ Shared02.fact140 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact281 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic69 _ _ _ Shared01.fact662 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact282 : ¬(Finite (sp66)) :=
  propLogic69 _ _ _ Shared02.fact134 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact283 : ¬(Countable (sp66)) :=
  propLogic68 _ _ _ Shared03.fact1725 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact284 : ¬(FirstCountableTopology (sp66)) :=
  propLogic69 _ _ _ Shared02.fact117 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact285 : ¬(SecondCountableTopology (sp66)) :=
  propLogic69 _ _ _ Shared02.fact145 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact286 : ¬(BaireSpace (sp66)) :=
  propLogic69 _ _ _ Shared01.fact642 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact287 : T0Space (sp66) :=
  propLogic71 _ _ _ Shared03.fact926 Shared02.fact152 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact288 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic69 _ _ _ Shared02.fact150 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact289 : ¬(T1Space (sp45)) :=
  propLogic68 _ _ _ Shared02.fact800 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact290 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic68 _ _ _ Shared02.fact778 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact291 : ¬(T2Space (sp45)) :=
  propLogic68 _ _ _ Shared02.fact802 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact292 : TopologyByExample.DSpace (sp45) :=
  propLogic71 _ _ _ Shared02.fact764 Shared02.fact143 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact293 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic69 _ _ _ Shared02.fact147 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact294 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic69 _ _ _ Shared02.fact148 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact295 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic69 _ _ _ Shared02.fact118 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact296 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic71 _ _ _ Shared02.fact783 Shared02.fact142 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact297 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic69 _ _ _ Shared02.fact123 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact298 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic69 _ _ _ Shared02.fact122 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact299 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic69 _ _ _ Shared02.fact120 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact300 : ¬(CompactSpace (sp45)) :=
  propLogic69 _ _ _ Shared02.fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact301 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic69 _ _ _ Shared02.fact121 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact302 : ¬(PrespectralSpace (sp45)) :=
  propLogic69 _ _ _ Shared02.fact131 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact303 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic71 _ _ _ Shared02.fact749 Shared02.fact127 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact304 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic68 _ _ _ Shared02.fact765 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact305 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic68 _ _ _ Shared02.fact807 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact306 : ¬(Finite (sp45)) :=
  propLogic68 _ _ _ Shared02.fact766 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact307 : ¬(Countable (sp45)) :=
  propLogic68 _ _ _ Shared02.fact763 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact308 : ¬(FirstCountableTopology (sp45)) :=
  propLogic69 _ _ _ Shared02.fact117 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact309 : ¬(SecondCountableTopology (sp45)) :=
  propLogic68 _ _ _ Shared02.fact785 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact310 : ¬(BaireSpace (sp45)) :=
  propLogic69 _ _ _ Shared01.fact642 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact311 : T0Space (sp45) :=
  propLogic71 _ _ _ Shared02.fact797 Shared02.fact152 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact312 : ¬(TopologyByExample.TDSpace (sp69)) :=
  propLogic69 _ _ _ Shared01.fact633 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact313 : ¬(T1Space (sp69)) :=
  propLogic69 _ _ _ fact85 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact314 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic69 _ _ _ fact88 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact315 : ¬(T2Space (sp69)) :=
  propLogic69 _ _ _ fact91 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact316 : ¬(TopologyByExample.DSpace (sp69)) :=
  propLogic69 _ _ _ Shared01.fact626 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact317 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic69 _ _ _ Shared01.fact635 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact318 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic69 _ _ _ Shared01.fact632 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact319 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic69 _ _ _ Shared01.fact618 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact320 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic69 _ _ _ Shared01.fact631 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact321 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic69 _ _ _ Shared01.fact620 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact322 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic69 _ _ _ Shared01.fact619 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact323 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic71 _ _ _ Shared03.fact1798 Shared01.fact624 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact324 : ¬(CompactSpace (sp69)) :=
  propLogic69 _ _ _ Shared01.fact622 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact325 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic69 _ _ _ Shared01.fact617 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact326 : ¬(PrespectralSpace (sp69)) :=
  propLogic69 _ _ _ Shared01.fact623 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact327 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic71 _ _ _ Shared02.fact1466 Shared01.fact621 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact328 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic69 _ _ _ Shared01.fact630 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact329 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic69 _ _ _ fact124 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact330 : ¬(Finite (sp69)) :=
  propLogic69 _ _ _ Shared01.fact627 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact331 : ¬(Countable (sp69)) :=
  propLogic69 _ _ _ Shared01.fact625 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact332 : ¬(FirstCountableTopology (sp69)) :=
  propLogic68 _ _ _ Shared02.fact1171 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact333 : ¬(SecondCountableTopology (sp69)) :=
  propLogic68 _ _ _ Shared02.fact1472 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact334 : ¬(BaireSpace (sp69)) :=
  propLogic69 _ _ _ fact133 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact335 : T0Space (sp69) :=
  propLogic71 _ _ _ Shared03.fact1803 Shared01.fact634 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact336 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic22 _ _ fact240 («conditional_rule.open-extension-t-d» (X := (sp82)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition337 : Nonempty ℝ := by
  have h768 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h768
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition338 : Nonempty (ℝ × ℝ) := by
  have h769 : Nonempty ℝ := condition337
  let : Nonempty ℝ := h769
  have h770 : Nonempty ℝ := condition337
  let : Nonempty ℝ := h770
  have h767 : Nonempty (ℝ × ℝ) := inferInstance
  exact h767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition339 : Nonempty (sp82) := by
  have h771 : Nonempty (ℝ × ℝ) := condition338
  let : Nonempty (ℝ × ℝ) := h771
  have h766 : Nonempty (sp82) := inferInstance
  exact h766
private theorem fact340 : ¬(T1Space (sp62)) :=
  have _h772 : Nonempty (sp82) := condition339
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp82)))
private theorem fact341 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h775 : Nonempty (sp82) := condition339
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp82)))
private theorem fact342 : ¬(T2Space (sp62)) :=
  have _h778 : Nonempty (sp82) := condition339
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp82)))
private theorem fact343 : TopologyByExample.DSpace (sp62) :=
  propLogic25 _ _ fact244 («conditional_rule.open-extension-d-space» (X := (sp82)))
private theorem fact344 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic22 _ _ fact245 («conditional_rule.open-extension-well-filtered» (X := (sp82)))
private theorem fact345 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic22 _ _ fact246 («conditional_rule.open-extension-sober» (X := (sp82)))
private theorem fact346 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic22 _ _ fact247 («conditional_rule.open-extension-alexandrov» (X := (sp82)))
private theorem fact347 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic22 _ _ fact248 («conditional_rule.open-extension-scott» (X := (sp82)))
private theorem fact348 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic22 _ _ fact249 («conditional_rule.open-extension-b-space» (X := (sp82)))
private theorem fact349 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic22 _ _ fact250 («conditional_rule.open-extension-c-space» (X := (sp82)))
private theorem fact350 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic22 _ _ fact251 («conditional_rule.open-extension-core-compact» (X := (sp82)))
private theorem fact351 : CompactSpace (sp62) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp82)))
private theorem fact352 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic22 _ _ fact253 («conditional_rule.open-extension-locally-compact» (X := (sp82)))
private theorem fact353 : ¬(PrespectralSpace (sp62)) :=
  propLogic22 _ _ fact254 («conditional_rule.open-extension-compact-open-basis» (X := (sp82)))
private theorem fact354 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic25 _ _ fact255 («conditional_rule.open-extension-coherent» (X := (sp82)))
private theorem fact355 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic22 _ _ fact256 («conditional_rule.open-extension-noetherian» (X := (sp82)))
private theorem fact356 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h807 : Nonempty (sp82) := condition339
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp82)))
private theorem fact357 : ¬(Finite (sp62)) :=
  propLogic22 _ _ fact258 («conditional_rule.open-extension-finite» (X := (sp82)))
private theorem fact358 : ¬(Countable (sp62)) :=
  propLogic22 _ _ fact259 («conditional_rule.open-extension-countable» (X := (sp82)))
private theorem fact359 : ¬(FirstCountableTopology (sp62)) :=
  propLogic22 _ _ fact260 («conditional_rule.open-extension-first-countable» (X := (sp82)))
private theorem fact360 : ¬(SecondCountableTopology (sp62)) :=
  propLogic22 _ _ fact261 («conditional_rule.open-extension-second-countable» (X := (sp82)))
private theorem fact361 : ¬(BaireSpace (sp62)) :=
  propLogic22 _ _ fact262 («conditional_rule.open-extension-baire» (X := (sp82)))
private theorem fact362 : T0Space (sp62) :=
  propLogic25 _ _ fact263 («conditional_rule.open-extension-t0» (X := (sp82)))
private theorem fact363 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic22 _ _ fact264 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition364 : Nonempty (sp66) := by
  have h825 : Nonempty TopologyByExample.RealScottSpace := condition164
  let : Nonempty TopologyByExample.RealScottSpace := h825
  have h824 : Nonempty (sp66) := inferInstance
  exact h824
private theorem fact365 : ¬(T1Space (sp40)) :=
  have _h826 : Nonempty (sp66) := condition364
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact366 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h829 : Nonempty (sp66) := condition364
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact367 : ¬(T2Space (sp40)) :=
  have _h832 : Nonempty (sp66) := condition364
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact368 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic22 _ _ fact268 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact369 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic22 _ _ fact269 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact370 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic22 _ _ fact270 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact371 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic22 _ _ fact271 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact372 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic25 _ _ fact272 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact373 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic22 _ _ fact273 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact374 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic22 _ _ fact274 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact375 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic22 _ _ fact275 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact376 : CompactSpace (sp40) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact377 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic22 _ _ fact277 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact378 : ¬(PrespectralSpace (sp40)) :=
  propLogic22 _ _ fact278 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact379 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic25 _ _ fact279 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact380 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic22 _ _ fact280 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact381 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h861 : Nonempty (sp66) := condition364
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact382 : ¬(Finite (sp40)) :=
  propLogic22 _ _ fact282 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact383 : ¬(Countable (sp40)) :=
  propLogic22 _ _ fact283 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact384 : ¬(FirstCountableTopology (sp40)) :=
  propLogic22 _ _ fact284 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact385 : ¬(SecondCountableTopology (sp40)) :=
  propLogic22 _ _ fact285 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact386 : ¬(BaireSpace (sp40)) :=
  propLogic22 _ _ fact286 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact387 : T0Space (sp40) :=
  propLogic25 _ _ fact287 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact388 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic22 _ _ fact288 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition389 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h880 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h880
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition390 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h881 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition389
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h881
  have h879 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h879
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition391 : Nonempty (sp45) := by
  have h882 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition390
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h882
  have h878 : Nonempty (sp45) := inferInstance
  exact h878
private theorem fact392 : ¬(T1Space (sp21)) :=
  have _h883 : Nonempty (sp45) := condition391
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact393 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h886 : Nonempty (sp45) := condition391
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact394 : ¬(T2Space (sp21)) :=
  have _h889 : Nonempty (sp45) := condition391
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact395 : TopologyByExample.DSpace (sp21) :=
  propLogic25 _ _ fact292 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact396 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic22 _ _ fact293 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact397 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic22 _ _ fact294 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact398 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic22 _ _ fact295 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact399 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic25 _ _ fact296 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact400 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic22 _ _ fact297 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact401 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic22 _ _ fact298 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact402 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic22 _ _ fact299 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact403 : CompactSpace (sp21) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact404 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic22 _ _ fact301 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact405 : ¬(PrespectralSpace (sp21)) :=
  propLogic22 _ _ fact302 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact406 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic25 _ _ fact303 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact407 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic22 _ _ fact304 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact408 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h918 : Nonempty (sp45) := condition391
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact409 : ¬(Finite (sp21)) :=
  propLogic22 _ _ fact306 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact410 : ¬(Countable (sp21)) :=
  propLogic22 _ _ fact307 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact411 : ¬(FirstCountableTopology (sp21)) :=
  propLogic22 _ _ fact308 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact412 : ¬(SecondCountableTopology (sp21)) :=
  propLogic22 _ _ fact309 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact413 : ¬(BaireSpace (sp21)) :=
  propLogic22 _ _ fact310 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact414 : T0Space (sp21) :=
  propLogic25 _ _ fact311 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact415 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic22 _ _ fact312 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition416 : Nonempty (sp69) := by
  have h936 : Nonempty TopologyByExample.SpecRealSpace := condition215
  let : Nonempty TopologyByExample.SpecRealSpace := h936
  have h935 : Nonempty (sp69) := inferInstance
  exact h935
private theorem fact417 : ¬(T1Space (sp44)) :=
  have _h937 : Nonempty (sp69) := condition416
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact418 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h940 : Nonempty (sp69) := condition416
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact419 : ¬(T2Space (sp44)) :=
  have _h943 : Nonempty (sp69) := condition416
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact420 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic22 _ _ fact316 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact421 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic22 _ _ fact317 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact422 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic22 _ _ fact318 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact423 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic22 _ _ fact319 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact424 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic22 _ _ fact320 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact425 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic22 _ _ fact321 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact426 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic22 _ _ fact322 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact427 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic25 _ _ fact323 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact428 : CompactSpace (sp44) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact429 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic22 _ _ fact325 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact430 : ¬(PrespectralSpace (sp44)) :=
  propLogic22 _ _ fact326 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact431 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic25 _ _ fact327 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact432 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic22 _ _ fact328 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact433 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h972 : Nonempty (sp69) := condition416
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact434 : ¬(Finite (sp44)) :=
  propLogic22 _ _ fact330 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact435 : ¬(Countable (sp44)) :=
  propLogic22 _ _ fact331 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact436 : ¬(FirstCountableTopology (sp44)) :=
  propLogic22 _ _ fact332 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact437 : ¬(SecondCountableTopology (sp44)) :=
  propLogic22 _ _ fact333 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact438 : ¬(BaireSpace (sp44)) :=
  propLogic22 _ _ fact334 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact439 : T0Space (sp44) :=
  propLogic25 _ _ fact335 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact440 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic68 _ _ _ Shared02.fact150 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact441 : ¬(T1Space (sp32)) :=
  propLogic68 _ _ _ Shared01.fact660 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact442 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic68 _ _ _ Shared01.fact651 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact443 : ¬(T2Space (sp32)) :=
  propLogic68 _ _ _ Shared01.fact661 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact444 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic69 _ _ _ Shared02.fact262 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact445 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic68 _ _ _ Shared02.fact147 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact446 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic68 _ _ _ Shared02.fact148 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact447 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic68 _ _ _ Shared02.fact118 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact448 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic69 _ _ _ Shared02.fact279 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact449 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic68 _ _ _ Shared02.fact123 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic68 _ _ _ Shared02.fact122 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact451 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic68 _ _ _ Shared02.fact120 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact452 : ¬(CompactSpace (sp32)) :=
  propLogic68 _ _ _ Shared02.fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact453 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic68 _ _ _ Shared02.fact121 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact454 : ¬(PrespectralSpace (sp32)) :=
  propLogic68 _ _ _ Shared02.fact131 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact455 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic69 _ _ _ Shared02.fact240 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact456 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic68 _ _ _ Shared02.fact140 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact457 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic68 _ _ _ Shared01.fact662 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact458 : ¬(Finite (sp32)) :=
  propLogic68 _ _ _ Shared02.fact134 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact459 : Countable (sp32) :=
  propLogic71 _ _ _ Shared01.fact646 Shared02.fact259 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact460 : ¬(FirstCountableTopology (sp32)) :=
  propLogic68 _ _ _ Shared02.fact117 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact461 : ¬(SecondCountableTopology (sp32)) :=
  propLogic68 _ _ _ Shared02.fact145 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact462 : ¬(BaireSpace (sp32)) :=
  propLogic68 _ _ _ Shared01.fact642 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact463 : T0Space (sp32) :=
  propLogic71 _ _ _ Shared02.fact152 Shared02.fact294 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition464 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h1035 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h1035
private theorem fact465 : ¬(TopologyByExample.TDSpace (sp65)) :=
  have _h1036 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1037 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact150 («conditional_rule.product-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact466 : ¬(T1Space (sp65)) :=
  have _h1040 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1041 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared01.fact660 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact467 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1044 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1045 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic88 _ _ _ Shared01.fact651 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact468 : ¬(T2Space (sp65)) :=
  have _h1048 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1049 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared01.fact661 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact469 : TopologyByExample.DSpace (sp65) :=
  propLogic46 _ _ _ Shared03.fact1310 Shared02.fact143 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact470 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  have _h1054 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1055 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic86 _ _ _ _ _ Shared02.fact147 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact471 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  have _h1058 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1059 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact148 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact472 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h1062 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1063 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact118 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact473 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h1066 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1067 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic91 _ _ _ _ _ Shared02.fact278 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact474 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h1070 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1071 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact123 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact475 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h1074 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1075 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact122 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact476 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h1078 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1079 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact120 («conditional_rule.product-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact477 : ¬(CompactSpace (sp65)) :=
  have _h1082 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1083 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact129 («conditional_rule.product-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact478 : ¬(LocallyCompactSpace (sp65)) :=
  have _h1086 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1087 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic88 _ _ _ Shared02.fact121 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact479 : ¬(PrespectralSpace (sp65)) :=
  have _h1090 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1091 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact131 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact480 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  have _h1094 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1095 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic85 _ _ _ _ _ Shared03.fact1296 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact481 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h1098 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1099 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact140 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact482 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1102 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1103 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared01.fact662 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact483 : ¬(Finite (sp65)) :=
  have _h1106 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1107 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ Shared02.fact134 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact484 : Countable (sp65) :=
  propLogic46 _ _ _ Shared03.fact1307 Shared01.fact646 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact485 : ¬(FirstCountableTopology (sp65)) :=
  have _h1112 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  propLogic14 _ _ Shared02.fact117 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact486 : ¬(SecondCountableTopology (sp65)) :=
  have _h1115 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  propLogic14 _ _ Shared02.fact145 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact487 : ¬(BaireSpace (sp65)) :=
  have _h1118 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  have _h1119 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic90 _ _ _ _ _ _ _ Shared01.fact642 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact488 : T0Space (sp65) :=
  propLogic46 _ _ _ Shared03.fact1324 Shared02.fact152 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact489 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic68 _ _ _ Shared02.fact150 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact490 : ¬(T1Space (sp36)) :=
  propLogic68 _ _ _ Shared01.fact660 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact491 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic68 _ _ _ Shared01.fact651 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact492 : ¬(T2Space (sp36)) :=
  propLogic68 _ _ _ Shared01.fact661 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact493 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic69 _ _ _ Shared03.fact1710 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact494 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic68 _ _ _ Shared02.fact147 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact495 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic68 _ _ _ Shared02.fact148 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact496 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic68 _ _ _ Shared02.fact118 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact497 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic71 _ _ _ Shared02.fact142 Shared03.fact1713 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact498 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic68 _ _ _ Shared02.fact123 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact499 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic68 _ _ _ Shared02.fact122 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact500 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic68 _ _ _ Shared02.fact120 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact501 : ¬(CompactSpace (sp36)) :=
  propLogic68 _ _ _ Shared02.fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact502 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic68 _ _ _ Shared02.fact121 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact503 : ¬(PrespectralSpace (sp36)) :=
  propLogic68 _ _ _ Shared02.fact131 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact504 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic69 _ _ _ Shared03.fact1706 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact505 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic68 _ _ _ Shared02.fact140 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact506 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic68 _ _ _ Shared01.fact662 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact507 : ¬(Finite (sp36)) :=
  propLogic68 _ _ _ Shared02.fact134 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact508 : Countable (sp36) :=
  propLogic71 _ _ _ Shared01.fact646 Shared03.fact1709 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact509 : ¬(FirstCountableTopology (sp36)) :=
  propLogic68 _ _ _ Shared02.fact117 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact510 : ¬(SecondCountableTopology (sp36)) :=
  propLogic68 _ _ _ Shared02.fact145 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact511 : ¬(BaireSpace (sp36)) :=
  propLogic68 _ _ _ Shared01.fact642 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact512 : T0Space (sp36) :=
  propLogic71 _ _ _ Shared02.fact152 Shared03.fact1715 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact513 : ¬(TopologyByExample.TDSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact150 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact514 : ¬(T1Space (sp68)) :=
  propLogic29 _ _ _ Shared01.fact660 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact515 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic29 _ _ _ Shared01.fact651 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact516 : ¬(T2Space (sp68)) :=
  propLogic29 _ _ _ Shared01.fact661 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact517 : TopologyByExample.DSpace (sp68) :=
  propLogic70 _ _ _ Shared02.fact143 Shared03.fact910 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact518 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact147 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact519 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact148 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact520 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic29 _ _ _ Shared02.fact118 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact521 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact123 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact522 : ¬(CompactSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact523 : ¬(PrespectralSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact131 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact524 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact140 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact525 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic29 _ _ _ Shared01.fact662 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact526 : ¬(Finite (sp68)) :=
  propLogic29 _ _ _ Shared02.fact134 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact527 : Countable (sp68) :=
  propLogic70 _ _ _ Shared01.fact646 Shared03.fact916 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact528 : ¬(BaireSpace (sp68)) :=
  propLogic29 _ _ _ Shared01.fact642 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact529 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic22 _ _ fact440 («conditional_rule.open-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition530 : Nonempty (sp32) := by
  have h1207 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1207
  have h1206 : Nonempty (sp32) := inferInstance
  exact h1206
private theorem fact531 : ¬(T1Space (sp10)) :=
  have _h1208 : Nonempty (sp32) := condition530
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact532 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1211 : Nonempty (sp32) := condition530
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact533 : ¬(T2Space (sp10)) :=
  have _h1214 : Nonempty (sp32) := condition530
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact534 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic22 _ _ fact444 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact535 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic22 _ _ fact445 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact536 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic22 _ _ fact446 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact537 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic22 _ _ fact447 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact538 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic22 _ _ fact448 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact539 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic22 _ _ fact449 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact540 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic22 _ _ fact450 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact541 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic22 _ _ fact451 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact542 : CompactSpace (sp10) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact543 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic22 _ _ fact453 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact544 : ¬(PrespectralSpace (sp10)) :=
  propLogic22 _ _ fact454 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact545 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic22 _ _ fact455 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact546 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic22 _ _ fact456 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact547 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1243 : Nonempty (sp32) := condition530
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact548 : ¬(Finite (sp10)) :=
  propLogic22 _ _ fact458 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact549 : Countable (sp10) :=
  propLogic25 _ _ fact459 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact550 : ¬(FirstCountableTopology (sp10)) :=
  propLogic22 _ _ fact460 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact551 : ¬(SecondCountableTopology (sp10)) :=
  propLogic22 _ _ fact461 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact552 : ¬(BaireSpace (sp10)) :=
  propLogic22 _ _ fact462 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact553 : T0Space (sp10) :=
  propLogic25 _ _ fact463 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact554 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic22 _ _ fact465 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition555 : Nonempty (sp65) := by
  have h1261 : Nonempty TopologyByExample.TwoLimitSequence := condition464
  let : Nonempty TopologyByExample.TwoLimitSequence := h1261
  have h1262 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1262
  have h1260 : Nonempty (sp65) := inferInstance
  exact h1260
private theorem fact556 : ¬(T1Space (sp37)) :=
  have _h1263 : Nonempty (sp65) := condition555
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact557 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h1266 : Nonempty (sp65) := condition555
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact558 : ¬(T2Space (sp37)) :=
  have _h1269 : Nonempty (sp65) := condition555
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact559 : TopologyByExample.DSpace (sp37) :=
  propLogic25 _ _ fact469 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact560 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic22 _ _ fact470 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact561 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic22 _ _ fact471 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact562 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic22 _ _ fact472 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact563 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic22 _ _ fact473 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact564 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic22 _ _ fact474 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact565 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic22 _ _ fact475 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact566 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic22 _ _ fact476 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact567 : CompactSpace (sp37) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact568 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic22 _ _ fact478 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact569 : ¬(PrespectralSpace (sp37)) :=
  propLogic22 _ _ fact479 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact570 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic22 _ _ fact480 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact571 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic22 _ _ fact481 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact572 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h1298 : Nonempty (sp65) := condition555
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact573 : ¬(Finite (sp37)) :=
  propLogic22 _ _ fact483 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact574 : Countable (sp37) :=
  propLogic25 _ _ fact484 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact575 : ¬(FirstCountableTopology (sp37)) :=
  propLogic22 _ _ fact485 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact576 : ¬(SecondCountableTopology (sp37)) :=
  propLogic22 _ _ fact486 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact577 : ¬(BaireSpace (sp37)) :=
  propLogic22 _ _ fact487 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact578 : T0Space (sp37) :=
  propLogic25 _ _ fact488 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact579 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic22 _ _ fact489 («conditional_rule.open-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition580 : Nonempty (sp36) := by
  have h1316 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1316
  have h1315 : Nonempty (sp36) := inferInstance
  exact h1315
private theorem fact581 : ¬(T1Space (sp13)) :=
  have _h1317 : Nonempty (sp36) := condition580
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp36)))
private theorem fact582 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h1320 : Nonempty (sp36) := condition580
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp36)))
private theorem fact583 : ¬(T2Space (sp13)) :=
  have _h1323 : Nonempty (sp36) := condition580
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp36)))
private theorem fact584 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic22 _ _ fact493 («conditional_rule.open-extension-d-space» (X := (sp36)))
private theorem fact585 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic22 _ _ fact494 («conditional_rule.open-extension-well-filtered» (X := (sp36)))
private theorem fact586 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic22 _ _ fact495 («conditional_rule.open-extension-sober» (X := (sp36)))
private theorem fact587 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic22 _ _ fact496 («conditional_rule.open-extension-alexandrov» (X := (sp36)))
private theorem fact588 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic25 _ _ fact497 («conditional_rule.open-extension-scott» (X := (sp36)))
private theorem fact589 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic22 _ _ fact498 («conditional_rule.open-extension-b-space» (X := (sp36)))
private theorem fact590 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic22 _ _ fact499 («conditional_rule.open-extension-c-space» (X := (sp36)))
private theorem fact591 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic22 _ _ fact500 («conditional_rule.open-extension-core-compact» (X := (sp36)))
private theorem fact592 : CompactSpace (sp13) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp36)))
private theorem fact593 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic22 _ _ fact502 («conditional_rule.open-extension-locally-compact» (X := (sp36)))
private theorem fact594 : ¬(PrespectralSpace (sp13)) :=
  propLogic22 _ _ fact503 («conditional_rule.open-extension-compact-open-basis» (X := (sp36)))
private theorem fact595 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic22 _ _ fact504 («conditional_rule.open-extension-coherent» (X := (sp36)))
private theorem fact596 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic22 _ _ fact505 («conditional_rule.open-extension-noetherian» (X := (sp36)))
private theorem fact597 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h1352 : Nonempty (sp36) := condition580
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact598 : ¬(Finite (sp13)) :=
  propLogic22 _ _ fact507 («conditional_rule.open-extension-finite» (X := (sp36)))
private theorem fact599 : Countable (sp13) :=
  propLogic25 _ _ fact508 («conditional_rule.open-extension-countable» (X := (sp36)))
private theorem fact600 : ¬(FirstCountableTopology (sp13)) :=
  propLogic22 _ _ fact509 («conditional_rule.open-extension-first-countable» (X := (sp36)))
private theorem fact601 : ¬(SecondCountableTopology (sp13)) :=
  propLogic22 _ _ fact510 («conditional_rule.open-extension-second-countable» (X := (sp36)))
private theorem fact602 : ¬(BaireSpace (sp13)) :=
  propLogic22 _ _ fact511 («conditional_rule.open-extension-baire» (X := (sp36)))
private theorem fact603 : T0Space (sp13) :=
  propLogic25 _ _ fact512 («conditional_rule.open-extension-t0» (X := (sp36)))
private theorem fact604 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic22 _ _ fact513 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition605 : Nonempty (sp68) := by
  have h1370 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1370
  have h1369 : Nonempty (sp68) := inferInstance
  exact h1369
private theorem fact606 : ¬(T1Space (sp43)) :=
  have _h1371 : Nonempty (sp68) := condition605
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact607 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h1374 : Nonempty (sp68) := condition605
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact608 : ¬(T2Space (sp43)) :=
  have _h1377 : Nonempty (sp68) := condition605
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact609 : TopologyByExample.DSpace (sp43) :=
  propLogic25 _ _ fact517 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact610 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic22 _ _ fact518 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact611 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic22 _ _ fact519 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact612 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic22 _ _ fact520 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact613 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic25 _ _ fact34 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact614 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic22 _ _ fact521 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact615 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic22 _ _ fact37 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact616 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic22 _ _ fact39 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact617 : CompactSpace (sp43) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact618 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic22 _ _ fact42 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact619 : ¬(PrespectralSpace (sp43)) :=
  propLogic22 _ _ fact523 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact620 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic22 _ _ fact45 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact621 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic22 _ _ fact524 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact622 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h1406 : Nonempty (sp68) := condition605
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact623 : ¬(Finite (sp43)) :=
  propLogic22 _ _ fact526 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact624 : Countable (sp43) :=
  propLogic25 _ _ fact527 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact625 : ¬(FirstCountableTopology (sp43)) :=
  propLogic22 _ _ fact51 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact626 : ¬(SecondCountableTopology (sp43)) :=
  propLogic22 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact627 : ¬(BaireSpace (sp43)) :=
  propLogic22 _ _ fact528 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact628 : T0Space (sp43) :=
  propLogic25 _ _ fact56 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact629 : ¬(TopologyByExample.TDSpace (sp83)) :=
  propLogic69 _ _ _ Shared02.fact150 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact630 : ¬(T1Space (sp83)) :=
  propLogic69 _ _ _ Shared01.fact660 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact631 : ¬(TopologyByExample.KCSpace (sp83)) :=
  propLogic69 _ _ _ Shared01.fact651 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact632 : ¬(T2Space (sp83)) :=
  propLogic69 _ _ _ Shared01.fact661 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact633 : TopologyByExample.DSpace (sp83) :=
  propLogic71 _ _ _ Shared03.fact1335 Shared02.fact143 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact634 : ¬(TopologyByExample.WellFilteredSpace (sp83)) :=
  propLogic69 _ _ _ Shared02.fact147 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact635 : ¬(TopologyByExample.SoberSpace (sp83)) :=
  propLogic69 _ _ _ Shared02.fact148 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact636 : ¬(AlexandrovDiscrete (sp83)) :=
  propLogic69 _ _ _ Shared02.fact118 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact637 : ¬(TopologyByExample.ScottTopologySpace (sp83)) :=
  propLogic68 _ _ _ Shared03.fact1337 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact638 : ¬(TopologyByExample.BSpace (sp83)) :=
  propLogic69 _ _ _ Shared02.fact123 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact639 : ¬(TopologyByExample.CSpace (sp83)) :=
  propLogic69 _ _ _ Shared02.fact122 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact640 : ¬(TopologyByExample.CoreCompactSpace (sp83)) :=
  propLogic69 _ _ _ Shared02.fact120 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact641 : ¬(CompactSpace (sp83)) :=
  propLogic69 _ _ _ Shared02.fact129 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact642 : ¬(LocallyCompactSpace (sp83)) :=
  propLogic69 _ _ _ Shared02.fact121 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact643 : ¬(PrespectralSpace (sp83)) :=
  propLogic69 _ _ _ Shared02.fact131 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact644 : TopologyByExample.CoherentSpace (sp83) :=
  propLogic71 _ _ _ Shared03.fact1333 Shared02.fact127 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact645 : ¬(TopologicalSpace.NoetherianSpace (sp83)) :=
  propLogic69 _ _ _ Shared02.fact140 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact646 : ¬(ZeroDimensionalSpace (sp83)) :=
  propLogic69 _ _ _ Shared01.fact662 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact647 : ¬(Finite (sp83)) :=
  propLogic69 _ _ _ Shared02.fact134 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact648 : Countable (sp83) :=
  propLogic71 _ _ _ Shared03.fact477 Shared01.fact646 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact649 : ¬(FirstCountableTopology (sp83)) :=
  propLogic69 _ _ _ Shared02.fact117 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact650 : ¬(SecondCountableTopology (sp83)) :=
  propLogic69 _ _ _ Shared02.fact145 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact651 : ¬(BaireSpace (sp83)) :=
  propLogic69 _ _ _ Shared01.fact642 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact652 : T0Space (sp83) :=
  propLogic71 _ _ _ Shared03.fact511 Shared02.fact152 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact653 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic29 _ _ _ Shared02.fact150 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact654 : ¬(T1Space (sp67)) :=
  propLogic29 _ _ _ Shared01.fact660 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact655 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic29 _ _ _ Shared01.fact651 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact656 : ¬(T2Space (sp67)) :=
  propLogic29 _ _ _ Shared01.fact661 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact657 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic31 _ _ _ Shared03.fact735 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact658 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic29 _ _ _ Shared02.fact147 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact659 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic29 _ _ _ Shared02.fact148 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact660 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic29 _ _ _ Shared02.fact118 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact661 : TopologyByExample.ScottTopologySpace (sp67) :=
  propLogic70 _ _ _ Shared02.fact142 Shared03.fact740 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact662 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic29 _ _ _ Shared02.fact123 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact663 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic29 _ _ _ Shared02.fact122 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact664 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic29 _ _ _ Shared02.fact120 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact665 : ¬(CompactSpace (sp67)) :=
  propLogic29 _ _ _ Shared02.fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact666 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic29 _ _ _ Shared02.fact121 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact667 : ¬(PrespectralSpace (sp67)) :=
  propLogic29 _ _ _ Shared02.fact131 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact668 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic70 _ _ _ Shared02.fact127 Shared03.fact729 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact669 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic29 _ _ _ Shared02.fact140 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact670 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic29 _ _ _ Shared01.fact662 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact671 : ¬(Finite (sp67)) :=
  propLogic29 _ _ _ Shared02.fact134 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact672 : Countable (sp67) :=
  propLogic70 _ _ _ Shared01.fact646 Shared03.fact734 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact673 : ¬(FirstCountableTopology (sp67)) :=
  propLogic29 _ _ _ Shared02.fact117 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact674 : ¬(SecondCountableTopology (sp67)) :=
  propLogic29 _ _ _ Shared02.fact145 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact675 : ¬(BaireSpace (sp67)) :=
  propLogic29 _ _ _ Shared01.fact642 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact676 : T0Space (sp67) :=
  propLogic70 _ _ _ Shared02.fact152 Shared03.fact743 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact677 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic22 _ _ fact629 («conditional_rule.open-extension-t-d» (X := (sp83)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition678 : Nonempty ℚ := by
  have h1520 : Nonempty ℚ := inferInstance
  exact h1520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition679 : Nonempty (sp83) := by
  have h1521 : Nonempty ℚ := condition678
  let : Nonempty ℚ := h1521
  have h1519 : Nonempty (sp83) := inferInstance
  exact h1519
private theorem fact680 : ¬(T1Space (sp64)) :=
  have _h1522 : Nonempty (sp83) := condition679
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp83)))
private theorem fact681 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h1525 : Nonempty (sp83) := condition679
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp83)))
private theorem fact682 : ¬(T2Space (sp64)) :=
  have _h1528 : Nonempty (sp83) := condition679
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp83)))
private theorem fact683 : TopologyByExample.DSpace (sp64) :=
  propLogic25 _ _ fact633 («conditional_rule.open-extension-d-space» (X := (sp83)))
private theorem fact684 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic22 _ _ fact634 («conditional_rule.open-extension-well-filtered» (X := (sp83)))
private theorem fact685 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic22 _ _ fact635 («conditional_rule.open-extension-sober» (X := (sp83)))
private theorem fact686 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic22 _ _ fact636 («conditional_rule.open-extension-alexandrov» (X := (sp83)))
private theorem fact687 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic22 _ _ fact637 («conditional_rule.open-extension-scott» (X := (sp83)))
private theorem fact688 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic22 _ _ fact638 («conditional_rule.open-extension-b-space» (X := (sp83)))
private theorem fact689 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic22 _ _ fact639 («conditional_rule.open-extension-c-space» (X := (sp83)))
private theorem fact690 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic22 _ _ fact640 («conditional_rule.open-extension-core-compact» (X := (sp83)))
private theorem fact691 : CompactSpace (sp64) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp83)))
private theorem fact692 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic22 _ _ fact642 («conditional_rule.open-extension-locally-compact» (X := (sp83)))
private theorem fact693 : ¬(PrespectralSpace (sp64)) :=
  propLogic22 _ _ fact643 («conditional_rule.open-extension-compact-open-basis» (X := (sp83)))
private theorem fact694 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic25 _ _ fact644 («conditional_rule.open-extension-coherent» (X := (sp83)))
private theorem fact695 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic22 _ _ fact645 («conditional_rule.open-extension-noetherian» (X := (sp83)))
private theorem fact696 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h1557 : Nonempty (sp83) := condition679
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp83)))
private theorem fact697 : ¬(Finite (sp64)) :=
  propLogic22 _ _ fact647 («conditional_rule.open-extension-finite» (X := (sp83)))
private theorem fact698 : Countable (sp64) :=
  propLogic25 _ _ fact648 («conditional_rule.open-extension-countable» (X := (sp83)))
private theorem fact699 : ¬(FirstCountableTopology (sp64)) :=
  propLogic22 _ _ fact649 («conditional_rule.open-extension-first-countable» (X := (sp83)))
private theorem fact700 : ¬(SecondCountableTopology (sp64)) :=
  propLogic22 _ _ fact650 («conditional_rule.open-extension-second-countable» (X := (sp83)))
private theorem fact701 : ¬(BaireSpace (sp64)) :=
  propLogic22 _ _ fact651 («conditional_rule.open-extension-baire» (X := (sp83)))
private theorem fact702 : T0Space (sp64) :=
  propLogic25 _ _ fact652 («conditional_rule.open-extension-t0» (X := (sp83)))
private theorem fact703 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic22 _ _ fact653 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition704 : Nonempty (sp67) := by
  have h1575 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1575
  have h1574 : Nonempty (sp67) := inferInstance
  exact h1574
private theorem fact705 : ¬(T1Space (sp42)) :=
  have _h1576 : Nonempty (sp67) := condition704
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact706 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h1579 : Nonempty (sp67) := condition704
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact707 : ¬(T2Space (sp42)) :=
  have _h1582 : Nonempty (sp67) := condition704
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact708 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic22 _ _ fact657 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact709 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic22 _ _ fact658 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact710 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic22 _ _ fact659 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact711 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic22 _ _ fact660 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact712 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic25 _ _ fact661 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact713 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic22 _ _ fact662 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact714 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic22 _ _ fact663 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact715 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic22 _ _ fact664 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact716 : CompactSpace (sp42) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact717 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic22 _ _ fact666 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact718 : ¬(PrespectralSpace (sp42)) :=
  propLogic22 _ _ fact667 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact719 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic25 _ _ fact668 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact720 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic22 _ _ fact669 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact721 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h1611 : Nonempty (sp67) := condition704
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact722 : ¬(Finite (sp42)) :=
  propLogic22 _ _ fact671 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact723 : Countable (sp42) :=
  propLogic25 _ _ fact672 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact724 : ¬(FirstCountableTopology (sp42)) :=
  propLogic22 _ _ fact673 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact725 : ¬(SecondCountableTopology (sp42)) :=
  propLogic22 _ _ fact674 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact726 : ¬(BaireSpace (sp42)) :=
  propLogic22 _ _ fact675 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact727 : T0Space (sp42) :=
  propLogic25 _ _ fact676 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact728 : ¬(TopologyByExample.TDSpace (sp74)) :=
  propLogic22 _ _ Shared02.fact150 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact729 : ¬(T1Space (sp74)) :=
  have _h1628 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact730 : ¬(TopologyByExample.KCSpace (sp74)) :=
  have _h1631 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact731 : ¬(T2Space (sp74)) :=
  have _h1634 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact732 : TopologyByExample.DSpace (sp74) :=
  propLogic25 _ _ Shared02.fact143 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact733 : ¬(TopologyByExample.WellFilteredSpace (sp74)) :=
  propLogic22 _ _ Shared02.fact147 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact734 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  propLogic22 _ _ Shared02.fact148 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact735 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic22 _ _ Shared02.fact118 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact736 : TopologyByExample.ScottTopologySpace (sp74) :=
  propLogic25 _ _ Shared02.fact142 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact737 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic22 _ _ Shared02.fact123 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact738 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic22 _ _ Shared02.fact122 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact739 : ¬(TopologyByExample.CoreCompactSpace (sp74)) :=
  propLogic22 _ _ Shared02.fact120 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact740 : CompactSpace (sp74) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact741 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic22 _ _ Shared02.fact121 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact742 : ¬(PrespectralSpace (sp74)) :=
  propLogic22 _ _ Shared02.fact131 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact743 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic25 _ _ Shared02.fact127 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact744 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic22 _ _ Shared02.fact140 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact745 : ¬(ZeroDimensionalSpace (sp74)) :=
  have _h1663 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact746 : ¬(Finite (sp74)) :=
  propLogic22 _ _ Shared02.fact134 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact747 : Countable (sp74) :=
  propLogic25 _ _ Shared01.fact646 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact748 : ¬(FirstCountableTopology (sp74)) :=
  propLogic22 _ _ Shared02.fact117 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact749 : ¬(SecondCountableTopology (sp74)) :=
  propLogic22 _ _ Shared02.fact145 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact750 : ¬(BaireSpace (sp74)) :=
  propLogic22 _ _ Shared01.fact642 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact751 : T0Space (sp74) :=
  propLogic25 _ _ Shared02.fact152 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact752 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic69 _ _ _ fact83 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact753 : ¬(T1Space (sp53)) :=
  propLogic69 _ _ _ fact86 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact754 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic69 _ _ _ fact89 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact755 : ¬(T2Space (sp53)) :=
  propLogic69 _ _ _ fact92 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact756 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic69 _ _ _ fact94 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact757 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic69 _ _ _ fact96 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact758 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic69 _ _ _ fact98 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact759 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic68 _ _ _ Shared03.fact644 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact760 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic68 _ _ _ Shared03.fact672 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact761 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic68 _ _ _ Shared03.fact651 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact762 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic68 _ _ _ Shared03.fact659 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact763 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic71 _ _ _ Shared03.fact664 fact108 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact764 : ¬(CompactSpace (sp53)) :=
  propLogic68 _ _ _ Shared03.fact661 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact765 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic69 _ _ _ fact112 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact766 : ¬(PrespectralSpace (sp53)) :=
  propLogic68 _ _ _ Shared03.fact650 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact767 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic69 _ _ _ fact116 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact768 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic68 _ _ _ Shared03.fact671 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact769 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic68 _ _ _ Shared03.fact649 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact770 : ¬(Finite (sp53)) :=
  propLogic68 _ _ _ Shared03.fact669 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact771 : ¬(Countable (sp53)) :=
  propLogic68 _ _ _ Shared03.fact667 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact772 : FirstCountableTopology (sp71) :=
  propLogic46 _ _ _ Shared03.fact432 Shared01.fact629 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact773 : FirstCountableTopology (sp53) :=
  propLogic71 _ _ _ Shared03.fact670 fact772 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact774 : ¬(SecondCountableTopology (sp53)) :=
  propLogic68 _ _ _ Shared03.fact673 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact775 : ¬(BaireSpace (sp53)) :=
  propLogic69 _ _ _ fact134 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact776 : T0Space (sp53) :=
  propLogic71 _ _ _ Shared03.fact674 fact136 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact777 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic22 _ _ fact752 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition778 : Nonempty TopologyByExample.LongRay := by
  have h1731 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition779 : Nonempty (sp53) := by
  have h1732 : Nonempty TopologyByExample.LongRay := condition778
  let : Nonempty TopologyByExample.LongRay := h1732
  have h1730 : Nonempty (sp53) := inferInstance
  exact h1730
private theorem fact780 : ¬(T1Space (sp26)) :=
  have _h1733 : Nonempty (sp53) := condition779
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact781 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h1736 : Nonempty (sp53) := condition779
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact782 : ¬(T2Space (sp26)) :=
  have _h1739 : Nonempty (sp53) := condition779
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact783 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic22 _ _ fact756 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact784 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic22 _ _ fact757 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact785 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic22 _ _ fact758 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact786 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic22 _ _ fact759 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact787 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic22 _ _ fact760 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact788 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic22 _ _ fact761 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact789 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic22 _ _ fact762 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact790 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic25 _ _ fact763 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact791 : CompactSpace (sp26) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact792 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic22 _ _ fact765 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact793 : ¬(PrespectralSpace (sp26)) :=
  propLogic22 _ _ fact766 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact794 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic22 _ _ fact767 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact795 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic22 _ _ fact768 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact796 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h1768 : Nonempty (sp53) := condition779
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact797 : ¬(Finite (sp26)) :=
  propLogic22 _ _ fact770 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact798 : ¬(Countable (sp26)) :=
  propLogic22 _ _ fact771 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact799 : FirstCountableTopology (sp26) :=
  propLogic25 _ _ fact773 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact800 : ¬(SecondCountableTopology (sp26)) :=
  propLogic22 _ _ fact774 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact801 : ¬(BaireSpace (sp26)) :=
  propLogic22 _ _ fact775 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact802 : T0Space (sp26) :=
  propLogic25 _ _ fact776 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact803 : ¬(TopologyByExample.TDSpace (sp77)) :=
  propLogic69 _ _ _ Shared01.fact633 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact804 : ¬(T1Space (sp77)) :=
  propLogic69 _ _ _ fact85 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact805 : ¬(TopologyByExample.KCSpace (sp77)) :=
  propLogic69 _ _ _ fact88 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact806 : ¬(T2Space (sp77)) :=
  propLogic69 _ _ _ fact91 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact807 : ¬(TopologyByExample.DSpace (sp77)) :=
  propLogic69 _ _ _ Shared01.fact626 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact808 : ¬(TopologyByExample.WellFilteredSpace (sp77)) :=
  propLogic69 _ _ _ Shared01.fact635 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact809 : ¬(TopologyByExample.SoberSpace (sp77)) :=
  propLogic69 _ _ _ Shared01.fact632 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact810 : ¬(AlexandrovDiscrete (sp77)) :=
  propLogic69 _ _ _ Shared01.fact618 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact811 : ¬(TopologyByExample.ScottTopologySpace (sp77)) :=
  propLogic69 _ _ _ Shared01.fact631 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact812 : ¬(TopologyByExample.BSpace (sp77)) :=
  propLogic69 _ _ _ Shared01.fact620 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact813 : ¬(TopologyByExample.CSpace (sp77)) :=
  propLogic69 _ _ _ Shared01.fact619 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact814 : TopologyByExample.CoreCompactSpace (sp77) :=
  propLogic71 _ _ _ Shared03.fact664 Shared01.fact624 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact815 : ¬(CompactSpace (sp77)) :=
  propLogic69 _ _ _ Shared01.fact622 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact816 : ¬(LocallyCompactSpace (sp77)) :=
  propLogic69 _ _ _ Shared01.fact617 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact817 : ¬(PrespectralSpace (sp77)) :=
  propLogic69 _ _ _ Shared01.fact623 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact818 : TopologyByExample.CoherentSpace (sp77) :=
  propLogic71 _ _ _ Shared03.fact660 Shared01.fact621 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact819 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  propLogic69 _ _ _ Shared01.fact630 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact820 : ¬(ZeroDimensionalSpace (sp77)) :=
  propLogic69 _ _ _ fact124 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact821 : ¬(Finite (sp77)) :=
  propLogic69 _ _ _ Shared01.fact627 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact822 : ¬(Countable (sp77)) :=
  propLogic69 _ _ _ Shared01.fact625 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact823 : FirstCountableTopology (sp77) :=
  propLogic71 _ _ _ Shared03.fact670 Shared01.fact629 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact824 : ¬(SecondCountableTopology (sp77)) :=
  propLogic68 _ _ _ Shared03.fact673 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact825 : ¬(BaireSpace (sp77)) :=
  propLogic69 _ _ _ fact133 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact826 : T0Space (sp77) :=
  propLogic71 _ _ _ Shared03.fact674 Shared01.fact634 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact827 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic22 _ _ fact803 («conditional_rule.open-extension-t-d» (X := (sp77)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition828 : Nonempty (sp77) := by
  have h1834 : Nonempty TopologyByExample.LongRay := condition778
  let : Nonempty TopologyByExample.LongRay := h1834
  have h1833 : Nonempty (sp77) := inferInstance
  exact h1833
private theorem fact829 : ¬(T1Space (sp55)) :=
  have _h1835 : Nonempty (sp77) := condition828
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp77)))
private theorem fact830 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1838 : Nonempty (sp77) := condition828
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp77)))
private theorem fact831 : ¬(T2Space (sp55)) :=
  have _h1841 : Nonempty (sp77) := condition828
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp77)))
private theorem fact832 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic22 _ _ fact807 («conditional_rule.open-extension-d-space» (X := (sp77)))
private theorem fact833 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic22 _ _ fact808 («conditional_rule.open-extension-well-filtered» (X := (sp77)))
private theorem fact834 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic22 _ _ fact809 («conditional_rule.open-extension-sober» (X := (sp77)))
private theorem fact835 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic22 _ _ fact810 («conditional_rule.open-extension-alexandrov» (X := (sp77)))
private theorem fact836 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic22 _ _ fact811 («conditional_rule.open-extension-scott» (X := (sp77)))
private theorem fact837 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic22 _ _ fact812 («conditional_rule.open-extension-b-space» (X := (sp77)))
private theorem fact838 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic22 _ _ fact813 («conditional_rule.open-extension-c-space» (X := (sp77)))
private theorem fact839 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic25 _ _ fact814 («conditional_rule.open-extension-core-compact» (X := (sp77)))
private theorem fact840 : CompactSpace (sp55) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp77)))
private theorem fact841 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic22 _ _ fact816 («conditional_rule.open-extension-locally-compact» (X := (sp77)))
private theorem fact842 : ¬(PrespectralSpace (sp55)) :=
  propLogic22 _ _ fact817 («conditional_rule.open-extension-compact-open-basis» (X := (sp77)))
private theorem fact843 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic25 _ _ fact818 («conditional_rule.open-extension-coherent» (X := (sp77)))
private theorem fact844 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic22 _ _ fact819 («conditional_rule.open-extension-noetherian» (X := (sp77)))
private theorem fact845 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1870 : Nonempty (sp77) := condition828
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp77)))
private theorem fact846 : ¬(Finite (sp55)) :=
  propLogic22 _ _ fact821 («conditional_rule.open-extension-finite» (X := (sp77)))
private theorem fact847 : ¬(Countable (sp55)) :=
  propLogic22 _ _ fact822 («conditional_rule.open-extension-countable» (X := (sp77)))
private theorem fact848 : FirstCountableTopology (sp55) :=
  propLogic25 _ _ fact823 («conditional_rule.open-extension-first-countable» (X := (sp77)))
private theorem fact849 : ¬(SecondCountableTopology (sp55)) :=
  propLogic22 _ _ fact824 («conditional_rule.open-extension-second-countable» (X := (sp77)))
private theorem fact850 : ¬(BaireSpace (sp55)) :=
  propLogic22 _ _ fact825 («conditional_rule.open-extension-baire» (X := (sp77)))
private theorem fact851 : T0Space (sp55) :=
  propLogic25 _ _ fact826 («conditional_rule.open-extension-t0» (X := (sp77)))
private theorem fact852 : SecondCountableTopology (sp71) :=
  propLogic46 _ _ _ Shared03.fact431 Shared01.fact628 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact853 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic22 _ _ fact83 («conditional_rule.open-extension-t-d» (X := (sp71)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition854 : Nonempty (sp71) := by
  have h1890 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h1890
  have h1891 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1891
  have h1889 : Nonempty (sp71) := inferInstance
  exact h1889
private theorem fact855 : ¬(T1Space (sp50)) :=
  have _h1892 : Nonempty (sp71) := condition854
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp71)))
private theorem fact856 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1895 : Nonempty (sp71) := condition854
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp71)))
private theorem fact857 : ¬(T2Space (sp50)) :=
  have _h1898 : Nonempty (sp71) := condition854
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp71)))
private theorem fact858 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic22 _ _ fact94 («conditional_rule.open-extension-d-space» (X := (sp71)))
private theorem fact859 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic22 _ _ fact96 («conditional_rule.open-extension-well-filtered» (X := (sp71)))
private theorem fact860 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic22 _ _ fact98 («conditional_rule.open-extension-sober» (X := (sp71)))
private theorem fact861 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic22 _ _ fact100 («conditional_rule.open-extension-alexandrov» (X := (sp71)))
private theorem fact862 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic22 _ _ fact102 («conditional_rule.open-extension-scott» (X := (sp71)))
private theorem fact863 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic22 _ _ fact104 («conditional_rule.open-extension-b-space» (X := (sp71)))
private theorem fact864 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic22 _ _ fact106 («conditional_rule.open-extension-c-space» (X := (sp71)))
private theorem fact865 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic25 _ _ fact108 («conditional_rule.open-extension-core-compact» (X := (sp71)))
private theorem fact866 : CompactSpace (sp50) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp71)))
private theorem fact867 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic22 _ _ fact112 («conditional_rule.open-extension-locally-compact» (X := (sp71)))
private theorem fact868 : ¬(PrespectralSpace (sp50)) :=
  propLogic22 _ _ fact114 («conditional_rule.open-extension-compact-open-basis» (X := (sp71)))
private theorem fact869 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic22 _ _ fact116 («conditional_rule.open-extension-coherent» (X := (sp71)))
private theorem fact870 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic22 _ _ fact118 («conditional_rule.open-extension-noetherian» (X := (sp71)))
private theorem fact871 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1927 : Nonempty (sp71) := condition854
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact872 : ¬(Finite (sp50)) :=
  propLogic22 _ _ fact127 («conditional_rule.open-extension-finite» (X := (sp71)))
private theorem fact873 : ¬(Countable (sp50)) :=
  propLogic22 _ _ fact129 («conditional_rule.open-extension-countable» (X := (sp71)))
private theorem fact874 : FirstCountableTopology (sp50) :=
  propLogic25 _ _ fact772 («conditional_rule.open-extension-first-countable» (X := (sp71)))
private theorem fact875 : SecondCountableTopology (sp50) :=
  propLogic25 _ _ fact852 («conditional_rule.open-extension-second-countable» (X := (sp71)))
private theorem fact876 : ¬(BaireSpace (sp50)) :=
  propLogic22 _ _ fact134 («conditional_rule.open-extension-baire» (X := (sp71)))
private theorem fact877 : T0Space (sp50) :=
  propLogic25 _ _ fact136 («conditional_rule.open-extension-t0» (X := (sp71)))
private theorem fact878 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic30 _ _ _ Shared03.fact454 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact879 : ¬(T1Space (sp57)) :=
  propLogic30 _ _ _ Shared03.fact1723 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact880 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic30 _ _ _ Shared00.fact1002 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact881 : ¬(T2Space (sp57)) :=
  propLogic30 _ _ _ Shared00.fact1008 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact882 : TopologyByExample.DSpace (sp57) :=
  propLogic24 _ _ _ Shared01.fact686 Shared03.fact425 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact883 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic30 _ _ _ Shared03.fact463 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact884 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic30 _ _ _ Shared03.fact451 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact885 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic20 _ _ _ Shared01.fact665 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact886 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic20 _ _ _ Shared01.fact694 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact887 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic20 _ _ _ Shared01.fact671 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact888 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic20 _ _ _ Shared01.fact670 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact889 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic20 _ _ _ Shared01.fact682 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact890 : ¬(CompactSpace (sp57)) :=
  propLogic20 _ _ _ Shared01.fact677 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact891 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic20 _ _ _ Shared01.fact669 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact892 : ¬(PrespectralSpace (sp57)) :=
  propLogic20 _ _ _ Shared01.fact678 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact893 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic24 _ _ _ Shared01.fact674 Shared00.fact992 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact894 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic20 _ _ _ Shared01.fact692 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact895 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic20 _ _ _ Shared01.fact697 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact896 : ¬(Finite (sp57)) :=
  propLogic20 _ _ _ Shared01.fact688 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact897 : ¬(Countable (sp57)) :=
  propLogic20 _ _ _ Shared01.fact685 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact898 : FirstCountableTopology (sp57) :=
  propLogic24 _ _ _ Shared01.fact690 Shared03.fact435 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact899 : SecondCountableTopology (sp57) :=
  propLogic24 _ _ _ Shared01.fact689 Shared03.fact448 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact900 : ¬(BaireSpace (sp57)) :=
  propLogic30 _ _ _ Shared00.fact989 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact901 : T0Space (sp57) :=
  propLogic24 _ _ _ Shared01.fact695 Shared03.fact458 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact902 : TopologyByExample.TDSpace (sp59) :=
  propLogic70 _ _ _ Shared01.fact693 Shared03.fact797 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact903 : ¬(T1Space (sp59)) :=
  propLogic31 _ _ _ Shared03.fact799 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact904 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic31 _ _ _ Shared03.fact791 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact905 : ¬(T2Space (sp59)) :=
  propLogic31 _ _ _ Shared03.fact800 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact906 : TopologyByExample.DSpace (sp59) :=
  propLogic70 _ _ _ Shared01.fact686 Shared03.fact788 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact907 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic31 _ _ _ Shared03.fact801 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact908 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic31 _ _ _ Shared03.fact795 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact909 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic29 _ _ _ Shared01.fact665 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact910 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact694 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact911 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact671 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact912 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact670 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact913 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact682 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact914 : ¬(CompactSpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact677 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact915 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact669 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact916 : ¬(PrespectralSpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact678 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact917 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic70 _ _ _ Shared01.fact674 Shared03.fact784 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact918 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact692 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact919 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact697 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact920 : ¬(Finite (sp59)) :=
  propLogic29 _ _ _ Shared01.fact688 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact921 : ¬(Countable (sp59)) :=
  propLogic29 _ _ _ Shared01.fact685 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact922 : FirstCountableTopology (sp59) :=
  propLogic70 _ _ _ Shared01.fact690 Shared03.fact790 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact923 : SecondCountableTopology (sp59) :=
  propLogic70 _ _ _ Shared01.fact689 Shared03.fact794 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact924 : ¬(BaireSpace (sp59)) :=
  propLogic31 _ _ _ Shared03.fact781 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact925 : T0Space (sp59) :=
  propLogic70 _ _ _ Shared01.fact695 Shared03.fact798 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact926 : TopologyByExample.TDSpace (sp81) :=
  propLogic71 _ _ _ Shared01.fact693 Shared03.fact796 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact927 : T1Space (sp81) :=
  propLogic71 _ _ _ Shared01.fact683 Shared03.fact0 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact928 : ¬(TopologyByExample.KCSpace (sp81)) :=
  propLogic69 _ _ _ Shared03.fact38 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact929 : ¬(T2Space (sp81)) :=
  propLogic69 _ _ _ Shared03.fact15 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact930 : TopologyByExample.DSpace (sp81) :=
  propLogic71 _ _ _ Shared01.fact686 Shared03.fact391 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact931 : ¬(TopologyByExample.WellFilteredSpace (sp81)) :=
  propLogic69 _ _ _ Shared03.fact7 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact932 : ¬(TopologyByExample.SoberSpace (sp81)) :=
  propLogic69 _ _ _ Shared03.fact8 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact933 : ¬(AlexandrovDiscrete (sp81)) :=
  propLogic69 _ _ _ Shared03.fact387 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact934 : ¬(TopologyByExample.ScottTopologySpace (sp81)) :=
  propLogic69 _ _ _ Shared03.fact444 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact935 : ¬(TopologyByExample.BSpace (sp81)) :=
  propLogic69 _ _ _ Shared03.fact393 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact936 : ¬(TopologyByExample.CSpace (sp81)) :=
  propLogic69 _ _ _ Shared03.fact392 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact937 : ¬(TopologyByExample.CoreCompactSpace (sp81)) :=
  propLogic68 _ _ _ Shared01.fact682 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact938 : ¬(CompactSpace (sp81)) :=
  propLogic68 _ _ _ Shared01.fact677 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact939 : ¬(LocallyCompactSpace (sp81)) :=
  propLogic68 _ _ _ Shared01.fact669 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact940 : ¬(PrespectralSpace (sp81)) :=
  propLogic68 _ _ _ Shared01.fact678 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact941 : TopologyByExample.CoherentSpace (sp81) :=
  propLogic71 _ _ _ Shared01.fact674 Shared03.fact783 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact942 : ¬(TopologicalSpace.NoetherianSpace (sp81)) :=
  propLogic68 _ _ _ Shared01.fact692 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact943 : ¬(ZeroDimensionalSpace (sp81)) :=
  propLogic69 _ _ _ Shared03.fact26 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact944 : ¬(Finite (sp81)) :=
  propLogic69 _ _ _ Shared03.fact35 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact945 : ¬(Countable (sp81)) :=
  propLogic68 _ _ _ Shared01.fact685 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact946 : FirstCountableTopology (sp81) :=
  propLogic71 _ _ _ Shared01.fact690 Shared03.fact14 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact947 : SecondCountableTopology (sp81) :=
  propLogic71 _ _ _ Shared01.fact689 Shared03.fact13 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact948 : ¬(BaireSpace (sp81)) :=
  propLogic69 _ _ _ Shared03.fact780 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact949 : T0Space (sp81) :=
  propLogic71 _ _ _ Shared01.fact695 Shared03.fact45 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact950 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic22 _ _ fact878 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition951 : Nonempty TopologyByExample.KTopology := by
  have h2089 : Nonempty TopologyByExample.KTopology := inferInstance
  exact h2089
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition952 : Nonempty (sp57) := by
  have h2090 : Nonempty TopologyByExample.KTopology := condition951
  let : Nonempty TopologyByExample.KTopology := h2090
  have h2088 : Nonempty (sp57) := inferInstance
  exact h2088
private theorem fact953 : ¬(T1Space (sp28)) :=
  have _h2091 : Nonempty (sp57) := condition952
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact954 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2094 : Nonempty (sp57) := condition952
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact955 : ¬(T2Space (sp28)) :=
  have _h2097 : Nonempty (sp57) := condition952
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact956 : TopologyByExample.DSpace (sp28) :=
  propLogic25 _ _ fact882 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact957 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic22 _ _ fact883 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact958 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic22 _ _ fact884 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact959 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic22 _ _ fact885 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact960 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic22 _ _ fact886 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact961 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic22 _ _ fact887 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact962 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic22 _ _ fact888 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact963 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic22 _ _ fact889 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact964 : CompactSpace (sp28) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact965 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic22 _ _ fact891 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact966 : ¬(PrespectralSpace (sp28)) :=
  propLogic22 _ _ fact892 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact967 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic25 _ _ fact893 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact968 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic22 _ _ fact894 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact969 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2126 : Nonempty (sp57) := condition952
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact970 : ¬(Finite (sp28)) :=
  propLogic22 _ _ fact896 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact971 : ¬(Countable (sp28)) :=
  propLogic22 _ _ fact897 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact972 : FirstCountableTopology (sp28) :=
  propLogic25 _ _ fact898 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact973 : SecondCountableTopology (sp28) :=
  propLogic25 _ _ fact899 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact974 : ¬(BaireSpace (sp28)) :=
  propLogic22 _ _ fact900 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact975 : T0Space (sp28) :=
  propLogic25 _ _ fact901 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact976 : TopologyByExample.TDSpace (sp60) :=
  propLogic25 _ _ fact926 («conditional_rule.open-extension-t-d» (X := (sp81)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition977 : Nonempty (sp81) := by
  have h2144 : Nonempty TopologyByExample.KTopology := condition951
  let : Nonempty TopologyByExample.KTopology := h2144
  have h2143 : Nonempty (sp81) := inferInstance
  exact h2143
private theorem fact978 : ¬(T1Space (sp60)) :=
  have _h2145 : Nonempty (sp81) := condition977
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp81)))
private theorem fact979 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h2148 : Nonempty (sp81) := condition977
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp81)))
private theorem fact980 : ¬(T2Space (sp60)) :=
  have _h2151 : Nonempty (sp81) := condition977
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp81)))
private theorem fact981 : TopologyByExample.DSpace (sp60) :=
  propLogic25 _ _ fact930 («conditional_rule.open-extension-d-space» (X := (sp81)))
private theorem fact982 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic22 _ _ fact931 («conditional_rule.open-extension-well-filtered» (X := (sp81)))
private theorem fact983 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic22 _ _ fact932 («conditional_rule.open-extension-sober» (X := (sp81)))
private theorem fact984 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic22 _ _ fact933 («conditional_rule.open-extension-alexandrov» (X := (sp81)))
private theorem fact985 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic22 _ _ fact934 («conditional_rule.open-extension-scott» (X := (sp81)))
private theorem fact986 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic22 _ _ fact935 («conditional_rule.open-extension-b-space» (X := (sp81)))
private theorem fact987 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic22 _ _ fact936 («conditional_rule.open-extension-c-space» (X := (sp81)))
private theorem fact988 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic22 _ _ fact937 («conditional_rule.open-extension-core-compact» (X := (sp81)))
private theorem fact989 : CompactSpace (sp60) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp81)))
private theorem fact990 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic22 _ _ fact939 («conditional_rule.open-extension-locally-compact» (X := (sp81)))
private theorem fact991 : ¬(PrespectralSpace (sp60)) :=
  propLogic22 _ _ fact940 («conditional_rule.open-extension-compact-open-basis» (X := (sp81)))
private theorem fact992 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic25 _ _ fact941 («conditional_rule.open-extension-coherent» (X := (sp81)))
private theorem fact993 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic22 _ _ fact942 («conditional_rule.open-extension-noetherian» (X := (sp81)))
private theorem fact994 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h2180 : Nonempty (sp81) := condition977
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp81)))
private theorem fact995 : ¬(Finite (sp60)) :=
  propLogic22 _ _ fact944 («conditional_rule.open-extension-finite» (X := (sp81)))
private theorem fact996 : ¬(Countable (sp60)) :=
  propLogic22 _ _ fact945 («conditional_rule.open-extension-countable» (X := (sp81)))
private theorem fact997 : FirstCountableTopology (sp60) :=
  propLogic25 _ _ fact946 («conditional_rule.open-extension-first-countable» (X := (sp81)))
private theorem fact998 : SecondCountableTopology (sp60) :=
  propLogic25 _ _ fact947 («conditional_rule.open-extension-second-countable» (X := (sp81)))
private theorem fact999 : ¬(BaireSpace (sp60)) :=
  propLogic22 _ _ fact948 («conditional_rule.open-extension-baire» (X := (sp81)))
private theorem fact1000 : T0Space (sp60) :=
  propLogic25 _ _ fact949 («conditional_rule.open-extension-t0» (X := (sp81)))
private theorem fact1001 : ¬(T1Space (sp73)) :=
  have _h2195 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1002 : ¬(TopologyByExample.KCSpace (sp73)) :=
  have _h2198 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1003 : ¬(T2Space (sp73)) :=
  have _h2201 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1004 : ¬(ZeroDimensionalSpace (sp73)) :=
  have _h2204 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1005 : ¬(BaireSpace (sp73)) :=
  propLogic22 _ _ fact133 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1006 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic22 _ _ fact2 («conditional_rule.closed-extension-t-d» (X := (sp72)))
private theorem fact1007 : ¬(T1Space (sp47)) :=
  have _h2211 : Nonempty (sp72) := condition139
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp72)))
private theorem fact1008 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h2214 : Nonempty (sp72) := condition139
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp72)))
private theorem fact1009 : ¬(T2Space (sp47)) :=
  have _h2217 : Nonempty (sp72) := condition139
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp72)))
private theorem fact1010 : TopologyByExample.DSpace (sp47) :=
  propLogic25 _ _ fact6 («conditional_rule.closed-extension-d-space» (X := (sp72)))
private theorem fact1011 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic22 _ _ fact7 («conditional_rule.closed-extension-well-filtered» (X := (sp72)))
private theorem fact1012 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic22 _ _ fact8 («conditional_rule.closed-extension-sober» (X := (sp72)))
private theorem fact1013 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic21 _ _ fact9 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp72)))
private theorem fact1014 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic28 _ _ _ fact10 («conditional_rule.closed-extension-scott» (X := (sp72)))
private theorem fact1015 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic22 _ _ fact11 («conditional_rule.closed-extension-b-space» (X := (sp72)))
private theorem fact1016 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic22 _ _ fact12 («conditional_rule.closed-extension-c-space» (X := (sp72)))
private theorem fact1017 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic22 _ _ fact13 («conditional_rule.closed-extension-core-compact» (X := (sp72)))
private theorem fact1018 : ¬(CompactSpace (sp47)) :=
  propLogic22 _ _ fact14 («conditional_rule.closed-extension-compact» (X := (sp72)))
private theorem fact1019 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic22 _ _ fact15 («conditional_rule.closed-extension-locally-compact» (X := (sp72)))
private theorem fact1020 : ¬(PrespectralSpace (sp47)) :=
  propLogic22 _ _ fact16 («conditional_rule.closed-extension-compact-open-basis» (X := (sp72)))
private theorem fact1021 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic22 _ _ fact17 («conditional_rule.closed-extension-coherent» (X := (sp72)))
private theorem fact1022 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic22 _ _ fact18 («conditional_rule.closed-extension-noetherian» (X := (sp72)))
private theorem fact1023 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h2246 : Nonempty (sp72) := condition139
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp72)))
private theorem fact1024 : ¬(Finite (sp47)) :=
  propLogic22 _ _ fact20 («conditional_rule.closed-extension-finite» (X := (sp72)))
private theorem fact1025 : ¬(Countable (sp47)) :=
  propLogic22 _ _ fact21 («conditional_rule.closed-extension-countable» (X := (sp72)))
private theorem fact1026 : ¬(FirstCountableTopology (sp47)) :=
  propLogic22 _ _ fact22 («conditional_rule.closed-extension-first-countable» (X := (sp72)))
private theorem fact1027 : ¬(SecondCountableTopology (sp47)) :=
  propLogic22 _ _ fact23 («conditional_rule.closed-extension-second-countable» (X := (sp72)))
private theorem fact1028 : BaireSpace (sp47) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp72)))
private theorem fact1029 : T0Space (sp47) :=
  propLogic25 _ _ fact25 («conditional_rule.closed-extension-t0» (X := (sp72)))
private theorem fact1030 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic22 _ _ fact58 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1031 : ¬(T1Space (sp22)) :=
  have _h2263 : Nonempty (sp52) := condition190
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1032 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2266 : Nonempty (sp52) := condition190
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1033 : ¬(T2Space (sp22)) :=
  have _h2269 : Nonempty (sp52) := condition190
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1034 : TopologyByExample.DSpace (sp22) :=
  propLogic25 _ _ fact62 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1035 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic22 _ _ fact63 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1036 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic22 _ _ fact64 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1037 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic21 _ _ fact65 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1038 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic141 _ _ _ fact66 fact62 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1039 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic22 _ _ fact67 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1040 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic22 _ _ fact68 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1041 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic22 _ _ fact69 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1042 : ¬(CompactSpace (sp22)) :=
  propLogic22 _ _ fact70 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1043 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic22 _ _ fact71 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1044 : ¬(PrespectralSpace (sp22)) :=
  propLogic22 _ _ fact72 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1045 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic22 _ _ fact73 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1046 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic22 _ _ fact74 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1047 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2298 : Nonempty (sp52) := condition190
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1048 : ¬(Finite (sp22)) :=
  propLogic22 _ _ fact76 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1049 : ¬(Countable (sp22)) :=
  propLogic22 _ _ fact77 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1050 : ¬(FirstCountableTopology (sp22)) :=
  propLogic22 _ _ fact78 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1051 : ¬(SecondCountableTopology (sp22)) :=
  propLogic22 _ _ fact79 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1052 : BaireSpace (sp22) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1053 : T0Space (sp22) :=
  propLogic25 _ _ fact81 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1054 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic22 _ _ fact84 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1055 : ¬(T1Space (sp14)) :=
  have _h2315 : Nonempty (sp41) := condition216
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1056 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2318 : Nonempty (sp41) := condition216
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1057 : ¬(T2Space (sp14)) :=
  have _h2321 : Nonempty (sp41) := condition216
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1058 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic22 _ _ fact95 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1059 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic22 _ _ fact97 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1060 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic22 _ _ fact99 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1061 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic21 _ _ fact101 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1062 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic28 _ _ _ fact103 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1063 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic22 _ _ fact105 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1064 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic22 _ _ fact107 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1065 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic25 _ _ fact109 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1066 : ¬(CompactSpace (sp14)) :=
  propLogic22 _ _ fact111 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1067 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic22 _ _ fact113 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1068 : ¬(PrespectralSpace (sp14)) :=
  propLogic22 _ _ fact115 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1069 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic22 _ _ fact117 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1070 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic22 _ _ fact119 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1071 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2350 : Nonempty (sp41) := condition216
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1072 : ¬(Finite (sp14)) :=
  propLogic22 _ _ fact128 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1073 : ¬(Countable (sp14)) :=
  propLogic22 _ _ fact130 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1074 : ¬(FirstCountableTopology (sp14)) :=
  propLogic22 _ _ fact131 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1075 : ¬(SecondCountableTopology (sp14)) :=
  propLogic22 _ _ fact132 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1076 : BaireSpace (sp14) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1077 : T0Space (sp14) :=
  propLogic25 _ _ fact137 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1078 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic5 _ _ fact138 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact1079 : ¬(T1Space (sp20)) :=
  propLogic9 _ _ fact1078 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp20)))
private theorem fact1080 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic5 _ _ fact154 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1081 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic9 _ _ fact1080 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp20)))
private theorem fact1082 : TopologyByExample.PathPreconnectedSpace (sp20) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp51)))
private theorem fact1083 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp51)) :=
  have _h2377 : Nonempty (sp72) := condition139
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp72)))
private theorem fact1084 : ¬(TopologyByExample.ArcConnectedSpace (sp20)) :=
  propLogic14 _ _ fact1083 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp51)))
private theorem fact1085 : ¬(T2Space (sp20)) :=
  propLogic3 _ _ _ fact1082 fact1084 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp20)))
private theorem fact1086 : TopologyByExample.DSpace (sp20) :=
  propLogic8 _ _ fact143 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1087 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic5 _ _ fact144 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1088 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic5 _ _ fact145 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1089 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic14 _ _ fact146 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1090 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic134 _ _ _ fact147 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1091 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic5 _ _ fact148 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1092 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic5 _ _ fact149 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1093 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic5 _ _ fact150 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1094 : CompactSpace (sp20) :=
  propLogic8 _ _ fact151 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1095 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic5 _ _ fact152 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1096 : ¬(PrespectralSpace (sp20)) :=
  propLogic5 _ _ fact153 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1097 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic5 _ _ fact155 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1098 : LocallyPathConnectedSpace (sp20) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp51)))
private theorem fact1099 : LocallyConnectedSpace (sp20) :=
  propLogic1 _ _ fact1098 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp20)))
private theorem fact1100 : CountablyCompactSpace (sp51) :=
  propLogic6 _ («conditional_rule.open-extension-countably-compact» (X := (sp72)))
private theorem fact1101 : CountablyCompactSpace (sp20) :=
  propLogic8 _ _ fact1100 («conditional_rule.closed-extension-countably-compact» (X := (sp51)))
private theorem fact1102 : ¬(FirstCountableTopology (sp20)) :=
  propLogic5 _ _ fact159 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1103 : ¬(PerfectlyNormalSpace (sp20)) :=
  propLogic36 _ _ _ fact1101 fact1102 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp20)))
private theorem fact1104 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic36 _ _ _ fact1099 fact1103 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp20)))
private theorem fact1105 : ¬(Finite (sp20)) :=
  propLogic5 _ _ fact157 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1106 : ¬(Countable (sp20)) :=
  propLogic5 _ _ fact158 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1107 : ¬(SecondCountableTopology (sp20)) :=
  propLogic5 _ _ fact160 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1108 : BaireSpace (sp20) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1109 : T0Space (sp20) :=
  propLogic8 _ _ fact162 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1110 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic5 _ _ fact189 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1111 : ¬(T1Space (sp4)) :=
  propLogic9 _ _ fact1110 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1112 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic5 _ _ fact205 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1113 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic9 _ _ fact1112 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact1114 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp25)))
private theorem fact1115 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp25)) :=
  have _h2442 : Nonempty (sp52) := condition190
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp52)))
private theorem fact1116 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic14 _ _ fact1115 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp25)))
private theorem fact1117 : ¬(T2Space (sp4)) :=
  propLogic3 _ _ _ fact1114 fact1116 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1118 : TopologyByExample.DSpace (sp4) :=
  propLogic8 _ _ fact194 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1119 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic5 _ _ fact195 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1120 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic5 _ _ fact196 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1121 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic14 _ _ fact197 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1122 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic19 _ _ _ fact198 fact194 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1123 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic5 _ _ fact199 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1124 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic5 _ _ fact200 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1125 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic5 _ _ fact201 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1126 : CompactSpace (sp4) :=
  propLogic8 _ _ fact202 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1127 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic5 _ _ fact203 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1128 : ¬(PrespectralSpace (sp4)) :=
  propLogic5 _ _ fact204 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1129 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic5 _ _ fact206 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1130 : LocallyPathConnectedSpace (sp4) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp25)))
private theorem fact1131 : LocallyConnectedSpace (sp4) :=
  propLogic1 _ _ fact1130 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp4)))
private theorem fact1132 : CountablyCompactSpace (sp25) :=
  propLogic6 _ («conditional_rule.open-extension-countably-compact» (X := (sp52)))
private theorem fact1133 : CountablyCompactSpace (sp4) :=
  propLogic8 _ _ fact1132 («conditional_rule.closed-extension-countably-compact» (X := (sp25)))
private theorem fact1134 : ¬(FirstCountableTopology (sp4)) :=
  propLogic5 _ _ fact210 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1135 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic36 _ _ _ fact1133 fact1134 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp4)))
private theorem fact1136 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic36 _ _ _ fact1131 fact1135 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp4)))
private theorem fact1137 : ¬(Finite (sp4)) :=
  propLogic5 _ _ fact208 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1138 : ¬(Countable (sp4)) :=
  propLogic5 _ _ fact209 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1139 : ¬(SecondCountableTopology (sp4)) :=
  propLogic5 _ _ fact211 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1140 : BaireSpace (sp4) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1141 : T0Space (sp4) :=
  propLogic8 _ _ fact213 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1142 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic5 _ _ fact214 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1143 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic5 _ _ fact220 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1144 : ¬(T1Space (sp2)) :=
  propLogic9 _ _ fact1143 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact1145 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic5 _ _ fact231 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1146 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic9 _ _ fact1145 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1147 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp18)))
private theorem fact1148 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp18)) :=
  have _h2509 : Nonempty (sp41) := condition216
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp41)))
private theorem fact1149 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic14 _ _ fact1148 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp18)))
private theorem fact1150 : ¬(T2Space (sp2)) :=
  propLogic3 _ _ _ fact1147 fact1149 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1151 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic5 _ _ fact221 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1152 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic5 _ _ fact222 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1153 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic14 _ _ fact223 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1154 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic134 _ _ _ fact224 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1155 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic5 _ _ fact225 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1156 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic5 _ _ fact226 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1157 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic8 _ _ fact227 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1158 : CompactSpace (sp2) :=
  propLogic8 _ _ fact228 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1159 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic5 _ _ fact229 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1160 : ¬(PrespectralSpace (sp2)) :=
  propLogic5 _ _ fact230 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1161 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic5 _ _ fact232 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1162 : ¬(TopologyByExample.CountableDimensionalSpace (sp41)) :=
  propLogic68 _ _ _ Shared02.fact1468 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact1163 : ¬(TopologyByExample.CountableDimensionalSpace (sp18)) :=
  propLogic22 _ _ fact1162 («conditional_rule.open-extension-countable-dimensional» (X := (sp41)))
private theorem fact1164 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic5 _ _ fact1163 («conditional_rule.closed-extension-countable-dimensional» (X := (sp18)))
private theorem fact1165 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic9 _ _ fact1164 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (sp2)))
private theorem fact1166 : ¬(Finite (sp2)) :=
  propLogic5 _ _ fact234 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1167 : ¬(Countable (sp2)) :=
  propLogic5 _ _ fact235 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1168 : ¬(FirstCountableTopology (sp2)) :=
  propLogic5 _ _ fact236 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1169 : ¬(SecondCountableTopology (sp2)) :=
  propLogic5 _ _ fact237 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1170 : BaireSpace (sp2) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1171 : T0Space (sp2) :=
  propLogic8 _ _ fact239 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1172 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic22 _ _ fact240 («conditional_rule.closed-extension-t-d» (X := (sp82)))
private theorem fact1173 : ¬(T1Space (sp61)) :=
  have _h2558 : Nonempty (sp82) := condition339
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp82)))
private theorem fact1174 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h2561 : Nonempty (sp82) := condition339
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp82)))
private theorem fact1175 : ¬(T2Space (sp61)) :=
  have _h2564 : Nonempty (sp82) := condition339
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp82)))
private theorem fact1176 : TopologyByExample.DSpace (sp61) :=
  propLogic25 _ _ fact244 («conditional_rule.closed-extension-d-space» (X := (sp82)))
private theorem fact1177 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic22 _ _ fact245 («conditional_rule.closed-extension-well-filtered» (X := (sp82)))
private theorem fact1178 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic22 _ _ fact246 («conditional_rule.closed-extension-sober» (X := (sp82)))
private theorem fact1179 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic21 _ _ fact247 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp82)))
private theorem fact1180 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic28 _ _ _ fact248 («conditional_rule.closed-extension-scott» (X := (sp82)))
private theorem fact1181 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic22 _ _ fact249 («conditional_rule.closed-extension-b-space» (X := (sp82)))
private theorem fact1182 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic22 _ _ fact250 («conditional_rule.closed-extension-c-space» (X := (sp82)))
private theorem fact1183 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic22 _ _ fact251 («conditional_rule.closed-extension-core-compact» (X := (sp82)))
private theorem fact1184 : ¬(CompactSpace (sp61)) :=
  propLogic22 _ _ fact252 («conditional_rule.closed-extension-compact» (X := (sp82)))
private theorem fact1185 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic22 _ _ fact253 («conditional_rule.closed-extension-locally-compact» (X := (sp82)))
private theorem fact1186 : ¬(PrespectralSpace (sp61)) :=
  propLogic22 _ _ fact254 («conditional_rule.closed-extension-compact-open-basis» (X := (sp82)))
private theorem fact1187 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic25 _ _ fact255 («conditional_rule.closed-extension-coherent» (X := (sp82)))
private theorem fact1188 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic22 _ _ fact256 («conditional_rule.closed-extension-noetherian» (X := (sp82)))
private theorem fact1189 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h2593 : Nonempty (sp82) := condition339
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp82)))
private theorem fact1190 : ¬(Finite (sp61)) :=
  propLogic22 _ _ fact258 («conditional_rule.closed-extension-finite» (X := (sp82)))
private theorem fact1191 : ¬(Countable (sp61)) :=
  propLogic22 _ _ fact259 («conditional_rule.closed-extension-countable» (X := (sp82)))
private theorem fact1192 : ¬(FirstCountableTopology (sp61)) :=
  propLogic22 _ _ fact260 («conditional_rule.closed-extension-first-countable» (X := (sp82)))
private theorem fact1193 : ¬(SecondCountableTopology (sp61)) :=
  propLogic22 _ _ fact261 («conditional_rule.closed-extension-second-countable» (X := (sp82)))
private theorem fact1194 : BaireSpace (sp61) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp82)))
private theorem fact1195 : T0Space (sp61) :=
  propLogic25 _ _ fact263 («conditional_rule.closed-extension-t0» (X := (sp82)))
private theorem fact1196 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic22 _ _ fact288 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1197 : ¬(T1Space (sp17)) :=
  have _h2610 : Nonempty (sp45) := condition391
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1198 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2613 : Nonempty (sp45) := condition391
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1199 : ¬(T2Space (sp17)) :=
  have _h2616 : Nonempty (sp45) := condition391
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1200 : TopologyByExample.DSpace (sp17) :=
  propLogic25 _ _ fact292 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1201 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic22 _ _ fact293 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1202 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic22 _ _ fact294 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1203 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic21 _ _ fact295 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1204 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic141 _ _ _ fact296 fact292 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1205 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic22 _ _ fact297 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1206 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic22 _ _ fact298 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1207 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic22 _ _ fact299 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1208 : ¬(CompactSpace (sp17)) :=
  propLogic22 _ _ fact300 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1209 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic22 _ _ fact301 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1210 : ¬(PrespectralSpace (sp17)) :=
  propLogic22 _ _ fact302 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1211 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic25 _ _ fact303 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1212 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic22 _ _ fact304 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1213 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2645 : Nonempty (sp45) := condition391
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1214 : ¬(Finite (sp17)) :=
  propLogic22 _ _ fact306 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1215 : ¬(Countable (sp17)) :=
  propLogic22 _ _ fact307 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1216 : ¬(FirstCountableTopology (sp17)) :=
  propLogic22 _ _ fact308 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1217 : ¬(SecondCountableTopology (sp17)) :=
  propLogic22 _ _ fact309 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1218 : BaireSpace (sp17) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1219 : T0Space (sp17) :=
  propLogic25 _ _ fact311 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1220 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic22 _ _ fact312 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1221 : ¬(T1Space (sp39)) :=
  have _h2662 : Nonempty (sp69) := condition416
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1222 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h2665 : Nonempty (sp69) := condition416
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1223 : ¬(T2Space (sp39)) :=
  have _h2668 : Nonempty (sp69) := condition416
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1224 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic22 _ _ fact316 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1225 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic22 _ _ fact317 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1226 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic22 _ _ fact318 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1227 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic21 _ _ fact319 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1228 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic28 _ _ _ fact320 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1229 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic22 _ _ fact321 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1230 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic22 _ _ fact322 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1231 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic25 _ _ fact323 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1232 : ¬(CompactSpace (sp39)) :=
  propLogic22 _ _ fact324 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1233 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic22 _ _ fact325 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1234 : ¬(PrespectralSpace (sp39)) :=
  propLogic22 _ _ fact326 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1235 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic25 _ _ fact327 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1236 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic22 _ _ fact328 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1237 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h2697 : Nonempty (sp69) := condition416
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1238 : ¬(Finite (sp39)) :=
  propLogic22 _ _ fact330 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1239 : ¬(Countable (sp39)) :=
  propLogic22 _ _ fact331 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1240 : ¬(FirstCountableTopology (sp39)) :=
  propLogic22 _ _ fact332 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1241 : ¬(SecondCountableTopology (sp39)) :=
  propLogic22 _ _ fact333 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1242 : BaireSpace (sp39) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1243 : T0Space (sp39) :=
  propLogic25 _ _ fact335 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1244 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic5 _ _ fact336 («conditional_rule.closed-extension-t-d» (X := (sp62)))
private theorem fact1245 : ¬(T1Space (sp30)) :=
  propLogic9 _ _ fact1244 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp30)))
private theorem fact1246 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic5 _ _ fact344 («conditional_rule.closed-extension-well-filtered» (X := (sp62)))
private theorem fact1247 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic2 _ _ fact1246 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp30)))
private theorem fact1248 : TopologyByExample.PathPreconnectedSpace (sp30) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp62)))
private theorem fact1249 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp62)) :=
  have _h2724 : Nonempty (sp82) := condition339
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp82)))
private theorem fact1250 : ¬(TopologyByExample.ArcConnectedSpace (sp30)) :=
  propLogic14 _ _ fact1249 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp62)))
private theorem fact1251 : ¬(T2Space (sp30)) :=
  propLogic3 _ _ _ fact1248 fact1250 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp30)))
private theorem fact1252 : TopologyByExample.DSpace (sp30) :=
  propLogic8 _ _ fact343 («conditional_rule.closed-extension-d-space» (X := (sp62)))
private theorem fact1253 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic5 _ _ fact345 («conditional_rule.closed-extension-sober» (X := (sp62)))
private theorem fact1254 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic14 _ _ fact346 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp62)))
private theorem fact1255 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic134 _ _ _ fact347 («conditional_rule.closed-extension-scott» (X := (sp62)))
private theorem fact1256 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic5 _ _ fact348 («conditional_rule.closed-extension-b-space» (X := (sp62)))
private theorem fact1257 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic5 _ _ fact349 («conditional_rule.closed-extension-c-space» (X := (sp62)))
private theorem fact1258 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic5 _ _ fact350 («conditional_rule.closed-extension-core-compact» (X := (sp62)))
private theorem fact1259 : CompactSpace (sp30) :=
  propLogic8 _ _ fact351 («conditional_rule.closed-extension-compact» (X := (sp62)))
private theorem fact1260 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic5 _ _ fact352 («conditional_rule.closed-extension-locally-compact» (X := (sp62)))
private theorem fact1261 : ¬(PrespectralSpace (sp30)) :=
  propLogic5 _ _ fact353 («conditional_rule.closed-extension-compact-open-basis» (X := (sp62)))
private theorem fact1262 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic8 _ _ fact354 («conditional_rule.closed-extension-coherent» (X := (sp62)))
private theorem fact1263 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic5 _ _ fact355 («conditional_rule.closed-extension-noetherian» (X := (sp62)))
private theorem fact1264 : LocallyPathConnectedSpace (sp30) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp62)))
private theorem fact1265 : LocallyConnectedSpace (sp30) :=
  propLogic1 _ _ fact1264 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp30)))
private theorem fact1266 : CountablyCompactSpace (sp62) :=
  propLogic6 _ («conditional_rule.open-extension-countably-compact» (X := (sp82)))
private theorem fact1267 : CountablyCompactSpace (sp30) :=
  propLogic8 _ _ fact1266 («conditional_rule.closed-extension-countably-compact» (X := (sp62)))
private theorem fact1268 : ¬(FirstCountableTopology (sp30)) :=
  propLogic5 _ _ fact359 («conditional_rule.closed-extension-first-countable» (X := (sp62)))
private theorem fact1269 : ¬(PerfectlyNormalSpace (sp30)) :=
  propLogic36 _ _ _ fact1267 fact1268 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp30)))
private theorem fact1270 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic36 _ _ _ fact1265 fact1269 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp30)))
private theorem fact1271 : ¬(Finite (sp30)) :=
  propLogic5 _ _ fact357 («conditional_rule.closed-extension-finite» (X := (sp62)))
private theorem fact1272 : ¬(Countable (sp30)) :=
  propLogic5 _ _ fact358 («conditional_rule.closed-extension-countable» (X := (sp62)))
private theorem fact1273 : ¬(SecondCountableTopology (sp30)) :=
  propLogic5 _ _ fact360 («conditional_rule.closed-extension-second-countable» (X := (sp62)))
private theorem fact1274 : BaireSpace (sp30) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp62)))
private theorem fact1275 : T0Space (sp30) :=
  propLogic8 _ _ fact362 («conditional_rule.closed-extension-t0» (X := (sp62)))
private theorem fact1276 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic5 _ _ fact388 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact1277 : ¬(T1Space (sp3)) :=
  propLogic9 _ _ fact1276 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1278 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic5 _ _ fact396 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1279 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic2 _ _ fact1278 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1280 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact1281 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h2789 : Nonempty (sp45) := condition391
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp45)))
private theorem fact1282 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic14 _ _ fact1281 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact1283 : ¬(T2Space (sp3)) :=
  propLogic3 _ _ _ fact1280 fact1282 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1284 : TopologyByExample.DSpace (sp3) :=
  propLogic8 _ _ fact395 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1285 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic5 _ _ fact397 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1286 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic14 _ _ fact398 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1287 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic19 _ _ _ fact399 fact395 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1288 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic5 _ _ fact400 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1289 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic5 _ _ fact401 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1290 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic5 _ _ fact402 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1291 : CompactSpace (sp3) :=
  propLogic8 _ _ fact403 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1292 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic5 _ _ fact404 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1293 : ¬(PrespectralSpace (sp3)) :=
  propLogic5 _ _ fact405 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1294 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic8 _ _ fact406 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1295 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic5 _ _ fact407 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1296 : LocallyPathConnectedSpace (sp3) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp21)))
private theorem fact1297 : LocallyConnectedSpace (sp3) :=
  propLogic1 _ _ fact1296 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact1298 : CountablyCompactSpace (sp21) :=
  propLogic6 _ («conditional_rule.open-extension-countably-compact» (X := (sp45)))
private theorem fact1299 : CountablyCompactSpace (sp3) :=
  propLogic8 _ _ fact1298 («conditional_rule.closed-extension-countably-compact» (X := (sp21)))
private theorem fact1300 : ¬(FirstCountableTopology (sp3)) :=
  propLogic5 _ _ fact411 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1301 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic36 _ _ _ fact1299 fact1300 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact1302 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic36 _ _ _ fact1297 fact1301 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact1303 : ¬(Finite (sp3)) :=
  propLogic5 _ _ fact409 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1304 : ¬(Countable (sp3)) :=
  propLogic5 _ _ fact410 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1305 : ¬(SecondCountableTopology (sp3)) :=
  propLogic5 _ _ fact412 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1306 : BaireSpace (sp3) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1307 : T0Space (sp3) :=
  propLogic8 _ _ fact414 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1308 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic5 _ _ fact415 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1309 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic5 _ _ fact420 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1310 : ¬(T1Space (sp16)) :=
  propLogic9 _ _ fact1309 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp16)))
private theorem fact1311 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic5 _ _ fact421 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1312 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic2 _ _ fact1311 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp16)))
private theorem fact1313 : TopologyByExample.PathPreconnectedSpace (sp16) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1314 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h2856 : Nonempty (sp69) := condition416
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp69)))
private theorem fact1315 : ¬(TopologyByExample.ArcConnectedSpace (sp16)) :=
  propLogic14 _ _ fact1314 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1316 : ¬(T2Space (sp16)) :=
  propLogic3 _ _ _ fact1313 fact1315 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp16)))
private theorem fact1317 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic5 _ _ fact422 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1318 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic14 _ _ fact423 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1319 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic134 _ _ _ fact424 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1320 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic5 _ _ fact425 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1321 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic5 _ _ fact426 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1322 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic8 _ _ fact427 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1323 : CompactSpace (sp16) :=
  propLogic8 _ _ fact428 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1324 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic5 _ _ fact429 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1325 : ¬(PrespectralSpace (sp16)) :=
  propLogic5 _ _ fact430 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1326 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic8 _ _ fact431 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1327 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic5 _ _ fact432 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1328 : ¬(TopologyByExample.CountableDimensionalSpace (sp69)) :=
  propLogic68 _ _ _ Shared02.fact1468 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1329 : ¬(TopologyByExample.CountableDimensionalSpace (sp44)) :=
  propLogic22 _ _ fact1328 («conditional_rule.open-extension-countable-dimensional» (X := (sp69)))
private theorem fact1330 : ¬(TopologyByExample.CountableDimensionalSpace (sp16)) :=
  propLogic5 _ _ fact1329 («conditional_rule.closed-extension-countable-dimensional» (X := (sp44)))
private theorem fact1331 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic9 _ _ fact1330 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (sp16)))
private theorem fact1332 : ¬(Finite (sp16)) :=
  propLogic5 _ _ fact434 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1333 : ¬(Countable (sp16)) :=
  propLogic5 _ _ fact435 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1334 : ¬(FirstCountableTopology (sp16)) :=
  propLogic5 _ _ fact436 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1335 : ¬(SecondCountableTopology (sp16)) :=
  propLogic5 _ _ fact437 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1336 : BaireSpace (sp16) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1337 : T0Space (sp16) :=
  propLogic8 _ _ fact439 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1338 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic22 _ _ fact440 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact1339 : ¬(T1Space (sp8)) :=
  have _h2905 : Nonempty (sp32) := condition530
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1340 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2908 : Nonempty (sp32) := condition530
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1341 : ¬(T2Space (sp8)) :=
  have _h2911 : Nonempty (sp32) := condition530
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1342 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic22 _ _ fact444 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1343 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic22 _ _ fact445 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1344 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic22 _ _ fact446 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1345 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic21 _ _ fact447 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1346 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic28 _ _ _ fact448 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1347 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic22 _ _ fact449 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1348 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic22 _ _ fact450 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1349 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic22 _ _ fact451 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1350 : ¬(CompactSpace (sp8)) :=
  propLogic22 _ _ fact452 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1351 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic22 _ _ fact453 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1352 : ¬(PrespectralSpace (sp8)) :=
  propLogic22 _ _ fact454 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1353 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic22 _ _ fact455 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1354 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic22 _ _ fact456 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1355 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2940 : Nonempty (sp32) := condition530
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1356 : ¬(Finite (sp8)) :=
  propLogic22 _ _ fact458 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1357 : Countable (sp8) :=
  propLogic25 _ _ fact459 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1358 : ¬(FirstCountableTopology (sp8)) :=
  propLogic22 _ _ fact460 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1359 : ¬(SecondCountableTopology (sp8)) :=
  propLogic22 _ _ fact461 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1360 : BaireSpace (sp8) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1361 : T0Space (sp8) :=
  propLogic25 _ _ fact463 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1362 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic22 _ _ fact465 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1363 : ¬(T1Space (sp35)) :=
  have _h2957 : Nonempty (sp65) := condition555
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1364 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h2960 : Nonempty (sp65) := condition555
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1365 : ¬(T2Space (sp35)) :=
  have _h2963 : Nonempty (sp65) := condition555
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1366 : TopologyByExample.DSpace (sp35) :=
  propLogic25 _ _ fact469 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1367 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic22 _ _ fact470 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1368 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic22 _ _ fact471 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1369 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic21 _ _ fact472 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1370 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic28 _ _ _ fact473 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1371 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic22 _ _ fact474 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1372 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic22 _ _ fact475 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1373 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic22 _ _ fact476 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1374 : ¬(CompactSpace (sp35)) :=
  propLogic22 _ _ fact477 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1375 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic22 _ _ fact478 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1376 : ¬(PrespectralSpace (sp35)) :=
  propLogic22 _ _ fact479 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1377 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic22 _ _ fact480 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1378 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic22 _ _ fact481 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1379 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h2992 : Nonempty (sp65) := condition555
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1380 : ¬(Finite (sp35)) :=
  propLogic22 _ _ fact483 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1381 : Countable (sp35) :=
  propLogic25 _ _ fact484 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1382 : ¬(FirstCountableTopology (sp35)) :=
  propLogic22 _ _ fact485 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1383 : ¬(SecondCountableTopology (sp35)) :=
  propLogic22 _ _ fact486 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1384 : BaireSpace (sp35) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1385 : T0Space (sp35) :=
  propLogic25 _ _ fact488 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1386 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic69 _ _ _ Shared02.fact151 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1387 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic30 _ _ _ fact1386 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1388 : ¬(T1Space (sp7)) :=
  propLogic20 _ _ _ Shared03.fact971 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1389 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic20 _ _ _ Shared03.fact965 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1390 : ¬(T2Space (sp7)) :=
  propLogic20 _ _ _ Shared03.fact972 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1391 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic68 _ _ _ Shared03.fact711 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1392 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic30 _ _ _ fact1391 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1393 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic69 _ _ _ Shared02.fact156 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1394 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic30 _ _ _ fact1393 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1395 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic69 _ _ _ Shared02.fact149 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1396 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic30 _ _ _ fact1395 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1397 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic69 _ _ _ Shared02.fact119 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1398 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic30 _ _ _ fact1397 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1399 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic71 _ _ _ Shared03.fact715 Shared02.fact144 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1400 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact911 fact1399 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1401 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic69 _ _ _ Shared02.fact124 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1402 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic30 _ _ _ fact1401 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1403 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic69 _ _ _ Shared02.fact126 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1404 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic30 _ _ _ fact1403 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1405 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic69 _ _ _ Shared02.fact133 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1406 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic30 _ _ _ fact1405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1407 : ¬(CompactSpace (sp31)) :=
  propLogic69 _ _ _ Shared02.fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1408 : ¬(CompactSpace (sp7)) :=
  propLogic30 _ _ _ fact1407 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1409 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic69 _ _ _ Shared02.fact139 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1410 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic30 _ _ _ fact1409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1411 : ¬(PrespectralSpace (sp31)) :=
  propLogic69 _ _ _ Shared02.fact132 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1412 : ¬(PrespectralSpace (sp7)) :=
  propLogic30 _ _ _ fact1411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1413 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic20 _ _ _ Shared03.fact890 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1414 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic20 _ _ _ Shared03.fact967 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1415 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic20 _ _ _ Shared03.fact974 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1416 : ¬(Finite (sp7)) :=
  propLogic20 _ _ _ Shared03.fact963 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1417 : Countable (sp70) :=
  propLogic8 _ _ Shared01.fact646 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1418 : Countable (sp31) :=
  propLogic71 _ _ _ Shared03.fact710 fact1417 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1419 : Countable (sp7) :=
  propLogic24 _ _ _ Shared03.fact916 fact1418 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1420 : ¬(FirstCountableTopology (sp31)) :=
  propLogic69 _ _ _ Shared02.fact136 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1421 : ¬(FirstCountableTopology (sp7)) :=
  propLogic30 _ _ _ fact1420 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1422 : ¬(SecondCountableTopology (sp31)) :=
  propLogic69 _ _ _ Shared02.fact146 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1423 : ¬(SecondCountableTopology (sp7)) :=
  propLogic30 _ _ _ fact1422 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1424 : BaireSpace (sp31) :=
  propLogic71 _ _ _ Shared03.fact697 Shared02.fact125 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1425 : BaireSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact957 fact1424 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1426 : T0Space (sp31) :=
  propLogic71 _ _ _ Shared03.fact717 Shared02.fact153 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1427 : T0Space (sp7) :=
  propLogic24 _ _ _ Shared03.fact928 fact1426 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1428 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic22 _ _ fact513 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1429 : ¬(T1Space (sp38)) :=
  have _h3093 : Nonempty (sp68) := condition605
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1430 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h3096 : Nonempty (sp68) := condition605
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1431 : ¬(T2Space (sp38)) :=
  have _h3099 : Nonempty (sp68) := condition605
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1432 : TopologyByExample.DSpace (sp38) :=
  propLogic25 _ _ fact517 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1433 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic22 _ _ fact518 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1434 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic22 _ _ fact519 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1435 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic21 _ _ fact520 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1436 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic141 _ _ _ fact34 fact517 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1437 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic22 _ _ fact521 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1438 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic22 _ _ fact37 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1439 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic22 _ _ fact39 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1440 : ¬(CompactSpace (sp38)) :=
  propLogic22 _ _ fact522 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1441 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic22 _ _ fact42 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1442 : ¬(PrespectralSpace (sp38)) :=
  propLogic22 _ _ fact523 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1443 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic22 _ _ fact45 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1444 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic22 _ _ fact524 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1445 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h3128 : Nonempty (sp68) := condition605
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1446 : ¬(Finite (sp38)) :=
  propLogic22 _ _ fact526 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1447 : Countable (sp38) :=
  propLogic25 _ _ fact527 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1448 : ¬(FirstCountableTopology (sp38)) :=
  propLogic22 _ _ fact51 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1449 : ¬(SecondCountableTopology (sp38)) :=
  propLogic22 _ _ fact53 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1450 : BaireSpace (sp38) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1451 : T0Space (sp38) :=
  propLogic25 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1452 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic5 _ _ fact529 («conditional_rule.closed-extension-t-d» (X := (sp10)))
private theorem fact1453 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic5 _ _ fact534 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1454 : ¬(T1Space (sp1)) :=
  propLogic9 _ _ fact1453 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1455 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic5 _ _ fact545 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1456 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic9 _ _ fact1455 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1457 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp10)))
private theorem fact1458 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  have _h3157 : Nonempty (sp32) := condition530
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp32)))
private theorem fact1459 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic14 _ _ fact1458 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp10)))
private theorem fact1460 : ¬(T2Space (sp1)) :=
  propLogic3 _ _ _ fact1457 fact1459 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1461 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic5 _ _ fact535 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1462 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic5 _ _ fact536 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1463 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic14 _ _ fact537 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1464 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic134 _ _ _ fact538 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1465 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic5 _ _ fact539 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1466 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic5 _ _ fact540 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1467 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic5 _ _ fact541 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1468 : CompactSpace (sp1) :=
  propLogic8 _ _ fact542 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1469 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic5 _ _ fact543 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1470 : ¬(PrespectralSpace (sp1)) :=
  propLogic5 _ _ fact544 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1471 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic5 _ _ fact546 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1472 : LocallyPathConnectedSpace (sp1) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp10)))
private theorem fact1473 : LocallyConnectedSpace (sp1) :=
  propLogic1 _ _ fact1472 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1474 : CountablyCompactSpace (sp10) :=
  propLogic6 _ («conditional_rule.open-extension-countably-compact» (X := (sp32)))
private theorem fact1475 : CountablyCompactSpace (sp1) :=
  propLogic8 _ _ fact1474 («conditional_rule.closed-extension-countably-compact» (X := (sp10)))
private theorem fact1476 : ¬(FirstCountableTopology (sp1)) :=
  propLogic5 _ _ fact550 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1477 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic36 _ _ _ fact1475 fact1476 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact1478 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic36 _ _ _ fact1473 fact1477 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact1479 : ¬(Finite (sp1)) :=
  propLogic5 _ _ fact548 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1480 : Countable (sp1) :=
  propLogic8 _ _ fact549 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1481 : ¬(SecondCountableTopology (sp1)) :=
  propLogic5 _ _ fact551 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1482 : BaireSpace (sp1) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1483 : T0Space (sp1) :=
  propLogic8 _ _ fact553 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1484 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic5 _ _ fact554 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact1485 : ¬(T1Space (sp11)) :=
  propLogic9 _ _ fact1484 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1486 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic5 _ _ fact570 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1487 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic9 _ _ fact1486 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp11)))
private theorem fact1488 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp37)))
private theorem fact1489 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp37)) :=
  have _h3220 : Nonempty (sp65) := condition555
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp65)))
private theorem fact1490 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic14 _ _ fact1489 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp37)))
private theorem fact1491 : ¬(T2Space (sp11)) :=
  propLogic3 _ _ _ fact1488 fact1490 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1492 : TopologyByExample.DSpace (sp11) :=
  propLogic8 _ _ fact559 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1493 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic5 _ _ fact560 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1494 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic5 _ _ fact561 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1495 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic14 _ _ fact562 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1496 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic134 _ _ _ fact563 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1497 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic5 _ _ fact564 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1498 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic5 _ _ fact565 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1499 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic5 _ _ fact566 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1500 : CompactSpace (sp11) :=
  propLogic8 _ _ fact567 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1501 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic5 _ _ fact568 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1502 : ¬(PrespectralSpace (sp11)) :=
  propLogic5 _ _ fact569 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1503 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic5 _ _ fact571 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1504 : LocallyPathConnectedSpace (sp11) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp37)))
private theorem fact1505 : LocallyConnectedSpace (sp11) :=
  propLogic1 _ _ fact1504 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1506 : CountablyCompactSpace (sp37) :=
  propLogic6 _ («conditional_rule.open-extension-countably-compact» (X := (sp65)))
private theorem fact1507 : CountablyCompactSpace (sp11) :=
  propLogic8 _ _ fact1506 («conditional_rule.closed-extension-countably-compact» (X := (sp37)))
private theorem fact1508 : ¬(FirstCountableTopology (sp11)) :=
  propLogic5 _ _ fact575 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1509 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic36 _ _ _ fact1507 fact1508 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact1510 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic36 _ _ _ fact1505 fact1509 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact1511 : ¬(Finite (sp11)) :=
  propLogic5 _ _ fact573 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1512 : Countable (sp11) :=
  propLogic8 _ _ fact574 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1513 : ¬(SecondCountableTopology (sp11)) :=
  propLogic5 _ _ fact576 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1514 : BaireSpace (sp11) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1515 : T0Space (sp11) :=
  propLogic8 _ _ fact578 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1516 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic22 _ _ fact1387 («conditional_rule.open-extension-t-d» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1517 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h3276 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h3276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1518 : Nonempty (sp7) := by
  have h3277 : Nonempty TopologyByExample.PosetTwoZeros := condition1517
  let : Nonempty TopologyByExample.PosetTwoZeros := h3277
  have h3275 : Nonempty (sp7) := inferInstance
  exact h3275
private theorem fact1519 : ¬(T1Space (sp0)) :=
  have _h3278 : Nonempty (sp7) := condition1518
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp7)))
private theorem fact1520 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h3281 : Nonempty (sp7) := condition1518
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp7)))
private theorem fact1521 : ¬(T2Space (sp0)) :=
  have _h3284 : Nonempty (sp7) := condition1518
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp7)))
private theorem fact1522 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic22 _ _ fact1392 («conditional_rule.open-extension-d-space» (X := (sp7)))
private theorem fact1523 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic22 _ _ fact1394 («conditional_rule.open-extension-well-filtered» (X := (sp7)))
private theorem fact1524 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic22 _ _ fact1396 («conditional_rule.open-extension-sober» (X := (sp7)))
private theorem fact1525 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic22 _ _ fact1398 («conditional_rule.open-extension-alexandrov» (X := (sp7)))
private theorem fact1526 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic25 _ _ fact1400 («conditional_rule.open-extension-scott» (X := (sp7)))
private theorem fact1527 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic22 _ _ fact1402 («conditional_rule.open-extension-b-space» (X := (sp7)))
private theorem fact1528 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic22 _ _ fact1404 («conditional_rule.open-extension-c-space» (X := (sp7)))
private theorem fact1529 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic22 _ _ fact1406 («conditional_rule.open-extension-core-compact» (X := (sp7)))
private theorem fact1530 : CompactSpace (sp0) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp7)))
private theorem fact1531 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic22 _ _ fact1410 («conditional_rule.open-extension-locally-compact» (X := (sp7)))
private theorem fact1532 : ¬(PrespectralSpace (sp0)) :=
  propLogic22 _ _ fact1412 («conditional_rule.open-extension-compact-open-basis» (X := (sp7)))
private theorem fact1533 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic22 _ _ fact1413 («conditional_rule.open-extension-coherent» (X := (sp7)))
private theorem fact1534 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic22 _ _ fact1414 («conditional_rule.open-extension-noetherian» (X := (sp7)))
private theorem fact1535 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h3313 : Nonempty (sp7) := condition1518
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp7)))
private theorem fact1536 : ¬(Finite (sp0)) :=
  propLogic22 _ _ fact1416 («conditional_rule.open-extension-finite» (X := (sp7)))
private theorem fact1537 : Countable (sp0) :=
  propLogic25 _ _ fact1419 («conditional_rule.open-extension-countable» (X := (sp7)))
private theorem fact1538 : ¬(FirstCountableTopology (sp0)) :=
  propLogic22 _ _ fact1421 («conditional_rule.open-extension-first-countable» (X := (sp7)))
private theorem fact1539 : ¬(SecondCountableTopology (sp0)) :=
  propLogic22 _ _ fact1423 («conditional_rule.open-extension-second-countable» (X := (sp7)))
private theorem fact1540 : BaireSpace (sp0) :=
  propLogic25 _ _ fact1425 («conditional_rule.open-extension-baire» (X := (sp7)))
private theorem fact1541 : T0Space (sp0) :=
  propLogic25 _ _ fact1427 («conditional_rule.open-extension-t0» (X := (sp7)))
private theorem fact1542 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic5 _ _ fact604 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact1543 : ¬(T1Space (sp15)) :=
  propLogic9 _ _ fact1542 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp15)))
private theorem fact1544 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic5 _ _ fact620 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1545 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic9 _ _ fact1544 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp15)))
private theorem fact1546 : TopologyByExample.PathPreconnectedSpace (sp15) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp43)))
private theorem fact1547 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp43)) :=
  have _h3340 : Nonempty (sp68) := condition605
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1548 : ¬(TopologyByExample.ArcConnectedSpace (sp15)) :=
  propLogic14 _ _ fact1547 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp43)))
private theorem fact1549 : ¬(T2Space (sp15)) :=
  propLogic3 _ _ _ fact1546 fact1548 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp15)))
private theorem fact1550 : TopologyByExample.DSpace (sp15) :=
  propLogic8 _ _ fact609 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1551 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic5 _ _ fact610 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1552 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic5 _ _ fact611 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1553 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic14 _ _ fact612 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1554 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic19 _ _ _ fact613 fact609 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1555 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic5 _ _ fact614 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1556 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic5 _ _ fact615 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1557 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic5 _ _ fact616 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1558 : CompactSpace (sp15) :=
  propLogic8 _ _ fact617 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1559 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic5 _ _ fact618 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1560 : ¬(PrespectralSpace (sp15)) :=
  propLogic5 _ _ fact619 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1561 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic5 _ _ fact621 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1562 : LocallyPathConnectedSpace (sp15) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp43)))
private theorem fact1563 : LocallyConnectedSpace (sp15) :=
  propLogic1 _ _ fact1562 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp15)))
private theorem fact1564 : CountablyCompactSpace (sp43) :=
  propLogic6 _ («conditional_rule.open-extension-countably-compact» (X := (sp68)))
private theorem fact1565 : CountablyCompactSpace (sp15) :=
  propLogic8 _ _ fact1564 («conditional_rule.closed-extension-countably-compact» (X := (sp43)))
private theorem fact1566 : ¬(FirstCountableTopology (sp15)) :=
  propLogic5 _ _ fact625 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1567 : ¬(PerfectlyNormalSpace (sp15)) :=
  propLogic36 _ _ _ fact1565 fact1566 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp15)))
private theorem fact1568 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic36 _ _ _ fact1563 fact1567 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp15)))
private theorem fact1569 : ¬(Finite (sp15)) :=
  propLogic5 _ _ fact623 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1570 : Countable (sp15) :=
  propLogic8 _ _ fact624 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1571 : ¬(SecondCountableTopology (sp15)) :=
  propLogic5 _ _ fact626 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1572 : BaireSpace (sp15) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1573 : T0Space (sp15) :=
  propLogic8 _ _ fact628 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1574 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic22 _ _ fact629 («conditional_rule.closed-extension-t-d» (X := (sp83)))
private theorem fact1575 : ¬(T1Space (sp63)) :=
  have _h3395 : Nonempty (sp83) := condition679
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp83)))
private theorem fact1576 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h3398 : Nonempty (sp83) := condition679
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp83)))
private theorem fact1577 : ¬(T2Space (sp63)) :=
  have _h3401 : Nonempty (sp83) := condition679
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp83)))
private theorem fact1578 : TopologyByExample.DSpace (sp63) :=
  propLogic25 _ _ fact633 («conditional_rule.closed-extension-d-space» (X := (sp83)))
private theorem fact1579 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic22 _ _ fact634 («conditional_rule.closed-extension-well-filtered» (X := (sp83)))
private theorem fact1580 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic22 _ _ fact635 («conditional_rule.closed-extension-sober» (X := (sp83)))
private theorem fact1581 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic21 _ _ fact636 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp83)))
private theorem fact1582 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic28 _ _ _ fact637 («conditional_rule.closed-extension-scott» (X := (sp83)))
private theorem fact1583 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic22 _ _ fact638 («conditional_rule.closed-extension-b-space» (X := (sp83)))
private theorem fact1584 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic22 _ _ fact639 («conditional_rule.closed-extension-c-space» (X := (sp83)))
private theorem fact1585 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic22 _ _ fact640 («conditional_rule.closed-extension-core-compact» (X := (sp83)))
private theorem fact1586 : ¬(CompactSpace (sp63)) :=
  propLogic22 _ _ fact641 («conditional_rule.closed-extension-compact» (X := (sp83)))
private theorem fact1587 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic22 _ _ fact642 («conditional_rule.closed-extension-locally-compact» (X := (sp83)))
private theorem fact1588 : ¬(PrespectralSpace (sp63)) :=
  propLogic22 _ _ fact643 («conditional_rule.closed-extension-compact-open-basis» (X := (sp83)))
private theorem fact1589 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic25 _ _ fact644 («conditional_rule.closed-extension-coherent» (X := (sp83)))
private theorem fact1590 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic22 _ _ fact645 («conditional_rule.closed-extension-noetherian» (X := (sp83)))
private theorem fact1591 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h3430 : Nonempty (sp83) := condition679
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp83)))
private theorem fact1592 : ¬(Finite (sp63)) :=
  propLogic22 _ _ fact647 («conditional_rule.closed-extension-finite» (X := (sp83)))
private theorem fact1593 : Countable (sp63) :=
  propLogic25 _ _ fact648 («conditional_rule.closed-extension-countable» (X := (sp83)))
private theorem fact1594 : ¬(FirstCountableTopology (sp63)) :=
  propLogic22 _ _ fact649 («conditional_rule.closed-extension-first-countable» (X := (sp83)))
private theorem fact1595 : ¬(SecondCountableTopology (sp63)) :=
  propLogic22 _ _ fact650 («conditional_rule.closed-extension-second-countable» (X := (sp83)))
private theorem fact1596 : BaireSpace (sp63) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp83)))
private theorem fact1597 : T0Space (sp63) :=
  propLogic25 _ _ fact652 («conditional_rule.closed-extension-t0» (X := (sp83)))
private theorem fact1598 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
private theorem fact1599 : TopologyByExample.TDSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1598 (fun _ ↦ «conditional_rule.scattered-implies-t-d» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1600 : TopologyByExample.TDSpace (sp75) :=
  propLogic70 _ _ _ Shared02.fact94 fact1599 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1601 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
private theorem fact1602 : T2Space TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1601 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1603 : T1Space TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1602 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1604 : T1Space (sp75) :=
  propLogic70 _ _ _ Shared02.fact83 fact1603 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1605 : TopologyByExample.KCSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1602 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1606 : TopologyByExample.KCSpace (sp75) :=
  propLogic70 _ _ _ Shared02.fact77 fact1605 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1607 : T2Space (sp75) :=
  propLogic70 _ _ _ Shared02.fact76 fact1602 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1608 : TopologyByExample.DSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1603 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1609 : TopologyByExample.DSpace (sp75) :=
  propLogic70 _ _ _ Shared02.fact91 fact1608 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1610 : TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1605 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1611 : TopologyByExample.WellFilteredSpace (sp75) :=
  propLogic70 _ _ _ Shared02.fact96 fact1610 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1612 : TopologyByExample.SoberSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1602 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1613 : TopologyByExample.SoberSpace (sp75) :=
  propLogic70 _ _ _ Shared02.fact89 fact1612 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1614 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic29 _ _ _ Shared02.fact66 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1615 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic29 _ _ _ Shared02.fact95 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1616 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic29 _ _ _ Shared02.fact70 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1617 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic29 _ _ _ Shared02.fact69 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1618 : ¬(TopologyByExample.CoreCompactSpace (sp75)) :=
  propLogic29 _ _ _ Shared02.fact90 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1619 : ¬(CompactSpace (sp75)) :=
  propLogic29 _ _ _ Shared02.fact86 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1620 : ¬(LocallyCompactSpace (sp75)) :=
  propLogic29 _ _ _ Shared02.fact87 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1621 : ¬(PrespectralSpace (sp75)) :=
  propLogic29 _ _ _ Shared02.fact88 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1622 : TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1605 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1623 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic70 _ _ _ Shared02.fact78 fact1622 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1624 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic29 _ _ _ Shared02.fact93 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1625 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
private theorem fact1626 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1625 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1627 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1626 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1628 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic9 _ _ fact1627 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1629 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic31 _ _ _ fact1628 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1630 : ¬(Finite (sp75)) :=
  propLogic29 _ _ _ Shared02.fact92 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1631 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
private theorem fact1632 : Countable TopologyByExample.IrregularLattice :=
  propLogic46 _ _ _ fact1631 fact1598 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1633 : Countable (sp75) :=
  propLogic70 _ _ _ Shared02.fact67 fact1632 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1634 : ¬(FirstCountableTopology (sp75)) :=
  propLogic29 _ _ _ Shared02.fact65 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1635 : ¬(SecondCountableTopology (sp75)) :=
  propLogic29 _ _ _ Shared02.fact68 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1636 : BaireSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1598 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1637 : BaireSpace (sp75) :=
  propLogic70 _ _ _ Shared02.fact72 fact1636 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1638 : T0Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1598 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1639 : T0Space (sp75) :=
  propLogic70 _ _ _ Shared02.fact74 fact1638 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1640 : ¬(T1Space (sp31)) :=
  propLogic69 _ _ _ Shared02.fact154 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1641 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic69 _ _ _ Shared02.fact138 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1642 : ¬(T2Space (sp31)) :=
  propLogic69 _ _ _ Shared02.fact155 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1643 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic71 _ _ _ Shared03.fact700 Shared02.fact128 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1644 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic69 _ _ _ Shared02.fact141 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1645 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic69 _ _ _ Shared02.fact157 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1646 : ¬(Finite (sp31)) :=
  propLogic69 _ _ _ Shared02.fact135 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1647 : TopologyByExample.DSpace (sp70) :=
  propLogic8 _ _ Shared02.fact143 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1648 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic5 _ _ fact677 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1649 : ¬(T1Space (sp33)) :=
  propLogic9 _ _ fact1648 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp33)))
private theorem fact1650 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic5 _ _ fact684 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1651 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic2 _ _ fact1650 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp33)))
private theorem fact1652 : TopologyByExample.PathPreconnectedSpace (sp33) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp64)))
private theorem fact1653 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp64)) :=
  have _h3549 : Nonempty (sp83) := condition679
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp83)))
private theorem fact1654 : ¬(TopologyByExample.ArcConnectedSpace (sp33)) :=
  propLogic14 _ _ fact1653 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp64)))
private theorem fact1655 : ¬(T2Space (sp33)) :=
  propLogic3 _ _ _ fact1652 fact1654 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp33)))
private theorem fact1656 : TopologyByExample.DSpace (sp33) :=
  propLogic8 _ _ fact683 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1657 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic5 _ _ fact685 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1658 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic14 _ _ fact686 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1659 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic134 _ _ _ fact687 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1660 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic5 _ _ fact688 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1661 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic5 _ _ fact689 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1662 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic5 _ _ fact690 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1663 : CompactSpace (sp33) :=
  propLogic8 _ _ fact691 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1664 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic5 _ _ fact692 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1665 : ¬(PrespectralSpace (sp33)) :=
  propLogic5 _ _ fact693 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1666 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic8 _ _ fact694 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1667 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic5 _ _ fact695 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1668 : LocallyPathConnectedSpace (sp33) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp64)))
private theorem fact1669 : LocallyConnectedSpace (sp33) :=
  propLogic1 _ _ fact1668 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp33)))
private theorem fact1670 : CountablyCompactSpace (sp64) :=
  propLogic6 _ («conditional_rule.open-extension-countably-compact» (X := (sp83)))
private theorem fact1671 : CountablyCompactSpace (sp33) :=
  propLogic8 _ _ fact1670 («conditional_rule.closed-extension-countably-compact» (X := (sp64)))
private theorem fact1672 : ¬(FirstCountableTopology (sp33)) :=
  propLogic5 _ _ fact699 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1673 : ¬(PerfectlyNormalSpace (sp33)) :=
  propLogic36 _ _ _ fact1671 fact1672 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp33)))
private theorem fact1674 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic36 _ _ _ fact1669 fact1673 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp33)))
private theorem fact1675 : ¬(Finite (sp33)) :=
  propLogic5 _ _ fact697 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1676 : Countable (sp33) :=
  propLogic8 _ _ fact698 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1677 : ¬(SecondCountableTopology (sp33)) :=
  propLogic5 _ _ fact700 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1678 : BaireSpace (sp33) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1679 : T0Space (sp33) :=
  propLogic8 _ _ fact702 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1680 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic22 _ _ fact1386 («conditional_rule.open-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1681 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h3605 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h3605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1682 : Nonempty (sp31) := by
  have h3606 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1681
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3606
  have h3604 : Nonempty (sp31) := inferInstance
  exact h3604
private theorem fact1683 : ¬(T1Space (sp9)) :=
  have _h3607 : Nonempty (sp31) := condition1682
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp31)))
private theorem fact1684 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h3610 : Nonempty (sp31) := condition1682
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp31)))
private theorem fact1685 : ¬(T2Space (sp9)) :=
  have _h3613 : Nonempty (sp31) := condition1682
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp31)))
private theorem fact1686 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic22 _ _ fact1391 («conditional_rule.open-extension-d-space» (X := (sp31)))
private theorem fact1687 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic22 _ _ fact1393 («conditional_rule.open-extension-well-filtered» (X := (sp31)))
private theorem fact1688 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic22 _ _ fact1395 («conditional_rule.open-extension-sober» (X := (sp31)))
private theorem fact1689 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic22 _ _ fact1397 («conditional_rule.open-extension-alexandrov» (X := (sp31)))
private theorem fact1690 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic25 _ _ fact1399 («conditional_rule.open-extension-scott» (X := (sp31)))
private theorem fact1691 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic22 _ _ fact1401 («conditional_rule.open-extension-b-space» (X := (sp31)))
private theorem fact1692 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic22 _ _ fact1403 («conditional_rule.open-extension-c-space» (X := (sp31)))
private theorem fact1693 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic22 _ _ fact1405 («conditional_rule.open-extension-core-compact» (X := (sp31)))
private theorem fact1694 : CompactSpace (sp9) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp31)))
private theorem fact1695 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic22 _ _ fact1409 («conditional_rule.open-extension-locally-compact» (X := (sp31)))
private theorem fact1696 : ¬(PrespectralSpace (sp9)) :=
  propLogic22 _ _ fact1411 («conditional_rule.open-extension-compact-open-basis» (X := (sp31)))
private theorem fact1697 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic25 _ _ fact1643 («conditional_rule.open-extension-coherent» (X := (sp31)))
private theorem fact1698 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic22 _ _ fact1644 («conditional_rule.open-extension-noetherian» (X := (sp31)))
private theorem fact1699 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h3642 : Nonempty (sp31) := condition1682
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1700 : ¬(Finite (sp9)) :=
  propLogic22 _ _ fact1646 («conditional_rule.open-extension-finite» (X := (sp31)))
private theorem fact1701 : Countable (sp9) :=
  propLogic25 _ _ fact1418 («conditional_rule.open-extension-countable» (X := (sp31)))
private theorem fact1702 : ¬(FirstCountableTopology (sp9)) :=
  propLogic22 _ _ fact1420 («conditional_rule.open-extension-first-countable» (X := (sp31)))
private theorem fact1703 : ¬(SecondCountableTopology (sp9)) :=
  propLogic22 _ _ fact1422 («conditional_rule.open-extension-second-countable» (X := (sp31)))
private theorem fact1704 : BaireSpace (sp9) :=
  propLogic25 _ _ fact1424 («conditional_rule.open-extension-baire» (X := (sp31)))
private theorem fact1705 : T0Space (sp9) :=
  propLogic25 _ _ fact1426 («conditional_rule.open-extension-t0» (X := (sp31)))
private theorem fact1706 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic5 _ _ fact728 («conditional_rule.closed-extension-t-d» (X := (sp74)))
private theorem fact1707 : ¬(T1Space (sp48)) :=
  propLogic9 _ _ fact1706 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp48)))
private theorem fact1708 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic5 _ _ fact733 («conditional_rule.closed-extension-well-filtered» (X := (sp74)))
private theorem fact1709 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic2 _ _ fact1708 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp48)))
private theorem fact1710 : TopologyByExample.PathPreconnectedSpace (sp48) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp74)))
private theorem fact1711 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp74)) :=
  have _h3669 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1712 : ¬(TopologyByExample.ArcConnectedSpace (sp48)) :=
  propLogic14 _ _ fact1711 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp74)))
private theorem fact1713 : ¬(T2Space (sp48)) :=
  propLogic3 _ _ _ fact1710 fact1712 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp48)))
private theorem fact1714 : TopologyByExample.DSpace (sp48) :=
  propLogic8 _ _ fact732 («conditional_rule.closed-extension-d-space» (X := (sp74)))
private theorem fact1715 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic5 _ _ fact734 («conditional_rule.closed-extension-sober» (X := (sp74)))
private theorem fact1716 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic14 _ _ fact735 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp74)))
private theorem fact1717 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic19 _ _ _ fact736 fact732 («conditional_rule.closed-extension-scott» (X := (sp74)))
private theorem fact1718 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic5 _ _ fact737 («conditional_rule.closed-extension-b-space» (X := (sp74)))
private theorem fact1719 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic5 _ _ fact738 («conditional_rule.closed-extension-c-space» (X := (sp74)))
private theorem fact1720 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic5 _ _ fact739 («conditional_rule.closed-extension-core-compact» (X := (sp74)))
private theorem fact1721 : CompactSpace (sp48) :=
  propLogic8 _ _ fact740 («conditional_rule.closed-extension-compact» (X := (sp74)))
private theorem fact1722 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic5 _ _ fact741 («conditional_rule.closed-extension-locally-compact» (X := (sp74)))
private theorem fact1723 : ¬(PrespectralSpace (sp48)) :=
  propLogic5 _ _ fact742 («conditional_rule.closed-extension-compact-open-basis» (X := (sp74)))
private theorem fact1724 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic8 _ _ fact743 («conditional_rule.closed-extension-coherent» (X := (sp74)))
private theorem fact1725 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic5 _ _ fact744 («conditional_rule.closed-extension-noetherian» (X := (sp74)))
private theorem fact1726 : LocallyPathConnectedSpace (sp48) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp74)))
private theorem fact1727 : LocallyConnectedSpace (sp48) :=
  propLogic1 _ _ fact1726 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp48)))
private theorem fact1728 : CountablyCompactSpace (sp74) :=
  propLogic6 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1729 : CountablyCompactSpace (sp48) :=
  propLogic8 _ _ fact1728 («conditional_rule.closed-extension-countably-compact» (X := (sp74)))
private theorem fact1730 : ¬(FirstCountableTopology (sp48)) :=
  propLogic5 _ _ fact748 («conditional_rule.closed-extension-first-countable» (X := (sp74)))
private theorem fact1731 : ¬(PerfectlyNormalSpace (sp48)) :=
  propLogic36 _ _ _ fact1729 fact1730 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp48)))
private theorem fact1732 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic36 _ _ _ fact1727 fact1731 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp48)))
private theorem fact1733 : ¬(Finite (sp48)) :=
  propLogic5 _ _ fact746 («conditional_rule.closed-extension-finite» (X := (sp74)))
private theorem fact1734 : Countable (sp48) :=
  propLogic8 _ _ fact747 («conditional_rule.closed-extension-countable» (X := (sp74)))
private theorem fact1735 : ¬(SecondCountableTopology (sp48)) :=
  propLogic5 _ _ fact749 («conditional_rule.closed-extension-second-countable» (X := (sp74)))
private theorem fact1736 : BaireSpace (sp48) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp74)))
private theorem fact1737 : T0Space (sp48) :=
  propLogic8 _ _ fact751 («conditional_rule.closed-extension-t0» (X := (sp74)))
private theorem fact1738 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic22 _ _ fact752 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact1739 : ¬(T1Space (sp23)) :=
  have _h3724 : Nonempty (sp53) := condition779
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1740 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h3727 : Nonempty (sp53) := condition779
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1741 : ¬(T2Space (sp23)) :=
  have _h3730 : Nonempty (sp53) := condition779
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1742 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic22 _ _ fact756 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1743 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic22 _ _ fact757 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1744 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic22 _ _ fact758 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1745 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic21 _ _ fact759 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1746 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic28 _ _ _ fact760 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1747 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic22 _ _ fact761 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1748 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic22 _ _ fact762 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1749 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic25 _ _ fact763 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1750 : ¬(CompactSpace (sp23)) :=
  propLogic22 _ _ fact764 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1751 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic22 _ _ fact765 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1752 : ¬(PrespectralSpace (sp23)) :=
  propLogic22 _ _ fact766 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1753 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic22 _ _ fact767 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1754 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic22 _ _ fact768 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1755 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h3759 : Nonempty (sp53) := condition779
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1756 : ¬(Finite (sp23)) :=
  propLogic22 _ _ fact770 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1757 : ¬(Countable (sp23)) :=
  propLogic22 _ _ fact771 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1758 : FirstCountableTopology (sp23) :=
  propLogic25 _ _ fact773 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1759 : ¬(SecondCountableTopology (sp23)) :=
  propLogic22 _ _ fact774 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1760 : BaireSpace (sp23) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1761 : T0Space (sp23) :=
  propLogic25 _ _ fact776 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1762 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic5 _ _ fact777 («conditional_rule.closed-extension-t-d» (X := (sp26)))
private theorem fact1763 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic5 _ _ fact783 («conditional_rule.closed-extension-d-space» (X := (sp26)))
private theorem fact1764 : ¬(T1Space (sp5)) :=
  propLogic9 _ _ fact1763 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp5)))
private theorem fact1765 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic5 _ _ fact794 («conditional_rule.closed-extension-coherent» (X := (sp26)))
private theorem fact1766 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic9 _ _ fact1765 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp5)))
private theorem fact1767 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp26)))
private theorem fact1768 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp26)) :=
  have _h3788 : Nonempty (sp53) := condition779
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp53)))
private theorem fact1769 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic14 _ _ fact1768 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp26)))
private theorem fact1770 : ¬(T2Space (sp5)) :=
  propLogic3 _ _ _ fact1767 fact1769 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1771 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic5 _ _ fact784 («conditional_rule.closed-extension-well-filtered» (X := (sp26)))
private theorem fact1772 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic5 _ _ fact785 («conditional_rule.closed-extension-sober» (X := (sp26)))
private theorem fact1773 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic14 _ _ fact786 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp26)))
private theorem fact1774 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic134 _ _ _ fact787 («conditional_rule.closed-extension-scott» (X := (sp26)))
private theorem fact1775 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic5 _ _ fact788 («conditional_rule.closed-extension-b-space» (X := (sp26)))
private theorem fact1776 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic5 _ _ fact789 («conditional_rule.closed-extension-c-space» (X := (sp26)))
private theorem fact1777 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic8 _ _ fact790 («conditional_rule.closed-extension-core-compact» (X := (sp26)))
private theorem fact1778 : CompactSpace (sp5) :=
  propLogic8 _ _ fact791 («conditional_rule.closed-extension-compact» (X := (sp26)))
private theorem fact1779 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic5 _ _ fact792 («conditional_rule.closed-extension-locally-compact» (X := (sp26)))
private theorem fact1780 : ¬(PrespectralSpace (sp5)) :=
  propLogic5 _ _ fact793 («conditional_rule.closed-extension-compact-open-basis» (X := (sp26)))
private theorem fact1781 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic5 _ _ fact795 («conditional_rule.closed-extension-noetherian» (X := (sp26)))
private theorem fact1782 : LocallyPathConnectedSpace (sp5) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp26)))
private theorem fact1783 : LocallyConnectedSpace (sp5) :=
  propLogic1 _ _ fact1782 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp5)))
private theorem fact1784 : LindelofSpace (sp26) :=
  propLogic6 _ («conditional_rule.open-extension-lindelof» (X := (sp53)))
private theorem fact1785 : LindelofSpace (sp5) :=
  propLogic8 _ _ fact1784 («conditional_rule.closed-extension-lindelof» (X := (sp26)))
private theorem fact1786 : ¬(HereditarilyLindelofSpace TopologyByExample.LongRay) :=
  propLogic9 _ _ Shared03.fact665 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact1787 : ¬(HereditarilyLindelofSpace (sp53)) :=
  propLogic68 _ _ _ fact1786 («conditional_rule.sum-hereditarily-lindelof» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact1788 : ¬(HereditarilyLindelofSpace (sp26)) :=
  propLogic22 _ _ fact1787 («conditional_rule.open-extension-hereditarily-lindelof» (X := (sp53)))
private theorem fact1789 : ¬(HereditarilyLindelofSpace (sp5)) :=
  propLogic5 _ _ fact1788 («conditional_rule.closed-extension-hereditarily-lindelof» (X := (sp26)))
private theorem fact1790 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic11 _ _ _ fact1785 fact1789 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp5)))
private theorem fact1791 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic36 _ _ _ fact1783 fact1790 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp5)))
private theorem fact1792 : ¬(Finite (sp5)) :=
  propLogic5 _ _ fact797 («conditional_rule.closed-extension-finite» (X := (sp26)))
private theorem fact1793 : ¬(Countable (sp5)) :=
  propLogic5 _ _ fact798 («conditional_rule.closed-extension-countable» (X := (sp26)))
private theorem fact1794 : FirstCountableTopology (sp5) :=
  propLogic8 _ _ fact799 («conditional_rule.closed-extension-first-countable» (X := (sp26)))
private theorem fact1795 : ¬(SecondCountableTopology (sp5)) :=
  propLogic5 _ _ fact800 («conditional_rule.closed-extension-second-countable» (X := (sp26)))
private theorem fact1796 : BaireSpace (sp5) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp26)))
private theorem fact1797 : T0Space (sp5) :=
  propLogic8 _ _ fact802 («conditional_rule.closed-extension-t0» (X := (sp26)))
private theorem fact1798 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic22 _ _ fact803 («conditional_rule.closed-extension-t-d» (X := (sp77)))
private theorem fact1799 : ¬(T1Space (sp49)) :=
  have _h3849 : Nonempty (sp77) := condition828
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp77)))
private theorem fact1800 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h3852 : Nonempty (sp77) := condition828
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp77)))
private theorem fact1801 : ¬(T2Space (sp49)) :=
  have _h3855 : Nonempty (sp77) := condition828
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp77)))
private theorem fact1802 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic22 _ _ fact807 («conditional_rule.closed-extension-d-space» (X := (sp77)))
private theorem fact1803 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic22 _ _ fact808 («conditional_rule.closed-extension-well-filtered» (X := (sp77)))
private theorem fact1804 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic22 _ _ fact809 («conditional_rule.closed-extension-sober» (X := (sp77)))
private theorem fact1805 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic21 _ _ fact810 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp77)))
private theorem fact1806 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic28 _ _ _ fact811 («conditional_rule.closed-extension-scott» (X := (sp77)))
private theorem fact1807 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic22 _ _ fact812 («conditional_rule.closed-extension-b-space» (X := (sp77)))
private theorem fact1808 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic22 _ _ fact813 («conditional_rule.closed-extension-c-space» (X := (sp77)))
private theorem fact1809 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic25 _ _ fact814 («conditional_rule.closed-extension-core-compact» (X := (sp77)))
private theorem fact1810 : ¬(CompactSpace (sp49)) :=
  propLogic22 _ _ fact815 («conditional_rule.closed-extension-compact» (X := (sp77)))
private theorem fact1811 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic22 _ _ fact816 («conditional_rule.closed-extension-locally-compact» (X := (sp77)))
private theorem fact1812 : ¬(PrespectralSpace (sp49)) :=
  propLogic22 _ _ fact817 («conditional_rule.closed-extension-compact-open-basis» (X := (sp77)))
private theorem fact1813 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic25 _ _ fact818 («conditional_rule.closed-extension-coherent» (X := (sp77)))
private theorem fact1814 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic22 _ _ fact819 («conditional_rule.closed-extension-noetherian» (X := (sp77)))
private theorem fact1815 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3884 : Nonempty (sp77) := condition828
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp77)))
private theorem fact1816 : ¬(Finite (sp49)) :=
  propLogic22 _ _ fact821 («conditional_rule.closed-extension-finite» (X := (sp77)))
private theorem fact1817 : ¬(Countable (sp49)) :=
  propLogic22 _ _ fact822 («conditional_rule.closed-extension-countable» (X := (sp77)))
private theorem fact1818 : FirstCountableTopology (sp49) :=
  propLogic25 _ _ fact823 («conditional_rule.closed-extension-first-countable» (X := (sp77)))
private theorem fact1819 : ¬(SecondCountableTopology (sp49)) :=
  propLogic22 _ _ fact824 («conditional_rule.closed-extension-second-countable» (X := (sp77)))
private theorem fact1820 : BaireSpace (sp49) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp77)))
private theorem fact1821 : T0Space (sp49) :=
  propLogic25 _ _ fact826 («conditional_rule.closed-extension-t0» (X := (sp77)))
private theorem fact1822 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic5 _ _ fact827 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1823 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic5 _ _ fact832 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1824 : ¬(T1Space (sp24)) :=
  propLogic9 _ _ fact1823 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp24)))
private theorem fact1825 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic5 _ _ fact833 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1826 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic2 _ _ fact1825 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp24)))
private theorem fact1827 : TopologyByExample.PathPreconnectedSpace (sp24) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp55)))
private theorem fact1828 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp55)) :=
  have _h3913 : Nonempty (sp77) := condition828
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp77)))
private theorem fact1829 : ¬(TopologyByExample.ArcConnectedSpace (sp24)) :=
  propLogic14 _ _ fact1828 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp55)))
private theorem fact1830 : ¬(T2Space (sp24)) :=
  propLogic3 _ _ _ fact1827 fact1829 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp24)))
private theorem fact1831 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic5 _ _ fact834 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1832 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic14 _ _ fact835 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1833 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic134 _ _ _ fact836 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1834 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic5 _ _ fact837 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1835 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic5 _ _ fact838 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1836 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic8 _ _ fact839 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1837 : CompactSpace (sp24) :=
  propLogic8 _ _ fact840 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1838 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic5 _ _ fact841 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1839 : ¬(PrespectralSpace (sp24)) :=
  propLogic5 _ _ fact842 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1840 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic8 _ _ fact843 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1841 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic5 _ _ fact844 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1842 : LocallyPathConnectedSpace (sp24) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp55)))
private theorem fact1843 : LocallyConnectedSpace (sp24) :=
  propLogic1 _ _ fact1842 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp24)))
private theorem fact1844 : LindelofSpace (sp55) :=
  propLogic6 _ («conditional_rule.open-extension-lindelof» (X := (sp77)))
private theorem fact1845 : LindelofSpace (sp24) :=
  propLogic8 _ _ fact1844 («conditional_rule.closed-extension-lindelof» (X := (sp55)))
private theorem fact1846 : ¬(HereditarilyLindelofSpace (sp77)) :=
  propLogic68 _ _ _ fact1786 («conditional_rule.sum-hereditarily-lindelof» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1847 : ¬(HereditarilyLindelofSpace (sp55)) :=
  propLogic22 _ _ fact1846 («conditional_rule.open-extension-hereditarily-lindelof» (X := (sp77)))
private theorem fact1848 : ¬(HereditarilyLindelofSpace (sp24)) :=
  propLogic5 _ _ fact1847 («conditional_rule.closed-extension-hereditarily-lindelof» (X := (sp55)))
private theorem fact1849 : ¬(PerfectlyNormalSpace (sp24)) :=
  propLogic11 _ _ _ fact1845 fact1848 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp24)))
private theorem fact1850 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic36 _ _ _ fact1843 fact1849 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp24)))
private theorem fact1851 : ¬(Finite (sp24)) :=
  propLogic5 _ _ fact846 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1852 : ¬(Countable (sp24)) :=
  propLogic5 _ _ fact847 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1853 : FirstCountableTopology (sp24) :=
  propLogic8 _ _ fact848 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1854 : ¬(SecondCountableTopology (sp24)) :=
  propLogic5 _ _ fact849 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1855 : BaireSpace (sp24) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1856 : T0Space (sp24) :=
  propLogic8 _ _ fact851 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1857 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic22 _ _ fact83 («conditional_rule.closed-extension-t-d» (X := (sp71)))
private theorem fact1858 : ¬(T1Space (sp46)) :=
  have _h3972 : Nonempty (sp71) := condition854
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp71)))
private theorem fact1859 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h3975 : Nonempty (sp71) := condition854
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp71)))
private theorem fact1860 : ¬(T2Space (sp46)) :=
  have _h3978 : Nonempty (sp71) := condition854
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp71)))
private theorem fact1861 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic22 _ _ fact94 («conditional_rule.closed-extension-d-space» (X := (sp71)))
private theorem fact1862 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic22 _ _ fact96 («conditional_rule.closed-extension-well-filtered» (X := (sp71)))
private theorem fact1863 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic22 _ _ fact98 («conditional_rule.closed-extension-sober» (X := (sp71)))
private theorem fact1864 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic21 _ _ fact100 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp71)))
private theorem fact1865 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic28 _ _ _ fact102 («conditional_rule.closed-extension-scott» (X := (sp71)))
private theorem fact1866 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic22 _ _ fact104 («conditional_rule.closed-extension-b-space» (X := (sp71)))
private theorem fact1867 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic22 _ _ fact106 («conditional_rule.closed-extension-c-space» (X := (sp71)))
private theorem fact1868 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic25 _ _ fact108 («conditional_rule.closed-extension-core-compact» (X := (sp71)))
private theorem fact1869 : ¬(CompactSpace (sp46)) :=
  propLogic22 _ _ fact110 («conditional_rule.closed-extension-compact» (X := (sp71)))
private theorem fact1870 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic22 _ _ fact112 («conditional_rule.closed-extension-locally-compact» (X := (sp71)))
private theorem fact1871 : ¬(PrespectralSpace (sp46)) :=
  propLogic22 _ _ fact114 («conditional_rule.closed-extension-compact-open-basis» (X := (sp71)))
private theorem fact1872 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic22 _ _ fact116 («conditional_rule.closed-extension-coherent» (X := (sp71)))
private theorem fact1873 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic22 _ _ fact118 («conditional_rule.closed-extension-noetherian» (X := (sp71)))
private theorem fact1874 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h4007 : Nonempty (sp71) := condition854
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact1875 : ¬(Finite (sp46)) :=
  propLogic22 _ _ fact127 («conditional_rule.closed-extension-finite» (X := (sp71)))
private theorem fact1876 : ¬(Countable (sp46)) :=
  propLogic22 _ _ fact129 («conditional_rule.closed-extension-countable» (X := (sp71)))
private theorem fact1877 : FirstCountableTopology (sp46) :=
  propLogic25 _ _ fact772 («conditional_rule.closed-extension-first-countable» (X := (sp71)))
private theorem fact1878 : SecondCountableTopology (sp46) :=
  propLogic25 _ _ fact852 («conditional_rule.closed-extension-second-countable» (X := (sp71)))
private theorem fact1879 : BaireSpace (sp46) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp71)))
private theorem fact1880 : T0Space (sp46) :=
  propLogic25 _ _ fact136 («conditional_rule.closed-extension-t0» (X := (sp71)))
private theorem fact1881 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic5 _ _ fact853 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1882 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic5 _ _ fact858 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1883 : ¬(T1Space (sp19)) :=
  propLogic9 _ _ fact1882 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp19)))
private theorem fact1884 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic5 _ _ fact869 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1885 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic9 _ _ fact1884 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp19)))
private theorem fact1886 : TopologyByExample.PathPreconnectedSpace (sp19) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp50)))
private theorem fact1887 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp50)) :=
  have _h4036 : Nonempty (sp71) := condition854
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp71)))
private theorem fact1888 : ¬(TopologyByExample.ArcConnectedSpace (sp19)) :=
  propLogic14 _ _ fact1887 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp50)))
private theorem fact1889 : ¬(T2Space (sp19)) :=
  propLogic3 _ _ _ fact1886 fact1888 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp19)))
private theorem fact1890 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic5 _ _ fact859 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1891 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic5 _ _ fact860 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1892 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic14 _ _ fact861 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1893 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic134 _ _ _ fact862 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1894 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic5 _ _ fact863 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1895 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic5 _ _ fact864 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1896 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic8 _ _ fact865 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1897 : CompactSpace (sp19) :=
  propLogic8 _ _ fact866 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1898 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic5 _ _ fact867 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1899 : ¬(PrespectralSpace (sp19)) :=
  propLogic5 _ _ fact868 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1900 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic5 _ _ fact870 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1901 : PreconnectedSpace (sp19) :=
  propLogic1 _ _ fact1886 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp19)))
private theorem fact1902 : ¬(IndiscreteTopology (sp19)) :=
  propLogic2 _ _ fact1900 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp19)))
private theorem fact1903 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic36 _ _ _ fact1901 fact1902 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp19)))
private theorem fact1904 : ¬(Finite (sp19)) :=
  propLogic5 _ _ fact872 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1905 : ¬(Countable (sp19)) :=
  propLogic5 _ _ fact873 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1906 : FirstCountableTopology (sp19) :=
  propLogic8 _ _ fact874 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1907 : SecondCountableTopology (sp19) :=
  propLogic8 _ _ fact875 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1908 : BaireSpace (sp19) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1909 : T0Space (sp19) :=
  propLogic8 _ _ fact877 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1910 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic22 _ _ fact878 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact1911 : ¬(T1Space (sp27)) :=
  have _h4083 : Nonempty (sp57) := condition952
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp57)))
private theorem fact1912 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h4086 : Nonempty (sp57) := condition952
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp57)))
private theorem fact1913 : ¬(T2Space (sp27)) :=
  have _h4089 : Nonempty (sp57) := condition952
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp57)))
private theorem fact1914 : TopologyByExample.DSpace (sp27) :=
  propLogic25 _ _ fact882 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1915 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic22 _ _ fact883 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1916 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic22 _ _ fact884 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1917 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic21 _ _ fact885 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1918 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic28 _ _ _ fact886 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1919 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic22 _ _ fact887 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1920 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic22 _ _ fact888 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1921 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic22 _ _ fact889 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1922 : ¬(CompactSpace (sp27)) :=
  propLogic22 _ _ fact890 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1923 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic22 _ _ fact891 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1924 : ¬(PrespectralSpace (sp27)) :=
  propLogic22 _ _ fact892 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1925 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic25 _ _ fact893 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1926 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic22 _ _ fact894 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1927 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h4118 : Nonempty (sp57) := condition952
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1928 : ¬(Finite (sp27)) :=
  propLogic22 _ _ fact896 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1929 : ¬(Countable (sp27)) :=
  propLogic22 _ _ fact897 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1930 : FirstCountableTopology (sp27) :=
  propLogic25 _ _ fact898 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1931 : SecondCountableTopology (sp27) :=
  propLogic25 _ _ fact899 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1932 : BaireSpace (sp27) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1933 : T0Space (sp27) :=
  propLogic25 _ _ fact901 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact1934 : TopologyByExample.TDSpace (sp58) :=
  propLogic25 _ _ fact926 («conditional_rule.closed-extension-t-d» (X := (sp81)))
private theorem fact1935 : ¬(T1Space (sp58)) :=
  have _h4135 : Nonempty (sp81) := condition977
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp81)))
private theorem fact1936 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h4138 : Nonempty (sp81) := condition977
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp81)))
private theorem fact1937 : ¬(T2Space (sp58)) :=
  have _h4141 : Nonempty (sp81) := condition977
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp81)))
private theorem fact1938 : TopologyByExample.DSpace (sp58) :=
  propLogic25 _ _ fact930 («conditional_rule.closed-extension-d-space» (X := (sp81)))
private theorem fact1939 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic22 _ _ fact931 («conditional_rule.closed-extension-well-filtered» (X := (sp81)))
private theorem fact1940 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic22 _ _ fact932 («conditional_rule.closed-extension-sober» (X := (sp81)))
private theorem fact1941 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic21 _ _ fact933 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp81)))
private theorem fact1942 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic28 _ _ _ fact934 («conditional_rule.closed-extension-scott» (X := (sp81)))
private theorem fact1943 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic22 _ _ fact935 («conditional_rule.closed-extension-b-space» (X := (sp81)))
private theorem fact1944 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic22 _ _ fact936 («conditional_rule.closed-extension-c-space» (X := (sp81)))
private theorem fact1945 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic22 _ _ fact937 («conditional_rule.closed-extension-core-compact» (X := (sp81)))
private theorem fact1946 : ¬(CompactSpace (sp58)) :=
  propLogic22 _ _ fact938 («conditional_rule.closed-extension-compact» (X := (sp81)))
private theorem fact1947 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic22 _ _ fact939 («conditional_rule.closed-extension-locally-compact» (X := (sp81)))
private theorem fact1948 : ¬(PrespectralSpace (sp58)) :=
  propLogic22 _ _ fact940 («conditional_rule.closed-extension-compact-open-basis» (X := (sp81)))
private theorem fact1949 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic25 _ _ fact941 («conditional_rule.closed-extension-coherent» (X := (sp81)))
private theorem fact1950 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic22 _ _ fact942 («conditional_rule.closed-extension-noetherian» (X := (sp81)))
private theorem fact1951 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h4170 : Nonempty (sp81) := condition977
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp81)))
private theorem fact1952 : ¬(Finite (sp58)) :=
  propLogic22 _ _ fact944 («conditional_rule.closed-extension-finite» (X := (sp81)))
private theorem fact1953 : ¬(Countable (sp58)) :=
  propLogic22 _ _ fact945 («conditional_rule.closed-extension-countable» (X := (sp81)))
private theorem fact1954 : FirstCountableTopology (sp58) :=
  propLogic25 _ _ fact946 («conditional_rule.closed-extension-first-countable» (X := (sp81)))
private theorem fact1955 : SecondCountableTopology (sp58) :=
  propLogic25 _ _ fact947 («conditional_rule.closed-extension-second-countable» (X := (sp81)))
private theorem fact1956 : BaireSpace (sp58) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp81)))
private theorem fact1957 : T0Space (sp58) :=
  propLogic25 _ _ fact949 («conditional_rule.closed-extension-t0» (X := (sp81)))
private theorem fact1958 : ¬(TopologyByExample.TDSpace (sp76)) :=
  propLogic31 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1959 : ¬(T1Space (sp76)) :=
  propLogic31 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1960 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic31 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1961 : ¬(T2Space (sp76)) :=
  propLogic31 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1962 : TopologyByExample.DSpace (sp76) :=
  propLogic70 _ _ _ Shared01.fact686 Shared03.fact424 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1963 : TopologyByExample.WellFilteredSpace (sp76) :=
  propLogic70 _ _ _ Shared01.fact696 Shared03.fact1065 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1964 : TopologyByExample.SoberSpace (sp76) :=
  propLogic70 _ _ _ Shared01.fact681 Shared03.fact1064 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1965 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic29 _ _ _ Shared01.fact665 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1966 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact694 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1967 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact671 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1968 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact670 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1969 : ¬(TopologyByExample.CoreCompactSpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact682 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1970 : ¬(CompactSpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact677 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1971 : ¬(LocallyCompactSpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact669 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1972 : ¬(PrespectralSpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact678 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1973 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic70 _ _ _ Shared01.fact674 Shared03.fact1521 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1974 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact692 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1975 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact697 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1976 : ¬(Finite (sp76)) :=
  propLogic29 _ _ _ Shared01.fact688 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1977 : ¬(Countable (sp76)) :=
  propLogic29 _ _ _ Shared01.fact685 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1978 : FirstCountableTopology (sp76) :=
  propLogic70 _ _ _ Shared01.fact690 Shared03.fact434 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1979 : SecondCountableTopology (sp76) :=
  propLogic70 _ _ _ Shared01.fact689 Shared03.fact433 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1980 : BaireSpace (sp76) :=
  propLogic70 _ _ _ Shared01.fact672 Shared00.fact642 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1981 : T0Space (sp76) :=
  propLogic70 _ _ _ Shared01.fact695 Shared03.fact261 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1982 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic5 _ _ fact950 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact1983 : ¬(T1Space (sp6)) :=
  propLogic9 _ _ fact1982 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp6)))
private theorem fact1984 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic5 _ _ fact957 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1985 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic2 _ _ fact1984 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp6)))
private theorem fact1986 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp28)))
private theorem fact1987 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp28)) :=
  have _h4245 : Nonempty (sp57) := condition952
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp57)))
private theorem fact1988 : ¬(TopologyByExample.ArcConnectedSpace (sp6)) :=
  propLogic14 _ _ fact1987 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp28)))
private theorem fact1989 : ¬(T2Space (sp6)) :=
  propLogic3 _ _ _ fact1986 fact1988 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp6)))
private theorem fact1990 : TopologyByExample.DSpace (sp6) :=
  propLogic8 _ _ fact956 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1991 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic5 _ _ fact958 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1992 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic14 _ _ fact959 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1993 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic134 _ _ _ fact960 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1994 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic5 _ _ fact961 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1995 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic5 _ _ fact962 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1996 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic5 _ _ fact963 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1997 : CompactSpace (sp6) :=
  propLogic8 _ _ fact964 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1998 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic5 _ _ fact965 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1999 : ¬(PrespectralSpace (sp6)) :=
  propLogic5 _ _ fact966 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact2000 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic8 _ _ fact967 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact2001 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic5 _ _ fact968 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact2002 : PreconnectedSpace (sp6) :=
  propLogic1 _ _ fact1986 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp6)))
private theorem fact2003 : ¬(IndiscreteTopology (sp6)) :=
  propLogic2 _ _ fact2001 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp6)))
private theorem fact2004 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic36 _ _ _ fact2002 fact2003 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp6)))
private theorem fact2005 : ¬(Finite (sp6)) :=
  propLogic5 _ _ fact970 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact2006 : ¬(Countable (sp6)) :=
  propLogic5 _ _ fact971 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact2007 : FirstCountableTopology (sp6) :=
  propLogic8 _ _ fact972 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact2008 : SecondCountableTopology (sp6) :=
  propLogic8 _ _ fact973 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact2009 : BaireSpace (sp6) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact2010 : T0Space (sp6) :=
  propLogic8 _ _ fact975 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact2011 : TopologyByExample.TDSpace (sp29) :=
  propLogic8 _ _ fact976 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact2012 : FirstCountableTopology (sp29) :=
  propLogic8 _ _ fact997 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact2013 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic8 _ _ fact992 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact2014 : BaireSpace (sp29) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact2015 : TopologyByExample.PathPreconnectedSpace (sp29) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp60)))
private theorem fact2016 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp60)) :=
  have _h4305 : Nonempty (sp81) := condition977
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp81)))
private theorem fact2017 : ¬(TopologyByExample.ArcConnectedSpace (sp29)) :=
  propLogic14 _ _ fact2016 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp60)))
private theorem fact2018 : ¬(T2Space (sp29)) :=
  propLogic3 _ _ _ fact2015 fact2017 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp29)))
private theorem fact2019 : ¬(T1Space (sp29)) :=
  propLogic162 _ _ _ _ _ fact2012 fact2013 fact2014 fact2018 (fun _ _ _ _ ↦ «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X := (sp29)))
private theorem fact2020 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic5 _ _ fact982 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact2021 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic2 _ _ fact2020 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp29)))
private theorem fact2022 : TopologyByExample.DSpace (sp29) :=
  propLogic8 _ _ fact981 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact2023 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic5 _ _ fact983 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact2024 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic14 _ _ fact984 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact2025 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic134 _ _ _ fact985 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact2026 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic5 _ _ fact986 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact2027 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic5 _ _ fact987 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact2028 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic5 _ _ fact988 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact2029 : CompactSpace (sp29) :=
  propLogic8 _ _ fact989 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact2030 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic5 _ _ fact990 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact2031 : ¬(PrespectralSpace (sp29)) :=
  propLogic5 _ _ fact991 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact2032 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic5 _ _ fact993 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact2033 : PreconnectedSpace (sp29) :=
  propLogic1 _ _ fact2015 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp29)))
private theorem fact2034 : ¬(IndiscreteTopology (sp29)) :=
  propLogic2 _ _ fact2032 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp29)))
private theorem fact2035 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic36 _ _ _ fact2033 fact2034 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp29)))
private theorem fact2036 : ¬(Finite (sp29)) :=
  propLogic5 _ _ fact995 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact2037 : ¬(Countable (sp29)) :=
  propLogic5 _ _ fact996 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact2038 : SecondCountableTopology (sp29) :=
  propLogic8 _ _ fact998 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact2039 : T0Space (sp29) :=
  propLogic8 _ _ fact1000 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact2040 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic22 _ _ fact1958 («conditional_rule.open-extension-t-d» (X := (sp76)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2041 : Nonempty (sp76) := by
  have h4354 : Nonempty TopologyByExample.KTopology := condition951
  let : Nonempty TopologyByExample.KTopology := h4354
  have h4353 : Nonempty (sp76) := inferInstance
  exact h4353
private theorem fact2042 : ¬(T1Space (sp54)) :=
  have _h4355 : Nonempty (sp76) := condition2041
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp76)))
private theorem fact2043 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h4358 : Nonempty (sp76) := condition2041
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp76)))
private theorem fact2044 : ¬(T2Space (sp54)) :=
  have _h4361 : Nonempty (sp76) := condition2041
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp76)))
private theorem fact2045 : TopologyByExample.DSpace (sp54) :=
  propLogic25 _ _ fact1962 («conditional_rule.open-extension-d-space» (X := (sp76)))
private theorem fact2046 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic25 _ _ fact1963 («conditional_rule.open-extension-well-filtered» (X := (sp76)))
private theorem fact2047 : TopologyByExample.SoberSpace (sp54) :=
  propLogic25 _ _ fact1964 («conditional_rule.open-extension-sober» (X := (sp76)))
private theorem fact2048 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic22 _ _ fact1965 («conditional_rule.open-extension-alexandrov» (X := (sp76)))
private theorem fact2049 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic22 _ _ fact1966 («conditional_rule.open-extension-scott» (X := (sp76)))
private theorem fact2050 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic22 _ _ fact1967 («conditional_rule.open-extension-b-space» (X := (sp76)))
private theorem fact2051 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic22 _ _ fact1968 («conditional_rule.open-extension-c-space» (X := (sp76)))
private theorem fact2052 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic22 _ _ fact1969 («conditional_rule.open-extension-core-compact» (X := (sp76)))
private theorem fact2053 : CompactSpace (sp54) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp76)))
private theorem fact2054 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic22 _ _ fact1971 («conditional_rule.open-extension-locally-compact» (X := (sp76)))
private theorem fact2055 : ¬(PrespectralSpace (sp54)) :=
  propLogic22 _ _ fact1972 («conditional_rule.open-extension-compact-open-basis» (X := (sp76)))
private theorem fact2056 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic25 _ _ fact1973 («conditional_rule.open-extension-coherent» (X := (sp76)))
private theorem fact2057 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic22 _ _ fact1974 («conditional_rule.open-extension-noetherian» (X := (sp76)))
private theorem fact2058 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h4390 : Nonempty (sp76) := condition2041
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp76)))
private theorem fact2059 : ¬(Finite (sp54)) :=
  propLogic22 _ _ fact1976 («conditional_rule.open-extension-finite» (X := (sp76)))
private theorem fact2060 : ¬(Countable (sp54)) :=
  propLogic22 _ _ fact1977 («conditional_rule.open-extension-countable» (X := (sp76)))
private theorem fact2061 : FirstCountableTopology (sp54) :=
  propLogic25 _ _ fact1978 («conditional_rule.open-extension-first-countable» (X := (sp76)))
private theorem fact2062 : SecondCountableTopology (sp54) :=
  propLogic25 _ _ fact1979 («conditional_rule.open-extension-second-countable» (X := (sp76)))
private theorem fact2063 : BaireSpace (sp54) :=
  propLogic25 _ _ fact1980 («conditional_rule.open-extension-baire» (X := (sp76)))
private theorem fact2064 : T0Space (sp54) :=
  propLogic25 _ _ fact1981 («conditional_rule.open-extension-t0» (X := (sp76)))
private theorem fact2065 : TopologyByExample.TDSpace (sp79) :=
  propLogic25 _ _ Shared01.fact693 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact2066 : ¬(T1Space (sp79)) :=
  have _h4407 : Nonempty TopologyByExample.KTopology := condition951
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KTopology)))
private theorem fact2067 : ¬(TopologyByExample.KCSpace (sp79)) :=
  have _h4410 : Nonempty TopologyByExample.KTopology := condition951
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KTopology)))
private theorem fact2068 : ¬(T2Space (sp79)) :=
  have _h4413 : Nonempty TopologyByExample.KTopology := condition951
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KTopology)))
private theorem fact2069 : TopologyByExample.DSpace (sp79) :=
  propLogic25 _ _ Shared01.fact686 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact2070 : TopologyByExample.WellFilteredSpace (sp79) :=
  propLogic25 _ _ Shared01.fact696 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact2071 : TopologyByExample.SoberSpace (sp79) :=
  propLogic25 _ _ Shared01.fact681 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact2072 : ¬(AlexandrovDiscrete (sp79)) :=
  propLogic22 _ _ Shared01.fact665 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact2073 : ¬(TopologyByExample.ScottTopologySpace (sp79)) :=
  propLogic22 _ _ Shared01.fact694 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact2074 : ¬(TopologyByExample.BSpace (sp79)) :=
  propLogic22 _ _ Shared01.fact671 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact2075 : ¬(TopologyByExample.CSpace (sp79)) :=
  propLogic22 _ _ Shared01.fact670 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact2076 : ¬(TopologyByExample.CoreCompactSpace (sp79)) :=
  propLogic22 _ _ Shared01.fact682 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact2077 : CompactSpace (sp79) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact2078 : ¬(LocallyCompactSpace (sp79)) :=
  propLogic22 _ _ Shared01.fact669 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact2079 : ¬(PrespectralSpace (sp79)) :=
  propLogic22 _ _ Shared01.fact678 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact2080 : TopologyByExample.CoherentSpace (sp79) :=
  propLogic25 _ _ Shared01.fact674 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact2081 : ¬(TopologicalSpace.NoetherianSpace (sp79)) :=
  propLogic22 _ _ Shared01.fact692 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact2082 : ¬(ZeroDimensionalSpace (sp79)) :=
  have _h4442 : Nonempty TopologyByExample.KTopology := condition951
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KTopology)))
private theorem fact2083 : ¬(Finite (sp79)) :=
  propLogic22 _ _ Shared01.fact688 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact2084 : ¬(Countable (sp79)) :=
  propLogic22 _ _ Shared01.fact685 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact2085 : FirstCountableTopology (sp79) :=
  propLogic25 _ _ Shared01.fact690 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact2086 : SecondCountableTopology (sp79) :=
  propLogic25 _ _ Shared01.fact689 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact2087 : BaireSpace (sp79) :=
  propLogic25 _ _ Shared01.fact672 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact2088 : T0Space (sp79) :=
  propLogic25 _ _ Shared01.fact695 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact2089 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1631 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2090 : ¬(TopologyByExample.PSpace TopologyByExample.IrregularLattice) :=
  propLogic165 _ _ _ _ fact1602 fact2089 fact1626 (fun _ _ _ ↦ «conditional_rule.p-space-lindelof-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2091 : ¬(AlexandrovDiscrete TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact2090 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2092 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1631 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2093 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic11 _ _ _ fact1602 fact1626 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2094 : ¬(LocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact2093 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2095 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice) :=
  propLogic116 _ _ _ _ fact1632 fact2092 fact2094 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2096 : ¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact2094 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2097 : ¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact2096 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2098 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ _ fact1612 fact2094 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2099 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
private theorem fact2100 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact2099 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2101 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact2100 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2102 : ¬(PrespectralSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact2094 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2103 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice) :=
  propLogic9 _ _ fact2101 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2104 : ¬(Finite TopologyByExample.IrregularLattice) :=
  propLogic9 _ _ fact2101 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2105 : TopologyByExample.ScottTopologySpace TopologyByExample.JiaDcpo := inferInstance
private theorem fact2106 : T0Space TopologyByExample.JiaDcpo := inferInstance
private theorem fact2107 : TopologyByExample.WellFilteredSpace TopologyByExample.JiaDcpo := TopologyByExample.JiaDcpo.wellFilteredSpace
private theorem fact2108 : ¬(TopologyByExample.SoberSpace TopologyByExample.JiaDcpo) := TopologyByExample.JiaDcpo.not_soberSpace
private theorem fact2109 : ¬(FirstCountableTopology TopologyByExample.JiaDcpo) :=
  propLogic118 _ _ _ _ fact2106 fact2107 fact2108 (fun _ _ _ ↦ «conditional_rule.first-countable-well-filtered-t0-implies-sober» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2110 : ¬(AlexandrovDiscrete TopologyByExample.JiaDcpo) :=
  propLogic2 _ _ fact2109 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2111 : ¬(TopologyByExample.TDSpace TopologyByExample.JiaDcpo) :=
  propLogic3 _ _ _ fact2105 fact2110 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2112 : ¬(T1Space TopologyByExample.JiaDcpo) :=
  propLogic9 _ _ fact2111 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2113 : ¬(TopologyByExample.CoherentSpace TopologyByExample.JiaDcpo) := TopologyByExample.JiaDcpo.not_coherentSpace
private theorem fact2114 : ¬(TopologyByExample.KCSpace TopologyByExample.JiaDcpo) :=
  propLogic9 _ _ fact2113 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2115 : ¬(T2Space TopologyByExample.JiaDcpo) :=
  propLogic9 _ _ fact2108 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2116 : TopologyByExample.DSpace TopologyByExample.JiaDcpo :=
  propLogic13 _ _ _ fact2106 fact2107 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2117 : ¬(BaireSpace TopologyByExample.JiaDcpo) := TopologyByExample.JiaDcpo.not_baireSpace
private theorem fact2118 : ¬(LocallyCompactSpace TopologyByExample.JiaDcpo) :=
  propLogic60 _ _ _ fact2107 fact2117 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2119 : ¬(TopologyByExample.CSpace TopologyByExample.JiaDcpo) :=
  propLogic2 _ _ fact2118 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2120 : ¬(TopologyByExample.BSpace TopologyByExample.JiaDcpo) :=
  propLogic2 _ _ fact2119 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2121 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JiaDcpo) :=
  propLogic119 _ _ _ _ fact2106 fact2107 fact2108 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2122 : ¬(CompactSpace TopologyByExample.JiaDcpo) := TopologyByExample.JiaDcpo.not_compactSpace
private theorem fact2123 : ¬(PrespectralSpace TopologyByExample.JiaDcpo) :=
  propLogic2 _ _ fact2118 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2124 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JiaDcpo) :=
  propLogic9 _ _ fact2122 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2125 : PreirreducibleSpace TopologyByExample.JiaDcpo := inferInstance
private theorem fact2126 : LocallyConnectedSpace TopologyByExample.JiaDcpo :=
  propLogic0 _ _ fact2125 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2127 : ¬(ParacompactSpace TopologyByExample.JiaDcpo) :=
  propLogic3 _ _ _ fact2125 fact2122 (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2128 : ¬(ZeroDimensionalSpace TopologyByExample.JiaDcpo) :=
  propLogic36 _ _ _ fact2126 fact2127 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2129 : ¬(Finite TopologyByExample.JiaDcpo) :=
  propLogic9 _ _ fact2122 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2130 : Countable TopologyByExample.JiaDcpo := inferInstance
private theorem fact2131 : ¬(SecondCountableTopology TopologyByExample.JiaDcpo) :=
  propLogic9 _ _ fact2109 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2132 : ¬(TopologyByExample.TDSpace (sp80)) :=
  propLogic22 _ _ fact2111 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JiaDcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2133 : Nonempty TopologyByExample.JiaDcpo := by
  have h4525 : Nonempty TopologyByExample.JiaDcpo := inferInstance
  exact h4525
private theorem fact2134 : ¬(T1Space (sp80)) :=
  have _h4526 : Nonempty TopologyByExample.JiaDcpo := condition2133
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2135 : ¬(TopologyByExample.KCSpace (sp80)) :=
  have _h4529 : Nonempty TopologyByExample.JiaDcpo := condition2133
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2136 : ¬(T2Space (sp80)) :=
  have _h4532 : Nonempty TopologyByExample.JiaDcpo := condition2133
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2137 : TopologyByExample.DSpace (sp80) :=
  propLogic25 _ _ fact2116 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2138 : TopologyByExample.WellFilteredSpace (sp80) :=
  propLogic25 _ _ fact2107 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2139 : ¬(TopologyByExample.SoberSpace (sp80)) :=
  propLogic22 _ _ fact2108 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2140 : ¬(AlexandrovDiscrete (sp80)) :=
  propLogic22 _ _ fact2110 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2141 : TopologyByExample.ScottTopologySpace (sp80) :=
  propLogic25 _ _ fact2105 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2142 : ¬(TopologyByExample.BSpace (sp80)) :=
  propLogic22 _ _ fact2120 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2143 : ¬(TopologyByExample.CSpace (sp80)) :=
  propLogic22 _ _ fact2119 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2144 : ¬(TopologyByExample.CoreCompactSpace (sp80)) :=
  propLogic22 _ _ fact2121 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2145 : CompactSpace (sp80) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2146 : ¬(LocallyCompactSpace (sp80)) :=
  propLogic22 _ _ fact2118 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2147 : ¬(PrespectralSpace (sp80)) :=
  propLogic22 _ _ fact2123 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2148 : ¬(TopologyByExample.CoherentSpace (sp80)) :=
  propLogic22 _ _ fact2113 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2149 : ¬(TopologicalSpace.NoetherianSpace (sp80)) :=
  propLogic22 _ _ fact2124 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2150 : ¬(ZeroDimensionalSpace (sp80)) :=
  have _h4561 : Nonempty TopologyByExample.JiaDcpo := condition2133
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2151 : ¬(Finite (sp80)) :=
  propLogic22 _ _ fact2129 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2152 : Countable (sp80) :=
  propLogic25 _ _ fact2130 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2153 : ¬(FirstCountableTopology (sp80)) :=
  propLogic22 _ _ fact2109 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2154 : ¬(SecondCountableTopology (sp80)) :=
  propLogic22 _ _ fact2131 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2155 : ¬(BaireSpace (sp80)) :=
  propLogic22 _ _ fact2117 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2156 : T0Space (sp80) :=
  propLogic25 _ _ fact2106 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2157 : ¬(TopologyByExample.TDSpace (sp78)) :=
  propLogic5 _ _ fact2111 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2158 : ¬(T1Space (sp78)) :=
  have _h4578 : Nonempty TopologyByExample.JiaDcpo := condition2133
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2159 : ¬(TopologyByExample.KCSpace (sp78)) :=
  have _h4581 : Nonempty TopologyByExample.JiaDcpo := condition2133
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2160 : ¬(T2Space (sp78)) :=
  have _h4584 : Nonempty TopologyByExample.JiaDcpo := condition2133
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2161 : TopologyByExample.DSpace (sp78) :=
  propLogic8 _ _ fact2116 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2162 : TopologyByExample.WellFilteredSpace (sp78) :=
  propLogic8 _ _ fact2107 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2163 : ¬(TopologyByExample.SoberSpace (sp78)) :=
  propLogic5 _ _ fact2108 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2164 : ¬(AlexandrovDiscrete (sp78)) :=
  propLogic14 _ _ fact2110 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2165 : TopologyByExample.ScottTopologySpace (sp78) :=
  propLogic19 _ _ _ fact2105 fact2116 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2166 : ¬(TopologyByExample.BSpace (sp78)) :=
  propLogic5 _ _ fact2120 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2167 : ¬(TopologyByExample.CSpace (sp78)) :=
  propLogic5 _ _ fact2119 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2168 : ¬(TopologyByExample.CoreCompactSpace (sp78)) :=
  propLogic5 _ _ fact2121 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2169 : ¬(CompactSpace (sp78)) :=
  propLogic5 _ _ fact2122 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2170 : ¬(LocallyCompactSpace (sp78)) :=
  propLogic5 _ _ fact2118 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2171 : ¬(PrespectralSpace (sp78)) :=
  propLogic5 _ _ fact2123 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2172 : ¬(TopologyByExample.CoherentSpace (sp78)) :=
  propLogic5 _ _ fact2113 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2173 : ¬(TopologicalSpace.NoetherianSpace (sp78)) :=
  propLogic5 _ _ fact2124 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2174 : ¬(ZeroDimensionalSpace (sp78)) :=
  have _h4613 : Nonempty TopologyByExample.JiaDcpo := condition2133
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2175 : ¬(Finite (sp78)) :=
  propLogic5 _ _ fact2129 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2176 : Countable (sp78) :=
  propLogic8 _ _ fact2130 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2177 : ¬(FirstCountableTopology (sp78)) :=
  propLogic5 _ _ fact2109 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2178 : ¬(SecondCountableTopology (sp78)) :=
  propLogic5 _ _ fact2131 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2179 : BaireSpace (sp78) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2180 : T0Space (sp78) :=
  propLogic8 _ _ fact2106 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2181 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic22 _ _ fact2157 («conditional_rule.open-extension-t-d» (X := (sp78)))
private theorem fact2182 : ¬(T1Space (sp56)) :=
  propLogic9 _ _ fact2181 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp56)))
private theorem fact2183 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic22 _ _ fact2172 («conditional_rule.open-extension-coherent» (X := (sp78)))
private theorem fact2184 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic9 _ _ fact2183 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp56)))
private theorem fact2185 : LocallyPathConnectedSpace (sp78) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2186 : LocallyPathConnectedSpace (sp56) :=
  propLogic25 _ _ fact2185 («conditional_rule.open-extension-locally-path-connected» (X := (sp78)))
private theorem fact2187 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp78)) :=
  have _h4642 : Nonempty TopologyByExample.JiaDcpo := condition2133
  propLogic17 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2188 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp56)) :=
  propLogic164 _ _ _ fact2187 («conditional_rule.open-extension-locally-arc-connected» (X := (sp78)))
private theorem fact2189 : ¬(T2Space (sp56)) :=
  propLogic3 _ _ _ fact2186 fact2188 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (sp56)))
private theorem fact2190 : TopologyByExample.DSpace (sp56) :=
  propLogic25 _ _ fact2161 («conditional_rule.open-extension-d-space» (X := (sp78)))
private theorem fact2191 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic25 _ _ fact2162 («conditional_rule.open-extension-well-filtered» (X := (sp78)))
private theorem fact2192 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic22 _ _ fact2163 («conditional_rule.open-extension-sober» (X := (sp78)))
private theorem fact2193 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic22 _ _ fact2164 («conditional_rule.open-extension-alexandrov» (X := (sp78)))
private theorem fact2194 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic25 _ _ fact2165 («conditional_rule.open-extension-scott» (X := (sp78)))
private theorem fact2195 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic22 _ _ fact2166 («conditional_rule.open-extension-b-space» (X := (sp78)))
private theorem fact2196 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic22 _ _ fact2167 («conditional_rule.open-extension-c-space» (X := (sp78)))
private theorem fact2197 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic22 _ _ fact2168 («conditional_rule.open-extension-core-compact» (X := (sp78)))
private theorem fact2198 : CompactSpace (sp56) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp78)))
private theorem fact2199 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic22 _ _ fact2170 («conditional_rule.open-extension-locally-compact» (X := (sp78)))
private theorem fact2200 : ¬(PrespectralSpace (sp56)) :=
  propLogic22 _ _ fact2171 («conditional_rule.open-extension-compact-open-basis» (X := (sp78)))
private theorem fact2201 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic22 _ _ fact2173 («conditional_rule.open-extension-noetherian» (X := (sp78)))
private theorem fact2202 : LocallyConnectedSpace (sp78) :=
  propLogic1 _ _ fact2185 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp78)))
private theorem fact2203 : LocallyConnectedSpace (sp56) :=
  propLogic25 _ _ fact2202 («conditional_rule.open-extension-locally-connected» (X := (sp78)))
private theorem fact2204 : TopologicalSpace.SeparableSpace (sp78) :=
  propLogic6 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2205 : TopologicalSpace.SeparableSpace (sp56) :=
  propLogic25 _ _ fact2204 («conditional_rule.open-extension-separable» (X := (sp78)))
private theorem fact2206 : ¬(SecondCountableTopology (sp56)) :=
  propLogic22 _ _ fact2178 («conditional_rule.open-extension-second-countable» (X := (sp78)))
private theorem fact2207 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic93 _ _ _ _ fact2203 fact2205 fact2206 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp56)))
private theorem fact2208 : ¬(Finite (sp56)) :=
  propLogic22 _ _ fact2175 («conditional_rule.open-extension-finite» (X := (sp78)))
private theorem fact2209 : Countable (sp56) :=
  propLogic25 _ _ fact2176 («conditional_rule.open-extension-countable» (X := (sp78)))
private theorem fact2210 : ¬(FirstCountableTopology (sp56)) :=
  propLogic22 _ _ fact2177 («conditional_rule.open-extension-first-countable» (X := (sp78)))
private theorem fact2211 : BaireSpace (sp56) :=
  propLogic25 _ _ fact2179 («conditional_rule.open-extension-baire» (X := (sp78)))
private theorem fact2212 : T0Space (sp56) :=
  propLogic25 _ _ fact2180 («conditional_rule.open-extension-t0» (X := (sp78)))
-- 00001000000000000000000: product(telophase, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (16 : Nat).testBit i.val) :=
  Core.mk_realises 16 (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact25, realises2⟩
-- 00000000100000000000000: sum(real-scott, sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact35, fact36, fact38, fact40, fact41, fact43, fact44, fact46, fact47, fact48, fact49, fact50, fact52, fact54, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (256 : Nat).testBit i.val) :=
  Core.mk_realises 256 (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_true fact35) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact41) (dec_false fact43) (dec_false fact44) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact52) (dec_false fact54) (dec_false fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact57, realises11⟩
-- 00001000100000000000000: sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (272 : Nat).testBit i.val) :=
  Core.mk_realises 272 (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact81, realises12⟩
-- 00000000000100000000000: sum(spec-reals, product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact84, fact87, fact90, fact93, fact95, fact97, fact99, fact101, fact103, fact105, fact107, fact109, fact111, fact113, fact115, fact117, fact119, fact126, fact128, fact130, fact131, fact132, fact135⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (2048 : Nat).testBit i.val) :=
  Core.mk_realises 2048 (dec_false fact84) (dec_false fact87) (dec_false fact90) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact105) (dec_false fact107) (dec_true fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact126) (dec_false fact128) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact135)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact137, realises13⟩
-- 00001000000010000000000: open-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact138, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4112 : Nat).testBit i.val) :=
  Core.mk_realises 4112 (dec_false fact138) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact162, realises16⟩
-- 00000000100010000000000: open-extension(sum(real-scott, sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) := ⟨fact163, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4352 : Nat).testBit i.val) :=
  Core.mk_realises 4352 (dec_false fact163) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_true fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_true fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact188, realises24⟩
-- 00001000100010000000000: open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact189, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4368 : Nat).testBit i.val) :=
  Core.mk_realises 4368 (dec_false fact189) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact213, realises25⟩
-- 00000000000110000000000: open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact214, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (6144 : Nat).testBit i.val) :=
  Core.mk_realises 6144 (dec_false fact214) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_true fact227) (dec_true fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact239, realises26⟩
-- 00001000000000010000000: sum(plane, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (32784 : Nat).testBit i.val) :=
  Core.mk_realises 32784 (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32784 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact263, realises61⟩
-- 00000000100000010000000: sum(real-scott, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33024 : Nat).testBit i.val) :=
  Core.mk_realises 33024 (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact287, realises73⟩
-- 00001000100000010000000: sum(either-or, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33040 : Nat).testBit i.val) :=
  Core.mk_realises 33040 (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact311, realises74⟩
-- 00000000000100010000000: sum(spec-reals, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (34816 : Nat).testBit i.val) :=
  Core.mk_realises 34816 (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_true fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (34816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact335, realises75⟩
-- 00001000000010010000000: open-extension(sum(plane, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact336, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (36880 : Nat).testBit i.val) :=
  Core.mk_realises 36880 (dec_false fact336) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact362, realises78⟩
-- 00000000100010010000000: open-extension(sum(real-scott, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact363, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37120 : Nat).testBit i.val) :=
  Core.mk_realises 37120 (dec_false fact363) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_true fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_true fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact387, realises87⟩
-- 00001000100010010000000: open-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact388, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37136 : Nat).testBit i.val) :=
  Core.mk_realises 37136 (dec_false fact388) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_true fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_true fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_true fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact414, realises88⟩
-- 00000000000110010000000: open-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact415, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (38912 : Nat).testBit i.val) :=
  Core.mk_realises 38912 (dec_false fact415) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_true fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_true fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (38912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact439, realises89⟩
-- 00000000000000000001000: sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524288 : Nat).testBit i.val) :=
  Core.mk_realises 524288 (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_true fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact463, realises131⟩
-- 00001000000000000001000: product(two-limit-sequence, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (524304 : Nat).testBit i.val) :=
  Core.mk_realises 524304 (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_true fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_true fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524304 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact488, realises133⟩
-- 00000000100000000001000: sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524544 : Nat).testBit i.val) :=
  Core.mk_realises 524544 (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_true fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_true fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524544 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact512, realises142⟩
-- 00001000100000000001000: sum(johnstone-dcpo, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact34, fact521, fact37, fact39, fact522, fact42, fact523, fact45, fact524, fact525, fact526, fact527, fact51, fact53, fact528⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (524560 : Nat).testBit i.val) :=
  Core.mk_realises 524560 (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_true fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_true fact34) (dec_false fact521) (dec_false fact37) (dec_false fact39) (dec_false fact522) (dec_false fact42) (dec_false fact523) (dec_false fact45) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_true fact527) (dec_false fact51) (dec_false fact53) (dec_false fact528)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact56, realises143⟩
-- 00000000000010000001000: open-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact529, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false fact529) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_true fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_true fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact553, realises144⟩
-- 00001000000010000001000: open-extension(product(two-limit-sequence, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact554, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (528400 : Nat).testBit i.val) :=
  Core.mk_realises 528400 (dec_false fact554) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_true fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_true fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_true fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528400 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact578, realises146⟩
-- 00000000100010000001000: open-extension(sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact579, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528640 : Nat).testBit i.val) :=
  Core.mk_realises 528640 (dec_false fact579) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_true fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_true fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_true fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact603, realises154⟩
-- 00001000100010000001000: open-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact604, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (528656 : Nat).testBit i.val) :=
  Core.mk_realises 528656 (dec_false fact604) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_true fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_true fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_true fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_true fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact628, realises155⟩
-- 00001000000000010001000: sum(rationals, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (557072 : Nat).testBit i.val) :=
  Core.mk_realises 557072 (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_true fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_true fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_true fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557072 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact652, realises168⟩
-- 00000000100000010001000: sum(johnstone-dcpo, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (557312 : Nat).testBit i.val) :=
  Core.mk_realises 557312 (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_true fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_true fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_true fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact676, realises180⟩
-- 00001000100000010001000: johnstone-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T1Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T2Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(Finite TopologyByExample.JohnstoneDcpoSpace)) ∧ (Countable TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace)) := ⟨Shared02.fact150, Shared01.fact660, Shared01.fact651, Shared01.fact661, Shared02.fact143, Shared02.fact147, Shared02.fact148, Shared02.fact118, Shared02.fact142, Shared02.fact123, Shared02.fact122, Shared02.fact120, Shared02.fact129, Shared02.fact121, Shared02.fact131, Shared02.fact127, Shared02.fact140, Shared01.fact662, Shared02.fact134, Shared01.fact646, Shared02.fact117, Shared02.fact145, Shared01.fact642⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow (TopologyByExample.JohnstoneDcpoSpace) = (fun i ↦ (557328 : Nat).testBit i.val) :=
  Core.mk_realises 557328 (dec_false Shared02.fact150) (dec_false Shared01.fact660) (dec_false Shared01.fact651) (dec_false Shared01.fact661) (dec_true Shared02.fact143) (dec_false Shared02.fact147) (dec_false Shared02.fact148) (dec_false Shared02.fact118) (dec_true Shared02.fact142) (dec_false Shared02.fact123) (dec_false Shared02.fact122) (dec_false Shared02.fact120) (dec_false Shared02.fact129) (dec_false Shared02.fact121) (dec_false Shared02.fact131) (dec_true Shared02.fact127) (dec_false Shared02.fact140) (dec_false Shared01.fact662) (dec_false Shared02.fact134) (dec_true Shared01.fact646) (dec_false Shared02.fact117) (dec_false Shared02.fact145) (dec_false Shared01.fact642)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JohnstoneDcpoSpace), inferInstance, Shared02.fact152, realises181⟩
-- 00001000000010010001000: open-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact677, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (561168 : Nat).testBit i.val) :=
  Core.mk_realises 561168 (dec_false fact677) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691) (dec_false fact692) (dec_false fact693) (dec_true fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_true fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact702, realises184⟩
-- 00000000100010010001000: open-extension(sum(johnstone-dcpo, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact703, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (561408 : Nat).testBit i.val) :=
  Core.mk_realises 561408 (dec_false fact703) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_true fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_true fact716) (dec_false fact717) (dec_false fact718) (dec_true fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_true fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact727, realises193⟩
-- 00001000100010010001000: open-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (561424 : Nat).testBit i.val) :=
  Core.mk_realises 561424 (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_true fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_true fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_true fact740) (dec_false fact741) (dec_false fact742) (dec_true fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact751, realises194⟩
-- 00000000000100000000100: sum(long-ray, product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness219 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact773, fact774, fact775⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises219 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  Core.mk_realises 1050624 (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_true fact773) (dec_false fact774) (dec_false fact775)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact776, realises219⟩
-- 00000000000110000000100: open-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness226 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact777, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises226 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  Core.mk_realises 1054720 (dec_false fact777) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790) (dec_true fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_true fact799) (dec_false fact800) (dec_false fact801)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact802, realises226⟩
-- 00000000000100010000100: sum(long-ray, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness271 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises271 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  Core.mk_realises 1083392 (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_true fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_true fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_false fact824) (dec_false fact825)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow271 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact826, realises271⟩
-- 00000000000110010000100: open-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness278 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact827, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises278 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  Core.mk_realises 1087488 (dec_false fact827) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_true fact839) (dec_true fact840) (dec_false fact841) (dec_false fact842) (dec_true fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_true fact848) (dec_false fact849) (dec_false fact850)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow278 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact851, realises278⟩
-- 00000000000100000000110: product(telophase, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness331 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact83, fact86, fact89, fact92, fact94, fact96, fact98, fact100, fact102, fact104, fact106, fact108, fact110, fact112, fact114, fact116, fact118, fact125, fact127, fact129, fact772, fact852, fact134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises331 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  Core.mk_realises 3147776 (dec_false fact83) (dec_false fact86) (dec_false fact89) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_false fact106) (dec_true fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact125) (dec_false fact127) (dec_false fact129) (dec_true fact772) (dec_true fact852) (dec_false fact134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow331 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact136, realises331⟩
-- 00000000000110000000110: open-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness338 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact853, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises338 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  Core.mk_realises 3151872 (dec_false fact853) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_true fact865) (dec_true fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_true fact874) (dec_true fact875) (dec_false fact876)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow338 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact877, realises338⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_true fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_true fact898) (dec_true fact899) (dec_false fact900)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact901, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922) (dec_true fact923) (dec_false fact924)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact925, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true fact926) (dec_true fact927) (dec_false fact928) (dec_false fact929) (dec_true fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_true fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_true fact946) (dec_true fact947) (dec_false fact948)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, fact949, realises375⟩
-- 00000000000100010000110: hofmann-lawson-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness379 : (¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T1Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T2Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(CompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Finite TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Countable TopologyByExample.HofmannLawsonSpace)) ∧ (FirstCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (SecondCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (¬(BaireSpace TopologyByExample.HofmannLawsonSpace)) := ⟨Shared01.fact633, fact85, fact88, fact91, Shared01.fact626, Shared01.fact635, Shared01.fact632, Shared01.fact618, Shared01.fact631, Shared01.fact620, Shared01.fact619, Shared01.fact624, Shared01.fact622, Shared01.fact617, Shared01.fact623, Shared01.fact621, Shared01.fact630, fact124, Shared01.fact627, Shared01.fact625, Shared01.fact629, Shared01.fact628, fact133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises379 : Core.studyRow (TopologyByExample.HofmannLawsonSpace) = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  Core.mk_realises 3180544 (dec_false Shared01.fact633) (dec_false fact85) (dec_false fact88) (dec_false fact91) (dec_false Shared01.fact626) (dec_false Shared01.fact635) (dec_false Shared01.fact632) (dec_false Shared01.fact618) (dec_false Shared01.fact631) (dec_false Shared01.fact620) (dec_false Shared01.fact619) (dec_true Shared01.fact624) (dec_false Shared01.fact622) (dec_false Shared01.fact617) (dec_false Shared01.fact623) (dec_true Shared01.fact621) (dec_false Shared01.fact630) (dec_false fact124) (dec_false Shared01.fact627) (dec_false Shared01.fact625) (dec_true Shared01.fact629) (dec_true Shared01.fact628) (dec_false fact133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow379 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HofmannLawsonSpace), inferInstance, Shared01.fact634, realises379⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact950, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact950) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_true fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_true fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_true fact972) (dec_true fact973) (dec_false fact974)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact975, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact976, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact976) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_true fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_true fact989) (dec_false fact990) (dec_false fact991) (dec_true fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_true fact998) (dec_false fact999)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1000, realises383⟩
-- 00000000000110010000110: open-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness386 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨Shared01.fact765, fact1001, fact1002, fact1003, Shared01.fact757, Shared01.fact767, Shared01.fact764, Shared01.fact749, Shared01.fact762, Shared01.fact750, Shared01.fact751, Shared01.fact755, Shared01.fact753, Shared01.fact760, Shared01.fact754, Shared01.fact752, Shared01.fact761, fact1004, Shared01.fact758, Shared01.fact756, Shared01.fact759, Shared01.fact763, fact1005⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises386 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  Core.mk_realises 3184640 (dec_false Shared01.fact765) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false Shared01.fact757) (dec_false Shared01.fact767) (dec_false Shared01.fact764) (dec_false Shared01.fact749) (dec_false Shared01.fact762) (dec_false Shared01.fact750) (dec_false Shared01.fact751) (dec_true Shared01.fact755) (dec_true Shared01.fact753) (dec_false Shared01.fact760) (dec_false Shared01.fact754) (dec_true Shared01.fact752) (dec_false Shared01.fact761) (dec_false fact1004) (dec_false Shared01.fact758) (dec_false Shared01.fact756) (dec_true Shared01.fact759) (dec_true Shared01.fact763) (dec_false fact1005)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow386 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, Shared01.fact766, realises386⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_true fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1028)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1029, realises501⟩
-- 00001000100000000000001: closed-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness511 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises511 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  Core.mk_realises 4194576 (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_true fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_true fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_true fact1052)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow511 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1053, realises511⟩
-- 00000000000100000000001: closed-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness512 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises512 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  Core.mk_realises 4196352 (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_true fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_true fact1076)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow512 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1077, realises512⟩
-- 00001000000010000000001: closed-extension(open-extension(product(telophase, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness515 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1078, fact1079, fact1081, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1080, fact1097, fact1104, fact1105, fact1106, fact1102, fact1107, fact1108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises515 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  Core.mk_realises 4198416 (dec_false fact1078) (dec_false fact1079) (dec_false fact1081) (dec_false fact1085) (dec_true fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_true fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1080) (dec_false fact1097) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1102) (dec_false fact1107) (dec_true fact1108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow515 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1109, realises515⟩
-- 00001000100010000000001: closed-extension(open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness524 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact1110, fact1111, fact1113, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1112, fact1129, fact1136, fact1137, fact1138, fact1134, fact1139, fact1140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises524 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  Core.mk_realises 4198672 (dec_false fact1110) (dec_false fact1111) (dec_false fact1113) (dec_false fact1117) (dec_true fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_true fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1112) (dec_false fact1129) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1134) (dec_false fact1139) (dec_true fact1140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow524 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact1141, realises524⟩
-- 00000000000110000000001: closed-extension(open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness525 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1142, fact1144, fact1146, fact1150, fact1143, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1145, fact1161, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises525 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  Core.mk_realises 4200448 (dec_false fact1142) (dec_false fact1144) (dec_false fact1146) (dec_false fact1150) (dec_false fact1143) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_true fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1145) (dec_false fact1161) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_true fact1170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow525 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1171, realises525⟩
-- 00001000000000010000001: closed-extension(sum(plane, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness580 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises580 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227088 : Nat).testBit i.val) :=
  Core.mk_realises 4227088 (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_true fact1194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow580 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1195, realises580⟩
-- 00001000100000010000001: closed-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness593 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises593 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  Core.mk_realises 4227344 (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_true fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_true fact1218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow593 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1219, realises593⟩
-- 00000000000100010000001: closed-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness594 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises594 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  Core.mk_realises 4229120 (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_true fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_true fact1242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow594 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1243, realises594⟩
-- 00001000000010010000001: closed-extension(open-extension(sum(plane, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness597 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1244, fact1245, fact1247, fact1251, fact1252, fact1246, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1270, fact1271, fact1272, fact1268, fact1273, fact1274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises597 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231184 : Nat).testBit i.val) :=
  Core.mk_realises 4231184 (dec_false fact1244) (dec_false fact1245) (dec_false fact1247) (dec_false fact1251) (dec_true fact1252) (dec_false fact1246) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259) (dec_false fact1260) (dec_false fact1261) (dec_true fact1262) (dec_false fact1263) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1268) (dec_false fact1273) (dec_true fact1274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow597 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231184 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1275, realises597⟩
-- 00001000100010010000001: closed-extension(open-extension(sum(either-or, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness607 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1276, fact1277, fact1279, fact1283, fact1284, fact1278, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1302, fact1303, fact1304, fact1300, fact1305, fact1306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises607 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  Core.mk_realises 4231440 (dec_false fact1276) (dec_false fact1277) (dec_false fact1279) (dec_false fact1283) (dec_true fact1284) (dec_false fact1278) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_true fact1291) (dec_false fact1292) (dec_false fact1293) (dec_true fact1294) (dec_false fact1295) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1300) (dec_false fact1305) (dec_true fact1306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow607 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1307, realises607⟩
-- 00000000000110010000001: closed-extension(open-extension(sum(spec-reals, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness608 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1308, fact1310, fact1312, fact1316, fact1309, fact1311, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises608 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  Core.mk_realises 4233216 (dec_false fact1308) (dec_false fact1310) (dec_false fact1312) (dec_false fact1316) (dec_false fact1309) (dec_false fact1311) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_true fact1323) (dec_false fact1324) (dec_false fact1325) (dec_true fact1326) (dec_false fact1327) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_true fact1336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow608 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1337, realises608⟩
-- 00000000000000000001001: closed-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness673 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises673 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  Core.mk_realises 4718592 (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_true fact1357) (dec_false fact1358) (dec_false fact1359) (dec_true fact1360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow673 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1361, realises673⟩
-- 00001000000000000001001: closed-extension(product(two-limit-sequence, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness675 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises675 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4718608 : Nat).testBit i.val) :=
  Core.mk_realises 4718608 (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_true fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow675 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1385, realises675⟩
-- 00000000100000000001001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness682 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1387, fact1388, fact1389, fact1390, fact1392, fact1394, fact1396, fact1398, fact1400, fact1402, fact1404, fact1406, fact1408, fact1410, fact1412, fact1413, fact1414, fact1415, fact1416, fact1419, fact1421, fact1423, fact1425⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises682 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  Core.mk_realises 4718848 (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1392) (dec_false fact1394) (dec_false fact1396) (dec_false fact1398) (dec_true fact1400) (dec_false fact1402) (dec_false fact1404) (dec_false fact1406) (dec_false fact1408) (dec_false fact1410) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_true fact1419) (dec_false fact1421) (dec_false fact1423) (dec_true fact1425)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow682 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1427, realises682⟩
-- 00001000100000000001001: closed-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness683 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises683 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  Core.mk_realises 4718864 (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_true fact1447) (dec_false fact1448) (dec_false fact1449) (dec_true fact1450)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow683 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact1451, realises683⟩
-- 00000000000010000001001: closed-extension(open-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness684 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1452, fact1454, fact1456, fact1460, fact1453, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1455, fact1471, fact1478, fact1479, fact1480, fact1476, fact1481, fact1482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises684 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4722688 : Nat).testBit i.val) :=
  Core.mk_realises 4722688 (dec_false fact1452) (dec_false fact1454) (dec_false fact1456) (dec_false fact1460) (dec_false fact1453) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_true fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1455) (dec_false fact1471) (dec_false fact1478) (dec_false fact1479) (dec_true fact1480) (dec_false fact1476) (dec_false fact1481) (dec_true fact1482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow684 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1483, realises684⟩
-- 00001000000010000001001: closed-extension(open-extension(product(two-limit-sequence, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness686 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1484, fact1485, fact1487, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1486, fact1503, fact1510, fact1511, fact1512, fact1508, fact1513, fact1514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises686 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4722704 : Nat).testBit i.val) :=
  Core.mk_realises 4722704 (dec_false fact1484) (dec_false fact1485) (dec_false fact1487) (dec_false fact1491) (dec_true fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_true fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1486) (dec_false fact1503) (dec_false fact1510) (dec_false fact1511) (dec_true fact1512) (dec_false fact1508) (dec_false fact1513) (dec_true fact1514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow686 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1515, realises686⟩
-- 00000000100010000001001: open-extension(sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness693 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact1516, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises693 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  Core.mk_realises 4722944 (dec_false fact1516) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_true fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_true fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_true fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow693 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact1541, realises693⟩
-- 00001000100010000001001: closed-extension(open-extension(sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness694 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact1542, fact1543, fact1545, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1544, fact1561, fact1568, fact1569, fact1570, fact1566, fact1571, fact1572⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises694 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  Core.mk_realises 4722960 (dec_false fact1542) (dec_false fact1543) (dec_false fact1545) (dec_false fact1549) (dec_true fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_true fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_true fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1544) (dec_false fact1561) (dec_false fact1568) (dec_false fact1569) (dec_true fact1570) (dec_false fact1566) (dec_false fact1571) (dec_true fact1572)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow694 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact1573, realises694⟩
-- 00001000000000010001001: closed-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness705 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises705 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  Core.mk_realises 4751376 (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_true fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_true fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_true fact1593) (dec_false fact1594) (dec_false fact1595) (dec_true fact1596)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow705 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1597, realises705⟩
-- 11111110000000010001001: sum(arens-space, irregular-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness713 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) := ⟨fact1600, fact1604, fact1606, fact1607, fact1609, fact1611, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1623, fact1624, fact1629, fact1630, fact1633, fact1634, fact1635, fact1637⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises713 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)) = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  Core.mk_realises 4751487 (dec_true fact1600) (dec_true fact1604) (dec_true fact1606) (dec_true fact1607) (dec_true fact1609) (dec_true fact1611) (dec_true fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_true fact1623) (dec_false fact1624) (dec_false fact1629) (dec_false fact1630) (dec_true fact1633) (dec_false fact1634) (dec_false fact1635) (dec_true fact1637)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow713 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)), inferInstance, fact1639, realises713⟩
-- 00000000100000010001001: sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness714 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1386, fact1640, fact1641, fact1642, fact1391, fact1393, fact1395, fact1397, fact1399, fact1401, fact1403, fact1405, fact1407, fact1409, fact1411, fact1643, fact1644, fact1645, fact1646, fact1418, fact1420, fact1422, fact1424⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises714 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  Core.mk_realises 4751616 (dec_false fact1386) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1391) (dec_false fact1393) (dec_false fact1395) (dec_false fact1397) (dec_true fact1399) (dec_false fact1401) (dec_false fact1403) (dec_false fact1405) (dec_false fact1407) (dec_false fact1409) (dec_false fact1411) (dec_true fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_true fact1418) (dec_false fact1420) (dec_false fact1422) (dec_true fact1424)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow714 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1426, realises714⟩
-- 00001000100000010001001: closed-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness715 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) := ⟨Shared02.fact151, Shared02.fact154, Shared02.fact138, Shared02.fact155, fact1647, Shared02.fact156, Shared02.fact149, Shared02.fact119, Shared02.fact144, Shared02.fact124, Shared02.fact126, Shared02.fact133, Shared02.fact130, Shared02.fact139, Shared02.fact132, Shared02.fact128, Shared02.fact141, Shared02.fact157, Shared02.fact135, fact1417, Shared02.fact136, Shared02.fact146, Shared02.fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises715 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  Core.mk_realises 4751632 (dec_false Shared02.fact151) (dec_false Shared02.fact154) (dec_false Shared02.fact138) (dec_false Shared02.fact155) (dec_true fact1647) (dec_false Shared02.fact156) (dec_false Shared02.fact149) (dec_false Shared02.fact119) (dec_true Shared02.fact144) (dec_false Shared02.fact124) (dec_false Shared02.fact126) (dec_false Shared02.fact133) (dec_false Shared02.fact130) (dec_false Shared02.fact139) (dec_false Shared02.fact132) (dec_true Shared02.fact128) (dec_false Shared02.fact141) (dec_false Shared02.fact157) (dec_false Shared02.fact135) (dec_true fact1417) (dec_false Shared02.fact136) (dec_false Shared02.fact146) (dec_true Shared02.fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow715 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared02.fact153, realises715⟩
-- 00001000000010010001001: closed-extension(open-extension(sum(rationals, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness718 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1648, fact1649, fact1651, fact1655, fact1656, fact1650, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1674, fact1675, fact1676, fact1672, fact1677, fact1678⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises718 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  Core.mk_realises 4755472 (dec_false fact1648) (dec_false fact1649) (dec_false fact1651) (dec_false fact1655) (dec_true fact1656) (dec_false fact1650) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_true fact1663) (dec_false fact1664) (dec_false fact1665) (dec_true fact1666) (dec_false fact1667) (dec_false fact1674) (dec_false fact1675) (dec_true fact1676) (dec_false fact1672) (dec_false fact1677) (dec_true fact1678)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow718 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1679, realises718⟩
-- 00000000100010010001001: open-extension(sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness726 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1680, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises726 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  Core.mk_realises 4755712 (dec_false fact1680) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_true fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_true fact1694) (dec_false fact1695) (dec_false fact1696) (dec_true fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_true fact1701) (dec_false fact1702) (dec_false fact1703) (dec_true fact1704)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow726 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1705, realises726⟩
-- 00001000100010010001001: closed-extension(open-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness727 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1706, fact1707, fact1709, fact1713, fact1714, fact1708, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1732, fact1733, fact1734, fact1730, fact1735, fact1736⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises727 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  Core.mk_realises 4755728 (dec_false fact1706) (dec_false fact1707) (dec_false fact1709) (dec_false fact1713) (dec_true fact1714) (dec_false fact1708) (dec_false fact1715) (dec_false fact1716) (dec_true fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_true fact1721) (dec_false fact1722) (dec_false fact1723) (dec_true fact1724) (dec_false fact1725) (dec_false fact1732) (dec_false fact1733) (dec_true fact1734) (dec_false fact1730) (dec_false fact1735) (dec_true fact1736)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow727 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1737, realises727⟩
-- 00000000000100000000101: closed-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness748 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises748 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  Core.mk_realises 5244928 (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_true fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_true fact1758) (dec_false fact1759) (dec_true fact1760)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow748 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1761, realises748⟩
-- 00000000000110000000101: closed-extension(open-extension(sum(long-ray, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness755 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1762, fact1764, fact1766, fact1770, fact1763, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1765, fact1781, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises755 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  Core.mk_realises 5249024 (dec_false fact1762) (dec_false fact1764) (dec_false fact1766) (dec_false fact1770) (dec_false fact1763) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_false fact1775) (dec_false fact1776) (dec_true fact1777) (dec_true fact1778) (dec_false fact1779) (dec_false fact1780) (dec_false fact1765) (dec_false fact1781) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_true fact1794) (dec_false fact1795) (dec_true fact1796)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow755 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1797, realises755⟩
-- 00000000000100010000101: closed-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness817 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises817 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  Core.mk_realises 5277696 (dec_false fact1798) (dec_false fact1799) (dec_false fact1800) (dec_false fact1801) (dec_false fact1802) (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_true fact1809) (dec_false fact1810) (dec_false fact1811) (dec_false fact1812) (dec_true fact1813) (dec_false fact1814) (dec_false fact1815) (dec_false fact1816) (dec_false fact1817) (dec_true fact1818) (dec_false fact1819) (dec_true fact1820)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow817 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1821, realises817⟩
-- 00000000000110010000101: closed-extension(open-extension(sum(long-ray, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness824 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1822, fact1824, fact1826, fact1830, fact1823, fact1825, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837, fact1838, fact1839, fact1840, fact1841, fact1850, fact1851, fact1852, fact1853, fact1854, fact1855⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises824 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  Core.mk_realises 5281792 (dec_false fact1822) (dec_false fact1824) (dec_false fact1826) (dec_false fact1830) (dec_false fact1823) (dec_false fact1825) (dec_false fact1831) (dec_false fact1832) (dec_false fact1833) (dec_false fact1834) (dec_false fact1835) (dec_true fact1836) (dec_true fact1837) (dec_false fact1838) (dec_false fact1839) (dec_true fact1840) (dec_false fact1841) (dec_false fact1850) (dec_false fact1851) (dec_false fact1852) (dec_true fact1853) (dec_false fact1854) (dec_true fact1855)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow824 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1856, realises824⟩
-- 00000000000100000000111: closed-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness895 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1857, fact1858, fact1859, fact1860, fact1861, fact1862, fact1863, fact1864, fact1865, fact1866, fact1867, fact1868, fact1869, fact1870, fact1871, fact1872, fact1873, fact1874, fact1875, fact1876, fact1877, fact1878, fact1879⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises895 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  Core.mk_realises 7342080 (dec_false fact1857) (dec_false fact1858) (dec_false fact1859) (dec_false fact1860) (dec_false fact1861) (dec_false fact1862) (dec_false fact1863) (dec_false fact1864) (dec_false fact1865) (dec_false fact1866) (dec_false fact1867) (dec_true fact1868) (dec_false fact1869) (dec_false fact1870) (dec_false fact1871) (dec_false fact1872) (dec_false fact1873) (dec_false fact1874) (dec_false fact1875) (dec_false fact1876) (dec_true fact1877) (dec_true fact1878) (dec_true fact1879)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow895 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1880, realises895⟩
-- 00000000000110000000111: closed-extension(open-extension(product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness902 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1881, fact1883, fact1885, fact1889, fact1882, fact1890, fact1891, fact1892, fact1893, fact1894, fact1895, fact1896, fact1897, fact1898, fact1899, fact1884, fact1900, fact1903, fact1904, fact1905, fact1906, fact1907, fact1908⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises902 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  Core.mk_realises 7346176 (dec_false fact1881) (dec_false fact1883) (dec_false fact1885) (dec_false fact1889) (dec_false fact1882) (dec_false fact1890) (dec_false fact1891) (dec_false fact1892) (dec_false fact1893) (dec_false fact1894) (dec_false fact1895) (dec_true fact1896) (dec_true fact1897) (dec_false fact1898) (dec_false fact1899) (dec_false fact1884) (dec_false fact1900) (dec_false fact1903) (dec_false fact1904) (dec_false fact1905) (dec_true fact1906) (dec_true fact1907) (dec_true fact1908)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow902 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1909, realises902⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1910, fact1911, fact1912, fact1913, fact1914, fact1915, fact1916, fact1917, fact1918, fact1919, fact1920, fact1921, fact1922, fact1923, fact1924, fact1925, fact1926, fact1927, fact1928, fact1929, fact1930, fact1931, fact1932⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1910) (dec_false fact1911) (dec_false fact1912) (dec_false fact1913) (dec_true fact1914) (dec_false fact1915) (dec_false fact1916) (dec_false fact1917) (dec_false fact1918) (dec_false fact1919) (dec_false fact1920) (dec_false fact1921) (dec_false fact1922) (dec_false fact1923) (dec_false fact1924) (dec_true fact1925) (dec_false fact1926) (dec_false fact1927) (dec_false fact1928) (dec_false fact1929) (dec_true fact1930) (dec_true fact1931) (dec_true fact1932)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1933, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1934, fact1935, fact1936, fact1937, fact1938, fact1939, fact1940, fact1941, fact1942, fact1943, fact1944, fact1945, fact1946, fact1947, fact1948, fact1949, fact1950, fact1951, fact1952, fact1953, fact1954, fact1955, fact1956⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1934) (dec_false fact1935) (dec_false fact1936) (dec_false fact1937) (dec_true fact1938) (dec_false fact1939) (dec_false fact1940) (dec_false fact1941) (dec_false fact1942) (dec_false fact1943) (dec_false fact1944) (dec_false fact1945) (dec_false fact1946) (dec_false fact1947) (dec_false fact1948) (dec_true fact1949) (dec_false fact1950) (dec_false fact1951) (dec_false fact1952) (dec_false fact1953) (dec_true fact1954) (dec_true fact1955) (dec_true fact1956)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1957, realises954⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1958, fact1959, fact1960, fact1961, fact1962, fact1963, fact1964, fact1965, fact1966, fact1967, fact1968, fact1969, fact1970, fact1971, fact1972, fact1973, fact1974, fact1975, fact1976, fact1977, fact1978, fact1979, fact1980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1958) (dec_false fact1959) (dec_false fact1960) (dec_false fact1961) (dec_true fact1962) (dec_true fact1963) (dec_true fact1964) (dec_false fact1965) (dec_false fact1966) (dec_false fact1967) (dec_false fact1968) (dec_false fact1969) (dec_false fact1970) (dec_false fact1971) (dec_false fact1972) (dec_true fact1973) (dec_false fact1974) (dec_false fact1975) (dec_false fact1976) (dec_false fact1977) (dec_true fact1978) (dec_true fact1979) (dec_true fact1980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1981, realises955⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨Shared01.fact693, Shared01.fact683, Shared01.fact673, Shared01.fact666, Shared01.fact686, Shared01.fact696, Shared01.fact681, Shared01.fact665, Shared01.fact694, Shared01.fact671, Shared01.fact670, Shared01.fact682, Shared01.fact677, Shared01.fact669, Shared01.fact678, Shared01.fact674, Shared01.fact692, Shared01.fact697, Shared01.fact688, Shared01.fact685, Shared01.fact690, Shared01.fact689, Shared01.fact672⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true Shared01.fact693) (dec_true Shared01.fact683) (dec_true Shared01.fact673) (dec_true Shared01.fact666) (dec_true Shared01.fact686) (dec_true Shared01.fact696) (dec_true Shared01.fact681) (dec_false Shared01.fact665) (dec_false Shared01.fact694) (dec_false Shared01.fact671) (dec_false Shared01.fact670) (dec_false Shared01.fact682) (dec_false Shared01.fact677) (dec_false Shared01.fact669) (dec_false Shared01.fact678) (dec_true Shared01.fact674) (dec_false Shared01.fact692) (dec_false Shared01.fact697) (dec_false Shared01.fact688) (dec_false Shared01.fact685) (dec_true Shared01.fact690) (dec_true Shared01.fact689) (dec_true Shared01.fact672)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, Shared01.fact695, realises957⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1982, fact1983, fact1985, fact1989, fact1990, fact1984, fact1991, fact1992, fact1993, fact1994, fact1995, fact1996, fact1997, fact1998, fact1999, fact2000, fact2001, fact2004, fact2005, fact2006, fact2007, fact2008, fact2009⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1982) (dec_false fact1983) (dec_false fact1985) (dec_false fact1989) (dec_true fact1990) (dec_false fact1984) (dec_false fact1991) (dec_false fact1992) (dec_false fact1993) (dec_false fact1994) (dec_false fact1995) (dec_false fact1996) (dec_true fact1997) (dec_false fact1998) (dec_false fact1999) (dec_true fact2000) (dec_false fact2001) (dec_false fact2004) (dec_false fact2005) (dec_false fact2006) (dec_true fact2007) (dec_true fact2008) (dec_true fact2009)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact2010, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact2011, fact2019, fact2021, fact2018, fact2022, fact2020, fact2023, fact2024, fact2025, fact2026, fact2027, fact2028, fact2029, fact2030, fact2031, fact2013, fact2032, fact2035, fact2036, fact2037, fact2012, fact2038, fact2014⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact2011) (dec_false fact2019) (dec_false fact2021) (dec_false fact2018) (dec_true fact2022) (dec_false fact2020) (dec_false fact2023) (dec_false fact2024) (dec_false fact2025) (dec_false fact2026) (dec_false fact2027) (dec_false fact2028) (dec_true fact2029) (dec_false fact2030) (dec_false fact2031) (dec_true fact2013) (dec_false fact2032) (dec_false fact2035) (dec_false fact2036) (dec_false fact2037) (dec_true fact2012) (dec_true fact2038) (dec_true fact2014)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact2039, realises962⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact2040, fact2042, fact2043, fact2044, fact2045, fact2046, fact2047, fact2048, fact2049, fact2050, fact2051, fact2052, fact2053, fact2054, fact2055, fact2056, fact2057, fact2058, fact2059, fact2060, fact2061, fact2062, fact2063⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact2040) (dec_false fact2042) (dec_false fact2043) (dec_false fact2044) (dec_true fact2045) (dec_true fact2046) (dec_true fact2047) (dec_false fact2048) (dec_false fact2049) (dec_false fact2050) (dec_false fact2051) (dec_false fact2052) (dec_true fact2053) (dec_false fact2054) (dec_false fact2055) (dec_true fact2056) (dec_false fact2057) (dec_false fact2058) (dec_false fact2059) (dec_false fact2060) (dec_true fact2061) (dec_true fact2062) (dec_true fact2063)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact2064, realises963⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact2065, fact2066, fact2067, fact2068, fact2069, fact2070, fact2071, fact2072, fact2073, fact2074, fact2075, fact2076, fact2077, fact2078, fact2079, fact2080, fact2081, fact2082, fact2083, fact2084, fact2085, fact2086, fact2087⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact2065) (dec_false fact2066) (dec_false fact2067) (dec_false fact2068) (dec_true fact2069) (dec_true fact2070) (dec_true fact2071) (dec_false fact2072) (dec_false fact2073) (dec_false fact2074) (dec_false fact2075) (dec_false fact2076) (dec_true fact2077) (dec_false fact2078) (dec_false fact2079) (dec_true fact2080) (dec_false fact2081) (dec_false fact2082) (dec_false fact2083) (dec_false fact2084) (dec_true fact2085) (dec_true fact2086) (dec_true fact2087)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact2088, realises964⟩
-- 11111110000000010001111: irregular-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1064 : (TopologyByExample.TDSpace TopologyByExample.IrregularLattice) ∧ (T1Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.KCSpace TopologyByExample.IrregularLattice) ∧ (T2Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.DSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.SoberSpace TopologyByExample.IrregularLattice) ∧ (¬(AlexandrovDiscrete TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(CompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(LocallyCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(PrespectralSpace TopologyByExample.IrregularLattice)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice)) ∧ (¬(Finite TopologyByExample.IrregularLattice)) ∧ (Countable TopologyByExample.IrregularLattice) ∧ (FirstCountableTopology TopologyByExample.IrregularLattice) ∧ (SecondCountableTopology TopologyByExample.IrregularLattice) ∧ (BaireSpace TopologyByExample.IrregularLattice) := ⟨fact1599, fact1603, fact1605, fact1602, fact1608, fact1610, fact1612, fact2091, fact2095, fact2097, fact2096, fact2098, fact2101, fact2094, fact2102, fact1622, fact2103, fact1628, fact2104, fact1632, fact2092, fact1631, fact1636⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1064 : Core.studyRow (TopologyByExample.IrregularLattice) = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  Core.mk_realises 7897215 (dec_true fact1599) (dec_true fact1603) (dec_true fact1605) (dec_true fact1602) (dec_true fact1608) (dec_true fact1610) (dec_true fact1612) (dec_false fact2091) (dec_false fact2095) (dec_false fact2097) (dec_false fact2096) (dec_false fact2098) (dec_false fact2101) (dec_false fact2094) (dec_false fact2102) (dec_true fact1622) (dec_false fact2103) (dec_false fact1628) (dec_false fact2104) (dec_true fact1632) (dec_true fact2092) (dec_true fact1631) (dec_true fact1636)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1064 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IrregularLattice), inferInstance, fact1638, realises1064⟩
-- 00001100100000000001000: jia-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1257 : (¬(TopologyByExample.TDSpace TopologyByExample.JiaDcpo)) ∧ (¬(T1Space TopologyByExample.JiaDcpo)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JiaDcpo)) ∧ (¬(T2Space TopologyByExample.JiaDcpo)) ∧ (TopologyByExample.DSpace TopologyByExample.JiaDcpo) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.JiaDcpo) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JiaDcpo)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JiaDcpo)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JiaDcpo) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JiaDcpo)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JiaDcpo)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JiaDcpo)) ∧ (¬(CompactSpace TopologyByExample.JiaDcpo)) ∧ (¬(LocallyCompactSpace TopologyByExample.JiaDcpo)) ∧ (¬(PrespectralSpace TopologyByExample.JiaDcpo)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.JiaDcpo)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JiaDcpo)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JiaDcpo)) ∧ (¬(Finite TopologyByExample.JiaDcpo)) ∧ (Countable TopologyByExample.JiaDcpo) ∧ (¬(FirstCountableTopology TopologyByExample.JiaDcpo)) ∧ (¬(SecondCountableTopology TopologyByExample.JiaDcpo)) ∧ (¬(BaireSpace TopologyByExample.JiaDcpo)) := ⟨fact2111, fact2112, fact2114, fact2115, fact2116, fact2107, fact2108, fact2110, fact2105, fact2120, fact2119, fact2121, fact2122, fact2118, fact2123, fact2113, fact2124, fact2128, fact2129, fact2130, fact2109, fact2131, fact2117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1257 : Core.studyRow (TopologyByExample.JiaDcpo) = (fun i ↦ (524592 : Nat).testBit i.val) :=
  Core.mk_realises 524592 (dec_false fact2111) (dec_false fact2112) (dec_false fact2114) (dec_false fact2115) (dec_true fact2116) (dec_true fact2107) (dec_false fact2108) (dec_false fact2110) (dec_true fact2105) (dec_false fact2120) (dec_false fact2119) (dec_false fact2121) (dec_false fact2122) (dec_false fact2118) (dec_false fact2123) (dec_false fact2113) (dec_false fact2124) (dec_false fact2128) (dec_false fact2129) (dec_true fact2130) (dec_false fact2109) (dec_false fact2131) (dec_false fact2117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JiaDcpo), inferInstance, fact2106, realises1257⟩
-- 00001100100010000001000: open-extension(jia-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1258 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) := ⟨fact2132, fact2134, fact2135, fact2136, fact2137, fact2138, fact2139, fact2140, fact2141, fact2142, fact2143, fact2144, fact2145, fact2146, fact2147, fact2148, fact2149, fact2150, fact2151, fact2152, fact2153, fact2154, fact2155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1258 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)) = (fun i ↦ (528688 : Nat).testBit i.val) :=
  Core.mk_realises 528688 (dec_false fact2132) (dec_false fact2134) (dec_false fact2135) (dec_false fact2136) (dec_true fact2137) (dec_true fact2138) (dec_false fact2139) (dec_false fact2140) (dec_true fact2141) (dec_false fact2142) (dec_false fact2143) (dec_false fact2144) (dec_true fact2145) (dec_false fact2146) (dec_false fact2147) (dec_false fact2148) (dec_false fact2149) (dec_false fact2150) (dec_false fact2151) (dec_true fact2152) (dec_false fact2153) (dec_false fact2154) (dec_false fact2155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)), inferInstance, fact2156, realises1258⟩
-- 00001100100000000001001: closed-extension(jia-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1259 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) := ⟨fact2157, fact2158, fact2159, fact2160, fact2161, fact2162, fact2163, fact2164, fact2165, fact2166, fact2167, fact2168, fact2169, fact2170, fact2171, fact2172, fact2173, fact2174, fact2175, fact2176, fact2177, fact2178, fact2179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1259 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)) = (fun i ↦ (4718896 : Nat).testBit i.val) :=
  Core.mk_realises 4718896 (dec_false fact2157) (dec_false fact2158) (dec_false fact2159) (dec_false fact2160) (dec_true fact2161) (dec_true fact2162) (dec_false fact2163) (dec_false fact2164) (dec_true fact2165) (dec_false fact2166) (dec_false fact2167) (dec_false fact2168) (dec_false fact2169) (dec_false fact2170) (dec_false fact2171) (dec_false fact2172) (dec_false fact2173) (dec_false fact2174) (dec_false fact2175) (dec_true fact2176) (dec_false fact2177) (dec_false fact2178) (dec_true fact2179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1259 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)), inferInstance, fact2180, realises1259⟩
-- 00001100100010000001001: open-extension(closed-extension(jia-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1260 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) := ⟨fact2181, fact2182, fact2184, fact2189, fact2190, fact2191, fact2192, fact2193, fact2194, fact2195, fact2196, fact2197, fact2198, fact2199, fact2200, fact2183, fact2201, fact2207, fact2208, fact2209, fact2210, fact2206, fact2211⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1260 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) = (fun i ↦ (4722992 : Nat).testBit i.val) :=
  Core.mk_realises 4722992 (dec_false fact2181) (dec_false fact2182) (dec_false fact2184) (dec_false fact2189) (dec_true fact2190) (dec_true fact2191) (dec_false fact2192) (dec_false fact2193) (dec_true fact2194) (dec_false fact2195) (dec_false fact2196) (dec_false fact2197) (dec_true fact2198) (dec_false fact2199) (dec_false fact2200) (dec_false fact2183) (dec_false fact2201) (dec_false fact2207) (dec_false fact2208) (dec_true fact2209) (dec_false fact2210) (dec_false fact2206) (dec_true fact2211)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1260 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))), inferInstance, fact2212, realises1260⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
