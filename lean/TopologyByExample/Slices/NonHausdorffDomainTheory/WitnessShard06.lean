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
  propLogic21 _ _ _ Shared03.fact590 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(T1Space (sp72)) :=
  have _h8 : Nonempty TopologyByExample.Telophase := condition0
  have _h9 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact592 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp72)) :=
  have _h12 : Nonempty TopologyByExample.Telophase := condition0
  have _h13 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic86 _ _ _ Shared03.fact586 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(T2Space (sp72)) :=
  have _h16 : Nonempty TopologyByExample.Telophase := condition0
  have _h17 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact593 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : TopologyByExample.DSpace (sp72) :=
  propLogic23 _ _ _ Shared03.fact1270 Shared03.fact583 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(TopologyByExample.WellFilteredSpace (sp72)) :=
  have _h22 : Nonempty TopologyByExample.Telophase := condition0
  have _h23 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic27 _ _ _ _ _ Shared03.fact585 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : ¬(TopologyByExample.SoberSpace (sp72)) :=
  have _h26 : Nonempty TopologyByExample.Telophase := condition0
  have _h27 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact589 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp72)) :=
  have _h30 : Nonempty TopologyByExample.Telophase := condition0
  have _h31 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact572 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  have _h34 : Nonempty TopologyByExample.Telophase := condition0
  have _h35 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic87 _ _ _ _ _ Shared03.fact1314 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp72)) :=
  have _h38 : Nonempty TopologyByExample.Telophase := condition0
  have _h39 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact576 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(TopologyByExample.CSpace (sp72)) :=
  have _h42 : Nonempty TopologyByExample.Telophase := condition0
  have _h43 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact575 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  have _h46 : Nonempty TopologyByExample.Telophase := condition0
  have _h47 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact580 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact14 : ¬(CompactSpace (sp72)) :=
  have _h50 : Nonempty TopologyByExample.Telophase := condition0
  have _h51 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact579 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact15 : ¬(LocallyCompactSpace (sp72)) :=
  have _h54 : Nonempty TopologyByExample.Telophase := condition0
  have _h55 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic86 _ _ _ Shared03.fact581 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact16 : ¬(PrespectralSpace (sp72)) :=
  have _h58 : Nonempty TopologyByExample.Telophase := condition0
  have _h59 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact582 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp72)) :=
  have _h62 : Nonempty TopologyByExample.Telophase := condition0
  have _h63 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic22 _ _ _ _ _ Shared03.fact1295 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact18 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  have _h66 : Nonempty TopologyByExample.Telophase := condition0
  have _h67 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact587 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp72)) :=
  have _h70 : Nonempty TopologyByExample.Telophase := condition0
  have _h71 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact595 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact20 : ¬(Finite (sp72)) :=
  have _h74 : Nonempty TopologyByExample.Telophase := condition0
  have _h75 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact584 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact21 : ¬(Countable (sp72)) :=
  have _h78 : Nonempty TopologyByExample.Telophase := condition0
  have _h79 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic24 _ _ _ Shared03.fact1304 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact22 : ¬(FirstCountableTopology (sp72)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition0
  propLogic25 _ _ Shared03.fact571 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : ¬(SecondCountableTopology (sp72)) :=
  have _h85 : Nonempty TopologyByExample.Telophase := condition0
  propLogic25 _ _ Shared03.fact574 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(BaireSpace (sp72)) :=
  have _h88 : Nonempty TopologyByExample.Telophase := condition0
  have _h89 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic114 _ _ _ _ _ _ _ Shared03.fact577 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact25 : T0Space (sp72) :=
  propLogic23 _ _ _ Shared03.fact1283 Shared03.fact591 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact26 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic37 _ _ _ Shared02.fact1857 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact27 : ¬(T1Space (sp34)) :=
  propLogic37 _ _ _ Shared01.fact1371 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic37 _ _ _ Shared00.fact1380 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact29 : ¬(T2Space (sp34)) :=
  propLogic37 _ _ _ Shared00.fact1384 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact30 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic37 _ _ _ Shared03.fact773 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic37 _ _ _ Shared03.fact797 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic37 _ _ _ Shared03.fact798 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact33 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic37 _ _ _ Shared02.fact1822 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact34 : TopologyByExample.ScottTopologySpace (sp68) :=
  propLogic88 _ _ _ Shared03.fact588 Shared03.fact787 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact35 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic43 _ _ _ Shared03.fact783 fact34 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact36 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic37 _ _ _ Shared02.fact1825 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact37 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact575 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact38 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic41 _ _ _ fact37 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact39 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact580 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact40 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic41 _ _ _ fact39 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact41 : ¬(CompactSpace (sp34)) :=
  propLogic37 _ _ _ Shared02.fact1832 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact42 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact581 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact43 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic41 _ _ _ fact42 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact44 : ¬(PrespectralSpace (sp34)) :=
  propLogic37 _ _ _ Shared02.fact1824 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact45 : ¬(TopologyByExample.CoherentSpace (sp68)) :=
  propLogic34 _ _ _ Shared03.fact768 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact46 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic41 _ _ _ fact45 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact47 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic37 _ _ _ Shared00.fact1381 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact48 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic37 _ _ _ Shared00.fact1385 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact49 : ¬(Finite (sp34)) :=
  propLogic37 _ _ _ Shared00.fact1379 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact50 : ¬(Countable (sp34)) :=
  propLogic37 _ _ _ Shared02.fact1821 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact51 : ¬(FirstCountableTopology (sp68)) :=
  propLogic29 _ _ _ Shared03.fact571 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact52 : ¬(FirstCountableTopology (sp34)) :=
  propLogic41 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact53 : ¬(SecondCountableTopology (sp68)) :=
  propLogic29 _ _ _ Shared03.fact574 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact54 : ¬(SecondCountableTopology (sp34)) :=
  propLogic41 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact55 : ¬(BaireSpace (sp34)) :=
  propLogic37 _ _ _ Shared02.fact1865 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact56 : T0Space (sp68) :=
  propLogic88 _ _ _ Shared03.fact591 Shared03.fact802 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact57 : T0Space (sp34) :=
  propLogic43 _ _ _ Shared03.fact796 fact56 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact58 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic24 _ _ _ Shared03.fact590 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact59 : ¬(T1Space (sp52)) :=
  propLogic24 _ _ _ Shared03.fact592 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact60 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic24 _ _ _ Shared03.fact586 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact61 : ¬(T2Space (sp52)) :=
  propLogic24 _ _ _ Shared03.fact593 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact62 : TopologyByExample.DSpace (sp52) :=
  propLogic31 _ _ _ Shared03.fact583 Shared01.fact1290 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic24 _ _ _ Shared03.fact585 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact64 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic24 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact65 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic24 _ _ _ Shared03.fact572 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact66 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic31 _ _ _ Shared03.fact588 Shared03.fact1800 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic24 _ _ _ Shared03.fact576 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact68 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic24 _ _ _ Shared03.fact575 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact69 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic24 _ _ _ Shared03.fact580 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact70 : ¬(CompactSpace (sp52)) :=
  propLogic24 _ _ _ Shared03.fact579 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact71 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic24 _ _ _ Shared03.fact581 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact72 : ¬(PrespectralSpace (sp52)) :=
  propLogic24 _ _ _ Shared03.fact582 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact73 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic21 _ _ _ Shared03.fact1790 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic24 _ _ _ Shared03.fact587 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic24 _ _ _ Shared03.fact595 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact76 : ¬(Finite (sp52)) :=
  propLogic24 _ _ _ Shared03.fact584 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact77 : ¬(Countable (sp52)) :=
  propLogic21 _ _ _ Shared02.fact1627 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact78 : ¬(FirstCountableTopology (sp52)) :=
  propLogic24 _ _ _ Shared03.fact571 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact79 : ¬(SecondCountableTopology (sp52)) :=
  propLogic24 _ _ _ Shared03.fact574 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact80 : ¬(BaireSpace (sp52)) :=
  propLogic24 _ _ _ Shared03.fact577 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact81 : T0Space (sp52) :=
  propLogic31 _ _ _ Shared03.fact591 Shared03.fact1804 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition82 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h208 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h208
private theorem fact83 : ¬(TopologyByExample.TDSpace (sp71)) :=
  have _h207 : Nonempty TopologyByExample.Telophase := condition0
  have _h209 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic21 _ _ _ Shared03.fact569 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact84 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic21 _ _ _ fact83 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact85 : ¬(T1Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic12 _ _ Shared03.fact563 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact86 : ¬(T1Space (sp71)) :=
  have _h216 : Nonempty TopologyByExample.Telophase := condition0
  have _h217 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic21 _ _ _ fact85 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact87 : ¬(T1Space (sp41)) :=
  propLogic21 _ _ _ fact86 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact88 : ¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ Shared03.fact570 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact89 : ¬(TopologyByExample.KCSpace (sp71)) :=
  have _h224 : Nonempty TopologyByExample.Telophase := condition0
  have _h225 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic86 _ _ _ fact88 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact90 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic21 _ _ _ fact89 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact91 : ¬(T2Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic12 _ _ fact85 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact92 : ¬(T2Space (sp71)) :=
  have _h232 : Nonempty TopologyByExample.Telophase := condition0
  have _h233 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic21 _ _ _ fact91 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact93 : ¬(T2Space (sp41)) :=
  propLogic21 _ _ _ fact92 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact94 : ¬(TopologyByExample.DSpace (sp71)) :=
  have _h238 : Nonempty TopologyByExample.Telophase := condition0
  have _h239 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic21 _ _ _ Shared03.fact563 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact95 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic21 _ _ _ fact94 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact96 : ¬(TopologyByExample.WellFilteredSpace (sp71)) :=
  have _h244 : Nonempty TopologyByExample.Telophase := condition0
  have _h245 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic27 _ _ _ _ _ Shared03.fact570 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact97 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic21 _ _ _ fact96 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact98 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  have _h250 : Nonempty TopologyByExample.Telophase := condition0
  have _h251 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic21 _ _ _ Shared03.fact568 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact99 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic21 _ _ _ fact98 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact100 : ¬(AlexandrovDiscrete (sp71)) :=
  have _h256 : Nonempty TopologyByExample.Telophase := condition0
  have _h257 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic21 _ _ _ Shared03.fact555 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact101 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic21 _ _ _ fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact102 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  have _h262 : Nonempty TopologyByExample.Telophase := condition0
  have _h263 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic27 _ _ _ _ _ Shared03.fact567 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact103 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic21 _ _ _ fact102 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact104 : ¬(TopologyByExample.BSpace (sp71)) :=
  have _h268 : Nonempty TopologyByExample.Telophase := condition0
  have _h269 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic21 _ _ _ Shared03.fact558 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact105 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic21 _ _ _ fact104 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact106 : ¬(TopologyByExample.CSpace (sp71)) :=
  have _h274 : Nonempty TopologyByExample.Telophase := condition0
  have _h275 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic21 _ _ _ Shared03.fact557 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact107 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic21 _ _ _ fact106 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact108 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic23 _ _ _ Shared03.fact1256 Shared03.fact562 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact109 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic31 _ _ _ Shared03.fact314 fact108 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact110 : ¬(CompactSpace (sp71)) :=
  have _h284 : Nonempty TopologyByExample.Telophase := condition0
  have _h285 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic21 _ _ _ Shared03.fact560 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact111 : ¬(CompactSpace (sp41)) :=
  propLogic21 _ _ _ fact110 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact112 : ¬(LocallyCompactSpace (sp71)) :=
  have _h290 : Nonempty TopologyByExample.Telophase := condition0
  have _h291 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic86 _ _ _ Shared03.fact556 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact113 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic21 _ _ _ fact112 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact114 : ¬(PrespectralSpace (sp71)) :=
  have _h296 : Nonempty TopologyByExample.Telophase := condition0
  have _h297 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic21 _ _ _ Shared03.fact561 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact115 : ¬(PrespectralSpace (sp41)) :=
  propLogic21 _ _ _ fact114 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact116 : ¬(TopologyByExample.CoherentSpace (sp71)) :=
  have _h302 : Nonempty TopologyByExample.Telophase := condition0
  have _h303 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic22 _ _ _ _ _ Shared03.fact1295 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact117 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic21 _ _ _ fact116 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact118 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  have _h308 : Nonempty TopologyByExample.Telophase := condition0
  have _h309 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic21 _ _ _ Shared03.fact566 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact119 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic21 _ _ _ fact118 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact120 : ¬(TotallySeparatedSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic12 _ _ fact91 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact121 : ¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic15 _ _ _ Shared03.fact552 fact120 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact122 : ¬(ZeroDimensionalSpace (sp71)) :=
  have _h318 : Nonempty TopologyByExample.Telophase := condition0
  have _h319 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic21 _ _ _ fact121 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic21 _ _ _ fact122 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact124 : ¬(Finite (sp71)) :=
  have _h324 : Nonempty TopologyByExample.Telophase := condition0
  have _h325 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic21 _ _ _ Shared03.fact564 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact125 : ¬(Finite (sp41)) :=
  propLogic21 _ _ _ fact124 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact126 : ¬(Countable (sp71)) :=
  have _h330 : Nonempty TopologyByExample.Telophase := condition0
  have _h331 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic21 _ _ _ Shared03.fact554 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact127 : ¬(Countable (sp41)) :=
  propLogic21 _ _ _ fact126 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact128 : ¬(FirstCountableTopology (sp41)) :=
  propLogic24 _ _ _ Shared03.fact1071 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact129 : ¬(SecondCountableTopology (sp41)) :=
  propLogic24 _ _ _ Shared02.fact1330 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact130 : ¬(BaireSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_baireSpace
private theorem fact131 : ¬(BaireSpace (sp71)) :=
  have _h340 : Nonempty TopologyByExample.Telophase := condition0
  have _h341 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic114 _ _ _ _ _ _ _ fact130 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact132 : ¬(BaireSpace (sp41)) :=
  propLogic21 _ _ _ fact131 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact133 : T0Space (sp71) :=
  propLogic23 _ _ _ Shared03.fact1283 Shared03.fact552 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact134 : T0Space (sp41) :=
  propLogic31 _ _ _ Shared03.fact327 fact133 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact135 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic1 _ _ fact2 («conditional_rule.open-extension-t-d» (X := (sp72)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition136 : Nonempty (sp72) := by
  have h352 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h352
  have h353 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h353
  have h351 : Nonempty (sp72) := inferInstance
  exact h351
private theorem fact137 : ¬(T1Space (sp51)) :=
  have _h354 : Nonempty (sp72) := condition136
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp72)))
private theorem fact138 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h357 : Nonempty (sp72) := condition136
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp72)))
private theorem fact139 : ¬(T2Space (sp51)) :=
  have _h360 : Nonempty (sp72) := condition136
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp72)))
private theorem fact140 : TopologyByExample.DSpace (sp51) :=
  propLogic0 _ _ fact6 («conditional_rule.open-extension-d-space» (X := (sp72)))
private theorem fact141 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic1 _ _ fact7 («conditional_rule.open-extension-well-filtered» (X := (sp72)))
private theorem fact142 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic1 _ _ fact8 («conditional_rule.open-extension-sober» (X := (sp72)))
private theorem fact143 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic1 _ _ fact9 («conditional_rule.open-extension-alexandrov» (X := (sp72)))
private theorem fact144 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic1 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp72)))
private theorem fact145 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic1 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp72)))
private theorem fact146 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic1 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp72)))
private theorem fact147 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic1 _ _ fact13 («conditional_rule.open-extension-core-compact» (X := (sp72)))
private theorem fact148 : CompactSpace (sp51) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp72)))
private theorem fact149 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic1 _ _ fact15 («conditional_rule.open-extension-locally-compact» (X := (sp72)))
private theorem fact150 : ¬(PrespectralSpace (sp51)) :=
  propLogic1 _ _ fact16 («conditional_rule.open-extension-compact-open-basis» (X := (sp72)))
private theorem fact151 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic1 _ _ fact17 («conditional_rule.open-extension-coherent» (X := (sp72)))
private theorem fact152 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic1 _ _ fact18 («conditional_rule.open-extension-noetherian» (X := (sp72)))
private theorem fact153 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h389 : Nonempty (sp72) := condition136
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp72)))
private theorem fact154 : ¬(Finite (sp51)) :=
  propLogic1 _ _ fact20 («conditional_rule.open-extension-finite» (X := (sp72)))
private theorem fact155 : ¬(Countable (sp51)) :=
  propLogic1 _ _ fact21 («conditional_rule.open-extension-countable» (X := (sp72)))
private theorem fact156 : ¬(FirstCountableTopology (sp51)) :=
  propLogic1 _ _ fact22 («conditional_rule.open-extension-first-countable» (X := (sp72)))
private theorem fact157 : ¬(SecondCountableTopology (sp51)) :=
  propLogic1 _ _ fact23 («conditional_rule.open-extension-second-countable» (X := (sp72)))
private theorem fact158 : ¬(BaireSpace (sp51)) :=
  propLogic1 _ _ fact24 («conditional_rule.open-extension-baire» (X := (sp72)))
private theorem fact159 : T0Space (sp51) :=
  propLogic0 _ _ fact25 («conditional_rule.open-extension-t0» (X := (sp72)))
private theorem fact160 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic1 _ _ fact26 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition161 : Nonempty TopologyByExample.RealScottSpace := by
  have h407 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition162 : Nonempty (sp34) := by
  have h408 : Nonempty TopologyByExample.RealScottSpace := condition161
  let : Nonempty TopologyByExample.RealScottSpace := h408
  have h406 : Nonempty (sp34) := inferInstance
  exact h406
private theorem fact163 : ¬(T1Space (sp12)) :=
  have _h409 : Nonempty (sp34) := condition162
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact164 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h412 : Nonempty (sp34) := condition162
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact165 : ¬(T2Space (sp12)) :=
  have _h415 : Nonempty (sp34) := condition162
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact166 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic1 _ _ fact30 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact167 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic1 _ _ fact31 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact168 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic1 _ _ fact32 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact169 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic1 _ _ fact33 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact170 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic0 _ _ fact35 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact171 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic1 _ _ fact36 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact172 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic1 _ _ fact38 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact173 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic1 _ _ fact40 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact174 : CompactSpace (sp12) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact175 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic1 _ _ fact43 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact176 : ¬(PrespectralSpace (sp12)) :=
  propLogic1 _ _ fact44 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact177 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic1 _ _ fact46 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact178 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic1 _ _ fact47 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact179 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h444 : Nonempty (sp34) := condition162
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact180 : ¬(Finite (sp12)) :=
  propLogic1 _ _ fact49 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact181 : ¬(Countable (sp12)) :=
  propLogic1 _ _ fact50 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact182 : ¬(FirstCountableTopology (sp12)) :=
  propLogic1 _ _ fact52 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact183 : ¬(SecondCountableTopology (sp12)) :=
  propLogic1 _ _ fact54 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact184 : ¬(BaireSpace (sp12)) :=
  propLogic1 _ _ fact55 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact185 : T0Space (sp12) :=
  propLogic0 _ _ fact57 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact186 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic1 _ _ fact58 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition187 : Nonempty (sp52) := by
  have h462 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h462
  have h461 : Nonempty (sp52) := inferInstance
  exact h461
private theorem fact188 : ¬(T1Space (sp25)) :=
  have _h463 : Nonempty (sp52) := condition187
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact189 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h466 : Nonempty (sp52) := condition187
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact190 : ¬(T2Space (sp25)) :=
  have _h469 : Nonempty (sp52) := condition187
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact191 : TopologyByExample.DSpace (sp25) :=
  propLogic0 _ _ fact62 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact192 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic1 _ _ fact63 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact193 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic1 _ _ fact64 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact194 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic1 _ _ fact65 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact195 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic0 _ _ fact66 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact196 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic1 _ _ fact67 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact197 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic1 _ _ fact68 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact198 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic1 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact199 : CompactSpace (sp25) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact200 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic1 _ _ fact71 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact201 : ¬(PrespectralSpace (sp25)) :=
  propLogic1 _ _ fact72 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact202 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic1 _ _ fact73 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact203 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic1 _ _ fact74 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact204 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h498 : Nonempty (sp52) := condition187
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact205 : ¬(Finite (sp25)) :=
  propLogic1 _ _ fact76 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact206 : ¬(Countable (sp25)) :=
  propLogic1 _ _ fact77 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact207 : ¬(FirstCountableTopology (sp25)) :=
  propLogic1 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact208 : ¬(SecondCountableTopology (sp25)) :=
  propLogic1 _ _ fact79 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact209 : ¬(BaireSpace (sp25)) :=
  propLogic1 _ _ fact80 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact210 : T0Space (sp25) :=
  propLogic0 _ _ fact81 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact211 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic1 _ _ fact84 («conditional_rule.open-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition212 : Nonempty TopologyByExample.SpecRealSpace := by
  have h516 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition213 : Nonempty (sp41) := by
  have h517 : Nonempty TopologyByExample.SpecRealSpace := condition212
  let : Nonempty TopologyByExample.SpecRealSpace := h517
  have h515 : Nonempty (sp41) := inferInstance
  exact h515
private theorem fact214 : ¬(T1Space (sp18)) :=
  have _h518 : Nonempty (sp41) := condition213
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp41)))
private theorem fact215 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h521 : Nonempty (sp41) := condition213
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp41)))
private theorem fact216 : ¬(T2Space (sp18)) :=
  have _h524 : Nonempty (sp41) := condition213
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp41)))
private theorem fact217 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic1 _ _ fact95 («conditional_rule.open-extension-d-space» (X := (sp41)))
private theorem fact218 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic1 _ _ fact97 («conditional_rule.open-extension-well-filtered» (X := (sp41)))
private theorem fact219 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic1 _ _ fact99 («conditional_rule.open-extension-sober» (X := (sp41)))
private theorem fact220 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic1 _ _ fact101 («conditional_rule.open-extension-alexandrov» (X := (sp41)))
private theorem fact221 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic1 _ _ fact103 («conditional_rule.open-extension-scott» (X := (sp41)))
private theorem fact222 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic1 _ _ fact105 («conditional_rule.open-extension-b-space» (X := (sp41)))
private theorem fact223 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic1 _ _ fact107 («conditional_rule.open-extension-c-space» (X := (sp41)))
private theorem fact224 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic0 _ _ fact109 («conditional_rule.open-extension-core-compact» (X := (sp41)))
private theorem fact225 : CompactSpace (sp18) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp41)))
private theorem fact226 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic1 _ _ fact113 («conditional_rule.open-extension-locally-compact» (X := (sp41)))
private theorem fact227 : ¬(PrespectralSpace (sp18)) :=
  propLogic1 _ _ fact115 («conditional_rule.open-extension-compact-open-basis» (X := (sp41)))
private theorem fact228 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic1 _ _ fact117 («conditional_rule.open-extension-coherent» (X := (sp41)))
private theorem fact229 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic1 _ _ fact119 («conditional_rule.open-extension-noetherian» (X := (sp41)))
private theorem fact230 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h553 : Nonempty (sp41) := condition213
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact231 : ¬(Finite (sp18)) :=
  propLogic1 _ _ fact125 («conditional_rule.open-extension-finite» (X := (sp41)))
private theorem fact232 : ¬(Countable (sp18)) :=
  propLogic1 _ _ fact127 («conditional_rule.open-extension-countable» (X := (sp41)))
private theorem fact233 : ¬(FirstCountableTopology (sp18)) :=
  propLogic1 _ _ fact128 («conditional_rule.open-extension-first-countable» (X := (sp41)))
private theorem fact234 : ¬(SecondCountableTopology (sp18)) :=
  propLogic1 _ _ fact129 («conditional_rule.open-extension-second-countable» (X := (sp41)))
private theorem fact235 : ¬(BaireSpace (sp18)) :=
  propLogic1 _ _ fact132 («conditional_rule.open-extension-baire» (X := (sp41)))
private theorem fact236 : T0Space (sp18) :=
  propLogic0 _ _ fact134 («conditional_rule.open-extension-t0» (X := (sp41)))
private theorem fact237 : ¬(TopologyByExample.TDSpace (sp82)) :=
  propLogic21 _ _ _ Shared03.fact590 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact238 : ¬(T1Space (sp82)) :=
  propLogic21 _ _ _ Shared03.fact592 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact239 : ¬(TopologyByExample.KCSpace (sp82)) :=
  propLogic21 _ _ _ Shared03.fact586 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact240 : ¬(T2Space (sp82)) :=
  propLogic21 _ _ _ Shared03.fact593 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact241 : TopologyByExample.DSpace (sp82) :=
  propLogic31 _ _ _ Shared03.fact855 Shared03.fact583 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact242 : ¬(TopologyByExample.WellFilteredSpace (sp82)) :=
  propLogic21 _ _ _ Shared03.fact585 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact243 : ¬(TopologyByExample.SoberSpace (sp82)) :=
  propLogic21 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact244 : ¬(AlexandrovDiscrete (sp82)) :=
  propLogic21 _ _ _ Shared03.fact572 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact245 : ¬(TopologyByExample.ScottTopologySpace (sp82)) :=
  propLogic24 _ _ _ Shared03.fact865 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact246 : ¬(TopologyByExample.BSpace (sp82)) :=
  propLogic21 _ _ _ Shared03.fact576 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact247 : ¬(TopologyByExample.CSpace (sp82)) :=
  propLogic21 _ _ _ Shared03.fact575 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact248 : ¬(TopologyByExample.CoreCompactSpace (sp82)) :=
  propLogic21 _ _ _ Shared03.fact580 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact249 : ¬(CompactSpace (sp82)) :=
  propLogic21 _ _ _ Shared03.fact579 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact250 : ¬(LocallyCompactSpace (sp82)) :=
  propLogic21 _ _ _ Shared03.fact581 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact251 : ¬(PrespectralSpace (sp82)) :=
  propLogic21 _ _ _ Shared03.fact582 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact252 : TopologyByExample.CoherentSpace (sp82) :=
  propLogic31 _ _ _ Shared03.fact846 Shared03.fact578 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact253 : ¬(TopologicalSpace.NoetherianSpace (sp82)) :=
  propLogic21 _ _ _ Shared03.fact587 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact254 : ¬(ZeroDimensionalSpace (sp82)) :=
  propLogic21 _ _ _ Shared03.fact595 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact255 : ¬(Finite (sp82)) :=
  propLogic21 _ _ _ Shared03.fact584 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact256 : ¬(Countable (sp82)) :=
  propLogic24 _ _ _ Shared03.fact853 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact257 : ¬(FirstCountableTopology (sp82)) :=
  propLogic21 _ _ _ Shared03.fact571 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact258 : ¬(SecondCountableTopology (sp82)) :=
  propLogic21 _ _ _ Shared03.fact574 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact259 : ¬(BaireSpace (sp82)) :=
  propLogic21 _ _ _ Shared03.fact577 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact260 : T0Space (sp82) :=
  propLogic31 _ _ _ Shared03.fact871 Shared03.fact591 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact261 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact590 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact262 : ¬(T1Space (sp66)) :=
  propLogic21 _ _ _ Shared03.fact592 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact263 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact586 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact264 : ¬(T2Space (sp66)) :=
  propLogic21 _ _ _ Shared03.fact593 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact265 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic24 _ _ _ Shared03.fact773 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact266 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact585 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact267 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact268 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic21 _ _ _ Shared03.fact572 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact269 : TopologyByExample.ScottTopologySpace (sp66) :=
  propLogic31 _ _ _ Shared03.fact783 Shared03.fact588 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact270 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact576 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact271 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact575 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact272 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact580 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact273 : ¬(CompactSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact579 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact274 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact581 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact275 : ¬(PrespectralSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact582 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact276 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic31 _ _ _ Shared02.fact946 Shared03.fact578 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact277 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact587 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact278 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact595 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact279 : ¬(Finite (sp66)) :=
  propLogic21 _ _ _ Shared03.fact584 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact280 : ¬(Countable (sp66)) :=
  propLogic24 _ _ _ Shared02.fact1821 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact281 : ¬(FirstCountableTopology (sp66)) :=
  propLogic21 _ _ _ Shared03.fact571 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact282 : ¬(SecondCountableTopology (sp66)) :=
  propLogic21 _ _ _ Shared03.fact574 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact283 : ¬(BaireSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact577 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact284 : T0Space (sp66) :=
  propLogic31 _ _ _ Shared03.fact796 Shared03.fact591 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact285 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic21 _ _ _ Shared03.fact590 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact286 : ¬(T1Space (sp45)) :=
  propLogic24 _ _ _ Shared02.fact692 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact287 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic24 _ _ _ Shared02.fact672 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact288 : ¬(T2Space (sp45)) :=
  propLogic24 _ _ _ Shared02.fact694 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact289 : TopologyByExample.DSpace (sp45) :=
  propLogic31 _ _ _ Shared02.fact660 Shared03.fact583 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact290 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic21 _ _ _ Shared03.fact585 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact291 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic21 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact292 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic21 _ _ _ Shared03.fact572 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact293 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic31 _ _ _ Shared02.fact677 Shared03.fact588 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact294 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic21 _ _ _ Shared03.fact576 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact295 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic21 _ _ _ Shared03.fact575 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact296 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic21 _ _ _ Shared03.fact580 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact297 : ¬(CompactSpace (sp45)) :=
  propLogic21 _ _ _ Shared03.fact579 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact298 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic21 _ _ _ Shared03.fact581 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact299 : ¬(PrespectralSpace (sp45)) :=
  propLogic21 _ _ _ Shared03.fact582 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact300 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic31 _ _ _ Shared02.fact645 Shared03.fact578 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact301 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic24 _ _ _ Shared02.fact661 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact302 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic24 _ _ _ Shared02.fact705 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact303 : ¬(Finite (sp45)) :=
  propLogic24 _ _ _ Shared02.fact662 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact304 : ¬(Countable (sp45)) :=
  propLogic24 _ _ _ Shared02.fact659 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact305 : ¬(FirstCountableTopology (sp45)) :=
  propLogic21 _ _ _ Shared03.fact571 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact306 : ¬(SecondCountableTopology (sp45)) :=
  propLogic24 _ _ _ Shared02.fact679 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact307 : ¬(BaireSpace (sp45)) :=
  propLogic21 _ _ _ Shared03.fact577 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact308 : T0Space (sp45) :=
  propLogic31 _ _ _ Shared02.fact691 Shared03.fact591 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact309 : ¬(TopologyByExample.TDSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact569 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact310 : ¬(T1Space (sp69)) :=
  propLogic21 _ _ _ fact85 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact311 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic21 _ _ _ fact88 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact312 : ¬(T2Space (sp69)) :=
  propLogic21 _ _ _ fact91 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact313 : ¬(TopologyByExample.DSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact563 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact314 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact570 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact315 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact568 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact316 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic21 _ _ _ Shared03.fact555 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact317 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact567 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact318 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact558 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact319 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact557 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact320 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic31 _ _ _ Shared03.fact314 Shared03.fact562 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact321 : ¬(CompactSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact560 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact322 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact556 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact323 : ¬(PrespectralSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact561 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact324 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic31 _ _ _ Shared02.fact1327 Shared03.fact559 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact325 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact566 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact326 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic21 _ _ _ fact121 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact327 : ¬(Finite (sp69)) :=
  propLogic21 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact328 : ¬(Countable (sp69)) :=
  propLogic21 _ _ _ Shared03.fact554 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact329 : ¬(FirstCountableTopology (sp69)) :=
  propLogic24 _ _ _ Shared03.fact1071 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact330 : ¬(SecondCountableTopology (sp69)) :=
  propLogic24 _ _ _ Shared02.fact1330 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact331 : ¬(BaireSpace (sp69)) :=
  propLogic21 _ _ _ fact130 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact332 : T0Space (sp69) :=
  propLogic31 _ _ _ Shared03.fact327 Shared03.fact552 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact333 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic1 _ _ fact237 («conditional_rule.open-extension-t-d» (X := (sp82)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition334 : Nonempty ℝ := by
  have h764 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h764
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition335 : Nonempty (ℝ × ℝ) := by
  have h765 : Nonempty ℝ := condition334
  let : Nonempty ℝ := h765
  have h766 : Nonempty ℝ := condition334
  let : Nonempty ℝ := h766
  have h763 : Nonempty (ℝ × ℝ) := inferInstance
  exact h763
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition336 : Nonempty (sp82) := by
  have h767 : Nonempty (ℝ × ℝ) := condition335
  let : Nonempty (ℝ × ℝ) := h767
  have h762 : Nonempty (sp82) := inferInstance
  exact h762
private theorem fact337 : ¬(T1Space (sp62)) :=
  have _h768 : Nonempty (sp82) := condition336
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp82)))
private theorem fact338 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h771 : Nonempty (sp82) := condition336
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp82)))
private theorem fact339 : ¬(T2Space (sp62)) :=
  have _h774 : Nonempty (sp82) := condition336
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp82)))
private theorem fact340 : TopologyByExample.DSpace (sp62) :=
  propLogic0 _ _ fact241 («conditional_rule.open-extension-d-space» (X := (sp82)))
private theorem fact341 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic1 _ _ fact242 («conditional_rule.open-extension-well-filtered» (X := (sp82)))
private theorem fact342 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic1 _ _ fact243 («conditional_rule.open-extension-sober» (X := (sp82)))
private theorem fact343 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic1 _ _ fact244 («conditional_rule.open-extension-alexandrov» (X := (sp82)))
private theorem fact344 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic1 _ _ fact245 («conditional_rule.open-extension-scott» (X := (sp82)))
private theorem fact345 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic1 _ _ fact246 («conditional_rule.open-extension-b-space» (X := (sp82)))
private theorem fact346 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic1 _ _ fact247 («conditional_rule.open-extension-c-space» (X := (sp82)))
private theorem fact347 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic1 _ _ fact248 («conditional_rule.open-extension-core-compact» (X := (sp82)))
private theorem fact348 : CompactSpace (sp62) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp82)))
private theorem fact349 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic1 _ _ fact250 («conditional_rule.open-extension-locally-compact» (X := (sp82)))
private theorem fact350 : ¬(PrespectralSpace (sp62)) :=
  propLogic1 _ _ fact251 («conditional_rule.open-extension-compact-open-basis» (X := (sp82)))
private theorem fact351 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic0 _ _ fact252 («conditional_rule.open-extension-coherent» (X := (sp82)))
private theorem fact352 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic1 _ _ fact253 («conditional_rule.open-extension-noetherian» (X := (sp82)))
private theorem fact353 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h803 : Nonempty (sp82) := condition336
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp82)))
private theorem fact354 : ¬(Finite (sp62)) :=
  propLogic1 _ _ fact255 («conditional_rule.open-extension-finite» (X := (sp82)))
private theorem fact355 : ¬(Countable (sp62)) :=
  propLogic1 _ _ fact256 («conditional_rule.open-extension-countable» (X := (sp82)))
private theorem fact356 : ¬(FirstCountableTopology (sp62)) :=
  propLogic1 _ _ fact257 («conditional_rule.open-extension-first-countable» (X := (sp82)))
private theorem fact357 : ¬(SecondCountableTopology (sp62)) :=
  propLogic1 _ _ fact258 («conditional_rule.open-extension-second-countable» (X := (sp82)))
private theorem fact358 : ¬(BaireSpace (sp62)) :=
  propLogic1 _ _ fact259 («conditional_rule.open-extension-baire» (X := (sp82)))
private theorem fact359 : T0Space (sp62) :=
  propLogic0 _ _ fact260 («conditional_rule.open-extension-t0» (X := (sp82)))
private theorem fact360 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic1 _ _ fact261 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition361 : Nonempty (sp66) := by
  have h821 : Nonempty TopologyByExample.RealScottSpace := condition161
  let : Nonempty TopologyByExample.RealScottSpace := h821
  have h820 : Nonempty (sp66) := inferInstance
  exact h820
private theorem fact362 : ¬(T1Space (sp40)) :=
  have _h822 : Nonempty (sp66) := condition361
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact363 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h825 : Nonempty (sp66) := condition361
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact364 : ¬(T2Space (sp40)) :=
  have _h828 : Nonempty (sp66) := condition361
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact365 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic1 _ _ fact265 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact366 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic1 _ _ fact266 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact367 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic1 _ _ fact267 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact368 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic1 _ _ fact268 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact369 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic0 _ _ fact269 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact370 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic1 _ _ fact270 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact371 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic1 _ _ fact271 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact372 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic1 _ _ fact272 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact373 : CompactSpace (sp40) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact374 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic1 _ _ fact274 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact375 : ¬(PrespectralSpace (sp40)) :=
  propLogic1 _ _ fact275 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact376 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic0 _ _ fact276 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact377 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic1 _ _ fact277 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact378 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h857 : Nonempty (sp66) := condition361
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact379 : ¬(Finite (sp40)) :=
  propLogic1 _ _ fact279 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact380 : ¬(Countable (sp40)) :=
  propLogic1 _ _ fact280 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact381 : ¬(FirstCountableTopology (sp40)) :=
  propLogic1 _ _ fact281 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact382 : ¬(SecondCountableTopology (sp40)) :=
  propLogic1 _ _ fact282 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact383 : ¬(BaireSpace (sp40)) :=
  propLogic1 _ _ fact283 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact384 : T0Space (sp40) :=
  propLogic0 _ _ fact284 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact385 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic1 _ _ fact285 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition386 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h876 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h876
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition387 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h877 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition386
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h877
  have h875 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h875
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition388 : Nonempty (sp45) := by
  have h878 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition387
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h878
  have h874 : Nonempty (sp45) := inferInstance
  exact h874
private theorem fact389 : ¬(T1Space (sp21)) :=
  have _h879 : Nonempty (sp45) := condition388
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact390 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h882 : Nonempty (sp45) := condition388
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact391 : ¬(T2Space (sp21)) :=
  have _h885 : Nonempty (sp45) := condition388
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact392 : TopologyByExample.DSpace (sp21) :=
  propLogic0 _ _ fact289 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact393 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic1 _ _ fact290 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact394 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic1 _ _ fact291 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact395 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic1 _ _ fact292 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact396 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic0 _ _ fact293 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact397 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic1 _ _ fact294 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact398 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic1 _ _ fact295 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact399 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic1 _ _ fact296 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact400 : CompactSpace (sp21) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact401 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic1 _ _ fact298 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact402 : ¬(PrespectralSpace (sp21)) :=
  propLogic1 _ _ fact299 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact403 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic0 _ _ fact300 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact404 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic1 _ _ fact301 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact405 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h914 : Nonempty (sp45) := condition388
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact406 : ¬(Finite (sp21)) :=
  propLogic1 _ _ fact303 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact407 : ¬(Countable (sp21)) :=
  propLogic1 _ _ fact304 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact408 : ¬(FirstCountableTopology (sp21)) :=
  propLogic1 _ _ fact305 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact409 : ¬(SecondCountableTopology (sp21)) :=
  propLogic1 _ _ fact306 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact410 : ¬(BaireSpace (sp21)) :=
  propLogic1 _ _ fact307 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact411 : T0Space (sp21) :=
  propLogic0 _ _ fact308 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact412 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic1 _ _ fact309 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition413 : Nonempty (sp69) := by
  have h932 : Nonempty TopologyByExample.SpecRealSpace := condition212
  let : Nonempty TopologyByExample.SpecRealSpace := h932
  have h931 : Nonempty (sp69) := inferInstance
  exact h931
private theorem fact414 : ¬(T1Space (sp44)) :=
  have _h933 : Nonempty (sp69) := condition413
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact415 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h936 : Nonempty (sp69) := condition413
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact416 : ¬(T2Space (sp44)) :=
  have _h939 : Nonempty (sp69) := condition413
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact417 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic1 _ _ fact313 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact418 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic1 _ _ fact314 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact419 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic1 _ _ fact315 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact420 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic1 _ _ fact316 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact421 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic1 _ _ fact317 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact422 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic1 _ _ fact318 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact423 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic1 _ _ fact319 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact424 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic0 _ _ fact320 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact425 : CompactSpace (sp44) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact426 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic1 _ _ fact322 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact427 : ¬(PrespectralSpace (sp44)) :=
  propLogic1 _ _ fact323 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact428 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic0 _ _ fact324 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic1 _ _ fact325 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h968 : Nonempty (sp69) := condition413
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact431 : ¬(Finite (sp44)) :=
  propLogic1 _ _ fact327 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact432 : ¬(Countable (sp44)) :=
  propLogic1 _ _ fact328 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact433 : ¬(FirstCountableTopology (sp44)) :=
  propLogic1 _ _ fact329 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact434 : ¬(SecondCountableTopology (sp44)) :=
  propLogic1 _ _ fact330 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact435 : ¬(BaireSpace (sp44)) :=
  propLogic1 _ _ fact331 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact436 : T0Space (sp44) :=
  propLogic0 _ _ fact332 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact437 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact590 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact438 : ¬(T1Space (sp32)) :=
  propLogic24 _ _ _ Shared03.fact592 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact439 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact586 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact440 : ¬(T2Space (sp32)) :=
  propLogic24 _ _ _ Shared03.fact593 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact441 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic21 _ _ _ Shared03.fact129 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact442 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact585 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact443 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact444 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic24 _ _ _ Shared03.fact572 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact445 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic21 _ _ _ Shared03.fact146 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact446 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact576 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact447 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact575 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact448 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact580 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact449 : ¬(CompactSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact579 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact581 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact451 : ¬(PrespectralSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact582 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact452 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic21 _ _ _ Shared03.fact107 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact453 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact587 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact454 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact595 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact455 : ¬(Finite (sp32)) :=
  propLogic24 _ _ _ Shared03.fact584 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact456 : Countable (sp32) :=
  propLogic31 _ _ _ Shared03.fact573 Shared03.fact126 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact457 : ¬(FirstCountableTopology (sp32)) :=
  propLogic24 _ _ _ Shared03.fact571 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact458 : ¬(SecondCountableTopology (sp32)) :=
  propLogic24 _ _ _ Shared03.fact574 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact459 : ¬(BaireSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact577 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact460 : T0Space (sp32) :=
  propLogic31 _ _ _ Shared03.fact591 Shared03.fact160 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition461 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h1031 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h1031
private theorem fact462 : ¬(TopologyByExample.TDSpace (sp65)) :=
  have _h1032 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1033 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact590 («conditional_rule.product-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact463 : ¬(T1Space (sp65)) :=
  have _h1036 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1037 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact592 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact464 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1040 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1041 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic86 _ _ _ Shared03.fact586 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact465 : ¬(T2Space (sp65)) :=
  have _h1044 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1045 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact593 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact466 : TopologyByExample.DSpace (sp65) :=
  propLogic23 _ _ _ Shared02.fact1729 Shared03.fact583 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact467 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  have _h1050 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1051 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic27 _ _ _ _ _ Shared03.fact585 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact468 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  have _h1054 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1055 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact589 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact469 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h1058 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1059 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact572 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact470 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h1062 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1063 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic87 _ _ _ _ _ Shared03.fact145 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact471 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h1066 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1067 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact576 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact472 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h1070 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1071 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact575 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact473 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h1074 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1075 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact580 («conditional_rule.product-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact474 : ¬(CompactSpace (sp65)) :=
  have _h1078 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1079 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact579 («conditional_rule.product-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact475 : ¬(LocallyCompactSpace (sp65)) :=
  have _h1082 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1083 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic86 _ _ _ Shared03.fact581 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact476 : ¬(PrespectralSpace (sp65)) :=
  have _h1086 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1087 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact582 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact477 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  have _h1090 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1091 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic22 _ _ _ _ _ Shared03.fact106 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact478 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h1094 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1095 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact587 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact479 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1098 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1099 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact595 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact480 : ¬(Finite (sp65)) :=
  have _h1102 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1103 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ _ _ Shared03.fact584 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact481 : Countable (sp65) :=
  propLogic23 _ _ _ Shared03.fact124 Shared03.fact573 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact482 : ¬(FirstCountableTopology (sp65)) :=
  have _h1108 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  propLogic25 _ _ Shared03.fact571 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact483 : ¬(SecondCountableTopology (sp65)) :=
  have _h1111 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  propLogic25 _ _ Shared03.fact574 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact484 : ¬(BaireSpace (sp65)) :=
  have _h1114 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  have _h1115 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic114 _ _ _ _ _ _ _ Shared03.fact577 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact485 : T0Space (sp65) :=
  propLogic23 _ _ _ Shared03.fact159 Shared03.fact591 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact486 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact590 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact487 : ¬(T1Space (sp36)) :=
  propLogic24 _ _ _ Shared03.fact592 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact488 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact586 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact489 : ¬(T2Space (sp36)) :=
  propLogic24 _ _ _ Shared03.fact593 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact490 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic21 _ _ _ Shared01.fact1822 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact491 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact585 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact492 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact493 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic24 _ _ _ Shared03.fact572 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact494 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic31 _ _ _ Shared03.fact588 Shared01.fact1825 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact495 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact576 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact496 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact575 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact497 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact580 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact498 : ¬(CompactSpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact579 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact499 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact581 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact500 : ¬(PrespectralSpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact582 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact501 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic21 _ _ _ Shared01.fact1818 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact502 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact587 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact503 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact595 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact504 : ¬(Finite (sp36)) :=
  propLogic24 _ _ _ Shared03.fact584 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact505 : Countable (sp36) :=
  propLogic31 _ _ _ Shared03.fact573 Shared01.fact1821 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact506 : ¬(FirstCountableTopology (sp36)) :=
  propLogic24 _ _ _ Shared03.fact571 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact507 : ¬(SecondCountableTopology (sp36)) :=
  propLogic24 _ _ _ Shared03.fact574 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact508 : ¬(BaireSpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact577 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact509 : T0Space (sp36) :=
  propLogic31 _ _ _ Shared03.fact591 Shared01.fact1827 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact510 : ¬(TopologyByExample.TDSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact590 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact511 : ¬(T1Space (sp68)) :=
  propLogic29 _ _ _ Shared03.fact592 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact512 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact586 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact513 : ¬(T2Space (sp68)) :=
  propLogic29 _ _ _ Shared03.fact593 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact514 : TopologyByExample.DSpace (sp68) :=
  propLogic88 _ _ _ Shared03.fact583 Shared03.fact786 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact515 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact585 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact516 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact517 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic29 _ _ _ Shared03.fact572 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact518 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact576 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact519 : ¬(CompactSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact579 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact520 : ¬(PrespectralSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact582 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact521 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact587 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact522 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact595 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact523 : ¬(Finite (sp68)) :=
  propLogic29 _ _ _ Shared03.fact584 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact524 : Countable (sp68) :=
  propLogic88 _ _ _ Shared03.fact573 Shared03.fact791 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact525 : ¬(BaireSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact577 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact526 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic1 _ _ fact437 («conditional_rule.open-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition527 : Nonempty (sp32) := by
  have h1203 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1203
  have h1202 : Nonempty (sp32) := inferInstance
  exact h1202
private theorem fact528 : ¬(T1Space (sp10)) :=
  have _h1204 : Nonempty (sp32) := condition527
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact529 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1207 : Nonempty (sp32) := condition527
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact530 : ¬(T2Space (sp10)) :=
  have _h1210 : Nonempty (sp32) := condition527
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact531 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic1 _ _ fact441 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact532 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic1 _ _ fact442 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact533 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic1 _ _ fact443 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact534 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic1 _ _ fact444 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact535 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic1 _ _ fact445 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact536 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic1 _ _ fact446 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact537 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic1 _ _ fact447 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact538 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic1 _ _ fact448 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact539 : CompactSpace (sp10) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact540 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic1 _ _ fact450 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact541 : ¬(PrespectralSpace (sp10)) :=
  propLogic1 _ _ fact451 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact542 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic1 _ _ fact452 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact543 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic1 _ _ fact453 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact544 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1239 : Nonempty (sp32) := condition527
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact545 : ¬(Finite (sp10)) :=
  propLogic1 _ _ fact455 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact546 : Countable (sp10) :=
  propLogic0 _ _ fact456 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact547 : ¬(FirstCountableTopology (sp10)) :=
  propLogic1 _ _ fact457 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact548 : ¬(SecondCountableTopology (sp10)) :=
  propLogic1 _ _ fact458 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact549 : ¬(BaireSpace (sp10)) :=
  propLogic1 _ _ fact459 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact550 : T0Space (sp10) :=
  propLogic0 _ _ fact460 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact551 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic1 _ _ fact462 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition552 : Nonempty (sp65) := by
  have h1257 : Nonempty TopologyByExample.TwoLimitSequence := condition461
  let : Nonempty TopologyByExample.TwoLimitSequence := h1257
  have h1258 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1258
  have h1256 : Nonempty (sp65) := inferInstance
  exact h1256
private theorem fact553 : ¬(T1Space (sp37)) :=
  have _h1259 : Nonempty (sp65) := condition552
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact554 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h1262 : Nonempty (sp65) := condition552
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact555 : ¬(T2Space (sp37)) :=
  have _h1265 : Nonempty (sp65) := condition552
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact556 : TopologyByExample.DSpace (sp37) :=
  propLogic0 _ _ fact466 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact557 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic1 _ _ fact467 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact558 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic1 _ _ fact468 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact559 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic1 _ _ fact469 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact560 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic1 _ _ fact470 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact561 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic1 _ _ fact471 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact562 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic1 _ _ fact472 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact563 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic1 _ _ fact473 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact564 : CompactSpace (sp37) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact565 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic1 _ _ fact475 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact566 : ¬(PrespectralSpace (sp37)) :=
  propLogic1 _ _ fact476 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact567 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic1 _ _ fact477 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact568 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic1 _ _ fact478 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact569 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h1294 : Nonempty (sp65) := condition552
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact570 : ¬(Finite (sp37)) :=
  propLogic1 _ _ fact480 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact571 : Countable (sp37) :=
  propLogic0 _ _ fact481 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact572 : ¬(FirstCountableTopology (sp37)) :=
  propLogic1 _ _ fact482 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact573 : ¬(SecondCountableTopology (sp37)) :=
  propLogic1 _ _ fact483 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact574 : ¬(BaireSpace (sp37)) :=
  propLogic1 _ _ fact484 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact575 : T0Space (sp37) :=
  propLogic0 _ _ fact485 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact576 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic1 _ _ fact486 («conditional_rule.open-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition577 : Nonempty (sp36) := by
  have h1312 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1312
  have h1311 : Nonempty (sp36) := inferInstance
  exact h1311
private theorem fact578 : ¬(T1Space (sp13)) :=
  have _h1313 : Nonempty (sp36) := condition577
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp36)))
private theorem fact579 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h1316 : Nonempty (sp36) := condition577
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp36)))
private theorem fact580 : ¬(T2Space (sp13)) :=
  have _h1319 : Nonempty (sp36) := condition577
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp36)))
private theorem fact581 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic1 _ _ fact490 («conditional_rule.open-extension-d-space» (X := (sp36)))
private theorem fact582 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic1 _ _ fact491 («conditional_rule.open-extension-well-filtered» (X := (sp36)))
private theorem fact583 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic1 _ _ fact492 («conditional_rule.open-extension-sober» (X := (sp36)))
private theorem fact584 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic1 _ _ fact493 («conditional_rule.open-extension-alexandrov» (X := (sp36)))
private theorem fact585 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic0 _ _ fact494 («conditional_rule.open-extension-scott» (X := (sp36)))
private theorem fact586 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic1 _ _ fact495 («conditional_rule.open-extension-b-space» (X := (sp36)))
private theorem fact587 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic1 _ _ fact496 («conditional_rule.open-extension-c-space» (X := (sp36)))
private theorem fact588 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic1 _ _ fact497 («conditional_rule.open-extension-core-compact» (X := (sp36)))
private theorem fact589 : CompactSpace (sp13) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp36)))
private theorem fact590 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic1 _ _ fact499 («conditional_rule.open-extension-locally-compact» (X := (sp36)))
private theorem fact591 : ¬(PrespectralSpace (sp13)) :=
  propLogic1 _ _ fact500 («conditional_rule.open-extension-compact-open-basis» (X := (sp36)))
private theorem fact592 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic1 _ _ fact501 («conditional_rule.open-extension-coherent» (X := (sp36)))
private theorem fact593 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic1 _ _ fact502 («conditional_rule.open-extension-noetherian» (X := (sp36)))
private theorem fact594 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h1348 : Nonempty (sp36) := condition577
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact595 : ¬(Finite (sp13)) :=
  propLogic1 _ _ fact504 («conditional_rule.open-extension-finite» (X := (sp36)))
private theorem fact596 : Countable (sp13) :=
  propLogic0 _ _ fact505 («conditional_rule.open-extension-countable» (X := (sp36)))
private theorem fact597 : ¬(FirstCountableTopology (sp13)) :=
  propLogic1 _ _ fact506 («conditional_rule.open-extension-first-countable» (X := (sp36)))
private theorem fact598 : ¬(SecondCountableTopology (sp13)) :=
  propLogic1 _ _ fact507 («conditional_rule.open-extension-second-countable» (X := (sp36)))
private theorem fact599 : ¬(BaireSpace (sp13)) :=
  propLogic1 _ _ fact508 («conditional_rule.open-extension-baire» (X := (sp36)))
private theorem fact600 : T0Space (sp13) :=
  propLogic0 _ _ fact509 («conditional_rule.open-extension-t0» (X := (sp36)))
private theorem fact601 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic1 _ _ fact510 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition602 : Nonempty (sp68) := by
  have h1366 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1366
  have h1365 : Nonempty (sp68) := inferInstance
  exact h1365
private theorem fact603 : ¬(T1Space (sp43)) :=
  have _h1367 : Nonempty (sp68) := condition602
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact604 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h1370 : Nonempty (sp68) := condition602
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact605 : ¬(T2Space (sp43)) :=
  have _h1373 : Nonempty (sp68) := condition602
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact606 : TopologyByExample.DSpace (sp43) :=
  propLogic0 _ _ fact514 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact607 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic1 _ _ fact515 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact608 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic1 _ _ fact516 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact609 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic1 _ _ fact517 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact610 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic0 _ _ fact34 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact611 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic1 _ _ fact518 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact612 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic1 _ _ fact37 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact613 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic1 _ _ fact39 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact614 : CompactSpace (sp43) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact615 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic1 _ _ fact42 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact616 : ¬(PrespectralSpace (sp43)) :=
  propLogic1 _ _ fact520 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact617 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic1 _ _ fact45 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact618 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic1 _ _ fact521 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact619 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h1402 : Nonempty (sp68) := condition602
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact620 : ¬(Finite (sp43)) :=
  propLogic1 _ _ fact523 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact621 : Countable (sp43) :=
  propLogic0 _ _ fact524 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact622 : ¬(FirstCountableTopology (sp43)) :=
  propLogic1 _ _ fact51 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact623 : ¬(SecondCountableTopology (sp43)) :=
  propLogic1 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact624 : ¬(BaireSpace (sp43)) :=
  propLogic1 _ _ fact525 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact625 : T0Space (sp43) :=
  propLogic0 _ _ fact56 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact626 : ¬(TopologyByExample.TDSpace (sp83)) :=
  propLogic21 _ _ _ Shared03.fact590 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact627 : ¬(T1Space (sp83)) :=
  propLogic21 _ _ _ Shared03.fact592 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact628 : ¬(TopologyByExample.KCSpace (sp83)) :=
  propLogic21 _ _ _ Shared03.fact586 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact629 : ¬(T2Space (sp83)) :=
  propLogic21 _ _ _ Shared03.fact593 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact630 : TopologyByExample.DSpace (sp83) :=
  propLogic31 _ _ _ Shared03.fact1338 Shared03.fact583 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact631 : ¬(TopologyByExample.WellFilteredSpace (sp83)) :=
  propLogic21 _ _ _ Shared03.fact585 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact632 : ¬(TopologyByExample.SoberSpace (sp83)) :=
  propLogic21 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact633 : ¬(AlexandrovDiscrete (sp83)) :=
  propLogic21 _ _ _ Shared03.fact572 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact634 : ¬(TopologyByExample.ScottTopologySpace (sp83)) :=
  propLogic24 _ _ _ Shared03.fact1342 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact635 : ¬(TopologyByExample.BSpace (sp83)) :=
  propLogic21 _ _ _ Shared03.fact576 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact636 : ¬(TopologyByExample.CSpace (sp83)) :=
  propLogic21 _ _ _ Shared03.fact575 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact637 : ¬(TopologyByExample.CoreCompactSpace (sp83)) :=
  propLogic21 _ _ _ Shared03.fact580 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact638 : ¬(CompactSpace (sp83)) :=
  propLogic21 _ _ _ Shared03.fact579 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact639 : ¬(LocallyCompactSpace (sp83)) :=
  propLogic21 _ _ _ Shared03.fact581 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact640 : ¬(PrespectralSpace (sp83)) :=
  propLogic21 _ _ _ Shared03.fact582 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact641 : TopologyByExample.CoherentSpace (sp83) :=
  propLogic31 _ _ _ Shared03.fact1335 Shared03.fact578 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact642 : ¬(TopologicalSpace.NoetherianSpace (sp83)) :=
  propLogic21 _ _ _ Shared03.fact587 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact643 : ¬(ZeroDimensionalSpace (sp83)) :=
  propLogic21 _ _ _ Shared03.fact595 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact644 : ¬(Finite (sp83)) :=
  propLogic21 _ _ _ Shared03.fact584 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact645 : Countable (sp83) :=
  propLogic31 _ _ _ Shared03.fact421 Shared03.fact573 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact646 : ¬(FirstCountableTopology (sp83)) :=
  propLogic21 _ _ _ Shared03.fact571 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact647 : ¬(SecondCountableTopology (sp83)) :=
  propLogic21 _ _ _ Shared03.fact574 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact648 : ¬(BaireSpace (sp83)) :=
  propLogic21 _ _ _ Shared03.fact577 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact649 : T0Space (sp83) :=
  propLogic31 _ _ _ Shared03.fact439 Shared03.fact591 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact650 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact590 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact651 : ¬(T1Space (sp67)) :=
  propLogic29 _ _ _ Shared03.fact592 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact652 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact586 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact653 : ¬(T2Space (sp67)) :=
  propLogic29 _ _ _ Shared03.fact593 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact654 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic34 _ _ _ Shared03.fact128 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact655 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact585 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact656 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact657 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic29 _ _ _ Shared03.fact572 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact658 : TopologyByExample.ScottTopologySpace (sp67) :=
  propLogic88 _ _ _ Shared03.fact588 Shared03.fact745 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact659 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact576 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact660 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact575 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact661 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact580 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact662 : ¬(CompactSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact579 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact663 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact581 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact664 : ¬(PrespectralSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact582 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact665 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic88 _ _ _ Shared03.fact578 Shared03.fact711 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact666 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact587 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact667 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact595 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact668 : ¬(Finite (sp67)) :=
  propLogic29 _ _ _ Shared03.fact584 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact669 : Countable (sp67) :=
  propLogic88 _ _ _ Shared03.fact573 Shared03.fact125 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact670 : ¬(FirstCountableTopology (sp67)) :=
  propLogic29 _ _ _ Shared03.fact571 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact671 : ¬(SecondCountableTopology (sp67)) :=
  propLogic29 _ _ _ Shared03.fact574 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact672 : ¬(BaireSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact577 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact673 : T0Space (sp67) :=
  propLogic88 _ _ _ Shared03.fact591 Shared03.fact151 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact674 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic1 _ _ fact626 («conditional_rule.open-extension-t-d» (X := (sp83)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition675 : Nonempty ℚ := by
  have h1516 : Nonempty ℚ := inferInstance
  exact h1516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition676 : Nonempty (sp83) := by
  have h1517 : Nonempty ℚ := condition675
  let : Nonempty ℚ := h1517
  have h1515 : Nonempty (sp83) := inferInstance
  exact h1515
private theorem fact677 : ¬(T1Space (sp64)) :=
  have _h1518 : Nonempty (sp83) := condition676
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp83)))
private theorem fact678 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h1521 : Nonempty (sp83) := condition676
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp83)))
private theorem fact679 : ¬(T2Space (sp64)) :=
  have _h1524 : Nonempty (sp83) := condition676
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp83)))
private theorem fact680 : TopologyByExample.DSpace (sp64) :=
  propLogic0 _ _ fact630 («conditional_rule.open-extension-d-space» (X := (sp83)))
private theorem fact681 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic1 _ _ fact631 («conditional_rule.open-extension-well-filtered» (X := (sp83)))
private theorem fact682 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic1 _ _ fact632 («conditional_rule.open-extension-sober» (X := (sp83)))
private theorem fact683 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic1 _ _ fact633 («conditional_rule.open-extension-alexandrov» (X := (sp83)))
private theorem fact684 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic1 _ _ fact634 («conditional_rule.open-extension-scott» (X := (sp83)))
private theorem fact685 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic1 _ _ fact635 («conditional_rule.open-extension-b-space» (X := (sp83)))
private theorem fact686 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic1 _ _ fact636 («conditional_rule.open-extension-c-space» (X := (sp83)))
private theorem fact687 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic1 _ _ fact637 («conditional_rule.open-extension-core-compact» (X := (sp83)))
private theorem fact688 : CompactSpace (sp64) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp83)))
private theorem fact689 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic1 _ _ fact639 («conditional_rule.open-extension-locally-compact» (X := (sp83)))
private theorem fact690 : ¬(PrespectralSpace (sp64)) :=
  propLogic1 _ _ fact640 («conditional_rule.open-extension-compact-open-basis» (X := (sp83)))
private theorem fact691 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic0 _ _ fact641 («conditional_rule.open-extension-coherent» (X := (sp83)))
private theorem fact692 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic1 _ _ fact642 («conditional_rule.open-extension-noetherian» (X := (sp83)))
private theorem fact693 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h1553 : Nonempty (sp83) := condition676
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp83)))
private theorem fact694 : ¬(Finite (sp64)) :=
  propLogic1 _ _ fact644 («conditional_rule.open-extension-finite» (X := (sp83)))
private theorem fact695 : Countable (sp64) :=
  propLogic0 _ _ fact645 («conditional_rule.open-extension-countable» (X := (sp83)))
private theorem fact696 : ¬(FirstCountableTopology (sp64)) :=
  propLogic1 _ _ fact646 («conditional_rule.open-extension-first-countable» (X := (sp83)))
private theorem fact697 : ¬(SecondCountableTopology (sp64)) :=
  propLogic1 _ _ fact647 («conditional_rule.open-extension-second-countable» (X := (sp83)))
private theorem fact698 : ¬(BaireSpace (sp64)) :=
  propLogic1 _ _ fact648 («conditional_rule.open-extension-baire» (X := (sp83)))
private theorem fact699 : T0Space (sp64) :=
  propLogic0 _ _ fact649 («conditional_rule.open-extension-t0» (X := (sp83)))
private theorem fact700 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic1 _ _ fact650 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition701 : Nonempty (sp67) := by
  have h1571 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1571
  have h1570 : Nonempty (sp67) := inferInstance
  exact h1570
private theorem fact702 : ¬(T1Space (sp42)) :=
  have _h1572 : Nonempty (sp67) := condition701
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact703 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h1575 : Nonempty (sp67) := condition701
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact704 : ¬(T2Space (sp42)) :=
  have _h1578 : Nonempty (sp67) := condition701
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact705 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic1 _ _ fact654 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact706 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic1 _ _ fact655 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact707 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic1 _ _ fact656 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact708 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic1 _ _ fact657 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact709 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic0 _ _ fact658 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact710 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic1 _ _ fact659 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact711 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic1 _ _ fact660 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact712 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic1 _ _ fact661 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact713 : CompactSpace (sp42) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact714 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic1 _ _ fact663 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact715 : ¬(PrespectralSpace (sp42)) :=
  propLogic1 _ _ fact664 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact716 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic0 _ _ fact665 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact717 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic1 _ _ fact666 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact718 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h1607 : Nonempty (sp67) := condition701
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact719 : ¬(Finite (sp42)) :=
  propLogic1 _ _ fact668 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact720 : Countable (sp42) :=
  propLogic0 _ _ fact669 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact721 : ¬(FirstCountableTopology (sp42)) :=
  propLogic1 _ _ fact670 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact722 : ¬(SecondCountableTopology (sp42)) :=
  propLogic1 _ _ fact671 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact723 : ¬(BaireSpace (sp42)) :=
  propLogic1 _ _ fact672 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact724 : T0Space (sp42) :=
  propLogic0 _ _ fact673 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact725 : ¬(TopologyByExample.TDSpace (sp74)) :=
  propLogic1 _ _ Shared03.fact590 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact726 : ¬(T1Space (sp74)) :=
  have _h1624 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact727 : ¬(TopologyByExample.KCSpace (sp74)) :=
  have _h1627 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact728 : ¬(T2Space (sp74)) :=
  have _h1630 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact729 : TopologyByExample.DSpace (sp74) :=
  propLogic0 _ _ Shared03.fact583 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact730 : ¬(TopologyByExample.WellFilteredSpace (sp74)) :=
  propLogic1 _ _ Shared03.fact585 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact731 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  propLogic1 _ _ Shared03.fact589 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact732 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic1 _ _ Shared03.fact572 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact733 : TopologyByExample.ScottTopologySpace (sp74) :=
  propLogic0 _ _ Shared03.fact588 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact734 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic1 _ _ Shared03.fact576 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact735 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic1 _ _ Shared03.fact575 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact736 : ¬(TopologyByExample.CoreCompactSpace (sp74)) :=
  propLogic1 _ _ Shared03.fact580 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact737 : CompactSpace (sp74) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact738 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic1 _ _ Shared03.fact581 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact739 : ¬(PrespectralSpace (sp74)) :=
  propLogic1 _ _ Shared03.fact582 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact740 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic0 _ _ Shared03.fact578 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact741 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic1 _ _ Shared03.fact587 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact742 : ¬(ZeroDimensionalSpace (sp74)) :=
  have _h1659 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact743 : ¬(Finite (sp74)) :=
  propLogic1 _ _ Shared03.fact584 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact744 : Countable (sp74) :=
  propLogic0 _ _ Shared03.fact573 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact745 : ¬(FirstCountableTopology (sp74)) :=
  propLogic1 _ _ Shared03.fact571 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact746 : ¬(SecondCountableTopology (sp74)) :=
  propLogic1 _ _ Shared03.fact574 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact747 : ¬(BaireSpace (sp74)) :=
  propLogic1 _ _ Shared03.fact577 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact748 : T0Space (sp74) :=
  propLogic0 _ _ Shared03.fact591 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact749 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic21 _ _ _ fact83 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact750 : ¬(T1Space (sp53)) :=
  propLogic21 _ _ _ fact86 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact751 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic21 _ _ _ fact89 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact752 : ¬(T2Space (sp53)) :=
  propLogic21 _ _ _ fact92 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact753 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic21 _ _ _ fact94 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact754 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic21 _ _ _ fact96 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact755 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic21 _ _ _ fact98 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact756 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic24 _ _ _ Shared02.fact712 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact757 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic24 _ _ _ Shared02.fact738 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact758 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic24 _ _ _ Shared02.fact719 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact759 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic24 _ _ _ Shared02.fact726 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact760 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic31 _ _ _ Shared02.fact730 fact108 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact761 : ¬(CompactSpace (sp53)) :=
  propLogic24 _ _ _ Shared02.fact728 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact762 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic21 _ _ _ fact112 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact763 : ¬(PrespectralSpace (sp53)) :=
  propLogic24 _ _ _ Shared02.fact718 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact764 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic21 _ _ _ fact116 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact765 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic24 _ _ _ Shared02.fact737 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact766 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic24 _ _ _ Shared02.fact717 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact767 : ¬(Finite (sp53)) :=
  propLogic24 _ _ _ Shared02.fact735 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact768 : ¬(Countable (sp53)) :=
  propLogic24 _ _ _ Shared02.fact733 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact769 : FirstCountableTopology (sp71) :=
  propLogic23 _ _ _ Shared03.fact1277 Shared03.fact565 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact770 : FirstCountableTopology (sp53) :=
  propLogic31 _ _ _ Shared02.fact736 fact769 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact771 : ¬(SecondCountableTopology (sp53)) :=
  propLogic24 _ _ _ Shared02.fact739 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact772 : ¬(BaireSpace (sp53)) :=
  propLogic21 _ _ _ fact131 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact773 : T0Space (sp53) :=
  propLogic31 _ _ _ Shared02.fact740 fact133 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (sp71)))
private theorem fact774 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic1 _ _ fact749 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition775 : Nonempty TopologyByExample.LongRay := by
  have h1727 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition776 : Nonempty (sp53) := by
  have h1728 : Nonempty TopologyByExample.LongRay := condition775
  let : Nonempty TopologyByExample.LongRay := h1728
  have h1726 : Nonempty (sp53) := inferInstance
  exact h1726
private theorem fact777 : ¬(T1Space (sp26)) :=
  have _h1729 : Nonempty (sp53) := condition776
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact778 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h1732 : Nonempty (sp53) := condition776
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact779 : ¬(T2Space (sp26)) :=
  have _h1735 : Nonempty (sp53) := condition776
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact780 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic1 _ _ fact753 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact781 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic1 _ _ fact754 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact782 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic1 _ _ fact755 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact783 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic1 _ _ fact756 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact784 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic1 _ _ fact757 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact785 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic1 _ _ fact758 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact786 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic1 _ _ fact759 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact787 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic0 _ _ fact760 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact788 : CompactSpace (sp26) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact789 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic1 _ _ fact762 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact790 : ¬(PrespectralSpace (sp26)) :=
  propLogic1 _ _ fact763 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact791 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic1 _ _ fact764 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact792 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic1 _ _ fact765 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact793 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h1764 : Nonempty (sp53) := condition776
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact794 : ¬(Finite (sp26)) :=
  propLogic1 _ _ fact767 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact795 : ¬(Countable (sp26)) :=
  propLogic1 _ _ fact768 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact796 : FirstCountableTopology (sp26) :=
  propLogic0 _ _ fact770 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact797 : ¬(SecondCountableTopology (sp26)) :=
  propLogic1 _ _ fact771 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact798 : ¬(BaireSpace (sp26)) :=
  propLogic1 _ _ fact772 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact799 : T0Space (sp26) :=
  propLogic0 _ _ fact773 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact800 : ¬(TopologyByExample.TDSpace (sp77)) :=
  propLogic21 _ _ _ Shared03.fact569 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact801 : ¬(T1Space (sp77)) :=
  propLogic21 _ _ _ fact85 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact802 : ¬(TopologyByExample.KCSpace (sp77)) :=
  propLogic21 _ _ _ fact88 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact803 : ¬(T2Space (sp77)) :=
  propLogic21 _ _ _ fact91 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact804 : ¬(TopologyByExample.DSpace (sp77)) :=
  propLogic21 _ _ _ Shared03.fact563 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact805 : ¬(TopologyByExample.WellFilteredSpace (sp77)) :=
  propLogic21 _ _ _ Shared03.fact570 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact806 : ¬(TopologyByExample.SoberSpace (sp77)) :=
  propLogic21 _ _ _ Shared03.fact568 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact807 : ¬(AlexandrovDiscrete (sp77)) :=
  propLogic21 _ _ _ Shared03.fact555 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact808 : ¬(TopologyByExample.ScottTopologySpace (sp77)) :=
  propLogic21 _ _ _ Shared03.fact567 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact809 : ¬(TopologyByExample.BSpace (sp77)) :=
  propLogic21 _ _ _ Shared03.fact558 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact810 : ¬(TopologyByExample.CSpace (sp77)) :=
  propLogic21 _ _ _ Shared03.fact557 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact811 : TopologyByExample.CoreCompactSpace (sp77) :=
  propLogic31 _ _ _ Shared02.fact730 Shared03.fact562 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact812 : ¬(CompactSpace (sp77)) :=
  propLogic21 _ _ _ Shared03.fact560 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact813 : ¬(LocallyCompactSpace (sp77)) :=
  propLogic21 _ _ _ Shared03.fact556 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact814 : ¬(PrespectralSpace (sp77)) :=
  propLogic21 _ _ _ Shared03.fact561 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact815 : TopologyByExample.CoherentSpace (sp77) :=
  propLogic31 _ _ _ Shared02.fact727 Shared03.fact559 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact816 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  propLogic21 _ _ _ Shared03.fact566 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact817 : ¬(ZeroDimensionalSpace (sp77)) :=
  propLogic21 _ _ _ fact121 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact818 : ¬(Finite (sp77)) :=
  propLogic21 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact819 : ¬(Countable (sp77)) :=
  propLogic21 _ _ _ Shared03.fact554 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact820 : FirstCountableTopology (sp77) :=
  propLogic31 _ _ _ Shared02.fact736 Shared03.fact565 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact821 : ¬(SecondCountableTopology (sp77)) :=
  propLogic24 _ _ _ Shared02.fact739 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact822 : ¬(BaireSpace (sp77)) :=
  propLogic21 _ _ _ fact130 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact823 : T0Space (sp77) :=
  propLogic31 _ _ _ Shared02.fact740 Shared03.fact552 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact824 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic1 _ _ fact800 («conditional_rule.open-extension-t-d» (X := (sp77)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition825 : Nonempty (sp77) := by
  have h1830 : Nonempty TopologyByExample.LongRay := condition775
  let : Nonempty TopologyByExample.LongRay := h1830
  have h1829 : Nonempty (sp77) := inferInstance
  exact h1829
private theorem fact826 : ¬(T1Space (sp55)) :=
  have _h1831 : Nonempty (sp77) := condition825
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp77)))
private theorem fact827 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1834 : Nonempty (sp77) := condition825
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp77)))
private theorem fact828 : ¬(T2Space (sp55)) :=
  have _h1837 : Nonempty (sp77) := condition825
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp77)))
private theorem fact829 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic1 _ _ fact804 («conditional_rule.open-extension-d-space» (X := (sp77)))
private theorem fact830 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic1 _ _ fact805 («conditional_rule.open-extension-well-filtered» (X := (sp77)))
private theorem fact831 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic1 _ _ fact806 («conditional_rule.open-extension-sober» (X := (sp77)))
private theorem fact832 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic1 _ _ fact807 («conditional_rule.open-extension-alexandrov» (X := (sp77)))
private theorem fact833 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic1 _ _ fact808 («conditional_rule.open-extension-scott» (X := (sp77)))
private theorem fact834 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic1 _ _ fact809 («conditional_rule.open-extension-b-space» (X := (sp77)))
private theorem fact835 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic1 _ _ fact810 («conditional_rule.open-extension-c-space» (X := (sp77)))
private theorem fact836 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic0 _ _ fact811 («conditional_rule.open-extension-core-compact» (X := (sp77)))
private theorem fact837 : CompactSpace (sp55) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp77)))
private theorem fact838 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic1 _ _ fact813 («conditional_rule.open-extension-locally-compact» (X := (sp77)))
private theorem fact839 : ¬(PrespectralSpace (sp55)) :=
  propLogic1 _ _ fact814 («conditional_rule.open-extension-compact-open-basis» (X := (sp77)))
private theorem fact840 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic0 _ _ fact815 («conditional_rule.open-extension-coherent» (X := (sp77)))
private theorem fact841 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic1 _ _ fact816 («conditional_rule.open-extension-noetherian» (X := (sp77)))
private theorem fact842 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1866 : Nonempty (sp77) := condition825
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp77)))
private theorem fact843 : ¬(Finite (sp55)) :=
  propLogic1 _ _ fact818 («conditional_rule.open-extension-finite» (X := (sp77)))
private theorem fact844 : ¬(Countable (sp55)) :=
  propLogic1 _ _ fact819 («conditional_rule.open-extension-countable» (X := (sp77)))
private theorem fact845 : FirstCountableTopology (sp55) :=
  propLogic0 _ _ fact820 («conditional_rule.open-extension-first-countable» (X := (sp77)))
private theorem fact846 : ¬(SecondCountableTopology (sp55)) :=
  propLogic1 _ _ fact821 («conditional_rule.open-extension-second-countable» (X := (sp77)))
private theorem fact847 : ¬(BaireSpace (sp55)) :=
  propLogic1 _ _ fact822 («conditional_rule.open-extension-baire» (X := (sp77)))
private theorem fact848 : T0Space (sp55) :=
  propLogic0 _ _ fact823 («conditional_rule.open-extension-t0» (X := (sp77)))
private theorem fact849 : SecondCountableTopology (sp71) :=
  propLogic23 _ _ _ Shared03.fact1276 Shared03.fact553 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact850 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic1 _ _ fact83 («conditional_rule.open-extension-t-d» (X := (sp71)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition851 : Nonempty (sp71) := by
  have h1886 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h1886
  have h1887 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1887
  have h1885 : Nonempty (sp71) := inferInstance
  exact h1885
private theorem fact852 : ¬(T1Space (sp50)) :=
  have _h1888 : Nonempty (sp71) := condition851
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp71)))
private theorem fact853 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1891 : Nonempty (sp71) := condition851
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp71)))
private theorem fact854 : ¬(T2Space (sp50)) :=
  have _h1894 : Nonempty (sp71) := condition851
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp71)))
private theorem fact855 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic1 _ _ fact94 («conditional_rule.open-extension-d-space» (X := (sp71)))
private theorem fact856 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic1 _ _ fact96 («conditional_rule.open-extension-well-filtered» (X := (sp71)))
private theorem fact857 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic1 _ _ fact98 («conditional_rule.open-extension-sober» (X := (sp71)))
private theorem fact858 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic1 _ _ fact100 («conditional_rule.open-extension-alexandrov» (X := (sp71)))
private theorem fact859 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic1 _ _ fact102 («conditional_rule.open-extension-scott» (X := (sp71)))
private theorem fact860 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic1 _ _ fact104 («conditional_rule.open-extension-b-space» (X := (sp71)))
private theorem fact861 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic1 _ _ fact106 («conditional_rule.open-extension-c-space» (X := (sp71)))
private theorem fact862 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic0 _ _ fact108 («conditional_rule.open-extension-core-compact» (X := (sp71)))
private theorem fact863 : CompactSpace (sp50) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp71)))
private theorem fact864 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic1 _ _ fact112 («conditional_rule.open-extension-locally-compact» (X := (sp71)))
private theorem fact865 : ¬(PrespectralSpace (sp50)) :=
  propLogic1 _ _ fact114 («conditional_rule.open-extension-compact-open-basis» (X := (sp71)))
private theorem fact866 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic1 _ _ fact116 («conditional_rule.open-extension-coherent» (X := (sp71)))
private theorem fact867 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic1 _ _ fact118 («conditional_rule.open-extension-noetherian» (X := (sp71)))
private theorem fact868 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1923 : Nonempty (sp71) := condition851
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact869 : ¬(Finite (sp50)) :=
  propLogic1 _ _ fact124 («conditional_rule.open-extension-finite» (X := (sp71)))
private theorem fact870 : ¬(Countable (sp50)) :=
  propLogic1 _ _ fact126 («conditional_rule.open-extension-countable» (X := (sp71)))
private theorem fact871 : FirstCountableTopology (sp50) :=
  propLogic0 _ _ fact769 («conditional_rule.open-extension-first-countable» (X := (sp71)))
private theorem fact872 : SecondCountableTopology (sp50) :=
  propLogic0 _ _ fact849 («conditional_rule.open-extension-second-countable» (X := (sp71)))
private theorem fact873 : ¬(BaireSpace (sp50)) :=
  propLogic1 _ _ fact131 («conditional_rule.open-extension-baire» (X := (sp71)))
private theorem fact874 : T0Space (sp50) :=
  propLogic0 _ _ fact133 («conditional_rule.open-extension-t0» (X := (sp71)))
private theorem fact875 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic41 _ _ _ Shared03.fact1710 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact876 : ¬(T1Space (sp57)) :=
  propLogic41 _ _ _ Shared03.fact1715 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact877 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic41 _ _ _ Shared02.fact1055 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact878 : ¬(T2Space (sp57)) :=
  propLogic41 _ _ _ Shared02.fact1064 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact879 : TopologyByExample.DSpace (sp57) :=
  propLogic43 _ _ _ Shared01.fact674 Shared03.fact1705 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact880 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic41 _ _ _ Shared02.fact1065 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact881 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic41 _ _ _ Shared02.fact1059 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact882 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic37 _ _ _ Shared01.fact653 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact883 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic37 _ _ _ Shared01.fact681 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact884 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic37 _ _ _ Shared01.fact659 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact885 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic37 _ _ _ Shared01.fact658 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact886 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic37 _ _ _ Shared01.fact670 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact887 : ¬(CompactSpace (sp57)) :=
  propLogic37 _ _ _ Shared01.fact665 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact888 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic37 _ _ _ Shared01.fact657 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact889 : ¬(PrespectralSpace (sp57)) :=
  propLogic37 _ _ _ Shared01.fact666 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact890 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic43 _ _ _ Shared01.fact662 Shared02.fact1043 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact891 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic37 _ _ _ Shared01.fact679 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact892 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic37 _ _ _ Shared01.fact684 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact893 : ¬(Finite (sp57)) :=
  propLogic37 _ _ _ Shared01.fact676 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact894 : ¬(Countable (sp57)) :=
  propLogic37 _ _ _ Shared01.fact673 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact895 : FirstCountableTopology (sp57) :=
  propLogic43 _ _ _ Shared01.fact678 Shared03.fact1707 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact896 : SecondCountableTopology (sp57) :=
  propLogic43 _ _ _ Shared01.fact677 Shared02.fact1058 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact897 : ¬(BaireSpace (sp57)) :=
  propLogic41 _ _ _ Shared02.fact1040 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact898 : T0Space (sp57) :=
  propLogic43 _ _ _ Shared01.fact682 Shared03.fact1712 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact899 : TopologyByExample.TDSpace (sp59) :=
  propLogic88 _ _ _ Shared01.fact680 Shared00.fact729 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact900 : ¬(T1Space (sp59)) :=
  propLogic34 _ _ _ Shared00.fact731 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact901 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic34 _ _ _ Shared00.fact723 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact902 : ¬(T2Space (sp59)) :=
  propLogic34 _ _ _ Shared00.fact732 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact903 : TopologyByExample.DSpace (sp59) :=
  propLogic88 _ _ _ Shared01.fact674 Shared00.fact720 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact904 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic34 _ _ _ Shared00.fact733 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact905 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic34 _ _ _ Shared00.fact727 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact906 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic29 _ _ _ Shared01.fact653 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact907 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact681 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact908 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact659 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact909 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact658 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact910 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact670 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact911 : ¬(CompactSpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact665 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact912 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact657 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact913 : ¬(PrespectralSpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact666 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact914 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic88 _ _ _ Shared01.fact662 Shared00.fact716 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact915 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact679 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact916 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic29 _ _ _ Shared01.fact684 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact917 : ¬(Finite (sp59)) :=
  propLogic29 _ _ _ Shared01.fact676 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact918 : ¬(Countable (sp59)) :=
  propLogic29 _ _ _ Shared01.fact673 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact919 : FirstCountableTopology (sp59) :=
  propLogic88 _ _ _ Shared01.fact678 Shared00.fact722 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact920 : SecondCountableTopology (sp59) :=
  propLogic88 _ _ _ Shared01.fact677 Shared00.fact726 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact921 : ¬(BaireSpace (sp59)) :=
  propLogic34 _ _ _ Shared00.fact713 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact922 : T0Space (sp59) :=
  propLogic88 _ _ _ Shared01.fact682 Shared00.fact730 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact923 : TopologyByExample.TDSpace (sp81) :=
  propLogic31 _ _ _ Shared01.fact680 Shared03.fact1129 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact924 : T1Space (sp81) :=
  propLogic31 _ _ _ Shared01.fact671 Shared03.fact0 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact925 : ¬(TopologyByExample.KCSpace (sp81)) :=
  propLogic21 _ _ _ Shared03.fact1376 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact926 : ¬(T2Space (sp81)) :=
  propLogic21 _ _ _ Shared03.fact3 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact927 : TopologyByExample.DSpace (sp81) :=
  propLogic31 _ _ _ Shared01.fact674 Shared03.fact1105 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact928 : ¬(TopologyByExample.WellFilteredSpace (sp81)) :=
  propLogic21 _ _ _ Shared03.fact10 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact929 : ¬(TopologyByExample.SoberSpace (sp81)) :=
  propLogic21 _ _ _ Shared03.fact11 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact930 : ¬(AlexandrovDiscrete (sp81)) :=
  propLogic21 _ _ _ Shared03.fact1102 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact931 : ¬(TopologyByExample.ScottTopologySpace (sp81)) :=
  propLogic21 _ _ _ Shared03.fact1125 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact932 : ¬(TopologyByExample.BSpace (sp81)) :=
  propLogic21 _ _ _ Shared03.fact1107 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact933 : ¬(TopologyByExample.CSpace (sp81)) :=
  propLogic21 _ _ _ Shared03.fact1106 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact934 : ¬(TopologyByExample.CoreCompactSpace (sp81)) :=
  propLogic24 _ _ _ Shared01.fact670 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact935 : ¬(CompactSpace (sp81)) :=
  propLogic24 _ _ _ Shared01.fact665 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact936 : ¬(LocallyCompactSpace (sp81)) :=
  propLogic24 _ _ _ Shared01.fact657 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact937 : ¬(PrespectralSpace (sp81)) :=
  propLogic24 _ _ _ Shared01.fact666 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact938 : TopologyByExample.CoherentSpace (sp81) :=
  propLogic31 _ _ _ Shared01.fact662 Shared02.fact516 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact939 : ¬(TopologicalSpace.NoetherianSpace (sp81)) :=
  propLogic24 _ _ _ Shared01.fact679 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact940 : ¬(ZeroDimensionalSpace (sp81)) :=
  propLogic21 _ _ _ Shared02.fact540 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact941 : ¬(Finite (sp81)) :=
  propLogic21 _ _ _ Shared02.fact530 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact942 : ¬(Countable (sp81)) :=
  propLogic24 _ _ _ Shared01.fact673 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact943 : FirstCountableTopology (sp81) :=
  propLogic31 _ _ _ Shared01.fact678 Shared03.fact40 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact944 : SecondCountableTopology (sp81) :=
  propLogic31 _ _ _ Shared01.fact677 Shared03.fact39 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact945 : ¬(BaireSpace (sp81)) :=
  propLogic21 _ _ _ Shared03.fact1112 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact946 : T0Space (sp81) :=
  propLogic31 _ _ _ Shared01.fact682 Shared03.fact52 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact947 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic1 _ _ fact875 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition948 : Nonempty (CofiniteTopology ℕ) := by
  have h2087 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2087
  have h2086 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2087
    exact (inferInstance))
  exact h2086
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition949 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2089 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2089
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition950 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h2088 : Nonempty (CofiniteTopology ℕ) := condition948
  let : Nonempty (CofiniteTopology ℕ) := h2088
  have h2090 : Nonempty TopologyByExample.NatTopScottSpace := condition949
  let : Nonempty TopologyByExample.NatTopScottSpace := h2090
  have h2085 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2085
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition951 : Nonempty (sp57) := by
  have h2091 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition950
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2091
  have h2084 : Nonempty (sp57) := inferInstance
  exact h2084
private theorem fact952 : ¬(T1Space (sp28)) :=
  have _h2092 : Nonempty (sp57) := condition951
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact953 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2095 : Nonempty (sp57) := condition951
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact954 : ¬(T2Space (sp28)) :=
  have _h2098 : Nonempty (sp57) := condition951
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact955 : TopologyByExample.DSpace (sp28) :=
  propLogic0 _ _ fact879 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact956 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic1 _ _ fact880 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact957 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic1 _ _ fact881 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact958 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic1 _ _ fact882 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact959 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic1 _ _ fact883 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact960 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic1 _ _ fact884 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact961 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic1 _ _ fact885 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact962 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic1 _ _ fact886 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact963 : CompactSpace (sp28) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact964 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic1 _ _ fact888 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact965 : ¬(PrespectralSpace (sp28)) :=
  propLogic1 _ _ fact889 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact966 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic0 _ _ fact890 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact967 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic1 _ _ fact891 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact968 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2127 : Nonempty (sp57) := condition951
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact969 : ¬(Finite (sp28)) :=
  propLogic1 _ _ fact893 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact970 : ¬(Countable (sp28)) :=
  propLogic1 _ _ fact894 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact971 : FirstCountableTopology (sp28) :=
  propLogic0 _ _ fact895 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact972 : SecondCountableTopology (sp28) :=
  propLogic0 _ _ fact896 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact973 : ¬(BaireSpace (sp28)) :=
  propLogic1 _ _ fact897 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact974 : T0Space (sp28) :=
  propLogic0 _ _ fact898 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact975 : TopologyByExample.TDSpace (sp60) :=
  propLogic0 _ _ fact923 («conditional_rule.open-extension-t-d» (X := (sp81)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition976 : Nonempty (sp81) := by
  have h2145 : Nonempty (CofiniteTopology ℕ) := condition948
  let : Nonempty (CofiniteTopology ℕ) := h2145
  have h2144 : Nonempty (sp81) := inferInstance
  exact h2144
private theorem fact977 : ¬(T1Space (sp60)) :=
  have _h2146 : Nonempty (sp81) := condition976
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp81)))
private theorem fact978 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h2149 : Nonempty (sp81) := condition976
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp81)))
private theorem fact979 : ¬(T2Space (sp60)) :=
  have _h2152 : Nonempty (sp81) := condition976
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp81)))
private theorem fact980 : TopologyByExample.DSpace (sp60) :=
  propLogic0 _ _ fact927 («conditional_rule.open-extension-d-space» (X := (sp81)))
private theorem fact981 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic1 _ _ fact928 («conditional_rule.open-extension-well-filtered» (X := (sp81)))
private theorem fact982 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic1 _ _ fact929 («conditional_rule.open-extension-sober» (X := (sp81)))
private theorem fact983 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic1 _ _ fact930 («conditional_rule.open-extension-alexandrov» (X := (sp81)))
private theorem fact984 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic1 _ _ fact931 («conditional_rule.open-extension-scott» (X := (sp81)))
private theorem fact985 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic1 _ _ fact932 («conditional_rule.open-extension-b-space» (X := (sp81)))
private theorem fact986 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic1 _ _ fact933 («conditional_rule.open-extension-c-space» (X := (sp81)))
private theorem fact987 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic1 _ _ fact934 («conditional_rule.open-extension-core-compact» (X := (sp81)))
private theorem fact988 : CompactSpace (sp60) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp81)))
private theorem fact989 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic1 _ _ fact936 («conditional_rule.open-extension-locally-compact» (X := (sp81)))
private theorem fact990 : ¬(PrespectralSpace (sp60)) :=
  propLogic1 _ _ fact937 («conditional_rule.open-extension-compact-open-basis» (X := (sp81)))
private theorem fact991 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic0 _ _ fact938 («conditional_rule.open-extension-coherent» (X := (sp81)))
private theorem fact992 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic1 _ _ fact939 («conditional_rule.open-extension-noetherian» (X := (sp81)))
private theorem fact993 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h2181 : Nonempty (sp81) := condition976
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp81)))
private theorem fact994 : ¬(Finite (sp60)) :=
  propLogic1 _ _ fact941 («conditional_rule.open-extension-finite» (X := (sp81)))
private theorem fact995 : ¬(Countable (sp60)) :=
  propLogic1 _ _ fact942 («conditional_rule.open-extension-countable» (X := (sp81)))
private theorem fact996 : FirstCountableTopology (sp60) :=
  propLogic0 _ _ fact943 («conditional_rule.open-extension-first-countable» (X := (sp81)))
private theorem fact997 : SecondCountableTopology (sp60) :=
  propLogic0 _ _ fact944 («conditional_rule.open-extension-second-countable» (X := (sp81)))
private theorem fact998 : ¬(BaireSpace (sp60)) :=
  propLogic1 _ _ fact945 («conditional_rule.open-extension-baire» (X := (sp81)))
private theorem fact999 : T0Space (sp60) :=
  propLogic0 _ _ fact946 («conditional_rule.open-extension-t0» (X := (sp81)))
private theorem fact1000 : ¬(T1Space (sp73)) :=
  have _h2196 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1001 : ¬(TopologyByExample.KCSpace (sp73)) :=
  have _h2199 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1002 : ¬(T2Space (sp73)) :=
  have _h2202 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1003 : ¬(ZeroDimensionalSpace (sp73)) :=
  have _h2205 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1004 : ¬(BaireSpace (sp73)) :=
  propLogic1 _ _ fact130 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1005 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic1 _ _ fact2 («conditional_rule.closed-extension-t-d» (X := (sp72)))
private theorem fact1006 : ¬(T1Space (sp47)) :=
  have _h2212 : Nonempty (sp72) := condition136
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp72)))
private theorem fact1007 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h2215 : Nonempty (sp72) := condition136
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp72)))
private theorem fact1008 : ¬(T2Space (sp47)) :=
  have _h2218 : Nonempty (sp72) := condition136
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp72)))
private theorem fact1009 : TopologyByExample.DSpace (sp47) :=
  propLogic0 _ _ fact6 («conditional_rule.closed-extension-d-space» (X := (sp72)))
private theorem fact1010 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic1 _ _ fact7 («conditional_rule.closed-extension-well-filtered» (X := (sp72)))
private theorem fact1011 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic1 _ _ fact8 («conditional_rule.closed-extension-sober» (X := (sp72)))
private theorem fact1012 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic5 _ _ fact9 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp72)))
private theorem fact1013 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic28 _ _ _ fact10 («conditional_rule.closed-extension-scott» (X := (sp72)))
private theorem fact1014 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic1 _ _ fact11 («conditional_rule.closed-extension-b-space» (X := (sp72)))
private theorem fact1015 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic1 _ _ fact12 («conditional_rule.closed-extension-c-space» (X := (sp72)))
private theorem fact1016 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic1 _ _ fact13 («conditional_rule.closed-extension-core-compact» (X := (sp72)))
private theorem fact1017 : ¬(CompactSpace (sp47)) :=
  propLogic1 _ _ fact14 («conditional_rule.closed-extension-compact» (X := (sp72)))
private theorem fact1018 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic1 _ _ fact15 («conditional_rule.closed-extension-locally-compact» (X := (sp72)))
private theorem fact1019 : ¬(PrespectralSpace (sp47)) :=
  propLogic1 _ _ fact16 («conditional_rule.closed-extension-compact-open-basis» (X := (sp72)))
private theorem fact1020 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic1 _ _ fact17 («conditional_rule.closed-extension-coherent» (X := (sp72)))
private theorem fact1021 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic1 _ _ fact18 («conditional_rule.closed-extension-noetherian» (X := (sp72)))
private theorem fact1022 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h2247 : Nonempty (sp72) := condition136
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp72)))
private theorem fact1023 : ¬(Finite (sp47)) :=
  propLogic1 _ _ fact20 («conditional_rule.closed-extension-finite» (X := (sp72)))
private theorem fact1024 : ¬(Countable (sp47)) :=
  propLogic1 _ _ fact21 («conditional_rule.closed-extension-countable» (X := (sp72)))
private theorem fact1025 : ¬(FirstCountableTopology (sp47)) :=
  propLogic1 _ _ fact22 («conditional_rule.closed-extension-first-countable» (X := (sp72)))
private theorem fact1026 : ¬(SecondCountableTopology (sp47)) :=
  propLogic1 _ _ fact23 («conditional_rule.closed-extension-second-countable» (X := (sp72)))
private theorem fact1027 : BaireSpace (sp47) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp72)))
private theorem fact1028 : T0Space (sp47) :=
  propLogic0 _ _ fact25 («conditional_rule.closed-extension-t0» (X := (sp72)))
private theorem fact1029 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic1 _ _ fact58 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1030 : ¬(T1Space (sp22)) :=
  have _h2264 : Nonempty (sp52) := condition187
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1031 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2267 : Nonempty (sp52) := condition187
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1032 : ¬(T2Space (sp22)) :=
  have _h2270 : Nonempty (sp52) := condition187
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1033 : TopologyByExample.DSpace (sp22) :=
  propLogic0 _ _ fact62 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1034 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic1 _ _ fact63 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1035 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic1 _ _ fact64 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1036 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic5 _ _ fact65 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1037 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic144 _ _ _ fact66 fact62 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1038 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic1 _ _ fact67 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1039 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic1 _ _ fact68 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1040 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic1 _ _ fact69 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1041 : ¬(CompactSpace (sp22)) :=
  propLogic1 _ _ fact70 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1042 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic1 _ _ fact71 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1043 : ¬(PrespectralSpace (sp22)) :=
  propLogic1 _ _ fact72 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1044 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic1 _ _ fact73 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1045 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic1 _ _ fact74 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1046 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2299 : Nonempty (sp52) := condition187
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1047 : ¬(Finite (sp22)) :=
  propLogic1 _ _ fact76 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1048 : ¬(Countable (sp22)) :=
  propLogic1 _ _ fact77 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1049 : ¬(FirstCountableTopology (sp22)) :=
  propLogic1 _ _ fact78 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1050 : ¬(SecondCountableTopology (sp22)) :=
  propLogic1 _ _ fact79 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1051 : BaireSpace (sp22) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1052 : T0Space (sp22) :=
  propLogic0 _ _ fact81 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1053 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic1 _ _ fact84 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1054 : ¬(T1Space (sp14)) :=
  have _h2316 : Nonempty (sp41) := condition213
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1055 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2319 : Nonempty (sp41) := condition213
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1056 : ¬(T2Space (sp14)) :=
  have _h2322 : Nonempty (sp41) := condition213
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1057 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic1 _ _ fact95 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1058 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic1 _ _ fact97 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1059 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic1 _ _ fact99 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1060 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic5 _ _ fact101 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1061 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic28 _ _ _ fact103 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1062 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic1 _ _ fact105 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1063 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic1 _ _ fact107 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1064 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic0 _ _ fact109 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1065 : ¬(CompactSpace (sp14)) :=
  propLogic1 _ _ fact111 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1066 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic1 _ _ fact113 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1067 : ¬(PrespectralSpace (sp14)) :=
  propLogic1 _ _ fact115 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1068 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic1 _ _ fact117 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1069 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic1 _ _ fact119 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1070 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2351 : Nonempty (sp41) := condition213
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1071 : ¬(Finite (sp14)) :=
  propLogic1 _ _ fact125 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1072 : ¬(Countable (sp14)) :=
  propLogic1 _ _ fact127 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1073 : ¬(FirstCountableTopology (sp14)) :=
  propLogic1 _ _ fact128 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1074 : ¬(SecondCountableTopology (sp14)) :=
  propLogic1 _ _ fact129 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1075 : BaireSpace (sp14) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1076 : T0Space (sp14) :=
  propLogic0 _ _ fact134 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1077 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic54 _ _ fact135 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact1078 : ¬(T1Space (sp20)) :=
  propLogic12 _ _ fact1077 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp20)))
private theorem fact1079 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic54 _ _ fact151 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1080 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic12 _ _ fact1079 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp20)))
private theorem fact1081 : TopologyByExample.PathPreconnectedSpace (sp20) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp51)))
private theorem fact1082 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp51)) :=
  have _h2378 : Nonempty (sp72) := condition136
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp72)))
private theorem fact1083 : ¬(TopologyByExample.ArcConnectedSpace (sp20)) :=
  propLogic25 _ _ fact1082 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp51)))
private theorem fact1084 : ¬(T2Space (sp20)) :=
  propLogic20 _ _ _ fact1081 fact1083 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp20)))
private theorem fact1085 : TopologyByExample.DSpace (sp20) :=
  propLogic55 _ _ fact140 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1086 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic54 _ _ fact141 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1087 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic54 _ _ fact142 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1088 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic25 _ _ fact143 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1089 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic135 _ _ _ fact144 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1090 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic54 _ _ fact145 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1091 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic54 _ _ fact146 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1092 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic54 _ _ fact147 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1093 : CompactSpace (sp20) :=
  propLogic55 _ _ fact148 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1094 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic54 _ _ fact149 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1095 : ¬(PrespectralSpace (sp20)) :=
  propLogic54 _ _ fact150 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1096 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic54 _ _ fact152 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1097 : LocallyPathConnectedSpace (sp20) :=
  propLogic7 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp51)))
private theorem fact1098 : LocallyConnectedSpace (sp20) :=
  propLogic4 _ _ fact1097 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp20)))
private theorem fact1099 : CountablyCompactSpace (sp51) :=
  propLogic7 _ («conditional_rule.open-extension-countably-compact» (X := (sp72)))
private theorem fact1100 : CountablyCompactSpace (sp20) :=
  propLogic55 _ _ fact1099 («conditional_rule.closed-extension-countably-compact» (X := (sp51)))
private theorem fact1101 : ¬(FirstCountableTopology (sp20)) :=
  propLogic54 _ _ fact156 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1102 : ¬(PerfectlyNormalSpace (sp20)) :=
  propLogic8 _ _ _ fact1100 fact1101 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp20)))
private theorem fact1103 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic8 _ _ _ fact1098 fact1102 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp20)))
private theorem fact1104 : ¬(Finite (sp20)) :=
  propLogic54 _ _ fact154 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1105 : ¬(Countable (sp20)) :=
  propLogic54 _ _ fact155 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1106 : ¬(SecondCountableTopology (sp20)) :=
  propLogic54 _ _ fact157 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1107 : BaireSpace (sp20) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1108 : T0Space (sp20) :=
  propLogic55 _ _ fact159 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1109 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic54 _ _ fact186 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1110 : ¬(T1Space (sp4)) :=
  propLogic12 _ _ fact1109 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1111 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic54 _ _ fact202 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1112 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic12 _ _ fact1111 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact1113 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp25)))
private theorem fact1114 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp25)) :=
  have _h2443 : Nonempty (sp52) := condition187
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp52)))
private theorem fact1115 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic25 _ _ fact1114 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp25)))
private theorem fact1116 : ¬(T2Space (sp4)) :=
  propLogic20 _ _ _ fact1113 fact1115 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1117 : TopologyByExample.DSpace (sp4) :=
  propLogic55 _ _ fact191 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1118 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic54 _ _ fact192 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1119 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic54 _ _ fact193 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1120 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic25 _ _ fact194 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1121 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic98 _ _ _ fact195 fact191 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1122 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic54 _ _ fact196 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1123 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic54 _ _ fact197 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1124 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic54 _ _ fact198 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1125 : CompactSpace (sp4) :=
  propLogic55 _ _ fact199 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1126 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic54 _ _ fact200 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1127 : ¬(PrespectralSpace (sp4)) :=
  propLogic54 _ _ fact201 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1128 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic54 _ _ fact203 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1129 : LocallyPathConnectedSpace (sp4) :=
  propLogic7 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp25)))
private theorem fact1130 : LocallyConnectedSpace (sp4) :=
  propLogic4 _ _ fact1129 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp4)))
private theorem fact1131 : CountablyCompactSpace (sp25) :=
  propLogic7 _ («conditional_rule.open-extension-countably-compact» (X := (sp52)))
private theorem fact1132 : CountablyCompactSpace (sp4) :=
  propLogic55 _ _ fact1131 («conditional_rule.closed-extension-countably-compact» (X := (sp25)))
private theorem fact1133 : ¬(FirstCountableTopology (sp4)) :=
  propLogic54 _ _ fact207 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1134 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic8 _ _ _ fact1132 fact1133 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp4)))
private theorem fact1135 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic8 _ _ _ fact1130 fact1134 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp4)))
private theorem fact1136 : ¬(Finite (sp4)) :=
  propLogic54 _ _ fact205 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1137 : ¬(Countable (sp4)) :=
  propLogic54 _ _ fact206 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1138 : ¬(SecondCountableTopology (sp4)) :=
  propLogic54 _ _ fact208 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1139 : BaireSpace (sp4) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1140 : T0Space (sp4) :=
  propLogic55 _ _ fact210 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1141 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic54 _ _ fact211 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1142 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic54 _ _ fact217 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1143 : ¬(T1Space (sp2)) :=
  propLogic12 _ _ fact1142 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact1144 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic54 _ _ fact228 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1145 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic12 _ _ fact1144 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1146 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp18)))
private theorem fact1147 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp18)) :=
  have _h2510 : Nonempty (sp41) := condition213
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp41)))
private theorem fact1148 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic25 _ _ fact1147 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp18)))
private theorem fact1149 : ¬(T2Space (sp2)) :=
  propLogic20 _ _ _ fact1146 fact1148 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1150 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic54 _ _ fact218 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1151 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic54 _ _ fact219 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1152 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic25 _ _ fact220 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1153 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic135 _ _ _ fact221 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1154 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic54 _ _ fact222 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1155 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic54 _ _ fact223 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1156 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic55 _ _ fact224 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1157 : CompactSpace (sp2) :=
  propLogic55 _ _ fact225 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1158 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic54 _ _ fact226 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1159 : ¬(PrespectralSpace (sp2)) :=
  propLogic54 _ _ fact227 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1160 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic54 _ _ fact229 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1161 : ¬(TopologyByExample.CountableDimensionalSpace (sp41)) :=
  propLogic24 _ _ _ Shared02.fact1328 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp71)))
private theorem fact1162 : ¬(TopologyByExample.CountableDimensionalSpace (sp18)) :=
  propLogic1 _ _ fact1161 («conditional_rule.open-extension-countable-dimensional» (X := (sp41)))
private theorem fact1163 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic54 _ _ fact1162 («conditional_rule.closed-extension-countable-dimensional» (X := (sp18)))
private theorem fact1164 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic12 _ _ fact1163 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (sp2)))
private theorem fact1165 : ¬(Finite (sp2)) :=
  propLogic54 _ _ fact231 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1166 : ¬(Countable (sp2)) :=
  propLogic54 _ _ fact232 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1167 : ¬(FirstCountableTopology (sp2)) :=
  propLogic54 _ _ fact233 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1168 : ¬(SecondCountableTopology (sp2)) :=
  propLogic54 _ _ fact234 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1169 : BaireSpace (sp2) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1170 : T0Space (sp2) :=
  propLogic55 _ _ fact236 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1171 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic1 _ _ fact237 («conditional_rule.closed-extension-t-d» (X := (sp82)))
private theorem fact1172 : ¬(T1Space (sp61)) :=
  have _h2559 : Nonempty (sp82) := condition336
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp82)))
private theorem fact1173 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h2562 : Nonempty (sp82) := condition336
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp82)))
private theorem fact1174 : ¬(T2Space (sp61)) :=
  have _h2565 : Nonempty (sp82) := condition336
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp82)))
private theorem fact1175 : TopologyByExample.DSpace (sp61) :=
  propLogic0 _ _ fact241 («conditional_rule.closed-extension-d-space» (X := (sp82)))
private theorem fact1176 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic1 _ _ fact242 («conditional_rule.closed-extension-well-filtered» (X := (sp82)))
private theorem fact1177 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic1 _ _ fact243 («conditional_rule.closed-extension-sober» (X := (sp82)))
private theorem fact1178 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic5 _ _ fact244 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp82)))
private theorem fact1179 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic28 _ _ _ fact245 («conditional_rule.closed-extension-scott» (X := (sp82)))
private theorem fact1180 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic1 _ _ fact246 («conditional_rule.closed-extension-b-space» (X := (sp82)))
private theorem fact1181 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic1 _ _ fact247 («conditional_rule.closed-extension-c-space» (X := (sp82)))
private theorem fact1182 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic1 _ _ fact248 («conditional_rule.closed-extension-core-compact» (X := (sp82)))
private theorem fact1183 : ¬(CompactSpace (sp61)) :=
  propLogic1 _ _ fact249 («conditional_rule.closed-extension-compact» (X := (sp82)))
private theorem fact1184 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic1 _ _ fact250 («conditional_rule.closed-extension-locally-compact» (X := (sp82)))
private theorem fact1185 : ¬(PrespectralSpace (sp61)) :=
  propLogic1 _ _ fact251 («conditional_rule.closed-extension-compact-open-basis» (X := (sp82)))
private theorem fact1186 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic0 _ _ fact252 («conditional_rule.closed-extension-coherent» (X := (sp82)))
private theorem fact1187 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic1 _ _ fact253 («conditional_rule.closed-extension-noetherian» (X := (sp82)))
private theorem fact1188 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h2594 : Nonempty (sp82) := condition336
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp82)))
private theorem fact1189 : ¬(Finite (sp61)) :=
  propLogic1 _ _ fact255 («conditional_rule.closed-extension-finite» (X := (sp82)))
private theorem fact1190 : ¬(Countable (sp61)) :=
  propLogic1 _ _ fact256 («conditional_rule.closed-extension-countable» (X := (sp82)))
private theorem fact1191 : ¬(FirstCountableTopology (sp61)) :=
  propLogic1 _ _ fact257 («conditional_rule.closed-extension-first-countable» (X := (sp82)))
private theorem fact1192 : ¬(SecondCountableTopology (sp61)) :=
  propLogic1 _ _ fact258 («conditional_rule.closed-extension-second-countable» (X := (sp82)))
private theorem fact1193 : BaireSpace (sp61) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp82)))
private theorem fact1194 : T0Space (sp61) :=
  propLogic0 _ _ fact260 («conditional_rule.closed-extension-t0» (X := (sp82)))
private theorem fact1195 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic1 _ _ fact285 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1196 : ¬(T1Space (sp17)) :=
  have _h2611 : Nonempty (sp45) := condition388
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1197 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2614 : Nonempty (sp45) := condition388
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1198 : ¬(T2Space (sp17)) :=
  have _h2617 : Nonempty (sp45) := condition388
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1199 : TopologyByExample.DSpace (sp17) :=
  propLogic0 _ _ fact289 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1200 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic1 _ _ fact290 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1201 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic1 _ _ fact291 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1202 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic5 _ _ fact292 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1203 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic144 _ _ _ fact293 fact289 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1204 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic1 _ _ fact294 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1205 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic1 _ _ fact295 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1206 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic1 _ _ fact296 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1207 : ¬(CompactSpace (sp17)) :=
  propLogic1 _ _ fact297 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1208 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic1 _ _ fact298 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1209 : ¬(PrespectralSpace (sp17)) :=
  propLogic1 _ _ fact299 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1210 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic0 _ _ fact300 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1211 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic1 _ _ fact301 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1212 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2646 : Nonempty (sp45) := condition388
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1213 : ¬(Finite (sp17)) :=
  propLogic1 _ _ fact303 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1214 : ¬(Countable (sp17)) :=
  propLogic1 _ _ fact304 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1215 : ¬(FirstCountableTopology (sp17)) :=
  propLogic1 _ _ fact305 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1216 : ¬(SecondCountableTopology (sp17)) :=
  propLogic1 _ _ fact306 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1217 : BaireSpace (sp17) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1218 : T0Space (sp17) :=
  propLogic0 _ _ fact308 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1219 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic1 _ _ fact309 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1220 : ¬(T1Space (sp39)) :=
  have _h2663 : Nonempty (sp69) := condition413
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1221 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h2666 : Nonempty (sp69) := condition413
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1222 : ¬(T2Space (sp39)) :=
  have _h2669 : Nonempty (sp69) := condition413
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1223 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic1 _ _ fact313 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1224 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic1 _ _ fact314 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1225 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic1 _ _ fact315 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1226 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic5 _ _ fact316 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1227 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic28 _ _ _ fact317 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1228 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic1 _ _ fact318 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1229 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic1 _ _ fact319 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1230 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic0 _ _ fact320 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1231 : ¬(CompactSpace (sp39)) :=
  propLogic1 _ _ fact321 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1232 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic1 _ _ fact322 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1233 : ¬(PrespectralSpace (sp39)) :=
  propLogic1 _ _ fact323 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1234 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic0 _ _ fact324 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1235 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic1 _ _ fact325 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1236 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h2698 : Nonempty (sp69) := condition413
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1237 : ¬(Finite (sp39)) :=
  propLogic1 _ _ fact327 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1238 : ¬(Countable (sp39)) :=
  propLogic1 _ _ fact328 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1239 : ¬(FirstCountableTopology (sp39)) :=
  propLogic1 _ _ fact329 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1240 : ¬(SecondCountableTopology (sp39)) :=
  propLogic1 _ _ fact330 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1241 : BaireSpace (sp39) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1242 : T0Space (sp39) :=
  propLogic0 _ _ fact332 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1243 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic54 _ _ fact333 («conditional_rule.closed-extension-t-d» (X := (sp62)))
private theorem fact1244 : ¬(T1Space (sp30)) :=
  propLogic12 _ _ fact1243 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp30)))
private theorem fact1245 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic54 _ _ fact341 («conditional_rule.closed-extension-well-filtered» (X := (sp62)))
private theorem fact1246 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic2 _ _ fact1245 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp30)))
private theorem fact1247 : TopologyByExample.PathPreconnectedSpace (sp30) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp62)))
private theorem fact1248 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp62)) :=
  have _h2725 : Nonempty (sp82) := condition336
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp82)))
private theorem fact1249 : ¬(TopologyByExample.ArcConnectedSpace (sp30)) :=
  propLogic25 _ _ fact1248 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp62)))
private theorem fact1250 : ¬(T2Space (sp30)) :=
  propLogic20 _ _ _ fact1247 fact1249 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp30)))
private theorem fact1251 : TopologyByExample.DSpace (sp30) :=
  propLogic55 _ _ fact340 («conditional_rule.closed-extension-d-space» (X := (sp62)))
private theorem fact1252 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic54 _ _ fact342 («conditional_rule.closed-extension-sober» (X := (sp62)))
private theorem fact1253 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic25 _ _ fact343 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp62)))
private theorem fact1254 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic135 _ _ _ fact344 («conditional_rule.closed-extension-scott» (X := (sp62)))
private theorem fact1255 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic54 _ _ fact345 («conditional_rule.closed-extension-b-space» (X := (sp62)))
private theorem fact1256 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic54 _ _ fact346 («conditional_rule.closed-extension-c-space» (X := (sp62)))
private theorem fact1257 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic54 _ _ fact347 («conditional_rule.closed-extension-core-compact» (X := (sp62)))
private theorem fact1258 : CompactSpace (sp30) :=
  propLogic55 _ _ fact348 («conditional_rule.closed-extension-compact» (X := (sp62)))
private theorem fact1259 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic54 _ _ fact349 («conditional_rule.closed-extension-locally-compact» (X := (sp62)))
private theorem fact1260 : ¬(PrespectralSpace (sp30)) :=
  propLogic54 _ _ fact350 («conditional_rule.closed-extension-compact-open-basis» (X := (sp62)))
private theorem fact1261 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic55 _ _ fact351 («conditional_rule.closed-extension-coherent» (X := (sp62)))
private theorem fact1262 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic54 _ _ fact352 («conditional_rule.closed-extension-noetherian» (X := (sp62)))
private theorem fact1263 : LocallyPathConnectedSpace (sp30) :=
  propLogic7 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp62)))
private theorem fact1264 : LocallyConnectedSpace (sp30) :=
  propLogic4 _ _ fact1263 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp30)))
private theorem fact1265 : CountablyCompactSpace (sp62) :=
  propLogic7 _ («conditional_rule.open-extension-countably-compact» (X := (sp82)))
private theorem fact1266 : CountablyCompactSpace (sp30) :=
  propLogic55 _ _ fact1265 («conditional_rule.closed-extension-countably-compact» (X := (sp62)))
private theorem fact1267 : ¬(FirstCountableTopology (sp30)) :=
  propLogic54 _ _ fact356 («conditional_rule.closed-extension-first-countable» (X := (sp62)))
private theorem fact1268 : ¬(PerfectlyNormalSpace (sp30)) :=
  propLogic8 _ _ _ fact1266 fact1267 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp30)))
private theorem fact1269 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic8 _ _ _ fact1264 fact1268 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp30)))
private theorem fact1270 : ¬(Finite (sp30)) :=
  propLogic54 _ _ fact354 («conditional_rule.closed-extension-finite» (X := (sp62)))
private theorem fact1271 : ¬(Countable (sp30)) :=
  propLogic54 _ _ fact355 («conditional_rule.closed-extension-countable» (X := (sp62)))
private theorem fact1272 : ¬(SecondCountableTopology (sp30)) :=
  propLogic54 _ _ fact357 («conditional_rule.closed-extension-second-countable» (X := (sp62)))
private theorem fact1273 : BaireSpace (sp30) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp62)))
private theorem fact1274 : T0Space (sp30) :=
  propLogic55 _ _ fact359 («conditional_rule.closed-extension-t0» (X := (sp62)))
private theorem fact1275 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic54 _ _ fact385 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact1276 : ¬(T1Space (sp3)) :=
  propLogic12 _ _ fact1275 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1277 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic54 _ _ fact393 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1278 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic2 _ _ fact1277 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1279 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact1280 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h2790 : Nonempty (sp45) := condition388
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp45)))
private theorem fact1281 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic25 _ _ fact1280 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact1282 : ¬(T2Space (sp3)) :=
  propLogic20 _ _ _ fact1279 fact1281 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1283 : TopologyByExample.DSpace (sp3) :=
  propLogic55 _ _ fact392 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1284 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic54 _ _ fact394 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1285 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic25 _ _ fact395 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1286 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic98 _ _ _ fact396 fact392 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1287 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic54 _ _ fact397 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1288 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic54 _ _ fact398 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1289 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic54 _ _ fact399 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1290 : CompactSpace (sp3) :=
  propLogic55 _ _ fact400 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1291 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic54 _ _ fact401 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1292 : ¬(PrespectralSpace (sp3)) :=
  propLogic54 _ _ fact402 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1293 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic55 _ _ fact403 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1294 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic54 _ _ fact404 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1295 : LocallyPathConnectedSpace (sp3) :=
  propLogic7 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp21)))
private theorem fact1296 : LocallyConnectedSpace (sp3) :=
  propLogic4 _ _ fact1295 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact1297 : CountablyCompactSpace (sp21) :=
  propLogic7 _ («conditional_rule.open-extension-countably-compact» (X := (sp45)))
private theorem fact1298 : CountablyCompactSpace (sp3) :=
  propLogic55 _ _ fact1297 («conditional_rule.closed-extension-countably-compact» (X := (sp21)))
private theorem fact1299 : ¬(FirstCountableTopology (sp3)) :=
  propLogic54 _ _ fact408 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1300 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic8 _ _ _ fact1298 fact1299 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact1301 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic8 _ _ _ fact1296 fact1300 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact1302 : ¬(Finite (sp3)) :=
  propLogic54 _ _ fact406 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1303 : ¬(Countable (sp3)) :=
  propLogic54 _ _ fact407 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1304 : ¬(SecondCountableTopology (sp3)) :=
  propLogic54 _ _ fact409 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1305 : BaireSpace (sp3) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1306 : T0Space (sp3) :=
  propLogic55 _ _ fact411 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1307 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic54 _ _ fact412 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1308 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic54 _ _ fact417 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1309 : ¬(T1Space (sp16)) :=
  propLogic12 _ _ fact1308 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp16)))
private theorem fact1310 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic54 _ _ fact418 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1311 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic2 _ _ fact1310 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp16)))
private theorem fact1312 : TopologyByExample.PathPreconnectedSpace (sp16) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1313 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h2857 : Nonempty (sp69) := condition413
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp69)))
private theorem fact1314 : ¬(TopologyByExample.ArcConnectedSpace (sp16)) :=
  propLogic25 _ _ fact1313 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1315 : ¬(T2Space (sp16)) :=
  propLogic20 _ _ _ fact1312 fact1314 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp16)))
private theorem fact1316 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic54 _ _ fact419 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1317 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic25 _ _ fact420 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1318 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic135 _ _ _ fact421 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1319 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic54 _ _ fact422 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1320 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic54 _ _ fact423 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1321 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic55 _ _ fact424 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1322 : CompactSpace (sp16) :=
  propLogic55 _ _ fact425 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1323 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic54 _ _ fact426 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1324 : ¬(PrespectralSpace (sp16)) :=
  propLogic54 _ _ fact427 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1325 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic55 _ _ fact428 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1326 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic54 _ _ fact429 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1327 : ¬(TopologyByExample.CountableDimensionalSpace (sp69)) :=
  propLogic24 _ _ _ Shared02.fact1328 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1328 : ¬(TopologyByExample.CountableDimensionalSpace (sp44)) :=
  propLogic1 _ _ fact1327 («conditional_rule.open-extension-countable-dimensional» (X := (sp69)))
private theorem fact1329 : ¬(TopologyByExample.CountableDimensionalSpace (sp16)) :=
  propLogic54 _ _ fact1328 («conditional_rule.closed-extension-countable-dimensional» (X := (sp44)))
private theorem fact1330 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic12 _ _ fact1329 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (sp16)))
private theorem fact1331 : ¬(Finite (sp16)) :=
  propLogic54 _ _ fact431 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1332 : ¬(Countable (sp16)) :=
  propLogic54 _ _ fact432 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1333 : ¬(FirstCountableTopology (sp16)) :=
  propLogic54 _ _ fact433 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1334 : ¬(SecondCountableTopology (sp16)) :=
  propLogic54 _ _ fact434 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1335 : BaireSpace (sp16) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1336 : T0Space (sp16) :=
  propLogic55 _ _ fact436 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1337 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic1 _ _ fact437 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact1338 : ¬(T1Space (sp8)) :=
  have _h2906 : Nonempty (sp32) := condition527
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1339 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2909 : Nonempty (sp32) := condition527
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1340 : ¬(T2Space (sp8)) :=
  have _h2912 : Nonempty (sp32) := condition527
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1341 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic1 _ _ fact441 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1342 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic1 _ _ fact442 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1343 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic1 _ _ fact443 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1344 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic5 _ _ fact444 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1345 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic28 _ _ _ fact445 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1346 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic1 _ _ fact446 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1347 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic1 _ _ fact447 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1348 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic1 _ _ fact448 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1349 : ¬(CompactSpace (sp8)) :=
  propLogic1 _ _ fact449 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1350 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic1 _ _ fact450 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1351 : ¬(PrespectralSpace (sp8)) :=
  propLogic1 _ _ fact451 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1352 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic1 _ _ fact452 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1353 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic1 _ _ fact453 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1354 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2941 : Nonempty (sp32) := condition527
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1355 : ¬(Finite (sp8)) :=
  propLogic1 _ _ fact455 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1356 : Countable (sp8) :=
  propLogic0 _ _ fact456 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1357 : ¬(FirstCountableTopology (sp8)) :=
  propLogic1 _ _ fact457 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1358 : ¬(SecondCountableTopology (sp8)) :=
  propLogic1 _ _ fact458 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1359 : BaireSpace (sp8) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1360 : T0Space (sp8) :=
  propLogic0 _ _ fact460 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1361 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic1 _ _ fact462 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1362 : ¬(T1Space (sp35)) :=
  have _h2958 : Nonempty (sp65) := condition552
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1363 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h2961 : Nonempty (sp65) := condition552
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1364 : ¬(T2Space (sp35)) :=
  have _h2964 : Nonempty (sp65) := condition552
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1365 : TopologyByExample.DSpace (sp35) :=
  propLogic0 _ _ fact466 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1366 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic1 _ _ fact467 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1367 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic1 _ _ fact468 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1368 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic5 _ _ fact469 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1369 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic28 _ _ _ fact470 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1370 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic1 _ _ fact471 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1371 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic1 _ _ fact472 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1372 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic1 _ _ fact473 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1373 : ¬(CompactSpace (sp35)) :=
  propLogic1 _ _ fact474 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1374 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic1 _ _ fact475 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1375 : ¬(PrespectralSpace (sp35)) :=
  propLogic1 _ _ fact476 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1376 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic1 _ _ fact477 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1377 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic1 _ _ fact478 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1378 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h2993 : Nonempty (sp65) := condition552
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1379 : ¬(Finite (sp35)) :=
  propLogic1 _ _ fact480 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1380 : Countable (sp35) :=
  propLogic0 _ _ fact481 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1381 : ¬(FirstCountableTopology (sp35)) :=
  propLogic1 _ _ fact482 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1382 : ¬(SecondCountableTopology (sp35)) :=
  propLogic1 _ _ fact483 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1383 : BaireSpace (sp35) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1384 : T0Space (sp35) :=
  propLogic0 _ _ fact485 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1385 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic21 _ _ _ Shared01.fact105 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1386 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic41 _ _ _ fact1385 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1387 : ¬(T1Space (sp7)) :=
  propLogic37 _ _ _ Shared03.fact1677 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1388 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic37 _ _ _ Shared01.fact1295 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1389 : ¬(T2Space (sp7)) :=
  propLogic37 _ _ _ Shared01.fact1313 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1390 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic24 _ _ _ Shared03.fact1162 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1391 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic41 _ _ _ fact1390 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1392 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic21 _ _ _ Shared01.fact110 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1393 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic41 _ _ _ fact1392 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1394 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic21 _ _ _ Shared01.fact103 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1395 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic41 _ _ _ fact1394 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1396 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic21 _ _ _ Shared01.fact72 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1397 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic41 _ _ _ fact1396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1398 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic31 _ _ _ Shared03.fact1528 Shared01.fact99 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1399 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic43 _ _ _ Shared03.fact787 fact1398 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1400 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic21 _ _ _ Shared01.fact77 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1401 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic41 _ _ _ fact1400 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1402 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic21 _ _ _ Shared01.fact79 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1403 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic41 _ _ _ fact1402 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1404 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic21 _ _ _ Shared01.fact88 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1405 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic41 _ _ _ fact1404 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1406 : ¬(CompactSpace (sp31)) :=
  propLogic21 _ _ _ Shared01.fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1407 : ¬(CompactSpace (sp7)) :=
  propLogic41 _ _ _ fact1406 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1408 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic21 _ _ _ Shared01.fact94 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1409 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic41 _ _ _ fact1408 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1410 : ¬(PrespectralSpace (sp31)) :=
  propLogic21 _ _ _ Shared01.fact87 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1411 : ¬(PrespectralSpace (sp7)) :=
  propLogic41 _ _ _ fact1410 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1412 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic37 _ _ _ Shared03.fact768 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1413 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic37 _ _ _ Shared03.fact1243 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1414 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic37 _ _ _ Shared01.fact1319 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1415 : ¬(Finite (sp7)) :=
  propLogic37 _ _ _ Shared01.fact366 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1416 : Countable (sp70) :=
  propLogic55 _ _ Shared03.fact573 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1417 : Countable (sp31) :=
  propLogic31 _ _ _ Shared03.fact1168 fact1416 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1418 : Countable (sp7) :=
  propLogic43 _ _ _ Shared03.fact791 fact1417 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1419 : ¬(FirstCountableTopology (sp31)) :=
  propLogic21 _ _ _ Shared01.fact91 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1420 : ¬(FirstCountableTopology (sp7)) :=
  propLogic41 _ _ _ fact1419 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1421 : ¬(SecondCountableTopology (sp31)) :=
  propLogic21 _ _ _ Shared01.fact100 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1422 : ¬(SecondCountableTopology (sp7)) :=
  propLogic41 _ _ _ fact1421 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1423 : BaireSpace (sp31) :=
  propLogic31 _ _ _ Shared03.fact1158 Shared01.fact78 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1424 : BaireSpace (sp7) :=
  propLogic43 _ _ _ Shared03.fact1228 fact1423 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1425 : T0Space (sp31) :=
  propLogic31 _ _ _ Shared03.fact1171 Shared01.fact107 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1426 : T0Space (sp7) :=
  propLogic43 _ _ _ Shared03.fact802 fact1425 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1427 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic1 _ _ fact510 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1428 : ¬(T1Space (sp38)) :=
  have _h3094 : Nonempty (sp68) := condition602
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1429 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h3097 : Nonempty (sp68) := condition602
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1430 : ¬(T2Space (sp38)) :=
  have _h3100 : Nonempty (sp68) := condition602
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1431 : TopologyByExample.DSpace (sp38) :=
  propLogic0 _ _ fact514 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1432 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic1 _ _ fact515 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1433 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic1 _ _ fact516 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1434 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic5 _ _ fact517 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1435 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic144 _ _ _ fact34 fact514 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1436 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic1 _ _ fact518 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1437 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic1 _ _ fact37 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1438 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic1 _ _ fact39 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1439 : ¬(CompactSpace (sp38)) :=
  propLogic1 _ _ fact519 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1440 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic1 _ _ fact42 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1441 : ¬(PrespectralSpace (sp38)) :=
  propLogic1 _ _ fact520 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1442 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic1 _ _ fact45 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1443 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic1 _ _ fact521 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1444 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h3129 : Nonempty (sp68) := condition602
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1445 : ¬(Finite (sp38)) :=
  propLogic1 _ _ fact523 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1446 : Countable (sp38) :=
  propLogic0 _ _ fact524 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1447 : ¬(FirstCountableTopology (sp38)) :=
  propLogic1 _ _ fact51 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1448 : ¬(SecondCountableTopology (sp38)) :=
  propLogic1 _ _ fact53 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1449 : BaireSpace (sp38) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1450 : T0Space (sp38) :=
  propLogic0 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1451 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic54 _ _ fact526 («conditional_rule.closed-extension-t-d» (X := (sp10)))
private theorem fact1452 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic54 _ _ fact531 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1453 : ¬(T1Space (sp1)) :=
  propLogic12 _ _ fact1452 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1454 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic54 _ _ fact542 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1455 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic12 _ _ fact1454 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1456 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp10)))
private theorem fact1457 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  have _h3158 : Nonempty (sp32) := condition527
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp32)))
private theorem fact1458 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic25 _ _ fact1457 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp10)))
private theorem fact1459 : ¬(T2Space (sp1)) :=
  propLogic20 _ _ _ fact1456 fact1458 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1460 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic54 _ _ fact532 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1461 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic54 _ _ fact533 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1462 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic25 _ _ fact534 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1463 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic135 _ _ _ fact535 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1464 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic54 _ _ fact536 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1465 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic54 _ _ fact537 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1466 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic54 _ _ fact538 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1467 : CompactSpace (sp1) :=
  propLogic55 _ _ fact539 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1468 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic54 _ _ fact540 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1469 : ¬(PrespectralSpace (sp1)) :=
  propLogic54 _ _ fact541 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1470 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic54 _ _ fact543 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1471 : LocallyPathConnectedSpace (sp1) :=
  propLogic7 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp10)))
private theorem fact1472 : LocallyConnectedSpace (sp1) :=
  propLogic4 _ _ fact1471 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1473 : CountablyCompactSpace (sp10) :=
  propLogic7 _ («conditional_rule.open-extension-countably-compact» (X := (sp32)))
private theorem fact1474 : CountablyCompactSpace (sp1) :=
  propLogic55 _ _ fact1473 («conditional_rule.closed-extension-countably-compact» (X := (sp10)))
private theorem fact1475 : ¬(FirstCountableTopology (sp1)) :=
  propLogic54 _ _ fact547 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1476 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic8 _ _ _ fact1474 fact1475 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact1477 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic8 _ _ _ fact1472 fact1476 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact1478 : ¬(Finite (sp1)) :=
  propLogic54 _ _ fact545 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1479 : Countable (sp1) :=
  propLogic55 _ _ fact546 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1480 : ¬(SecondCountableTopology (sp1)) :=
  propLogic54 _ _ fact548 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1481 : BaireSpace (sp1) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1482 : T0Space (sp1) :=
  propLogic55 _ _ fact550 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1483 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic54 _ _ fact551 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact1484 : ¬(T1Space (sp11)) :=
  propLogic12 _ _ fact1483 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1485 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic54 _ _ fact567 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1486 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic12 _ _ fact1485 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp11)))
private theorem fact1487 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp37)))
private theorem fact1488 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp37)) :=
  have _h3221 : Nonempty (sp65) := condition552
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp65)))
private theorem fact1489 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic25 _ _ fact1488 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp37)))
private theorem fact1490 : ¬(T2Space (sp11)) :=
  propLogic20 _ _ _ fact1487 fact1489 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1491 : TopologyByExample.DSpace (sp11) :=
  propLogic55 _ _ fact556 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1492 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic54 _ _ fact557 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1493 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic54 _ _ fact558 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1494 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic25 _ _ fact559 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1495 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic135 _ _ _ fact560 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1496 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic54 _ _ fact561 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1497 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic54 _ _ fact562 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1498 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic54 _ _ fact563 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1499 : CompactSpace (sp11) :=
  propLogic55 _ _ fact564 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1500 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic54 _ _ fact565 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1501 : ¬(PrespectralSpace (sp11)) :=
  propLogic54 _ _ fact566 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1502 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic54 _ _ fact568 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1503 : LocallyPathConnectedSpace (sp11) :=
  propLogic7 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp37)))
private theorem fact1504 : LocallyConnectedSpace (sp11) :=
  propLogic4 _ _ fact1503 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1505 : CountablyCompactSpace (sp37) :=
  propLogic7 _ («conditional_rule.open-extension-countably-compact» (X := (sp65)))
private theorem fact1506 : CountablyCompactSpace (sp11) :=
  propLogic55 _ _ fact1505 («conditional_rule.closed-extension-countably-compact» (X := (sp37)))
private theorem fact1507 : ¬(FirstCountableTopology (sp11)) :=
  propLogic54 _ _ fact572 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1508 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic8 _ _ _ fact1506 fact1507 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact1509 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic8 _ _ _ fact1504 fact1508 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact1510 : ¬(Finite (sp11)) :=
  propLogic54 _ _ fact570 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1511 : Countable (sp11) :=
  propLogic55 _ _ fact571 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1512 : ¬(SecondCountableTopology (sp11)) :=
  propLogic54 _ _ fact573 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1513 : BaireSpace (sp11) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1514 : T0Space (sp11) :=
  propLogic55 _ _ fact575 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1515 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic1 _ _ fact1386 («conditional_rule.open-extension-t-d» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1516 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h3277 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h3277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1517 : Nonempty (sp7) := by
  have h3278 : Nonempty TopologyByExample.PosetTwoZeros := condition1516
  let : Nonempty TopologyByExample.PosetTwoZeros := h3278
  have h3276 : Nonempty (sp7) := inferInstance
  exact h3276
private theorem fact1518 : ¬(T1Space (sp0)) :=
  have _h3279 : Nonempty (sp7) := condition1517
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp7)))
private theorem fact1519 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h3282 : Nonempty (sp7) := condition1517
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp7)))
private theorem fact1520 : ¬(T2Space (sp0)) :=
  have _h3285 : Nonempty (sp7) := condition1517
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp7)))
private theorem fact1521 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic1 _ _ fact1391 («conditional_rule.open-extension-d-space» (X := (sp7)))
private theorem fact1522 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic1 _ _ fact1393 («conditional_rule.open-extension-well-filtered» (X := (sp7)))
private theorem fact1523 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic1 _ _ fact1395 («conditional_rule.open-extension-sober» (X := (sp7)))
private theorem fact1524 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic1 _ _ fact1397 («conditional_rule.open-extension-alexandrov» (X := (sp7)))
private theorem fact1525 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic0 _ _ fact1399 («conditional_rule.open-extension-scott» (X := (sp7)))
private theorem fact1526 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic1 _ _ fact1401 («conditional_rule.open-extension-b-space» (X := (sp7)))
private theorem fact1527 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic1 _ _ fact1403 («conditional_rule.open-extension-c-space» (X := (sp7)))
private theorem fact1528 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic1 _ _ fact1405 («conditional_rule.open-extension-core-compact» (X := (sp7)))
private theorem fact1529 : CompactSpace (sp0) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp7)))
private theorem fact1530 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic1 _ _ fact1409 («conditional_rule.open-extension-locally-compact» (X := (sp7)))
private theorem fact1531 : ¬(PrespectralSpace (sp0)) :=
  propLogic1 _ _ fact1411 («conditional_rule.open-extension-compact-open-basis» (X := (sp7)))
private theorem fact1532 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic1 _ _ fact1412 («conditional_rule.open-extension-coherent» (X := (sp7)))
private theorem fact1533 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic1 _ _ fact1413 («conditional_rule.open-extension-noetherian» (X := (sp7)))
private theorem fact1534 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h3314 : Nonempty (sp7) := condition1517
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp7)))
private theorem fact1535 : ¬(Finite (sp0)) :=
  propLogic1 _ _ fact1415 («conditional_rule.open-extension-finite» (X := (sp7)))
private theorem fact1536 : Countable (sp0) :=
  propLogic0 _ _ fact1418 («conditional_rule.open-extension-countable» (X := (sp7)))
private theorem fact1537 : ¬(FirstCountableTopology (sp0)) :=
  propLogic1 _ _ fact1420 («conditional_rule.open-extension-first-countable» (X := (sp7)))
private theorem fact1538 : ¬(SecondCountableTopology (sp0)) :=
  propLogic1 _ _ fact1422 («conditional_rule.open-extension-second-countable» (X := (sp7)))
private theorem fact1539 : BaireSpace (sp0) :=
  propLogic0 _ _ fact1424 («conditional_rule.open-extension-baire» (X := (sp7)))
private theorem fact1540 : T0Space (sp0) :=
  propLogic0 _ _ fact1426 («conditional_rule.open-extension-t0» (X := (sp7)))
private theorem fact1541 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic54 _ _ fact601 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact1542 : ¬(T1Space (sp15)) :=
  propLogic12 _ _ fact1541 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp15)))
private theorem fact1543 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic54 _ _ fact617 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1544 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic12 _ _ fact1543 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp15)))
private theorem fact1545 : TopologyByExample.PathPreconnectedSpace (sp15) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp43)))
private theorem fact1546 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp43)) :=
  have _h3341 : Nonempty (sp68) := condition602
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1547 : ¬(TopologyByExample.ArcConnectedSpace (sp15)) :=
  propLogic25 _ _ fact1546 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp43)))
private theorem fact1548 : ¬(T2Space (sp15)) :=
  propLogic20 _ _ _ fact1545 fact1547 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp15)))
private theorem fact1549 : TopologyByExample.DSpace (sp15) :=
  propLogic55 _ _ fact606 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1550 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic54 _ _ fact607 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1551 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic54 _ _ fact608 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1552 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic25 _ _ fact609 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1553 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic98 _ _ _ fact610 fact606 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1554 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic54 _ _ fact611 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1555 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic54 _ _ fact612 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1556 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic54 _ _ fact613 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1557 : CompactSpace (sp15) :=
  propLogic55 _ _ fact614 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1558 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic54 _ _ fact615 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1559 : ¬(PrespectralSpace (sp15)) :=
  propLogic54 _ _ fact616 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1560 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic54 _ _ fact618 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1561 : LocallyPathConnectedSpace (sp15) :=
  propLogic7 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp43)))
private theorem fact1562 : LocallyConnectedSpace (sp15) :=
  propLogic4 _ _ fact1561 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp15)))
private theorem fact1563 : CountablyCompactSpace (sp43) :=
  propLogic7 _ («conditional_rule.open-extension-countably-compact» (X := (sp68)))
private theorem fact1564 : CountablyCompactSpace (sp15) :=
  propLogic55 _ _ fact1563 («conditional_rule.closed-extension-countably-compact» (X := (sp43)))
private theorem fact1565 : ¬(FirstCountableTopology (sp15)) :=
  propLogic54 _ _ fact622 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1566 : ¬(PerfectlyNormalSpace (sp15)) :=
  propLogic8 _ _ _ fact1564 fact1565 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp15)))
private theorem fact1567 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic8 _ _ _ fact1562 fact1566 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp15)))
private theorem fact1568 : ¬(Finite (sp15)) :=
  propLogic54 _ _ fact620 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1569 : Countable (sp15) :=
  propLogic55 _ _ fact621 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1570 : ¬(SecondCountableTopology (sp15)) :=
  propLogic54 _ _ fact623 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1571 : BaireSpace (sp15) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1572 : T0Space (sp15) :=
  propLogic55 _ _ fact625 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1573 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic1 _ _ fact626 («conditional_rule.closed-extension-t-d» (X := (sp83)))
private theorem fact1574 : ¬(T1Space (sp63)) :=
  have _h3396 : Nonempty (sp83) := condition676
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp83)))
private theorem fact1575 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h3399 : Nonempty (sp83) := condition676
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp83)))
private theorem fact1576 : ¬(T2Space (sp63)) :=
  have _h3402 : Nonempty (sp83) := condition676
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp83)))
private theorem fact1577 : TopologyByExample.DSpace (sp63) :=
  propLogic0 _ _ fact630 («conditional_rule.closed-extension-d-space» (X := (sp83)))
private theorem fact1578 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic1 _ _ fact631 («conditional_rule.closed-extension-well-filtered» (X := (sp83)))
private theorem fact1579 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic1 _ _ fact632 («conditional_rule.closed-extension-sober» (X := (sp83)))
private theorem fact1580 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic5 _ _ fact633 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp83)))
private theorem fact1581 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic28 _ _ _ fact634 («conditional_rule.closed-extension-scott» (X := (sp83)))
private theorem fact1582 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic1 _ _ fact635 («conditional_rule.closed-extension-b-space» (X := (sp83)))
private theorem fact1583 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic1 _ _ fact636 («conditional_rule.closed-extension-c-space» (X := (sp83)))
private theorem fact1584 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic1 _ _ fact637 («conditional_rule.closed-extension-core-compact» (X := (sp83)))
private theorem fact1585 : ¬(CompactSpace (sp63)) :=
  propLogic1 _ _ fact638 («conditional_rule.closed-extension-compact» (X := (sp83)))
private theorem fact1586 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic1 _ _ fact639 («conditional_rule.closed-extension-locally-compact» (X := (sp83)))
private theorem fact1587 : ¬(PrespectralSpace (sp63)) :=
  propLogic1 _ _ fact640 («conditional_rule.closed-extension-compact-open-basis» (X := (sp83)))
private theorem fact1588 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic0 _ _ fact641 («conditional_rule.closed-extension-coherent» (X := (sp83)))
private theorem fact1589 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic1 _ _ fact642 («conditional_rule.closed-extension-noetherian» (X := (sp83)))
private theorem fact1590 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h3431 : Nonempty (sp83) := condition676
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp83)))
private theorem fact1591 : ¬(Finite (sp63)) :=
  propLogic1 _ _ fact644 («conditional_rule.closed-extension-finite» (X := (sp83)))
private theorem fact1592 : Countable (sp63) :=
  propLogic0 _ _ fact645 («conditional_rule.closed-extension-countable» (X := (sp83)))
private theorem fact1593 : ¬(FirstCountableTopology (sp63)) :=
  propLogic1 _ _ fact646 («conditional_rule.closed-extension-first-countable» (X := (sp83)))
private theorem fact1594 : ¬(SecondCountableTopology (sp63)) :=
  propLogic1 _ _ fact647 («conditional_rule.closed-extension-second-countable» (X := (sp83)))
private theorem fact1595 : BaireSpace (sp63) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp83)))
private theorem fact1596 : T0Space (sp63) :=
  propLogic0 _ _ fact649 («conditional_rule.closed-extension-t0» (X := (sp83)))
private theorem fact1597 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
private theorem fact1598 : T2Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1597 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1599 : T1Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1598 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1600 : TopologyByExample.TDSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1599 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1601 : TopologyByExample.TDSpace (sp75) :=
  propLogic88 _ _ _ Shared01.fact68 fact1600 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1602 : T1Space (sp75) :=
  propLogic88 _ _ _ Shared01.fact67 fact1599 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1603 : TopologyByExample.KCSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1598 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1604 : TopologyByExample.KCSpace (sp75) :=
  propLogic88 _ _ _ Shared01.fact53 fact1603 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1605 : T2Space (sp75) :=
  propLogic88 _ _ _ Shared01.fact52 fact1598 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1606 : TopologyByExample.DSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1599 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1607 : TopologyByExample.DSpace (sp75) :=
  propLogic88 _ _ _ Shared01.fact64 fact1606 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1608 : TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice :=
  propLogic10 _ _ fact1603 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1609 : TopologyByExample.WellFilteredSpace (sp75) :=
  propLogic88 _ _ _ Shared01.fact63 fact1608 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1610 : TopologyByExample.SoberSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1598 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1611 : TopologyByExample.SoberSpace (sp75) :=
  propLogic88 _ _ _ Shared01.fact61 fact1610 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1612 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic29 _ _ _ Shared01.fact42 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1613 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic29 _ _ _ Shared01.fact69 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1614 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic29 _ _ _ Shared01.fact46 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1615 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic29 _ _ _ Shared01.fact45 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1616 : ¬(TopologyByExample.CoreCompactSpace (sp75)) :=
  propLogic29 _ _ _ Shared01.fact62 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1617 : ¬(CompactSpace (sp75)) :=
  propLogic29 _ _ _ Shared01.fact58 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1618 : ¬(LocallyCompactSpace (sp75)) :=
  propLogic29 _ _ _ Shared01.fact59 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1619 : ¬(PrespectralSpace (sp75)) :=
  propLogic29 _ _ _ Shared01.fact60 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1620 : TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1603 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1621 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic88 _ _ _ Shared01.fact54 fact1620 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1622 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic29 _ _ _ Shared01.fact66 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1623 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
private theorem fact1624 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1623 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1625 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1624 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1626 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic12 _ _ fact1625 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1627 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic34 _ _ _ fact1626 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1628 : ¬(Finite (sp75)) :=
  propLogic29 _ _ _ Shared01.fact65 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1629 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
private theorem fact1630 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
private theorem fact1631 : Countable TopologyByExample.IrregularLattice :=
  propLogic23 _ _ _ fact1629 fact1630 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1632 : Countable (sp75) :=
  propLogic88 _ _ _ Shared01.fact43 fact1631 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1633 : ¬(FirstCountableTopology (sp75)) :=
  propLogic29 _ _ _ Shared01.fact41 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1634 : ¬(SecondCountableTopology (sp75)) :=
  propLogic29 _ _ _ Shared01.fact44 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1635 : BaireSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1630 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1636 : BaireSpace (sp75) :=
  propLogic88 _ _ _ Shared01.fact48 fact1635 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1637 : T0Space TopologyByExample.IrregularLattice :=
  propLogic10 _ _ fact1630 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1638 : T0Space (sp75) :=
  propLogic88 _ _ _ Shared01.fact50 fact1637 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1639 : ¬(T1Space (sp31)) :=
  propLogic21 _ _ _ Shared01.fact108 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1640 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic21 _ _ _ Shared01.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1641 : ¬(T2Space (sp31)) :=
  propLogic21 _ _ _ Shared01.fact109 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1642 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic31 _ _ _ Shared03.fact1741 Shared01.fact81 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1643 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic21 _ _ _ Shared01.fact96 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1644 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic21 _ _ _ Shared01.fact111 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1645 : ¬(Finite (sp31)) :=
  propLogic21 _ _ _ Shared01.fact90 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp70)))
private theorem fact1646 : TopologyByExample.DSpace (sp70) :=
  propLogic55 _ _ Shared03.fact583 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1647 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic54 _ _ fact674 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1648 : ¬(T1Space (sp33)) :=
  propLogic12 _ _ fact1647 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp33)))
private theorem fact1649 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic54 _ _ fact681 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1650 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic2 _ _ fact1649 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp33)))
private theorem fact1651 : TopologyByExample.PathPreconnectedSpace (sp33) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp64)))
private theorem fact1652 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp64)) :=
  have _h3550 : Nonempty (sp83) := condition676
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp83)))
private theorem fact1653 : ¬(TopologyByExample.ArcConnectedSpace (sp33)) :=
  propLogic25 _ _ fact1652 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp64)))
private theorem fact1654 : ¬(T2Space (sp33)) :=
  propLogic20 _ _ _ fact1651 fact1653 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp33)))
private theorem fact1655 : TopologyByExample.DSpace (sp33) :=
  propLogic55 _ _ fact680 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1656 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic54 _ _ fact682 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1657 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic25 _ _ fact683 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1658 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic135 _ _ _ fact684 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1659 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic54 _ _ fact685 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1660 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic54 _ _ fact686 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1661 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic54 _ _ fact687 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1662 : CompactSpace (sp33) :=
  propLogic55 _ _ fact688 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1663 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic54 _ _ fact689 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1664 : ¬(PrespectralSpace (sp33)) :=
  propLogic54 _ _ fact690 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1665 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic55 _ _ fact691 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1666 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic54 _ _ fact692 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1667 : LocallyPathConnectedSpace (sp33) :=
  propLogic7 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp64)))
private theorem fact1668 : LocallyConnectedSpace (sp33) :=
  propLogic4 _ _ fact1667 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp33)))
private theorem fact1669 : CountablyCompactSpace (sp64) :=
  propLogic7 _ («conditional_rule.open-extension-countably-compact» (X := (sp83)))
private theorem fact1670 : CountablyCompactSpace (sp33) :=
  propLogic55 _ _ fact1669 («conditional_rule.closed-extension-countably-compact» (X := (sp64)))
private theorem fact1671 : ¬(FirstCountableTopology (sp33)) :=
  propLogic54 _ _ fact696 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1672 : ¬(PerfectlyNormalSpace (sp33)) :=
  propLogic8 _ _ _ fact1670 fact1671 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp33)))
private theorem fact1673 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic8 _ _ _ fact1668 fact1672 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp33)))
private theorem fact1674 : ¬(Finite (sp33)) :=
  propLogic54 _ _ fact694 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1675 : Countable (sp33) :=
  propLogic55 _ _ fact695 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1676 : ¬(SecondCountableTopology (sp33)) :=
  propLogic54 _ _ fact697 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1677 : BaireSpace (sp33) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1678 : T0Space (sp33) :=
  propLogic55 _ _ fact699 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1679 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic1 _ _ fact1385 («conditional_rule.open-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1680 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h3606 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h3606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1681 : Nonempty (sp31) := by
  have h3607 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1680
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3607
  have h3605 : Nonempty (sp31) := inferInstance
  exact h3605
private theorem fact1682 : ¬(T1Space (sp9)) :=
  have _h3608 : Nonempty (sp31) := condition1681
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp31)))
private theorem fact1683 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h3611 : Nonempty (sp31) := condition1681
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp31)))
private theorem fact1684 : ¬(T2Space (sp9)) :=
  have _h3614 : Nonempty (sp31) := condition1681
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp31)))
private theorem fact1685 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic1 _ _ fact1390 («conditional_rule.open-extension-d-space» (X := (sp31)))
private theorem fact1686 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic1 _ _ fact1392 («conditional_rule.open-extension-well-filtered» (X := (sp31)))
private theorem fact1687 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic1 _ _ fact1394 («conditional_rule.open-extension-sober» (X := (sp31)))
private theorem fact1688 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic1 _ _ fact1396 («conditional_rule.open-extension-alexandrov» (X := (sp31)))
private theorem fact1689 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic0 _ _ fact1398 («conditional_rule.open-extension-scott» (X := (sp31)))
private theorem fact1690 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic1 _ _ fact1400 («conditional_rule.open-extension-b-space» (X := (sp31)))
private theorem fact1691 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic1 _ _ fact1402 («conditional_rule.open-extension-c-space» (X := (sp31)))
private theorem fact1692 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic1 _ _ fact1404 («conditional_rule.open-extension-core-compact» (X := (sp31)))
private theorem fact1693 : CompactSpace (sp9) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp31)))
private theorem fact1694 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic1 _ _ fact1408 («conditional_rule.open-extension-locally-compact» (X := (sp31)))
private theorem fact1695 : ¬(PrespectralSpace (sp9)) :=
  propLogic1 _ _ fact1410 («conditional_rule.open-extension-compact-open-basis» (X := (sp31)))
private theorem fact1696 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic0 _ _ fact1642 («conditional_rule.open-extension-coherent» (X := (sp31)))
private theorem fact1697 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic1 _ _ fact1643 («conditional_rule.open-extension-noetherian» (X := (sp31)))
private theorem fact1698 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h3643 : Nonempty (sp31) := condition1681
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1699 : ¬(Finite (sp9)) :=
  propLogic1 _ _ fact1645 («conditional_rule.open-extension-finite» (X := (sp31)))
private theorem fact1700 : Countable (sp9) :=
  propLogic0 _ _ fact1417 («conditional_rule.open-extension-countable» (X := (sp31)))
private theorem fact1701 : ¬(FirstCountableTopology (sp9)) :=
  propLogic1 _ _ fact1419 («conditional_rule.open-extension-first-countable» (X := (sp31)))
private theorem fact1702 : ¬(SecondCountableTopology (sp9)) :=
  propLogic1 _ _ fact1421 («conditional_rule.open-extension-second-countable» (X := (sp31)))
private theorem fact1703 : BaireSpace (sp9) :=
  propLogic0 _ _ fact1423 («conditional_rule.open-extension-baire» (X := (sp31)))
private theorem fact1704 : T0Space (sp9) :=
  propLogic0 _ _ fact1425 («conditional_rule.open-extension-t0» (X := (sp31)))
private theorem fact1705 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic54 _ _ fact725 («conditional_rule.closed-extension-t-d» (X := (sp74)))
private theorem fact1706 : ¬(T1Space (sp48)) :=
  propLogic12 _ _ fact1705 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp48)))
private theorem fact1707 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic54 _ _ fact730 («conditional_rule.closed-extension-well-filtered» (X := (sp74)))
private theorem fact1708 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic2 _ _ fact1707 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp48)))
private theorem fact1709 : TopologyByExample.PathPreconnectedSpace (sp48) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp74)))
private theorem fact1710 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp74)) :=
  have _h3670 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1711 : ¬(TopologyByExample.ArcConnectedSpace (sp48)) :=
  propLogic25 _ _ fact1710 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp74)))
private theorem fact1712 : ¬(T2Space (sp48)) :=
  propLogic20 _ _ _ fact1709 fact1711 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp48)))
private theorem fact1713 : TopologyByExample.DSpace (sp48) :=
  propLogic55 _ _ fact729 («conditional_rule.closed-extension-d-space» (X := (sp74)))
private theorem fact1714 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic54 _ _ fact731 («conditional_rule.closed-extension-sober» (X := (sp74)))
private theorem fact1715 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic25 _ _ fact732 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp74)))
private theorem fact1716 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic98 _ _ _ fact733 fact729 («conditional_rule.closed-extension-scott» (X := (sp74)))
private theorem fact1717 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic54 _ _ fact734 («conditional_rule.closed-extension-b-space» (X := (sp74)))
private theorem fact1718 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic54 _ _ fact735 («conditional_rule.closed-extension-c-space» (X := (sp74)))
private theorem fact1719 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic54 _ _ fact736 («conditional_rule.closed-extension-core-compact» (X := (sp74)))
private theorem fact1720 : CompactSpace (sp48) :=
  propLogic55 _ _ fact737 («conditional_rule.closed-extension-compact» (X := (sp74)))
private theorem fact1721 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic54 _ _ fact738 («conditional_rule.closed-extension-locally-compact» (X := (sp74)))
private theorem fact1722 : ¬(PrespectralSpace (sp48)) :=
  propLogic54 _ _ fact739 («conditional_rule.closed-extension-compact-open-basis» (X := (sp74)))
private theorem fact1723 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic55 _ _ fact740 («conditional_rule.closed-extension-coherent» (X := (sp74)))
private theorem fact1724 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic54 _ _ fact741 («conditional_rule.closed-extension-noetherian» (X := (sp74)))
private theorem fact1725 : LocallyPathConnectedSpace (sp48) :=
  propLogic7 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp74)))
private theorem fact1726 : LocallyConnectedSpace (sp48) :=
  propLogic4 _ _ fact1725 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp48)))
private theorem fact1727 : CountablyCompactSpace (sp74) :=
  propLogic7 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1728 : CountablyCompactSpace (sp48) :=
  propLogic55 _ _ fact1727 («conditional_rule.closed-extension-countably-compact» (X := (sp74)))
private theorem fact1729 : ¬(FirstCountableTopology (sp48)) :=
  propLogic54 _ _ fact745 («conditional_rule.closed-extension-first-countable» (X := (sp74)))
private theorem fact1730 : ¬(PerfectlyNormalSpace (sp48)) :=
  propLogic8 _ _ _ fact1728 fact1729 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp48)))
private theorem fact1731 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic8 _ _ _ fact1726 fact1730 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp48)))
private theorem fact1732 : ¬(Finite (sp48)) :=
  propLogic54 _ _ fact743 («conditional_rule.closed-extension-finite» (X := (sp74)))
private theorem fact1733 : Countable (sp48) :=
  propLogic55 _ _ fact744 («conditional_rule.closed-extension-countable» (X := (sp74)))
private theorem fact1734 : ¬(SecondCountableTopology (sp48)) :=
  propLogic54 _ _ fact746 («conditional_rule.closed-extension-second-countable» (X := (sp74)))
private theorem fact1735 : BaireSpace (sp48) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp74)))
private theorem fact1736 : T0Space (sp48) :=
  propLogic55 _ _ fact748 («conditional_rule.closed-extension-t0» (X := (sp74)))
private theorem fact1737 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic1 _ _ fact749 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact1738 : ¬(T1Space (sp23)) :=
  have _h3725 : Nonempty (sp53) := condition776
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1739 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h3728 : Nonempty (sp53) := condition776
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1740 : ¬(T2Space (sp23)) :=
  have _h3731 : Nonempty (sp53) := condition776
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1741 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic1 _ _ fact753 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1742 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic1 _ _ fact754 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1743 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic1 _ _ fact755 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1744 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic5 _ _ fact756 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1745 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic28 _ _ _ fact757 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1746 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic1 _ _ fact758 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1747 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic1 _ _ fact759 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1748 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic0 _ _ fact760 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1749 : ¬(CompactSpace (sp23)) :=
  propLogic1 _ _ fact761 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1750 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic1 _ _ fact762 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1751 : ¬(PrespectralSpace (sp23)) :=
  propLogic1 _ _ fact763 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1752 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic1 _ _ fact764 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1753 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic1 _ _ fact765 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1754 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h3760 : Nonempty (sp53) := condition776
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1755 : ¬(Finite (sp23)) :=
  propLogic1 _ _ fact767 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1756 : ¬(Countable (sp23)) :=
  propLogic1 _ _ fact768 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1757 : FirstCountableTopology (sp23) :=
  propLogic0 _ _ fact770 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1758 : ¬(SecondCountableTopology (sp23)) :=
  propLogic1 _ _ fact771 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1759 : BaireSpace (sp23) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1760 : T0Space (sp23) :=
  propLogic0 _ _ fact773 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1761 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic54 _ _ fact774 («conditional_rule.closed-extension-t-d» (X := (sp26)))
private theorem fact1762 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic54 _ _ fact780 («conditional_rule.closed-extension-d-space» (X := (sp26)))
private theorem fact1763 : ¬(T1Space (sp5)) :=
  propLogic12 _ _ fact1762 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp5)))
private theorem fact1764 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic54 _ _ fact791 («conditional_rule.closed-extension-coherent» (X := (sp26)))
private theorem fact1765 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic12 _ _ fact1764 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp5)))
private theorem fact1766 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp26)))
private theorem fact1767 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp26)) :=
  have _h3789 : Nonempty (sp53) := condition776
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp53)))
private theorem fact1768 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic25 _ _ fact1767 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp26)))
private theorem fact1769 : ¬(T2Space (sp5)) :=
  propLogic20 _ _ _ fact1766 fact1768 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1770 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic54 _ _ fact781 («conditional_rule.closed-extension-well-filtered» (X := (sp26)))
private theorem fact1771 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic54 _ _ fact782 («conditional_rule.closed-extension-sober» (X := (sp26)))
private theorem fact1772 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic25 _ _ fact783 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp26)))
private theorem fact1773 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic135 _ _ _ fact784 («conditional_rule.closed-extension-scott» (X := (sp26)))
private theorem fact1774 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic54 _ _ fact785 («conditional_rule.closed-extension-b-space» (X := (sp26)))
private theorem fact1775 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic54 _ _ fact786 («conditional_rule.closed-extension-c-space» (X := (sp26)))
private theorem fact1776 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic55 _ _ fact787 («conditional_rule.closed-extension-core-compact» (X := (sp26)))
private theorem fact1777 : CompactSpace (sp5) :=
  propLogic55 _ _ fact788 («conditional_rule.closed-extension-compact» (X := (sp26)))
private theorem fact1778 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic54 _ _ fact789 («conditional_rule.closed-extension-locally-compact» (X := (sp26)))
private theorem fact1779 : ¬(PrespectralSpace (sp5)) :=
  propLogic54 _ _ fact790 («conditional_rule.closed-extension-compact-open-basis» (X := (sp26)))
private theorem fact1780 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic54 _ _ fact792 («conditional_rule.closed-extension-noetherian» (X := (sp26)))
private theorem fact1781 : LocallyPathConnectedSpace (sp5) :=
  propLogic7 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp26)))
private theorem fact1782 : LocallyConnectedSpace (sp5) :=
  propLogic4 _ _ fact1781 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp5)))
private theorem fact1783 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic7 _ («conditional_rule.closed-extension-separable» (X := (sp26)))
private theorem fact1784 : ¬(SecondCountableTopology (sp5)) :=
  propLogic54 _ _ fact797 («conditional_rule.closed-extension-second-countable» (X := (sp26)))
private theorem fact1785 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic153 _ _ _ _ fact1782 fact1783 fact1784 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp5)))
private theorem fact1786 : ¬(Finite (sp5)) :=
  propLogic54 _ _ fact794 («conditional_rule.closed-extension-finite» (X := (sp26)))
private theorem fact1787 : ¬(Countable (sp5)) :=
  propLogic54 _ _ fact795 («conditional_rule.closed-extension-countable» (X := (sp26)))
private theorem fact1788 : FirstCountableTopology (sp5) :=
  propLogic55 _ _ fact796 («conditional_rule.closed-extension-first-countable» (X := (sp26)))
private theorem fact1789 : BaireSpace (sp5) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp26)))
private theorem fact1790 : T0Space (sp5) :=
  propLogic55 _ _ fact799 («conditional_rule.closed-extension-t0» (X := (sp26)))
private theorem fact1791 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic1 _ _ fact800 («conditional_rule.closed-extension-t-d» (X := (sp77)))
private theorem fact1792 : ¬(T1Space (sp49)) :=
  have _h3838 : Nonempty (sp77) := condition825
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp77)))
private theorem fact1793 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h3841 : Nonempty (sp77) := condition825
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp77)))
private theorem fact1794 : ¬(T2Space (sp49)) :=
  have _h3844 : Nonempty (sp77) := condition825
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp77)))
private theorem fact1795 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic1 _ _ fact804 («conditional_rule.closed-extension-d-space» (X := (sp77)))
private theorem fact1796 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic1 _ _ fact805 («conditional_rule.closed-extension-well-filtered» (X := (sp77)))
private theorem fact1797 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic1 _ _ fact806 («conditional_rule.closed-extension-sober» (X := (sp77)))
private theorem fact1798 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic5 _ _ fact807 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp77)))
private theorem fact1799 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic28 _ _ _ fact808 («conditional_rule.closed-extension-scott» (X := (sp77)))
private theorem fact1800 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic1 _ _ fact809 («conditional_rule.closed-extension-b-space» (X := (sp77)))
private theorem fact1801 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic1 _ _ fact810 («conditional_rule.closed-extension-c-space» (X := (sp77)))
private theorem fact1802 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic0 _ _ fact811 («conditional_rule.closed-extension-core-compact» (X := (sp77)))
private theorem fact1803 : ¬(CompactSpace (sp49)) :=
  propLogic1 _ _ fact812 («conditional_rule.closed-extension-compact» (X := (sp77)))
private theorem fact1804 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic1 _ _ fact813 («conditional_rule.closed-extension-locally-compact» (X := (sp77)))
private theorem fact1805 : ¬(PrespectralSpace (sp49)) :=
  propLogic1 _ _ fact814 («conditional_rule.closed-extension-compact-open-basis» (X := (sp77)))
private theorem fact1806 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic0 _ _ fact815 («conditional_rule.closed-extension-coherent» (X := (sp77)))
private theorem fact1807 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic1 _ _ fact816 («conditional_rule.closed-extension-noetherian» (X := (sp77)))
private theorem fact1808 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3873 : Nonempty (sp77) := condition825
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp77)))
private theorem fact1809 : ¬(Finite (sp49)) :=
  propLogic1 _ _ fact818 («conditional_rule.closed-extension-finite» (X := (sp77)))
private theorem fact1810 : ¬(Countable (sp49)) :=
  propLogic1 _ _ fact819 («conditional_rule.closed-extension-countable» (X := (sp77)))
private theorem fact1811 : FirstCountableTopology (sp49) :=
  propLogic0 _ _ fact820 («conditional_rule.closed-extension-first-countable» (X := (sp77)))
private theorem fact1812 : ¬(SecondCountableTopology (sp49)) :=
  propLogic1 _ _ fact821 («conditional_rule.closed-extension-second-countable» (X := (sp77)))
private theorem fact1813 : BaireSpace (sp49) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp77)))
private theorem fact1814 : T0Space (sp49) :=
  propLogic0 _ _ fact823 («conditional_rule.closed-extension-t0» (X := (sp77)))
private theorem fact1815 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic54 _ _ fact824 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1816 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic54 _ _ fact829 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1817 : ¬(T1Space (sp24)) :=
  propLogic12 _ _ fact1816 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp24)))
private theorem fact1818 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic54 _ _ fact830 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1819 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic2 _ _ fact1818 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp24)))
private theorem fact1820 : TopologyByExample.PathPreconnectedSpace (sp24) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp55)))
private theorem fact1821 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp55)) :=
  have _h3902 : Nonempty (sp77) := condition825
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp77)))
private theorem fact1822 : ¬(TopologyByExample.ArcConnectedSpace (sp24)) :=
  propLogic25 _ _ fact1821 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp55)))
private theorem fact1823 : ¬(T2Space (sp24)) :=
  propLogic20 _ _ _ fact1820 fact1822 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp24)))
private theorem fact1824 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic54 _ _ fact831 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1825 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic25 _ _ fact832 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1826 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic135 _ _ _ fact833 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1827 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic54 _ _ fact834 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1828 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic54 _ _ fact835 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1829 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic55 _ _ fact836 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1830 : CompactSpace (sp24) :=
  propLogic55 _ _ fact837 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1831 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic54 _ _ fact838 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1832 : ¬(PrespectralSpace (sp24)) :=
  propLogic54 _ _ fact839 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1833 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic55 _ _ fact840 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1834 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic54 _ _ fact841 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1835 : LocallyPathConnectedSpace (sp24) :=
  propLogic7 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp55)))
private theorem fact1836 : LocallyConnectedSpace (sp24) :=
  propLogic4 _ _ fact1835 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp24)))
private theorem fact1837 : TopologicalSpace.SeparableSpace (sp24) :=
  propLogic7 _ («conditional_rule.closed-extension-separable» (X := (sp55)))
private theorem fact1838 : ¬(SecondCountableTopology (sp24)) :=
  propLogic54 _ _ fact846 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1839 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic153 _ _ _ _ fact1836 fact1837 fact1838 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp24)))
private theorem fact1840 : ¬(Finite (sp24)) :=
  propLogic54 _ _ fact843 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1841 : ¬(Countable (sp24)) :=
  propLogic54 _ _ fact844 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1842 : FirstCountableTopology (sp24) :=
  propLogic55 _ _ fact845 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1843 : BaireSpace (sp24) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1844 : T0Space (sp24) :=
  propLogic55 _ _ fact848 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1845 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic1 _ _ fact83 («conditional_rule.closed-extension-t-d» (X := (sp71)))
private theorem fact1846 : ¬(T1Space (sp46)) :=
  have _h3951 : Nonempty (sp71) := condition851
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp71)))
private theorem fact1847 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h3954 : Nonempty (sp71) := condition851
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp71)))
private theorem fact1848 : ¬(T2Space (sp46)) :=
  have _h3957 : Nonempty (sp71) := condition851
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp71)))
private theorem fact1849 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic1 _ _ fact94 («conditional_rule.closed-extension-d-space» (X := (sp71)))
private theorem fact1850 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic1 _ _ fact96 («conditional_rule.closed-extension-well-filtered» (X := (sp71)))
private theorem fact1851 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic1 _ _ fact98 («conditional_rule.closed-extension-sober» (X := (sp71)))
private theorem fact1852 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic5 _ _ fact100 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp71)))
private theorem fact1853 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic28 _ _ _ fact102 («conditional_rule.closed-extension-scott» (X := (sp71)))
private theorem fact1854 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic1 _ _ fact104 («conditional_rule.closed-extension-b-space» (X := (sp71)))
private theorem fact1855 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic1 _ _ fact106 («conditional_rule.closed-extension-c-space» (X := (sp71)))
private theorem fact1856 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic0 _ _ fact108 («conditional_rule.closed-extension-core-compact» (X := (sp71)))
private theorem fact1857 : ¬(CompactSpace (sp46)) :=
  propLogic1 _ _ fact110 («conditional_rule.closed-extension-compact» (X := (sp71)))
private theorem fact1858 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic1 _ _ fact112 («conditional_rule.closed-extension-locally-compact» (X := (sp71)))
private theorem fact1859 : ¬(PrespectralSpace (sp46)) :=
  propLogic1 _ _ fact114 («conditional_rule.closed-extension-compact-open-basis» (X := (sp71)))
private theorem fact1860 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic1 _ _ fact116 («conditional_rule.closed-extension-coherent» (X := (sp71)))
private theorem fact1861 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic1 _ _ fact118 («conditional_rule.closed-extension-noetherian» (X := (sp71)))
private theorem fact1862 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h3986 : Nonempty (sp71) := condition851
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact1863 : ¬(Finite (sp46)) :=
  propLogic1 _ _ fact124 («conditional_rule.closed-extension-finite» (X := (sp71)))
private theorem fact1864 : ¬(Countable (sp46)) :=
  propLogic1 _ _ fact126 («conditional_rule.closed-extension-countable» (X := (sp71)))
private theorem fact1865 : FirstCountableTopology (sp46) :=
  propLogic0 _ _ fact769 («conditional_rule.closed-extension-first-countable» (X := (sp71)))
private theorem fact1866 : SecondCountableTopology (sp46) :=
  propLogic0 _ _ fact849 («conditional_rule.closed-extension-second-countable» (X := (sp71)))
private theorem fact1867 : BaireSpace (sp46) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp71)))
private theorem fact1868 : T0Space (sp46) :=
  propLogic0 _ _ fact133 («conditional_rule.closed-extension-t0» (X := (sp71)))
private theorem fact1869 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic54 _ _ fact850 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1870 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic54 _ _ fact855 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1871 : ¬(T1Space (sp19)) :=
  propLogic12 _ _ fact1870 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp19)))
private theorem fact1872 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic54 _ _ fact866 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1873 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic12 _ _ fact1872 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp19)))
private theorem fact1874 : TopologyByExample.PathPreconnectedSpace (sp19) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp50)))
private theorem fact1875 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp50)) :=
  have _h4015 : Nonempty (sp71) := condition851
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp71)))
private theorem fact1876 : ¬(TopologyByExample.ArcConnectedSpace (sp19)) :=
  propLogic25 _ _ fact1875 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp50)))
private theorem fact1877 : ¬(T2Space (sp19)) :=
  propLogic20 _ _ _ fact1874 fact1876 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp19)))
private theorem fact1878 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic54 _ _ fact856 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1879 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic54 _ _ fact857 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1880 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic25 _ _ fact858 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1881 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic135 _ _ _ fact859 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1882 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic54 _ _ fact860 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1883 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic54 _ _ fact861 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1884 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic55 _ _ fact862 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1885 : CompactSpace (sp19) :=
  propLogic55 _ _ fact863 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1886 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic54 _ _ fact864 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1887 : ¬(PrespectralSpace (sp19)) :=
  propLogic54 _ _ fact865 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1888 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic54 _ _ fact867 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1889 : PreconnectedSpace (sp19) :=
  propLogic4 _ _ fact1874 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp19)))
private theorem fact1890 : ¬(IndiscreteTopology (sp19)) :=
  propLogic2 _ _ fact1888 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp19)))
private theorem fact1891 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic8 _ _ _ fact1889 fact1890 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp19)))
private theorem fact1892 : ¬(Finite (sp19)) :=
  propLogic54 _ _ fact869 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1893 : ¬(Countable (sp19)) :=
  propLogic54 _ _ fact870 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1894 : FirstCountableTopology (sp19) :=
  propLogic55 _ _ fact871 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1895 : SecondCountableTopology (sp19) :=
  propLogic55 _ _ fact872 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1896 : BaireSpace (sp19) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1897 : T0Space (sp19) :=
  propLogic55 _ _ fact874 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1898 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic1 _ _ fact875 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact1899 : ¬(T1Space (sp27)) :=
  have _h4062 : Nonempty (sp57) := condition951
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp57)))
private theorem fact1900 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h4065 : Nonempty (sp57) := condition951
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp57)))
private theorem fact1901 : ¬(T2Space (sp27)) :=
  have _h4068 : Nonempty (sp57) := condition951
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp57)))
private theorem fact1902 : TopologyByExample.DSpace (sp27) :=
  propLogic0 _ _ fact879 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1903 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic1 _ _ fact880 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1904 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic1 _ _ fact881 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1905 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic5 _ _ fact882 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1906 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic28 _ _ _ fact883 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1907 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic1 _ _ fact884 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1908 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic1 _ _ fact885 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1909 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic1 _ _ fact886 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1910 : ¬(CompactSpace (sp27)) :=
  propLogic1 _ _ fact887 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1911 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic1 _ _ fact888 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1912 : ¬(PrespectralSpace (sp27)) :=
  propLogic1 _ _ fact889 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1913 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic0 _ _ fact890 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1914 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic1 _ _ fact891 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1915 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h4097 : Nonempty (sp57) := condition951
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1916 : ¬(Finite (sp27)) :=
  propLogic1 _ _ fact893 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1917 : ¬(Countable (sp27)) :=
  propLogic1 _ _ fact894 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1918 : FirstCountableTopology (sp27) :=
  propLogic0 _ _ fact895 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1919 : SecondCountableTopology (sp27) :=
  propLogic0 _ _ fact896 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1920 : BaireSpace (sp27) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1921 : T0Space (sp27) :=
  propLogic0 _ _ fact898 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact1922 : TopologyByExample.TDSpace (sp58) :=
  propLogic0 _ _ fact923 («conditional_rule.closed-extension-t-d» (X := (sp81)))
private theorem fact1923 : ¬(T1Space (sp58)) :=
  have _h4114 : Nonempty (sp81) := condition976
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp81)))
private theorem fact1924 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h4117 : Nonempty (sp81) := condition976
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp81)))
private theorem fact1925 : ¬(T2Space (sp58)) :=
  have _h4120 : Nonempty (sp81) := condition976
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp81)))
private theorem fact1926 : TopologyByExample.DSpace (sp58) :=
  propLogic0 _ _ fact927 («conditional_rule.closed-extension-d-space» (X := (sp81)))
private theorem fact1927 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic1 _ _ fact928 («conditional_rule.closed-extension-well-filtered» (X := (sp81)))
private theorem fact1928 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic1 _ _ fact929 («conditional_rule.closed-extension-sober» (X := (sp81)))
private theorem fact1929 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic5 _ _ fact930 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp81)))
private theorem fact1930 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic28 _ _ _ fact931 («conditional_rule.closed-extension-scott» (X := (sp81)))
private theorem fact1931 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic1 _ _ fact932 («conditional_rule.closed-extension-b-space» (X := (sp81)))
private theorem fact1932 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic1 _ _ fact933 («conditional_rule.closed-extension-c-space» (X := (sp81)))
private theorem fact1933 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic1 _ _ fact934 («conditional_rule.closed-extension-core-compact» (X := (sp81)))
private theorem fact1934 : ¬(CompactSpace (sp58)) :=
  propLogic1 _ _ fact935 («conditional_rule.closed-extension-compact» (X := (sp81)))
private theorem fact1935 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic1 _ _ fact936 («conditional_rule.closed-extension-locally-compact» (X := (sp81)))
private theorem fact1936 : ¬(PrespectralSpace (sp58)) :=
  propLogic1 _ _ fact937 («conditional_rule.closed-extension-compact-open-basis» (X := (sp81)))
private theorem fact1937 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic0 _ _ fact938 («conditional_rule.closed-extension-coherent» (X := (sp81)))
private theorem fact1938 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic1 _ _ fact939 («conditional_rule.closed-extension-noetherian» (X := (sp81)))
private theorem fact1939 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h4149 : Nonempty (sp81) := condition976
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp81)))
private theorem fact1940 : ¬(Finite (sp58)) :=
  propLogic1 _ _ fact941 («conditional_rule.closed-extension-finite» (X := (sp81)))
private theorem fact1941 : ¬(Countable (sp58)) :=
  propLogic1 _ _ fact942 («conditional_rule.closed-extension-countable» (X := (sp81)))
private theorem fact1942 : FirstCountableTopology (sp58) :=
  propLogic0 _ _ fact943 («conditional_rule.closed-extension-first-countable» (X := (sp81)))
private theorem fact1943 : SecondCountableTopology (sp58) :=
  propLogic0 _ _ fact944 («conditional_rule.closed-extension-second-countable» (X := (sp81)))
private theorem fact1944 : BaireSpace (sp58) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp81)))
private theorem fact1945 : T0Space (sp58) :=
  propLogic0 _ _ fact946 («conditional_rule.closed-extension-t0» (X := (sp81)))
private theorem fact1946 : ¬(TopologyByExample.TDSpace (sp76)) :=
  propLogic34 _ _ _ Shared03.fact168 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1947 : ¬(T1Space (sp76)) :=
  propLogic34 _ _ _ Shared03.fact1714 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1948 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic34 _ _ _ Shared02.fact1193 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1949 : ¬(T2Space (sp76)) :=
  propLogic34 _ _ _ Shared02.fact1203 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1950 : TopologyByExample.DSpace (sp76) :=
  propLogic88 _ _ _ Shared01.fact674 Shared03.fact959 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1951 : TopologyByExample.WellFilteredSpace (sp76) :=
  propLogic88 _ _ _ Shared01.fact683 Shared03.fact961 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1952 : TopologyByExample.SoberSpace (sp76) :=
  propLogic88 _ _ _ Shared01.fact669 Shared03.fact960 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1953 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic29 _ _ _ Shared01.fact653 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1954 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact681 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1955 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact659 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1956 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact658 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1957 : ¬(TopologyByExample.CoreCompactSpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact670 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1958 : ¬(CompactSpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact665 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1959 : ¬(LocallyCompactSpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact657 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1960 : ¬(PrespectralSpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact666 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1961 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic88 _ _ _ Shared01.fact662 Shared03.fact1441 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1962 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact679 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1963 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic29 _ _ _ Shared01.fact684 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1964 : ¬(Finite (sp76)) :=
  propLogic29 _ _ _ Shared01.fact676 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1965 : ¬(Countable (sp76)) :=
  propLogic29 _ _ _ Shared01.fact673 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1966 : FirstCountableTopology (sp76) :=
  propLogic88 _ _ _ Shared01.fact678 Shared03.fact976 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1967 : SecondCountableTopology (sp76) :=
  propLogic88 _ _ _ Shared01.fact677 Shared03.fact975 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1968 : BaireSpace (sp76) :=
  propLogic88 _ _ _ Shared01.fact660 Shared01.fact722 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1969 : T0Space (sp76) :=
  propLogic88 _ _ _ Shared01.fact682 Shared03.fact167 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1970 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic54 _ _ fact947 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact1971 : ¬(T1Space (sp6)) :=
  propLogic12 _ _ fact1970 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp6)))
private theorem fact1972 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic54 _ _ fact956 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1973 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic2 _ _ fact1972 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp6)))
private theorem fact1974 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp28)))
private theorem fact1975 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp28)) :=
  have _h4224 : Nonempty (sp57) := condition951
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp57)))
private theorem fact1976 : ¬(TopologyByExample.ArcConnectedSpace (sp6)) :=
  propLogic25 _ _ fact1975 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp28)))
private theorem fact1977 : ¬(T2Space (sp6)) :=
  propLogic20 _ _ _ fact1974 fact1976 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp6)))
private theorem fact1978 : TopologyByExample.DSpace (sp6) :=
  propLogic55 _ _ fact955 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1979 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic54 _ _ fact957 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1980 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic25 _ _ fact958 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1981 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic135 _ _ _ fact959 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1982 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic54 _ _ fact960 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1983 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic54 _ _ fact961 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1984 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic54 _ _ fact962 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1985 : CompactSpace (sp6) :=
  propLogic55 _ _ fact963 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1986 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic54 _ _ fact964 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1987 : ¬(PrespectralSpace (sp6)) :=
  propLogic54 _ _ fact965 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1988 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic55 _ _ fact966 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1989 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic54 _ _ fact967 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1990 : PreconnectedSpace (sp6) :=
  propLogic4 _ _ fact1974 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp6)))
private theorem fact1991 : ¬(IndiscreteTopology (sp6)) :=
  propLogic2 _ _ fact1989 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp6)))
private theorem fact1992 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic8 _ _ _ fact1990 fact1991 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp6)))
private theorem fact1993 : ¬(Finite (sp6)) :=
  propLogic54 _ _ fact969 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1994 : ¬(Countable (sp6)) :=
  propLogic54 _ _ fact970 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1995 : FirstCountableTopology (sp6) :=
  propLogic55 _ _ fact971 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1996 : SecondCountableTopology (sp6) :=
  propLogic55 _ _ fact972 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1997 : BaireSpace (sp6) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1998 : T0Space (sp6) :=
  propLogic55 _ _ fact974 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1999 : TopologyByExample.TDSpace (sp29) :=
  propLogic55 _ _ fact975 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact2000 : TopologyByExample.PathPreconnectedSpace (sp29) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp60)))
private theorem fact2001 : PreconnectedSpace (sp29) :=
  propLogic4 _ _ fact2000 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp29)))
private theorem fact2002 : TopologyByExample.HasIsolatedPoint (sp29) :=
  propLogic7 _ («conditional_rule.closed-extension-isolated-point» (X := (sp60)))
private theorem fact2003 : PreconnectedSpace (sp60) :=
  propLogic7 _ («conditional_rule.open-extension-connected» (X := (sp81)))
private theorem fact2004 : ¬(TotallyDisconnectedSpace (sp81)) :=
  propLogic21 _ _ _ Shared03.fact33 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact2005 : ¬(TopologyByExample.HasDispersionPoint (sp60)) :=
  propLogic159 _ _ fact2004 («conditional_rule.open-extension-dispersion-point» (X := (sp81)))
private theorem fact2006 : ¬(CompletelyNormalSpace (sp81)) :=
  propLogic21 _ _ _ Shared02.fact523 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact2007 : ¬(CompletelyNormalSpace (sp60)) :=
  propLogic1 _ _ fact2006 («conditional_rule.open-extension-completely-normal» (X := (sp81)))
private theorem fact2008 : ¬(TopologyByExample.BiconnectedSpace (sp60)) :=
  propLogic161 _ _ _ _ fact977 fact2005 fact2007 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp60)) (h1 := h1) (h3 := h3))
private theorem fact2009 : ¬(TopologyByExample.BiconnectedSpace (sp29)) :=
  propLogic162 _ _ _ fact2003 fact2008 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp60)))
private theorem fact2010 : ¬(Subsingleton (sp29)) :=
  propLogic12 _ _ fact2009 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp29)))
private theorem fact2011 : ¬(T1Space (sp29)) :=
  propLogic16 _ _ _ _ fact2001 fact2002 fact2010 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp29)))
private theorem fact2012 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic54 _ _ fact981 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact2013 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic2 _ _ fact2012 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp29)))
private theorem fact2014 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp60)) :=
  have _h4303 : Nonempty (sp81) := condition976
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp81)))
private theorem fact2015 : ¬(TopologyByExample.ArcConnectedSpace (sp29)) :=
  propLogic25 _ _ fact2014 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp60)))
private theorem fact2016 : ¬(T2Space (sp29)) :=
  propLogic20 _ _ _ fact2000 fact2015 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp29)))
private theorem fact2017 : TopologyByExample.DSpace (sp29) :=
  propLogic55 _ _ fact980 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact2018 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic54 _ _ fact982 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact2019 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic25 _ _ fact983 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact2020 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic135 _ _ _ fact984 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact2021 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic54 _ _ fact985 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact2022 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic54 _ _ fact986 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact2023 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic54 _ _ fact987 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact2024 : CompactSpace (sp29) :=
  propLogic55 _ _ fact988 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact2025 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic54 _ _ fact989 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact2026 : ¬(PrespectralSpace (sp29)) :=
  propLogic54 _ _ fact990 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact2027 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic55 _ _ fact991 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact2028 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic54 _ _ fact992 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact2029 : ¬(IndiscreteTopology (sp29)) :=
  propLogic2 _ _ fact2028 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp29)))
private theorem fact2030 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic8 _ _ _ fact2001 fact2029 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp29)))
private theorem fact2031 : ¬(Finite (sp29)) :=
  propLogic54 _ _ fact994 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact2032 : ¬(Countable (sp29)) :=
  propLogic54 _ _ fact995 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact2033 : FirstCountableTopology (sp29) :=
  propLogic55 _ _ fact996 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact2034 : SecondCountableTopology (sp29) :=
  propLogic55 _ _ fact997 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact2035 : BaireSpace (sp29) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact2036 : T0Space (sp29) :=
  propLogic55 _ _ fact999 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact2037 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic1 _ _ fact1946 («conditional_rule.open-extension-t-d» (X := (sp76)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2038 : Nonempty (sp76) := by
  have h4351 : Nonempty TopologyByExample.NatTopScottSpace := condition949
  let : Nonempty TopologyByExample.NatTopScottSpace := h4351
  have h4350 : Nonempty (sp76) := inferInstance
  exact h4350
private theorem fact2039 : ¬(T1Space (sp54)) :=
  have _h4352 : Nonempty (sp76) := condition2038
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp76)))
private theorem fact2040 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h4355 : Nonempty (sp76) := condition2038
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp76)))
private theorem fact2041 : ¬(T2Space (sp54)) :=
  have _h4358 : Nonempty (sp76) := condition2038
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp76)))
private theorem fact2042 : TopologyByExample.DSpace (sp54) :=
  propLogic0 _ _ fact1950 («conditional_rule.open-extension-d-space» (X := (sp76)))
private theorem fact2043 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic0 _ _ fact1951 («conditional_rule.open-extension-well-filtered» (X := (sp76)))
private theorem fact2044 : TopologyByExample.SoberSpace (sp54) :=
  propLogic0 _ _ fact1952 («conditional_rule.open-extension-sober» (X := (sp76)))
private theorem fact2045 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic1 _ _ fact1953 («conditional_rule.open-extension-alexandrov» (X := (sp76)))
private theorem fact2046 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic1 _ _ fact1954 («conditional_rule.open-extension-scott» (X := (sp76)))
private theorem fact2047 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic1 _ _ fact1955 («conditional_rule.open-extension-b-space» (X := (sp76)))
private theorem fact2048 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic1 _ _ fact1956 («conditional_rule.open-extension-c-space» (X := (sp76)))
private theorem fact2049 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic1 _ _ fact1957 («conditional_rule.open-extension-core-compact» (X := (sp76)))
private theorem fact2050 : CompactSpace (sp54) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp76)))
private theorem fact2051 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic1 _ _ fact1959 («conditional_rule.open-extension-locally-compact» (X := (sp76)))
private theorem fact2052 : ¬(PrespectralSpace (sp54)) :=
  propLogic1 _ _ fact1960 («conditional_rule.open-extension-compact-open-basis» (X := (sp76)))
private theorem fact2053 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic0 _ _ fact1961 («conditional_rule.open-extension-coherent» (X := (sp76)))
private theorem fact2054 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic1 _ _ fact1962 («conditional_rule.open-extension-noetherian» (X := (sp76)))
private theorem fact2055 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h4387 : Nonempty (sp76) := condition2038
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp76)))
private theorem fact2056 : ¬(Finite (sp54)) :=
  propLogic1 _ _ fact1964 («conditional_rule.open-extension-finite» (X := (sp76)))
private theorem fact2057 : ¬(Countable (sp54)) :=
  propLogic1 _ _ fact1965 («conditional_rule.open-extension-countable» (X := (sp76)))
private theorem fact2058 : FirstCountableTopology (sp54) :=
  propLogic0 _ _ fact1966 («conditional_rule.open-extension-first-countable» (X := (sp76)))
private theorem fact2059 : SecondCountableTopology (sp54) :=
  propLogic0 _ _ fact1967 («conditional_rule.open-extension-second-countable» (X := (sp76)))
private theorem fact2060 : BaireSpace (sp54) :=
  propLogic0 _ _ fact1968 («conditional_rule.open-extension-baire» (X := (sp76)))
private theorem fact2061 : T0Space (sp54) :=
  propLogic0 _ _ fact1969 («conditional_rule.open-extension-t0» (X := (sp76)))
private theorem fact2062 : TopologyByExample.TDSpace (sp79) :=
  propLogic0 _ _ Shared01.fact680 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact2063 : TopologyByExample.UltraconnectedSpace (sp79) :=
  propLogic7 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.KTopology)))
private theorem fact2064 : ¬(LocallyPathConnectedSpace (sp79)) :=
  propLogic1 _ _ Shared01.fact652 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact2065 : ¬(IndiscreteTopology (sp79)) :=
  propLogic2 _ _ fact2064 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp79)))
private theorem fact2066 : ¬(R0Space (sp79)) :=
  propLogic39 _ _ _ fact2063 fact2065 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (sp79)))
private theorem fact2067 : ¬(T1Space (sp79)) :=
  propLogic12 _ _ fact2066 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp79)))
private theorem fact2068 : FirstCountableTopology (sp79) :=
  propLogic0 _ _ Shared01.fact678 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact2069 : WeaklyLocallyCompactSpace (sp79) :=
  propLogic7 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact2070 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact2071 : ¬(TopologyByExample.SemiregularSpace (sp79)) :=
  propLogic5 _ _ fact2070 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact2072 : ¬(RegularSpace (sp79)) :=
  propLogic2 _ _ fact2071 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp79)))
private theorem fact2073 : ¬(T2Space (sp79)) :=
  propLogic63 _ _ _ fact2069 fact2072 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp79)))
private theorem fact2074 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp79)) :=
  propLogic8 _ _ _ fact2068 fact2073 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp79)))
private theorem fact2075 : ¬(TopologyByExample.KCSpace (sp79)) :=
  propLogic2 _ _ fact2074 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp79)))
private theorem fact2076 : TopologyByExample.DSpace (sp79) :=
  propLogic0 _ _ Shared01.fact674 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact2077 : TopologyByExample.WellFilteredSpace (sp79) :=
  propLogic0 _ _ Shared01.fact683 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact2078 : TopologyByExample.SoberSpace (sp79) :=
  propLogic0 _ _ Shared01.fact669 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact2079 : ¬(AlexandrovDiscrete (sp79)) :=
  propLogic1 _ _ Shared01.fact653 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact2080 : ¬(TopologyByExample.ScottTopologySpace (sp79)) :=
  propLogic1 _ _ Shared01.fact681 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact2081 : ¬(TopologyByExample.BSpace (sp79)) :=
  propLogic1 _ _ Shared01.fact659 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact2082 : ¬(TopologyByExample.CSpace (sp79)) :=
  propLogic1 _ _ Shared01.fact658 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact2083 : ¬(TopologyByExample.CoreCompactSpace (sp79)) :=
  propLogic1 _ _ Shared01.fact670 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact2084 : CompactSpace (sp79) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact2085 : ¬(LocallyCompactSpace (sp79)) :=
  propLogic1 _ _ Shared01.fact657 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact2086 : ¬(PrespectralSpace (sp79)) :=
  propLogic1 _ _ Shared01.fact666 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact2087 : TopologyByExample.CoherentSpace (sp79) :=
  propLogic0 _ _ Shared01.fact662 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact2088 : ¬(TopologicalSpace.NoetherianSpace (sp79)) :=
  propLogic1 _ _ Shared01.fact679 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact2089 : PreconnectedSpace (sp79) :=
  propLogic7 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact2090 : ¬(ZeroDimensionalSpace (sp79)) :=
  propLogic8 _ _ _ fact2089 fact2065 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp79)))
private theorem fact2091 : ¬(Finite (sp79)) :=
  propLogic1 _ _ Shared01.fact676 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact2092 : ¬(Countable (sp79)) :=
  propLogic1 _ _ Shared01.fact673 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact2093 : SecondCountableTopology (sp79) :=
  propLogic0 _ _ Shared01.fact677 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact2094 : BaireSpace (sp79) :=
  propLogic0 _ _ Shared01.fact660 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact2095 : T0Space (sp79) :=
  propLogic0 _ _ Shared01.fact682 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact2096 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1629 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2097 : ¬(TopologyByExample.PSpace TopologyByExample.IrregularLattice) :=
  propLogic165 _ _ _ _ fact1598 fact2096 fact1624 (fun _ _ _ ↦ «conditional_rule.p-space-lindelof-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2098 : ¬(AlexandrovDiscrete TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact2097 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2099 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1629 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2100 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic33 _ _ _ fact1598 fact1624 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2101 : ¬(LocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact2100 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2102 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice) :=
  propLogic103 _ _ _ _ fact1631 fact2099 fact2101 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2103 : ¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact2101 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2104 : ¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact2103 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2105 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic18 _ _ _ fact1610 fact2101 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2106 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
private theorem fact2107 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact2106 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2108 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact2107 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2109 : ¬(PrespectralSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact2101 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2110 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice) :=
  propLogic12 _ _ fact2108 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2111 : ¬(Finite TopologyByExample.IrregularLattice) :=
  propLogic12 _ _ fact2108 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact2112 : TopologyByExample.ScottTopologySpace TopologyByExample.JiaDcpo := inferInstance
private theorem fact2113 : T0Space TopologyByExample.JiaDcpo := inferInstance
private theorem fact2114 : TopologyByExample.WellFilteredSpace TopologyByExample.JiaDcpo := TopologyByExample.JiaDcpo.wellFilteredSpace
private theorem fact2115 : ¬(TopologyByExample.SoberSpace TopologyByExample.JiaDcpo) := TopologyByExample.JiaDcpo.not_soberSpace
private theorem fact2116 : ¬(FirstCountableTopology TopologyByExample.JiaDcpo) :=
  propLogic127 _ _ _ _ fact2113 fact2114 fact2115 (fun _ _ _ ↦ «conditional_rule.first-countable-well-filtered-t0-implies-sober» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2117 : ¬(AlexandrovDiscrete TopologyByExample.JiaDcpo) :=
  propLogic2 _ _ fact2116 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2118 : ¬(TopologyByExample.TDSpace TopologyByExample.JiaDcpo) :=
  propLogic20 _ _ _ fact2112 fact2117 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2119 : ¬(T1Space TopologyByExample.JiaDcpo) :=
  propLogic12 _ _ fact2118 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2120 : ¬(TopologyByExample.CoherentSpace TopologyByExample.JiaDcpo) := TopologyByExample.JiaDcpo.not_coherentSpace
private theorem fact2121 : ¬(TopologyByExample.KCSpace TopologyByExample.JiaDcpo) :=
  propLogic12 _ _ fact2120 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2122 : ¬(T2Space TopologyByExample.JiaDcpo) :=
  propLogic12 _ _ fact2115 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2123 : TopologyByExample.DSpace TopologyByExample.JiaDcpo :=
  propLogic30 _ _ _ fact2113 fact2114 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2124 : ¬(BaireSpace TopologyByExample.JiaDcpo) := TopologyByExample.JiaDcpo.not_baireSpace
private theorem fact2125 : ¬(LocallyCompactSpace TopologyByExample.JiaDcpo) :=
  propLogic63 _ _ _ fact2114 fact2124 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2126 : ¬(TopologyByExample.CSpace TopologyByExample.JiaDcpo) :=
  propLogic2 _ _ fact2125 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2127 : ¬(TopologyByExample.BSpace TopologyByExample.JiaDcpo) :=
  propLogic2 _ _ fact2126 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2128 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JiaDcpo) :=
  propLogic128 _ _ _ _ fact2113 fact2114 fact2115 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2129 : ¬(CompactSpace TopologyByExample.JiaDcpo) := TopologyByExample.JiaDcpo.not_compactSpace
private theorem fact2130 : ¬(PrespectralSpace TopologyByExample.JiaDcpo) :=
  propLogic2 _ _ fact2125 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2131 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JiaDcpo) :=
  propLogic12 _ _ fact2129 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2132 : PreirreducibleSpace TopologyByExample.JiaDcpo := inferInstance
private theorem fact2133 : TopologyByExample.StronglyConnectedSpace TopologyByExample.JiaDcpo :=
  propLogic10 _ _ fact2132 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2134 : ¬(IndiscreteTopology TopologyByExample.JiaDcpo) :=
  propLogic12 _ _ fact2129 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2135 : ¬(CompletelyRegularSpace TopologyByExample.JiaDcpo) :=
  propLogic18 _ _ _ fact2133 fact2134 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2136 : ¬(ZeroDimensionalSpace TopologyByExample.JiaDcpo) :=
  propLogic12 _ _ fact2135 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2137 : ¬(Finite TopologyByExample.JiaDcpo) :=
  propLogic12 _ _ fact2129 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2138 : Countable TopologyByExample.JiaDcpo := inferInstance
private theorem fact2139 : ¬(SecondCountableTopology TopologyByExample.JiaDcpo) :=
  propLogic12 _ _ fact2116 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2140 : ¬(TopologyByExample.TDSpace (sp80)) :=
  propLogic1 _ _ fact2118 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JiaDcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2141 : Nonempty TopologyByExample.JiaDcpo := by
  have h4538 : Nonempty TopologyByExample.JiaDcpo := inferInstance
  exact h4538
private theorem fact2142 : ¬(T1Space (sp80)) :=
  have _h4539 : Nonempty TopologyByExample.JiaDcpo := condition2141
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2143 : ¬(TopologyByExample.KCSpace (sp80)) :=
  have _h4542 : Nonempty TopologyByExample.JiaDcpo := condition2141
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2144 : ¬(T2Space (sp80)) :=
  have _h4545 : Nonempty TopologyByExample.JiaDcpo := condition2141
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2145 : TopologyByExample.DSpace (sp80) :=
  propLogic0 _ _ fact2123 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2146 : TopologyByExample.WellFilteredSpace (sp80) :=
  propLogic0 _ _ fact2114 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2147 : ¬(TopologyByExample.SoberSpace (sp80)) :=
  propLogic1 _ _ fact2115 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2148 : ¬(AlexandrovDiscrete (sp80)) :=
  propLogic1 _ _ fact2117 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2149 : TopologyByExample.ScottTopologySpace (sp80) :=
  propLogic0 _ _ fact2112 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2150 : ¬(TopologyByExample.BSpace (sp80)) :=
  propLogic1 _ _ fact2127 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2151 : ¬(TopologyByExample.CSpace (sp80)) :=
  propLogic1 _ _ fact2126 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2152 : ¬(TopologyByExample.CoreCompactSpace (sp80)) :=
  propLogic1 _ _ fact2128 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2153 : CompactSpace (sp80) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2154 : ¬(LocallyCompactSpace (sp80)) :=
  propLogic1 _ _ fact2125 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2155 : ¬(PrespectralSpace (sp80)) :=
  propLogic1 _ _ fact2130 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2156 : ¬(TopologyByExample.CoherentSpace (sp80)) :=
  propLogic1 _ _ fact2120 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2157 : ¬(TopologicalSpace.NoetherianSpace (sp80)) :=
  propLogic1 _ _ fact2131 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2158 : ¬(ZeroDimensionalSpace (sp80)) :=
  have _h4574 : Nonempty TopologyByExample.JiaDcpo := condition2141
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2159 : ¬(Finite (sp80)) :=
  propLogic1 _ _ fact2137 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2160 : Countable (sp80) :=
  propLogic0 _ _ fact2138 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2161 : ¬(FirstCountableTopology (sp80)) :=
  propLogic1 _ _ fact2116 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2162 : ¬(SecondCountableTopology (sp80)) :=
  propLogic1 _ _ fact2139 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2163 : ¬(BaireSpace (sp80)) :=
  propLogic1 _ _ fact2124 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2164 : T0Space (sp80) :=
  propLogic0 _ _ fact2113 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2165 : ¬(TopologyByExample.TDSpace (sp78)) :=
  propLogic54 _ _ fact2118 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2166 : ¬(T1Space (sp78)) :=
  have _h4591 : Nonempty TopologyByExample.JiaDcpo := condition2141
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2167 : ¬(TopologyByExample.KCSpace (sp78)) :=
  have _h4594 : Nonempty TopologyByExample.JiaDcpo := condition2141
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2168 : ¬(T2Space (sp78)) :=
  have _h4597 : Nonempty TopologyByExample.JiaDcpo := condition2141
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2169 : TopologyByExample.DSpace (sp78) :=
  propLogic55 _ _ fact2123 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2170 : TopologyByExample.WellFilteredSpace (sp78) :=
  propLogic55 _ _ fact2114 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2171 : ¬(TopologyByExample.SoberSpace (sp78)) :=
  propLogic54 _ _ fact2115 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2172 : ¬(AlexandrovDiscrete (sp78)) :=
  propLogic25 _ _ fact2117 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2173 : TopologyByExample.ScottTopologySpace (sp78) :=
  propLogic98 _ _ _ fact2112 fact2123 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2174 : ¬(TopologyByExample.BSpace (sp78)) :=
  propLogic54 _ _ fact2127 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2175 : ¬(TopologyByExample.CSpace (sp78)) :=
  propLogic54 _ _ fact2126 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2176 : ¬(TopologyByExample.CoreCompactSpace (sp78)) :=
  propLogic54 _ _ fact2128 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2177 : ¬(CompactSpace (sp78)) :=
  propLogic54 _ _ fact2129 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2178 : ¬(LocallyCompactSpace (sp78)) :=
  propLogic54 _ _ fact2125 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2179 : ¬(PrespectralSpace (sp78)) :=
  propLogic54 _ _ fact2130 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2180 : ¬(TopologyByExample.CoherentSpace (sp78)) :=
  propLogic54 _ _ fact2120 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2181 : ¬(TopologicalSpace.NoetherianSpace (sp78)) :=
  propLogic54 _ _ fact2131 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2182 : ¬(ZeroDimensionalSpace (sp78)) :=
  have _h4626 : Nonempty TopologyByExample.JiaDcpo := condition2141
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2183 : ¬(Finite (sp78)) :=
  propLogic54 _ _ fact2137 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2184 : Countable (sp78) :=
  propLogic55 _ _ fact2138 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2185 : ¬(FirstCountableTopology (sp78)) :=
  propLogic54 _ _ fact2116 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2186 : ¬(SecondCountableTopology (sp78)) :=
  propLogic54 _ _ fact2139 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2187 : BaireSpace (sp78) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2188 : T0Space (sp78) :=
  propLogic55 _ _ fact2113 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2189 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic1 _ _ fact2165 («conditional_rule.open-extension-t-d» (X := (sp78)))
private theorem fact2190 : ¬(T1Space (sp56)) :=
  propLogic12 _ _ fact2189 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp56)))
private theorem fact2191 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic1 _ _ fact2180 («conditional_rule.open-extension-coherent» (X := (sp78)))
private theorem fact2192 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic12 _ _ fact2191 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp56)))
private theorem fact2193 : LocallyPathConnectedSpace (sp78) :=
  propLogic7 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2194 : LocallyPathConnectedSpace (sp56) :=
  propLogic0 _ _ fact2193 («conditional_rule.open-extension-locally-path-connected» (X := (sp78)))
private theorem fact2195 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp78)) :=
  have _h4655 : Nonempty TopologyByExample.JiaDcpo := condition2141
  propLogic26 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2196 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp56)) :=
  propLogic164 _ _ _ fact2195 («conditional_rule.open-extension-locally-arc-connected» (X := (sp78)))
private theorem fact2197 : ¬(T2Space (sp56)) :=
  propLogic20 _ _ _ fact2194 fact2196 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (sp56)))
private theorem fact2198 : TopologyByExample.DSpace (sp56) :=
  propLogic0 _ _ fact2169 («conditional_rule.open-extension-d-space» (X := (sp78)))
private theorem fact2199 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic0 _ _ fact2170 («conditional_rule.open-extension-well-filtered» (X := (sp78)))
private theorem fact2200 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic1 _ _ fact2171 («conditional_rule.open-extension-sober» (X := (sp78)))
private theorem fact2201 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic1 _ _ fact2172 («conditional_rule.open-extension-alexandrov» (X := (sp78)))
private theorem fact2202 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic0 _ _ fact2173 («conditional_rule.open-extension-scott» (X := (sp78)))
private theorem fact2203 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic1 _ _ fact2174 («conditional_rule.open-extension-b-space» (X := (sp78)))
private theorem fact2204 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic1 _ _ fact2175 («conditional_rule.open-extension-c-space» (X := (sp78)))
private theorem fact2205 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic1 _ _ fact2176 («conditional_rule.open-extension-core-compact» (X := (sp78)))
private theorem fact2206 : CompactSpace (sp56) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp78)))
private theorem fact2207 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic1 _ _ fact2178 («conditional_rule.open-extension-locally-compact» (X := (sp78)))
private theorem fact2208 : ¬(PrespectralSpace (sp56)) :=
  propLogic1 _ _ fact2179 («conditional_rule.open-extension-compact-open-basis» (X := (sp78)))
private theorem fact2209 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic1 _ _ fact2181 («conditional_rule.open-extension-noetherian» (X := (sp78)))
private theorem fact2210 : LocallyConnectedSpace (sp78) :=
  propLogic4 _ _ fact2193 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp78)))
private theorem fact2211 : LocallyConnectedSpace (sp56) :=
  propLogic0 _ _ fact2210 («conditional_rule.open-extension-locally-connected» (X := (sp78)))
private theorem fact2212 : TopologicalSpace.SeparableSpace (sp78) :=
  propLogic7 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.JiaDcpo)))
private theorem fact2213 : TopologicalSpace.SeparableSpace (sp56) :=
  propLogic0 _ _ fact2212 («conditional_rule.open-extension-separable» (X := (sp78)))
private theorem fact2214 : ¬(SecondCountableTopology (sp56)) :=
  propLogic1 _ _ fact2186 («conditional_rule.open-extension-second-countable» (X := (sp78)))
private theorem fact2215 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic153 _ _ _ _ fact2211 fact2213 fact2214 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp56)))
private theorem fact2216 : ¬(Finite (sp56)) :=
  propLogic1 _ _ fact2183 («conditional_rule.open-extension-finite» (X := (sp78)))
private theorem fact2217 : Countable (sp56) :=
  propLogic0 _ _ fact2184 («conditional_rule.open-extension-countable» (X := (sp78)))
private theorem fact2218 : ¬(FirstCountableTopology (sp56)) :=
  propLogic1 _ _ fact2185 («conditional_rule.open-extension-first-countable» (X := (sp78)))
private theorem fact2219 : BaireSpace (sp56) :=
  propLogic0 _ _ fact2187 («conditional_rule.open-extension-baire» (X := (sp78)))
private theorem fact2220 : T0Space (sp56) :=
  propLogic0 _ _ fact2188 («conditional_rule.open-extension-t0» (X := (sp78)))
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
theorem witness13 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact84, fact87, fact90, fact93, fact95, fact97, fact99, fact101, fact103, fact105, fact107, fact109, fact111, fact113, fact115, fact117, fact119, fact123, fact125, fact127, fact128, fact129, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (2048 : Nat).testBit i.val) :=
  Core.mk_realises 2048 (dec_false fact84) (dec_false fact87) (dec_false fact90) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact105) (dec_false fact107) (dec_true fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact134, realises13⟩
-- 00001000000010000000000: open-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact135, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4112 : Nat).testBit i.val) :=
  Core.mk_realises 4112 (dec_false fact135) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact159, realises16⟩
-- 00000000100010000000000: open-extension(sum(real-scott, sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) := ⟨fact160, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4352 : Nat).testBit i.val) :=
  Core.mk_realises 4352 (dec_false fact160) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact185, realises24⟩
-- 00001000100010000000000: open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact186, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4368 : Nat).testBit i.val) :=
  Core.mk_realises 4368 (dec_false fact186) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact210, realises25⟩
-- 00000000000110000000000: open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact211, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (6144 : Nat).testBit i.val) :=
  Core.mk_realises 6144 (dec_false fact211) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_true fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact236, realises26⟩
-- 00001000000000010000000: sum(plane, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (32784 : Nat).testBit i.val) :=
  Core.mk_realises 32784 (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_true fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32784 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact260, realises61⟩
-- 00000000100000010000000: sum(real-scott, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33024 : Nat).testBit i.val) :=
  Core.mk_realises 33024 (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact284, realises73⟩
-- 00001000100000010000000: sum(either-or, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33040 : Nat).testBit i.val) :=
  Core.mk_realises 33040 (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact308, realises74⟩
-- 00000000000100010000000: sum(spec-reals, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (34816 : Nat).testBit i.val) :=
  Core.mk_realises 34816 (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (34816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact332, realises75⟩
-- 00001000000010010000000: open-extension(sum(plane, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact333, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (36880 : Nat).testBit i.val) :=
  Core.mk_realises 36880 (dec_false fact333) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact359, realises78⟩
-- 00000000100010010000000: open-extension(sum(real-scott, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact360, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37120 : Nat).testBit i.val) :=
  Core.mk_realises 37120 (dec_false fact360) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_true fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_false fact374) (dec_false fact375) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact384, realises87⟩
-- 00001000100010010000000: open-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact385, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37136 : Nat).testBit i.val) :=
  Core.mk_realises 37136 (dec_false fact385) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_true fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_true fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact411, realises88⟩
-- 00000000000110010000000: open-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact412, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (38912 : Nat).testBit i.val) :=
  Core.mk_realises 38912 (dec_false fact412) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (38912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact436, realises89⟩
-- 00000000000000000001000: sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524288 : Nat).testBit i.val) :=
  Core.mk_realises 524288 (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_true fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact460, realises131⟩
-- 00001000000000000001000: product(two-limit-sequence, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (524304 : Nat).testBit i.val) :=
  Core.mk_realises 524304 (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_true fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524304 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact485, realises133⟩
-- 00000000100000000001000: sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524544 : Nat).testBit i.val) :=
  Core.mk_realises 524544 (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_true fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524544 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact509, realises142⟩
-- 00001000100000000001000: sum(johnstone-dcpo, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact34, fact518, fact37, fact39, fact519, fact42, fact520, fact45, fact521, fact522, fact523, fact524, fact51, fact53, fact525⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (524560 : Nat).testBit i.val) :=
  Core.mk_realises 524560 (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_true fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_true fact34) (dec_false fact518) (dec_false fact37) (dec_false fact39) (dec_false fact519) (dec_false fact42) (dec_false fact520) (dec_false fact45) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_true fact524) (dec_false fact51) (dec_false fact53) (dec_false fact525)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact56, realises143⟩
-- 00000000000010000001000: open-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact526, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false fact526) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_true fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_true fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact550, realises144⟩
-- 00001000000010000001000: open-extension(product(two-limit-sequence, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact551, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (528400 : Nat).testBit i.val) :=
  Core.mk_realises 528400 (dec_false fact551) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_true fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_true fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_true fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528400 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact575, realises146⟩
-- 00000000100010000001000: open-extension(sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact576, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528640 : Nat).testBit i.val) :=
  Core.mk_realises 528640 (dec_false fact576) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_true fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_true fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact600, realises154⟩
-- 00001000100010000001000: open-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact601, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (528656 : Nat).testBit i.val) :=
  Core.mk_realises 528656 (dec_false fact601) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_true fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_true fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_true fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact625, realises155⟩
-- 00001000000000010001000: sum(rationals, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (557072 : Nat).testBit i.val) :=
  Core.mk_realises 557072 (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_true fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_true fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_true fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557072 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact649, realises168⟩
-- 00000000100000010001000: sum(johnstone-dcpo, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (557312 : Nat).testBit i.val) :=
  Core.mk_realises 557312 (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_true fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_true fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_true fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact673, realises180⟩
-- 00001000100000010001000: johnstone-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T1Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T2Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(Finite TopologyByExample.JohnstoneDcpoSpace)) ∧ (Countable TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace)) := ⟨Shared03.fact590, Shared03.fact592, Shared03.fact586, Shared03.fact593, Shared03.fact583, Shared03.fact585, Shared03.fact589, Shared03.fact572, Shared03.fact588, Shared03.fact576, Shared03.fact575, Shared03.fact580, Shared03.fact579, Shared03.fact581, Shared03.fact582, Shared03.fact578, Shared03.fact587, Shared03.fact595, Shared03.fact584, Shared03.fact573, Shared03.fact571, Shared03.fact574, Shared03.fact577⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow (TopologyByExample.JohnstoneDcpoSpace) = (fun i ↦ (557328 : Nat).testBit i.val) :=
  Core.mk_realises 557328 (dec_false Shared03.fact590) (dec_false Shared03.fact592) (dec_false Shared03.fact586) (dec_false Shared03.fact593) (dec_true Shared03.fact583) (dec_false Shared03.fact585) (dec_false Shared03.fact589) (dec_false Shared03.fact572) (dec_true Shared03.fact588) (dec_false Shared03.fact576) (dec_false Shared03.fact575) (dec_false Shared03.fact580) (dec_false Shared03.fact579) (dec_false Shared03.fact581) (dec_false Shared03.fact582) (dec_true Shared03.fact578) (dec_false Shared03.fact587) (dec_false Shared03.fact595) (dec_false Shared03.fact584) (dec_true Shared03.fact573) (dec_false Shared03.fact571) (dec_false Shared03.fact574) (dec_false Shared03.fact577)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JohnstoneDcpoSpace), inferInstance, Shared03.fact591, realises181⟩
-- 00001000000010010001000: open-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact674, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (561168 : Nat).testBit i.val) :=
  Core.mk_realises 561168 (dec_false fact674) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_true fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_true fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_true fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact699, realises184⟩
-- 00000000100010010001000: open-extension(sum(johnstone-dcpo, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact700, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (561408 : Nat).testBit i.val) :=
  Core.mk_realises 561408 (dec_false fact700) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_true fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_true fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_true fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact724, realises193⟩
-- 00001000100010010001000: open-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (561424 : Nat).testBit i.val) :=
  Core.mk_realises 561424 (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_true fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_true fact737) (dec_false fact738) (dec_false fact739) (dec_true fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_true fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact748, realises194⟩
-- 00000000000100000000100: sum(long-ray, product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness219 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact770, fact771, fact772⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises219 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  Core.mk_realises 1050624 (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_true fact770) (dec_false fact771) (dec_false fact772)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact773, realises219⟩
-- 00000000000110000000100: open-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness226 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact774, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises226 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  Core.mk_realises 1054720 (dec_false fact774) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_true fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_true fact796) (dec_false fact797) (dec_false fact798)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact799, realises226⟩
-- 00000000000100010000100: sum(long-ray, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness271 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises271 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  Core.mk_realises 1083392 (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_true fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_true fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820) (dec_false fact821) (dec_false fact822)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow271 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact823, realises271⟩
-- 00000000000110010000100: open-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness278 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact824, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises278 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  Core.mk_realises 1087488 (dec_false fact824) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_true fact836) (dec_true fact837) (dec_false fact838) (dec_false fact839) (dec_true fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_true fact845) (dec_false fact846) (dec_false fact847)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow278 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact848, realises278⟩
-- 00000000000100000000110: product(telophase, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness331 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact83, fact86, fact89, fact92, fact94, fact96, fact98, fact100, fact102, fact104, fact106, fact108, fact110, fact112, fact114, fact116, fact118, fact122, fact124, fact126, fact769, fact849, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises331 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  Core.mk_realises 3147776 (dec_false fact83) (dec_false fact86) (dec_false fact89) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_false fact106) (dec_true fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact122) (dec_false fact124) (dec_false fact126) (dec_true fact769) (dec_true fact849) (dec_false fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow331 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact133, realises331⟩
-- 00000000000110000000110: open-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness338 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact850, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises338 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  Core.mk_realises 3151872 (dec_false fact850) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_true fact862) (dec_true fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_true fact871) (dec_true fact872) (dec_false fact873)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow338 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact874, realises338⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_true fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_true fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_true fact895) (dec_true fact896) (dec_false fact897)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact898, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_true fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_true fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_true fact919) (dec_true fact920) (dec_false fact921)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact922, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true fact923) (dec_true fact924) (dec_false fact925) (dec_false fact926) (dec_true fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_true fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_true fact943) (dec_true fact944) (dec_false fact945)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, fact946, realises375⟩
-- 00000000000100010000110: hofmann-lawson-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness379 : (¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T1Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T2Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(CompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Finite TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Countable TopologyByExample.HofmannLawsonSpace)) ∧ (FirstCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (SecondCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (¬(BaireSpace TopologyByExample.HofmannLawsonSpace)) := ⟨Shared03.fact569, fact85, fact88, fact91, Shared03.fact563, Shared03.fact570, Shared03.fact568, Shared03.fact555, Shared03.fact567, Shared03.fact558, Shared03.fact557, Shared03.fact562, Shared03.fact560, Shared03.fact556, Shared03.fact561, Shared03.fact559, Shared03.fact566, fact121, Shared03.fact564, Shared03.fact554, Shared03.fact565, Shared03.fact553, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises379 : Core.studyRow (TopologyByExample.HofmannLawsonSpace) = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  Core.mk_realises 3180544 (dec_false Shared03.fact569) (dec_false fact85) (dec_false fact88) (dec_false fact91) (dec_false Shared03.fact563) (dec_false Shared03.fact570) (dec_false Shared03.fact568) (dec_false Shared03.fact555) (dec_false Shared03.fact567) (dec_false Shared03.fact558) (dec_false Shared03.fact557) (dec_true Shared03.fact562) (dec_false Shared03.fact560) (dec_false Shared03.fact556) (dec_false Shared03.fact561) (dec_true Shared03.fact559) (dec_false Shared03.fact566) (dec_false fact121) (dec_false Shared03.fact564) (dec_false Shared03.fact554) (dec_true Shared03.fact565) (dec_true Shared03.fact553) (dec_false fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow379 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HofmannLawsonSpace), inferInstance, Shared03.fact552, realises379⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact947, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact947) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_true fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_true fact963) (dec_false fact964) (dec_false fact965) (dec_true fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_true fact972) (dec_false fact973)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact974, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact975, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact975) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_true fact988) (dec_false fact989) (dec_false fact990) (dec_true fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_true fact996) (dec_true fact997) (dec_false fact998)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact999, realises383⟩
-- 00000000000110010000110: open-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness386 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨Shared00.fact769, fact1000, fact1001, fact1002, Shared00.fact754, Shared00.fact772, Shared00.fact767, Shared00.fact739, Shared00.fact764, Shared00.fact743, Shared00.fact744, Shared00.fact751, Shared00.fact747, Shared00.fact760, Shared00.fact749, Shared00.fact746, Shared00.fact762, fact1003, Shared00.fact757, Shared00.fact752, Shared00.fact759, Shared00.fact765, fact1004⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises386 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  Core.mk_realises 3184640 (dec_false Shared00.fact769) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false Shared00.fact754) (dec_false Shared00.fact772) (dec_false Shared00.fact767) (dec_false Shared00.fact739) (dec_false Shared00.fact764) (dec_false Shared00.fact743) (dec_false Shared00.fact744) (dec_true Shared00.fact751) (dec_true Shared00.fact747) (dec_false Shared00.fact760) (dec_false Shared00.fact749) (dec_true Shared00.fact746) (dec_false Shared00.fact762) (dec_false fact1003) (dec_false Shared00.fact757) (dec_false Shared00.fact752) (dec_true Shared00.fact759) (dec_true Shared00.fact765) (dec_false fact1004)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow386 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, Shared00.fact770, realises386⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_true fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_true fact1027)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1028, realises501⟩
-- 00001000100000000000001: closed-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness511 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises511 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  Core.mk_realises 4194576 (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_true fact1051)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow511 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1052, realises511⟩
-- 00000000000100000000001: closed-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness512 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises512 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  Core.mk_realises 4196352 (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_true fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_true fact1075)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow512 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1076, realises512⟩
-- 00001000000010000000001: closed-extension(open-extension(product(telophase, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness515 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1077, fact1078, fact1080, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1079, fact1096, fact1103, fact1104, fact1105, fact1101, fact1106, fact1107⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises515 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  Core.mk_realises 4198416 (dec_false fact1077) (dec_false fact1078) (dec_false fact1080) (dec_false fact1084) (dec_true fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_true fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1079) (dec_false fact1096) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1101) (dec_false fact1106) (dec_true fact1107)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow515 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1108, realises515⟩
-- 00001000100010000000001: closed-extension(open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness524 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact1109, fact1110, fact1112, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1111, fact1128, fact1135, fact1136, fact1137, fact1133, fact1138, fact1139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises524 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  Core.mk_realises 4198672 (dec_false fact1109) (dec_false fact1110) (dec_false fact1112) (dec_false fact1116) (dec_true fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_true fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1111) (dec_false fact1128) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1133) (dec_false fact1138) (dec_true fact1139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow524 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact1140, realises524⟩
-- 00000000000110000000001: closed-extension(open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness525 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1141, fact1143, fact1145, fact1149, fact1142, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1144, fact1160, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises525 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  Core.mk_realises 4200448 (dec_false fact1141) (dec_false fact1143) (dec_false fact1145) (dec_false fact1149) (dec_false fact1142) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156) (dec_true fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1144) (dec_false fact1160) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_true fact1169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow525 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1170, realises525⟩
-- 00001000000000010000001: closed-extension(sum(plane, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness580 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises580 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227088 : Nat).testBit i.val) :=
  Core.mk_realises 4227088 (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_true fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_true fact1193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow580 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1194, realises580⟩
-- 00001000100000010000001: closed-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness593 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises593 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  Core.mk_realises 4227344 (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_true fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_true fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_true fact1217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow593 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1218, realises593⟩
-- 00000000000100010000001: closed-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness594 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises594 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  Core.mk_realises 4229120 (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_true fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_true fact1241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow594 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1242, realises594⟩
-- 00001000000010010000001: closed-extension(open-extension(sum(plane, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness597 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1243, fact1244, fact1246, fact1250, fact1251, fact1245, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1269, fact1270, fact1271, fact1267, fact1272, fact1273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises597 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231184 : Nat).testBit i.val) :=
  Core.mk_realises 4231184 (dec_false fact1243) (dec_false fact1244) (dec_false fact1246) (dec_false fact1250) (dec_true fact1251) (dec_false fact1245) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_true fact1261) (dec_false fact1262) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1267) (dec_false fact1272) (dec_true fact1273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow597 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231184 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1274, realises597⟩
-- 00001000100010010000001: closed-extension(open-extension(sum(either-or, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness607 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1275, fact1276, fact1278, fact1282, fact1283, fact1277, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1301, fact1302, fact1303, fact1299, fact1304, fact1305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises607 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  Core.mk_realises 4231440 (dec_false fact1275) (dec_false fact1276) (dec_false fact1278) (dec_false fact1282) (dec_true fact1283) (dec_false fact1277) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_true fact1290) (dec_false fact1291) (dec_false fact1292) (dec_true fact1293) (dec_false fact1294) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1299) (dec_false fact1304) (dec_true fact1305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow607 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1306, realises607⟩
-- 00000000000110010000001: closed-extension(open-extension(sum(spec-reals, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness608 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1307, fact1309, fact1311, fact1315, fact1308, fact1310, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises608 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  Core.mk_realises 4233216 (dec_false fact1307) (dec_false fact1309) (dec_false fact1311) (dec_false fact1315) (dec_false fact1308) (dec_false fact1310) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1321) (dec_true fact1322) (dec_false fact1323) (dec_false fact1324) (dec_true fact1325) (dec_false fact1326) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_true fact1335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow608 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1336, realises608⟩
-- 00000000000000000001001: closed-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness673 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises673 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  Core.mk_realises 4718592 (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_true fact1356) (dec_false fact1357) (dec_false fact1358) (dec_true fact1359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow673 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1360, realises673⟩
-- 00001000000000000001001: closed-extension(product(two-limit-sequence, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness675 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises675 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4718608 : Nat).testBit i.val) :=
  Core.mk_realises 4718608 (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_true fact1380) (dec_false fact1381) (dec_false fact1382) (dec_true fact1383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow675 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1384, realises675⟩
-- 00000000100000000001001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness682 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1386, fact1387, fact1388, fact1389, fact1391, fact1393, fact1395, fact1397, fact1399, fact1401, fact1403, fact1405, fact1407, fact1409, fact1411, fact1412, fact1413, fact1414, fact1415, fact1418, fact1420, fact1422, fact1424⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises682 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  Core.mk_realises 4718848 (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1391) (dec_false fact1393) (dec_false fact1395) (dec_false fact1397) (dec_true fact1399) (dec_false fact1401) (dec_false fact1403) (dec_false fact1405) (dec_false fact1407) (dec_false fact1409) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1418) (dec_false fact1420) (dec_false fact1422) (dec_true fact1424)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow682 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1426, realises682⟩
-- 00001000100000000001001: closed-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness683 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises683 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  Core.mk_realises 4718864 (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_true fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_true fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_true fact1446) (dec_false fact1447) (dec_false fact1448) (dec_true fact1449)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow683 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact1450, realises683⟩
-- 00000000000010000001001: closed-extension(open-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness684 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1451, fact1453, fact1455, fact1459, fact1452, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1454, fact1470, fact1477, fact1478, fact1479, fact1475, fact1480, fact1481⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises684 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4722688 : Nat).testBit i.val) :=
  Core.mk_realises 4722688 (dec_false fact1451) (dec_false fact1453) (dec_false fact1455) (dec_false fact1459) (dec_false fact1452) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_true fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1454) (dec_false fact1470) (dec_false fact1477) (dec_false fact1478) (dec_true fact1479) (dec_false fact1475) (dec_false fact1480) (dec_true fact1481)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow684 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1482, realises684⟩
-- 00001000000010000001001: closed-extension(open-extension(product(two-limit-sequence, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness686 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1483, fact1484, fact1486, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1485, fact1502, fact1509, fact1510, fact1511, fact1507, fact1512, fact1513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises686 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4722704 : Nat).testBit i.val) :=
  Core.mk_realises 4722704 (dec_false fact1483) (dec_false fact1484) (dec_false fact1486) (dec_false fact1490) (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_true fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1485) (dec_false fact1502) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_false fact1507) (dec_false fact1512) (dec_true fact1513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow686 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1514, realises686⟩
-- 00000000100010000001001: open-extension(sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness693 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact1515, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises693 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  Core.mk_realises 4722944 (dec_false fact1515) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_true fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_true fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow693 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact1540, realises693⟩
-- 00001000100010000001001: closed-extension(open-extension(sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness694 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact1541, fact1542, fact1544, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1543, fact1560, fact1567, fact1568, fact1569, fact1565, fact1570, fact1571⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises694 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  Core.mk_realises 4722960 (dec_false fact1541) (dec_false fact1542) (dec_false fact1544) (dec_false fact1548) (dec_true fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_true fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1543) (dec_false fact1560) (dec_false fact1567) (dec_false fact1568) (dec_true fact1569) (dec_false fact1565) (dec_false fact1570) (dec_true fact1571)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow694 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact1572, realises694⟩
-- 00001000000000010001001: closed-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness705 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises705 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  Core.mk_realises 4751376 (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_true fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_true fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_true fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1595)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow705 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1596, realises705⟩
-- 11111110000000010001001: sum(arens-space, irregular-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness713 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) := ⟨fact1601, fact1602, fact1604, fact1605, fact1607, fact1609, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1621, fact1622, fact1627, fact1628, fact1632, fact1633, fact1634, fact1636⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises713 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)) = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  Core.mk_realises 4751487 (dec_true fact1601) (dec_true fact1602) (dec_true fact1604) (dec_true fact1605) (dec_true fact1607) (dec_true fact1609) (dec_true fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_true fact1621) (dec_false fact1622) (dec_false fact1627) (dec_false fact1628) (dec_true fact1632) (dec_false fact1633) (dec_false fact1634) (dec_true fact1636)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow713 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)), inferInstance, fact1638, realises713⟩
-- 00000000100000010001001: sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness714 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1385, fact1639, fact1640, fact1641, fact1390, fact1392, fact1394, fact1396, fact1398, fact1400, fact1402, fact1404, fact1406, fact1408, fact1410, fact1642, fact1643, fact1644, fact1645, fact1417, fact1419, fact1421, fact1423⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises714 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  Core.mk_realises 4751616 (dec_false fact1385) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1390) (dec_false fact1392) (dec_false fact1394) (dec_false fact1396) (dec_true fact1398) (dec_false fact1400) (dec_false fact1402) (dec_false fact1404) (dec_false fact1406) (dec_false fact1408) (dec_false fact1410) (dec_true fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_true fact1417) (dec_false fact1419) (dec_false fact1421) (dec_true fact1423)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow714 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1425, realises714⟩
-- 00001000100000010001001: closed-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness715 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) := ⟨Shared01.fact105, Shared01.fact108, Shared01.fact93, Shared01.fact109, fact1646, Shared01.fact110, Shared01.fact103, Shared01.fact72, Shared01.fact99, Shared01.fact77, Shared01.fact79, Shared01.fact88, Shared01.fact83, Shared01.fact94, Shared01.fact87, Shared01.fact81, Shared01.fact96, Shared01.fact111, Shared01.fact90, fact1416, Shared01.fact91, Shared01.fact100, Shared01.fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises715 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  Core.mk_realises 4751632 (dec_false Shared01.fact105) (dec_false Shared01.fact108) (dec_false Shared01.fact93) (dec_false Shared01.fact109) (dec_true fact1646) (dec_false Shared01.fact110) (dec_false Shared01.fact103) (dec_false Shared01.fact72) (dec_true Shared01.fact99) (dec_false Shared01.fact77) (dec_false Shared01.fact79) (dec_false Shared01.fact88) (dec_false Shared01.fact83) (dec_false Shared01.fact94) (dec_false Shared01.fact87) (dec_true Shared01.fact81) (dec_false Shared01.fact96) (dec_false Shared01.fact111) (dec_false Shared01.fact90) (dec_true fact1416) (dec_false Shared01.fact91) (dec_false Shared01.fact100) (dec_true Shared01.fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow715 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared01.fact107, realises715⟩
-- 00001000000010010001001: closed-extension(open-extension(sum(rationals, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness718 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1647, fact1648, fact1650, fact1654, fact1655, fact1649, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1673, fact1674, fact1675, fact1671, fact1676, fact1677⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises718 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  Core.mk_realises 4755472 (dec_false fact1647) (dec_false fact1648) (dec_false fact1650) (dec_false fact1654) (dec_true fact1655) (dec_false fact1649) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_true fact1662) (dec_false fact1663) (dec_false fact1664) (dec_true fact1665) (dec_false fact1666) (dec_false fact1673) (dec_false fact1674) (dec_true fact1675) (dec_false fact1671) (dec_false fact1676) (dec_true fact1677)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow718 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1678, realises718⟩
-- 00000000100010010001001: open-extension(sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness726 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1679, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises726 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  Core.mk_realises 4755712 (dec_false fact1679) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_true fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_true fact1693) (dec_false fact1694) (dec_false fact1695) (dec_true fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_true fact1700) (dec_false fact1701) (dec_false fact1702) (dec_true fact1703)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow726 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1704, realises726⟩
-- 00001000100010010001001: closed-extension(open-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness727 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1705, fact1706, fact1708, fact1712, fact1713, fact1707, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1731, fact1732, fact1733, fact1729, fact1734, fact1735⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises727 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  Core.mk_realises 4755728 (dec_false fact1705) (dec_false fact1706) (dec_false fact1708) (dec_false fact1712) (dec_true fact1713) (dec_false fact1707) (dec_false fact1714) (dec_false fact1715) (dec_true fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_true fact1720) (dec_false fact1721) (dec_false fact1722) (dec_true fact1723) (dec_false fact1724) (dec_false fact1731) (dec_false fact1732) (dec_true fact1733) (dec_false fact1729) (dec_false fact1734) (dec_true fact1735)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow727 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1736, realises727⟩
-- 00000000000100000000101: closed-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness748 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises748 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  Core.mk_realises 5244928 (dec_false fact1737) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_true fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_true fact1757) (dec_false fact1758) (dec_true fact1759)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow748 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1760, realises748⟩
-- 00000000000110000000101: closed-extension(open-extension(sum(long-ray, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness755 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1761, fact1763, fact1765, fact1769, fact1762, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1764, fact1780, fact1785, fact1786, fact1787, fact1788, fact1784, fact1789⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises755 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  Core.mk_realises 5249024 (dec_false fact1761) (dec_false fact1763) (dec_false fact1765) (dec_false fact1769) (dec_false fact1762) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_false fact1775) (dec_true fact1776) (dec_true fact1777) (dec_false fact1778) (dec_false fact1779) (dec_false fact1764) (dec_false fact1780) (dec_false fact1785) (dec_false fact1786) (dec_false fact1787) (dec_true fact1788) (dec_false fact1784) (dec_true fact1789)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow755 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1790, realises755⟩
-- 00000000000100010000101: closed-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness817 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises817 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  Core.mk_realises 5277696 (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_false fact1798) (dec_false fact1799) (dec_false fact1800) (dec_false fact1801) (dec_true fact1802) (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_true fact1806) (dec_false fact1807) (dec_false fact1808) (dec_false fact1809) (dec_false fact1810) (dec_true fact1811) (dec_false fact1812) (dec_true fact1813)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow817 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1814, realises817⟩
-- 00000000000110010000101: closed-extension(open-extension(sum(long-ray, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness824 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1815, fact1817, fact1819, fact1823, fact1816, fact1818, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1839, fact1840, fact1841, fact1842, fact1838, fact1843⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises824 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  Core.mk_realises 5281792 (dec_false fact1815) (dec_false fact1817) (dec_false fact1819) (dec_false fact1823) (dec_false fact1816) (dec_false fact1818) (dec_false fact1824) (dec_false fact1825) (dec_false fact1826) (dec_false fact1827) (dec_false fact1828) (dec_true fact1829) (dec_true fact1830) (dec_false fact1831) (dec_false fact1832) (dec_true fact1833) (dec_false fact1834) (dec_false fact1839) (dec_false fact1840) (dec_false fact1841) (dec_true fact1842) (dec_false fact1838) (dec_true fact1843)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow824 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1844, realises824⟩
-- 00000000000100000000111: closed-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness895 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1845, fact1846, fact1847, fact1848, fact1849, fact1850, fact1851, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1861, fact1862, fact1863, fact1864, fact1865, fact1866, fact1867⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises895 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  Core.mk_realises 7342080 (dec_false fact1845) (dec_false fact1846) (dec_false fact1847) (dec_false fact1848) (dec_false fact1849) (dec_false fact1850) (dec_false fact1851) (dec_false fact1852) (dec_false fact1853) (dec_false fact1854) (dec_false fact1855) (dec_true fact1856) (dec_false fact1857) (dec_false fact1858) (dec_false fact1859) (dec_false fact1860) (dec_false fact1861) (dec_false fact1862) (dec_false fact1863) (dec_false fact1864) (dec_true fact1865) (dec_true fact1866) (dec_true fact1867)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow895 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1868, realises895⟩
-- 00000000000110000000111: closed-extension(open-extension(product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness902 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1869, fact1871, fact1873, fact1877, fact1870, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883, fact1884, fact1885, fact1886, fact1887, fact1872, fact1888, fact1891, fact1892, fact1893, fact1894, fact1895, fact1896⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises902 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  Core.mk_realises 7346176 (dec_false fact1869) (dec_false fact1871) (dec_false fact1873) (dec_false fact1877) (dec_false fact1870) (dec_false fact1878) (dec_false fact1879) (dec_false fact1880) (dec_false fact1881) (dec_false fact1882) (dec_false fact1883) (dec_true fact1884) (dec_true fact1885) (dec_false fact1886) (dec_false fact1887) (dec_false fact1872) (dec_false fact1888) (dec_false fact1891) (dec_false fact1892) (dec_false fact1893) (dec_true fact1894) (dec_true fact1895) (dec_true fact1896)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow902 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1897, realises902⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1898, fact1899, fact1900, fact1901, fact1902, fact1903, fact1904, fact1905, fact1906, fact1907, fact1908, fact1909, fact1910, fact1911, fact1912, fact1913, fact1914, fact1915, fact1916, fact1917, fact1918, fact1919, fact1920⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1898) (dec_false fact1899) (dec_false fact1900) (dec_false fact1901) (dec_true fact1902) (dec_false fact1903) (dec_false fact1904) (dec_false fact1905) (dec_false fact1906) (dec_false fact1907) (dec_false fact1908) (dec_false fact1909) (dec_false fact1910) (dec_false fact1911) (dec_false fact1912) (dec_true fact1913) (dec_false fact1914) (dec_false fact1915) (dec_false fact1916) (dec_false fact1917) (dec_true fact1918) (dec_true fact1919) (dec_true fact1920)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1921, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1922, fact1923, fact1924, fact1925, fact1926, fact1927, fact1928, fact1929, fact1930, fact1931, fact1932, fact1933, fact1934, fact1935, fact1936, fact1937, fact1938, fact1939, fact1940, fact1941, fact1942, fact1943, fact1944⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1922) (dec_false fact1923) (dec_false fact1924) (dec_false fact1925) (dec_true fact1926) (dec_false fact1927) (dec_false fact1928) (dec_false fact1929) (dec_false fact1930) (dec_false fact1931) (dec_false fact1932) (dec_false fact1933) (dec_false fact1934) (dec_false fact1935) (dec_false fact1936) (dec_true fact1937) (dec_false fact1938) (dec_false fact1939) (dec_false fact1940) (dec_false fact1941) (dec_true fact1942) (dec_true fact1943) (dec_true fact1944)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1945, realises954⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1946, fact1947, fact1948, fact1949, fact1950, fact1951, fact1952, fact1953, fact1954, fact1955, fact1956, fact1957, fact1958, fact1959, fact1960, fact1961, fact1962, fact1963, fact1964, fact1965, fact1966, fact1967, fact1968⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1946) (dec_false fact1947) (dec_false fact1948) (dec_false fact1949) (dec_true fact1950) (dec_true fact1951) (dec_true fact1952) (dec_false fact1953) (dec_false fact1954) (dec_false fact1955) (dec_false fact1956) (dec_false fact1957) (dec_false fact1958) (dec_false fact1959) (dec_false fact1960) (dec_true fact1961) (dec_false fact1962) (dec_false fact1963) (dec_false fact1964) (dec_false fact1965) (dec_true fact1966) (dec_true fact1967) (dec_true fact1968)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1969, realises955⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨Shared01.fact680, Shared01.fact671, Shared01.fact661, Shared01.fact654, Shared01.fact674, Shared01.fact683, Shared01.fact669, Shared01.fact653, Shared01.fact681, Shared01.fact659, Shared01.fact658, Shared01.fact670, Shared01.fact665, Shared01.fact657, Shared01.fact666, Shared01.fact662, Shared01.fact679, Shared01.fact684, Shared01.fact676, Shared01.fact673, Shared01.fact678, Shared01.fact677, Shared01.fact660⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true Shared01.fact680) (dec_true Shared01.fact671) (dec_true Shared01.fact661) (dec_true Shared01.fact654) (dec_true Shared01.fact674) (dec_true Shared01.fact683) (dec_true Shared01.fact669) (dec_false Shared01.fact653) (dec_false Shared01.fact681) (dec_false Shared01.fact659) (dec_false Shared01.fact658) (dec_false Shared01.fact670) (dec_false Shared01.fact665) (dec_false Shared01.fact657) (dec_false Shared01.fact666) (dec_true Shared01.fact662) (dec_false Shared01.fact679) (dec_false Shared01.fact684) (dec_false Shared01.fact676) (dec_false Shared01.fact673) (dec_true Shared01.fact678) (dec_true Shared01.fact677) (dec_true Shared01.fact660)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, Shared01.fact682, realises957⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1970, fact1971, fact1973, fact1977, fact1978, fact1972, fact1979, fact1980, fact1981, fact1982, fact1983, fact1984, fact1985, fact1986, fact1987, fact1988, fact1989, fact1992, fact1993, fact1994, fact1995, fact1996, fact1997⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1970) (dec_false fact1971) (dec_false fact1973) (dec_false fact1977) (dec_true fact1978) (dec_false fact1972) (dec_false fact1979) (dec_false fact1980) (dec_false fact1981) (dec_false fact1982) (dec_false fact1983) (dec_false fact1984) (dec_true fact1985) (dec_false fact1986) (dec_false fact1987) (dec_true fact1988) (dec_false fact1989) (dec_false fact1992) (dec_false fact1993) (dec_false fact1994) (dec_true fact1995) (dec_true fact1996) (dec_true fact1997)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1998, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1999, fact2011, fact2013, fact2016, fact2017, fact2012, fact2018, fact2019, fact2020, fact2021, fact2022, fact2023, fact2024, fact2025, fact2026, fact2027, fact2028, fact2030, fact2031, fact2032, fact2033, fact2034, fact2035⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1999) (dec_false fact2011) (dec_false fact2013) (dec_false fact2016) (dec_true fact2017) (dec_false fact2012) (dec_false fact2018) (dec_false fact2019) (dec_false fact2020) (dec_false fact2021) (dec_false fact2022) (dec_false fact2023) (dec_true fact2024) (dec_false fact2025) (dec_false fact2026) (dec_true fact2027) (dec_false fact2028) (dec_false fact2030) (dec_false fact2031) (dec_false fact2032) (dec_true fact2033) (dec_true fact2034) (dec_true fact2035)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact2036, realises962⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact2037, fact2039, fact2040, fact2041, fact2042, fact2043, fact2044, fact2045, fact2046, fact2047, fact2048, fact2049, fact2050, fact2051, fact2052, fact2053, fact2054, fact2055, fact2056, fact2057, fact2058, fact2059, fact2060⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact2037) (dec_false fact2039) (dec_false fact2040) (dec_false fact2041) (dec_true fact2042) (dec_true fact2043) (dec_true fact2044) (dec_false fact2045) (dec_false fact2046) (dec_false fact2047) (dec_false fact2048) (dec_false fact2049) (dec_true fact2050) (dec_false fact2051) (dec_false fact2052) (dec_true fact2053) (dec_false fact2054) (dec_false fact2055) (dec_false fact2056) (dec_false fact2057) (dec_true fact2058) (dec_true fact2059) (dec_true fact2060)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact2061, realises963⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact2062, fact2067, fact2075, fact2073, fact2076, fact2077, fact2078, fact2079, fact2080, fact2081, fact2082, fact2083, fact2084, fact2085, fact2086, fact2087, fact2088, fact2090, fact2091, fact2092, fact2068, fact2093, fact2094⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact2062) (dec_false fact2067) (dec_false fact2075) (dec_false fact2073) (dec_true fact2076) (dec_true fact2077) (dec_true fact2078) (dec_false fact2079) (dec_false fact2080) (dec_false fact2081) (dec_false fact2082) (dec_false fact2083) (dec_true fact2084) (dec_false fact2085) (dec_false fact2086) (dec_true fact2087) (dec_false fact2088) (dec_false fact2090) (dec_false fact2091) (dec_false fact2092) (dec_true fact2068) (dec_true fact2093) (dec_true fact2094)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact2095, realises964⟩
-- 11111110000000010001111: irregular-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1064 : (TopologyByExample.TDSpace TopologyByExample.IrregularLattice) ∧ (T1Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.KCSpace TopologyByExample.IrregularLattice) ∧ (T2Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.DSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.SoberSpace TopologyByExample.IrregularLattice) ∧ (¬(AlexandrovDiscrete TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(CompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(LocallyCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(PrespectralSpace TopologyByExample.IrregularLattice)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice)) ∧ (¬(Finite TopologyByExample.IrregularLattice)) ∧ (Countable TopologyByExample.IrregularLattice) ∧ (FirstCountableTopology TopologyByExample.IrregularLattice) ∧ (SecondCountableTopology TopologyByExample.IrregularLattice) ∧ (BaireSpace TopologyByExample.IrregularLattice) := ⟨fact1600, fact1599, fact1603, fact1598, fact1606, fact1608, fact1610, fact2098, fact2102, fact2104, fact2103, fact2105, fact2108, fact2101, fact2109, fact1620, fact2110, fact1626, fact2111, fact1631, fact2099, fact1629, fact1635⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1064 : Core.studyRow (TopologyByExample.IrregularLattice) = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  Core.mk_realises 7897215 (dec_true fact1600) (dec_true fact1599) (dec_true fact1603) (dec_true fact1598) (dec_true fact1606) (dec_true fact1608) (dec_true fact1610) (dec_false fact2098) (dec_false fact2102) (dec_false fact2104) (dec_false fact2103) (dec_false fact2105) (dec_false fact2108) (dec_false fact2101) (dec_false fact2109) (dec_true fact1620) (dec_false fact2110) (dec_false fact1626) (dec_false fact2111) (dec_true fact1631) (dec_true fact2099) (dec_true fact1629) (dec_true fact1635)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1064 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IrregularLattice), inferInstance, fact1637, realises1064⟩
-- 00001100100000000001000: jia-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1257 : (¬(TopologyByExample.TDSpace TopologyByExample.JiaDcpo)) ∧ (¬(T1Space TopologyByExample.JiaDcpo)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JiaDcpo)) ∧ (¬(T2Space TopologyByExample.JiaDcpo)) ∧ (TopologyByExample.DSpace TopologyByExample.JiaDcpo) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.JiaDcpo) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JiaDcpo)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JiaDcpo)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JiaDcpo) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JiaDcpo)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JiaDcpo)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JiaDcpo)) ∧ (¬(CompactSpace TopologyByExample.JiaDcpo)) ∧ (¬(LocallyCompactSpace TopologyByExample.JiaDcpo)) ∧ (¬(PrespectralSpace TopologyByExample.JiaDcpo)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.JiaDcpo)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JiaDcpo)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JiaDcpo)) ∧ (¬(Finite TopologyByExample.JiaDcpo)) ∧ (Countable TopologyByExample.JiaDcpo) ∧ (¬(FirstCountableTopology TopologyByExample.JiaDcpo)) ∧ (¬(SecondCountableTopology TopologyByExample.JiaDcpo)) ∧ (¬(BaireSpace TopologyByExample.JiaDcpo)) := ⟨fact2118, fact2119, fact2121, fact2122, fact2123, fact2114, fact2115, fact2117, fact2112, fact2127, fact2126, fact2128, fact2129, fact2125, fact2130, fact2120, fact2131, fact2136, fact2137, fact2138, fact2116, fact2139, fact2124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1257 : Core.studyRow (TopologyByExample.JiaDcpo) = (fun i ↦ (524592 : Nat).testBit i.val) :=
  Core.mk_realises 524592 (dec_false fact2118) (dec_false fact2119) (dec_false fact2121) (dec_false fact2122) (dec_true fact2123) (dec_true fact2114) (dec_false fact2115) (dec_false fact2117) (dec_true fact2112) (dec_false fact2127) (dec_false fact2126) (dec_false fact2128) (dec_false fact2129) (dec_false fact2125) (dec_false fact2130) (dec_false fact2120) (dec_false fact2131) (dec_false fact2136) (dec_false fact2137) (dec_true fact2138) (dec_false fact2116) (dec_false fact2139) (dec_false fact2124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JiaDcpo), inferInstance, fact2113, realises1257⟩
-- 00001100100010000001000: open-extension(jia-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1258 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)))) := ⟨fact2140, fact2142, fact2143, fact2144, fact2145, fact2146, fact2147, fact2148, fact2149, fact2150, fact2151, fact2152, fact2153, fact2154, fact2155, fact2156, fact2157, fact2158, fact2159, fact2160, fact2161, fact2162, fact2163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1258 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)) = (fun i ↦ (528688 : Nat).testBit i.val) :=
  Core.mk_realises 528688 (dec_false fact2140) (dec_false fact2142) (dec_false fact2143) (dec_false fact2144) (dec_true fact2145) (dec_true fact2146) (dec_false fact2147) (dec_false fact2148) (dec_true fact2149) (dec_false fact2150) (dec_false fact2151) (dec_false fact2152) (dec_true fact2153) (dec_false fact2154) (dec_false fact2155) (dec_false fact2156) (dec_false fact2157) (dec_false fact2158) (dec_false fact2159) (dec_true fact2160) (dec_false fact2161) (dec_false fact2162) (dec_false fact2163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.JiaDcpo)), inferInstance, fact2164, realises1258⟩
-- 00001100100000000001001: closed-extension(jia-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1259 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) := ⟨fact2165, fact2166, fact2167, fact2168, fact2169, fact2170, fact2171, fact2172, fact2173, fact2174, fact2175, fact2176, fact2177, fact2178, fact2179, fact2180, fact2181, fact2182, fact2183, fact2184, fact2185, fact2186, fact2187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1259 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)) = (fun i ↦ (4718896 : Nat).testBit i.val) :=
  Core.mk_realises 4718896 (dec_false fact2165) (dec_false fact2166) (dec_false fact2167) (dec_false fact2168) (dec_true fact2169) (dec_true fact2170) (dec_false fact2171) (dec_false fact2172) (dec_true fact2173) (dec_false fact2174) (dec_false fact2175) (dec_false fact2176) (dec_false fact2177) (dec_false fact2178) (dec_false fact2179) (dec_false fact2180) (dec_false fact2181) (dec_false fact2182) (dec_false fact2183) (dec_true fact2184) (dec_false fact2185) (dec_false fact2186) (dec_true fact2187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1259 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)), inferInstance, fact2188, realises1259⟩
-- 00001100100010000001001: open-extension(closed-extension(jia-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1260 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo)))) := ⟨fact2189, fact2190, fact2192, fact2197, fact2198, fact2199, fact2200, fact2201, fact2202, fact2203, fact2204, fact2205, fact2206, fact2207, fact2208, fact2191, fact2209, fact2215, fact2216, fact2217, fact2218, fact2214, fact2219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1260 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))) = (fun i ↦ (4722992 : Nat).testBit i.val) :=
  Core.mk_realises 4722992 (dec_false fact2189) (dec_false fact2190) (dec_false fact2192) (dec_false fact2197) (dec_true fact2198) (dec_true fact2199) (dec_false fact2200) (dec_false fact2201) (dec_true fact2202) (dec_false fact2203) (dec_false fact2204) (dec_false fact2205) (dec_true fact2206) (dec_false fact2207) (dec_false fact2208) (dec_false fact2191) (dec_false fact2209) (dec_false fact2215) (dec_false fact2216) (dec_true fact2217) (dec_false fact2218) (dec_false fact2214) (dec_true fact2219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1260 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.JiaDcpo))), inferInstance, fact2220, realises1260⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
