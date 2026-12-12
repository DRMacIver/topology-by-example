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
public import TopologyByExample.Spaces.KTopology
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
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
private noncomputable abbrev sp5 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp13 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp16 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp24 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp26 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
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
private noncomputable abbrev sp37 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp38 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp39 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp40 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp41 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp42 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp44 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp45 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp47 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp48 := (TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp49 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp51 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp52 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp53 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp54 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp55 := TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp56 := TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp57 := (TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp58 := (TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp59 := (TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp61 := TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp62 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)
private noncomputable abbrev sp63 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (TopologyByExample.KTopology)
private noncomputable abbrev sp65 := (TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp66 := (ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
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
private theorem fact2 : ¬(TopologyByExample.TDSpace (sp59)) :=
  have _h3 : Nonempty TopologyByExample.Telophase := condition0
  have _h5 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic64 _ _ _ Shared02.fact86 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(T1Space (sp59)) :=
  have _h8 : Nonempty TopologyByExample.Telophase := condition0
  have _h9 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic64 _ _ _ Shared02.fact88 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h12 : Nonempty TopologyByExample.Telophase := condition0
  have _h13 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic63 _ _ _ Shared02.fact82 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(T2Space (sp59)) :=
  have _h16 : Nonempty TopologyByExample.Telophase := condition0
  have _h17 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic64 _ _ _ Shared02.fact89 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : TopologyByExample.DSpace (sp59) :=
  propLogic62 _ _ _ Shared02.fact648 Shared02.fact79 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  have _h22 : Nonempty TopologyByExample.Telophase := condition0
  have _h23 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic86 _ _ _ _ _ Shared02.fact81 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  have _h26 : Nonempty TopologyByExample.Telophase := condition0
  have _h27 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic64 _ _ _ Shared02.fact85 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h30 : Nonempty TopologyByExample.Telophase := condition0
  have _h31 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic64 _ _ _ Shared02.fact68 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h34 : Nonempty TopologyByExample.Telophase := condition0
  have _h35 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic65 _ _ _ _ _ Shared02.fact634 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h38 : Nonempty TopologyByExample.Telophase := condition0
  have _h39 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic64 _ _ _ Shared02.fact72 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h42 : Nonempty TopologyByExample.Telophase := condition0
  have _h43 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic64 _ _ _ Shared02.fact71 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  have _h46 : Nonempty TopologyByExample.Telophase := condition0
  have _h47 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic64 _ _ _ Shared02.fact76 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact14 : ¬(CompactSpace (sp59)) :=
  have _h50 : Nonempty TopologyByExample.Telophase := condition0
  have _h51 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic64 _ _ _ Shared02.fact75 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact15 : ¬(LocallyCompactSpace (sp59)) :=
  have _h54 : Nonempty TopologyByExample.Telophase := condition0
  have _h55 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic63 _ _ _ Shared02.fact77 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact16 : ¬(PrespectralSpace (sp59)) :=
  have _h58 : Nonempty TopologyByExample.Telophase := condition0
  have _h59 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic64 _ _ _ Shared02.fact78 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h62 : Nonempty TopologyByExample.Telophase := condition0
  have _h63 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic66 _ _ _ _ _ Shared02.fact615 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact18 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h66 : Nonempty TopologyByExample.Telophase := condition0
  have _h67 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic64 _ _ _ Shared02.fact83 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h70 : Nonempty TopologyByExample.Telophase := condition0
  have _h71 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic64 _ _ _ Shared02.fact91 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact20 : ¬(Finite (sp59)) :=
  have _h74 : Nonempty TopologyByExample.Telophase := condition0
  have _h75 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic64 _ _ _ Shared02.fact80 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact21 : ¬(Countable (sp59)) :=
  have _h78 : Nonempty TopologyByExample.Telophase := condition0
  have _h79 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic61 _ _ _ Shared02.fact626 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact22 : ¬(FirstCountableTopology (sp59)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition0
  propLogic36 _ _ Shared02.fact67 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : ¬(SecondCountableTopology (sp59)) :=
  have _h85 : Nonempty TopologyByExample.Telophase := condition0
  propLogic36 _ _ Shared02.fact70 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(BaireSpace (sp59)) :=
  have _h88 : Nonempty TopologyByExample.Telophase := condition0
  have _h89 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic87 _ _ _ _ _ _ _ Shared02.fact73 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact25 : T0Space (sp59) :=
  propLogic62 _ _ _ Shared02.fact638 Shared02.fact87 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact26 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic75 _ _ _ Shared02.fact753 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact27 : ¬(T1Space (sp26)) :=
  propLogic75 _ _ _ Shared02.fact754 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic75 _ _ _ Shared02.fact749 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact29 : ¬(T2Space (sp26)) :=
  propLogic75 _ _ _ Shared02.fact755 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact30 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic75 _ _ _ Shared02.fact745 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic75 _ _ _ Shared02.fact748 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic75 _ _ _ Shared02.fact752 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact33 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic75 _ _ _ Shared02.fact736 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact34 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic72 _ _ _ Shared02.fact84 Shared03.fact1004 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact35 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic73 _ _ _ Shared02.fact751 fact34 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact36 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic75 _ _ _ Shared02.fact738 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact37 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact71 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact38 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic74 _ _ _ fact37 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact39 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact76 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact40 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic74 _ _ _ fact39 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact41 : ¬(CompactSpace (sp26)) :=
  propLogic75 _ _ _ Shared02.fact742 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact42 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact77 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact43 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic74 _ _ _ fact42 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact44 : ¬(PrespectralSpace (sp26)) :=
  propLogic75 _ _ _ Shared02.fact737 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact45 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic42 _ _ _ Shared03.fact705 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact46 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic74 _ _ _ fact45 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact47 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic75 _ _ _ Shared02.fact750 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact48 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic75 _ _ _ Shared02.fact756 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact49 : ¬(Finite (sp26)) :=
  propLogic75 _ _ _ Shared02.fact746 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact50 : ¬(Countable (sp26)) :=
  propLogic75 _ _ _ Shared02.fact735 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact51 : ¬(FirstCountableTopology (sp53)) :=
  propLogic48 _ _ _ Shared02.fact67 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact52 : ¬(FirstCountableTopology (sp26)) :=
  propLogic74 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact53 : ¬(SecondCountableTopology (sp53)) :=
  propLogic48 _ _ _ Shared02.fact70 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact54 : ¬(SecondCountableTopology (sp26)) :=
  propLogic74 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact55 : ¬(BaireSpace (sp26)) :=
  propLogic75 _ _ _ Shared02.fact739 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact56 : T0Space (sp53) :=
  propLogic72 _ _ _ Shared02.fact87 Shared03.fact732 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact57 : T0Space (sp26) :=
  propLogic73 _ _ _ Shared02.fact733 fact56 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact58 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic61 _ _ _ Shared02.fact86 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact59 : ¬(T1Space (sp44)) :=
  propLogic61 _ _ _ Shared02.fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact60 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic61 _ _ _ Shared02.fact82 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact61 : ¬(T2Space (sp44)) :=
  propLogic61 _ _ _ Shared02.fact89 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact62 : TopologyByExample.DSpace (sp44) :=
  propLogic76 _ _ _ Shared02.fact79 Shared03.fact765 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic61 _ _ _ Shared02.fact81 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact64 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic61 _ _ _ Shared02.fact85 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact65 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic61 _ _ _ Shared02.fact68 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact66 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic76 _ _ _ Shared02.fact84 Shared03.fact773 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic61 _ _ _ Shared02.fact72 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact68 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic61 _ _ _ Shared02.fact71 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact69 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic61 _ _ _ Shared02.fact76 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact70 : ¬(CompactSpace (sp44)) :=
  propLogic61 _ _ _ Shared02.fact75 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact71 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic61 _ _ _ Shared02.fact77 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact72 : ¬(PrespectralSpace (sp44)) :=
  propLogic61 _ _ _ Shared02.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact73 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic64 _ _ _ Shared03.fact760 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic61 _ _ _ Shared02.fact83 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic61 _ _ _ Shared02.fact91 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact76 : ¬(Finite (sp44)) :=
  propLogic61 _ _ _ Shared02.fact80 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact77 : ¬(Countable (sp44)) :=
  propLogic64 _ _ _ Shared03.fact764 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact78 : ¬(FirstCountableTopology (sp44)) :=
  propLogic61 _ _ _ Shared02.fact67 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact79 : ¬(SecondCountableTopology (sp44)) :=
  propLogic61 _ _ _ Shared02.fact70 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact80 : ¬(BaireSpace (sp44)) :=
  propLogic61 _ _ _ Shared02.fact73 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact81 : T0Space (sp44) :=
  propLogic76 _ _ _ Shared02.fact87 Shared03.fact777 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact82 : ¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_tdSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h208 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h208
private theorem fact84 : ¬(TopologyByExample.TDSpace (sp58)) :=
  have _h207 : Nonempty TopologyByExample.Telophase := condition0
  have _h209 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic64 _ _ _ fact82 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact85 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic64 _ _ _ fact84 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact86 : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_dSpace
private theorem fact87 : ¬(T1Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic3 _ _ fact86 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact88 : ¬(T1Space (sp58)) :=
  have _h216 : Nonempty TopologyByExample.Telophase := condition0
  have _h217 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic64 _ _ _ fact87 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact89 : ¬(T1Space (sp31)) :=
  propLogic64 _ _ _ fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact90 : T0Space TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instT0Space
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic15 _ _ _ fact90 fact86 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact92 : ¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact93 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h226 : Nonempty TopologyByExample.Telophase := condition0
  have _h227 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic63 _ _ _ fact92 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact94 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic64 _ _ _ fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact95 : ¬(T2Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact96 : ¬(T2Space (sp58)) :=
  have _h234 : Nonempty TopologyByExample.Telophase := condition0
  have _h235 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic64 _ _ _ fact95 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact97 : ¬(T2Space (sp31)) :=
  propLogic64 _ _ _ fact96 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact98 : ¬(TopologyByExample.DSpace (sp58)) :=
  have _h240 : Nonempty TopologyByExample.Telophase := condition0
  have _h241 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic64 _ _ _ fact86 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact99 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic64 _ _ _ fact98 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact100 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  have _h246 : Nonempty TopologyByExample.Telophase := condition0
  have _h247 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic86 _ _ _ _ _ fact91 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact101 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic64 _ _ _ fact100 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact102 : TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoreCompactSpace
private theorem fact103 : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
private theorem fact104 : ¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic5 _ _ _ fact102 fact103 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact105 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  have _h254 : Nonempty TopologyByExample.Telophase := condition0
  have _h255 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic64 _ _ _ fact104 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact106 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic64 _ _ _ fact105 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact107 : SecondCountableTopology TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
private theorem fact108 : ¬(Countable TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_countable
private theorem fact109 : ¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace) :=
  propLogic67 _ _ _ _ fact90 fact107 fact108 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact110 : ¬(AlexandrovDiscrete (sp58)) :=
  have _h262 : Nonempty TopologyByExample.Telophase := condition0
  have _h263 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic64 _ _ _ fact109 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact111 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic64 _ _ _ fact110 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact112 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_scottTopologySpace
private theorem fact113 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  have _h268 : Nonempty TopologyByExample.Telophase := condition0
  have _h269 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic86 _ _ _ _ _ fact112 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact114 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic64 _ _ _ fact113 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact115 : ¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact116 : ¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact117 : ¬(TopologyByExample.BSpace (sp58)) :=
  have _h278 : Nonempty TopologyByExample.Telophase := condition0
  have _h279 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic64 _ _ _ fact116 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact118 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic64 _ _ _ fact117 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact119 : ¬(TopologyByExample.CSpace (sp58)) :=
  have _h284 : Nonempty TopologyByExample.Telophase := condition0
  have _h285 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic64 _ _ _ fact115 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact120 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic64 _ _ _ fact119 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact121 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic62 _ _ _ Shared02.fact621 fact102 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact122 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic76 _ _ _ Shared03.fact828 fact121 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact123 : ¬(CompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_compactSpace
private theorem fact124 : ¬(CompactSpace (sp58)) :=
  have _h294 : Nonempty TopologyByExample.Telophase := condition0
  have _h295 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic64 _ _ _ fact123 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact125 : ¬(CompactSpace (sp31)) :=
  propLogic64 _ _ _ fact124 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact126 : ¬(LocallyCompactSpace (sp58)) :=
  have _h300 : Nonempty TopologyByExample.Telophase := condition0
  have _h301 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic63 _ _ _ fact103 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact127 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic64 _ _ _ fact126 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact128 : ¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact129 : ¬(PrespectralSpace (sp58)) :=
  have _h308 : Nonempty TopologyByExample.Telophase := condition0
  have _h309 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic64 _ _ _ fact128 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact130 : ¬(PrespectralSpace (sp31)) :=
  propLogic64 _ _ _ fact129 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact131 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  have _h314 : Nonempty TopologyByExample.Telophase := condition0
  have _h315 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic66 _ _ _ _ _ Shared02.fact615 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact132 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic64 _ _ _ fact131 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact133 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact134 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  have _h322 : Nonempty TopologyByExample.Telophase := condition0
  have _h323 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic64 _ _ _ fact133 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact135 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic64 _ _ _ fact134 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact136 : ¬(TotallySeparatedSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact137 : ¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic5 _ _ _ fact90 fact136 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact138 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h332 : Nonempty TopologyByExample.Telophase := condition0
  have _h333 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic64 _ _ _ fact137 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic64 _ _ _ fact138 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact140 : ¬(Finite TopologyByExample.HofmannLawsonSpace) :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact141 : ¬(Finite (sp58)) :=
  have _h340 : Nonempty TopologyByExample.Telophase := condition0
  have _h341 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic64 _ _ _ fact140 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact142 : ¬(Finite (sp31)) :=
  propLogic64 _ _ _ fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact143 : ¬(Countable (sp58)) :=
  have _h346 : Nonempty TopologyByExample.Telophase := condition0
  have _h347 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic64 _ _ _ fact108 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact144 : ¬(Countable (sp31)) :=
  propLogic64 _ _ _ fact143 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact145 : ¬(FirstCountableTopology (sp31)) :=
  propLogic61 _ _ _ Shared03.fact833 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact146 : ¬(SecondCountableTopology (sp31)) :=
  propLogic61 _ _ _ Shared01.fact829 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact147 : ¬(BaireSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_baireSpace
private theorem fact148 : ¬(BaireSpace (sp58)) :=
  have _h356 : Nonempty TopologyByExample.Telophase := condition0
  have _h357 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic87 _ _ _ _ _ _ _ fact147 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact149 : ¬(BaireSpace (sp31)) :=
  propLogic64 _ _ _ fact148 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact150 : T0Space (sp58) :=
  propLogic62 _ _ _ Shared02.fact638 fact90 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact151 : T0Space (sp31) :=
  propLogic76 _ _ _ Shared03.fact830 fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact152 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic39 _ _ fact2 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition153 : Nonempty (sp59) := by
  have h368 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h368
  have h369 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h369
  have h367 : Nonempty (sp59) := inferInstance
  exact h367
private theorem fact154 : ¬(T1Space (sp43)) :=
  have _h370 : Nonempty (sp59) := condition153
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact155 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h373 : Nonempty (sp59) := condition153
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact156 : ¬(T2Space (sp43)) :=
  have _h376 : Nonempty (sp59) := condition153
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact157 : TopologyByExample.DSpace (sp43) :=
  propLogic40 _ _ fact6 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact158 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic39 _ _ fact7 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact159 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic39 _ _ fact8 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact160 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic39 _ _ fact9 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact161 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic39 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact162 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic39 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact163 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic39 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact164 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic39 _ _ fact13 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact165 : CompactSpace (sp43) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact166 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic39 _ _ fact15 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact167 : ¬(PrespectralSpace (sp43)) :=
  propLogic39 _ _ fact16 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact168 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic39 _ _ fact17 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact169 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic39 _ _ fact18 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact170 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h405 : Nonempty (sp59) := condition153
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact171 : ¬(Finite (sp43)) :=
  propLogic39 _ _ fact20 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact172 : ¬(Countable (sp43)) :=
  propLogic39 _ _ fact21 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact173 : ¬(FirstCountableTopology (sp43)) :=
  propLogic39 _ _ fact22 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact174 : ¬(SecondCountableTopology (sp43)) :=
  propLogic39 _ _ fact23 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact175 : ¬(BaireSpace (sp43)) :=
  propLogic39 _ _ fact24 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact176 : T0Space (sp43) :=
  propLogic40 _ _ fact25 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact177 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic39 _ _ fact26 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition178 : Nonempty TopologyByExample.RealScottSpace := by
  have h423 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition179 : Nonempty (sp26) := by
  have h424 : Nonempty TopologyByExample.RealScottSpace := condition178
  let : Nonempty TopologyByExample.RealScottSpace := h424
  have h422 : Nonempty (sp26) := inferInstance
  exact h422
private theorem fact180 : ¬(T1Space (sp7)) :=
  have _h425 : Nonempty (sp26) := condition179
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact181 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h428 : Nonempty (sp26) := condition179
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact182 : ¬(T2Space (sp7)) :=
  have _h431 : Nonempty (sp26) := condition179
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact183 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic39 _ _ fact30 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact184 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic39 _ _ fact31 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact185 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic39 _ _ fact32 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact186 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic39 _ _ fact33 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact187 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic40 _ _ fact35 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact188 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic39 _ _ fact36 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact189 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic39 _ _ fact38 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact190 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic39 _ _ fact40 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact191 : CompactSpace (sp7) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact192 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic39 _ _ fact43 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact193 : ¬(PrespectralSpace (sp7)) :=
  propLogic39 _ _ fact44 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact194 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic39 _ _ fact46 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact195 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic39 _ _ fact47 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h460 : Nonempty (sp26) := condition179
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact197 : ¬(Finite (sp7)) :=
  propLogic39 _ _ fact49 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact198 : ¬(Countable (sp7)) :=
  propLogic39 _ _ fact50 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact199 : ¬(FirstCountableTopology (sp7)) :=
  propLogic39 _ _ fact52 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact200 : ¬(SecondCountableTopology (sp7)) :=
  propLogic39 _ _ fact54 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact201 : ¬(BaireSpace (sp7)) :=
  propLogic39 _ _ fact55 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact202 : T0Space (sp7) :=
  propLogic40 _ _ fact57 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact203 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic39 _ _ fact58 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition204 : Nonempty (sp44) := by
  have h478 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h478
  have h477 : Nonempty (sp44) := inferInstance
  exact h477
private theorem fact205 : ¬(T1Space (sp20)) :=
  have _h479 : Nonempty (sp44) := condition204
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact206 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h482 : Nonempty (sp44) := condition204
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact207 : ¬(T2Space (sp20)) :=
  have _h485 : Nonempty (sp44) := condition204
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact208 : TopologyByExample.DSpace (sp20) :=
  propLogic40 _ _ fact62 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact209 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic39 _ _ fact63 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact210 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic39 _ _ fact64 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact211 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic39 _ _ fact65 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact212 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic40 _ _ fact66 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact213 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic39 _ _ fact67 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact214 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic39 _ _ fact68 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact215 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic39 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact216 : CompactSpace (sp20) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact217 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic39 _ _ fact71 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact218 : ¬(PrespectralSpace (sp20)) :=
  propLogic39 _ _ fact72 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact219 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic39 _ _ fact73 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact220 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic39 _ _ fact74 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact221 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h514 : Nonempty (sp44) := condition204
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact222 : ¬(Finite (sp20)) :=
  propLogic39 _ _ fact76 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact223 : ¬(Countable (sp20)) :=
  propLogic39 _ _ fact77 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact224 : ¬(FirstCountableTopology (sp20)) :=
  propLogic39 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact225 : ¬(SecondCountableTopology (sp20)) :=
  propLogic39 _ _ fact79 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact226 : ¬(BaireSpace (sp20)) :=
  propLogic39 _ _ fact80 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact227 : T0Space (sp20) :=
  propLogic40 _ _ fact81 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact228 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic39 _ _ fact85 («conditional_rule.open-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition229 : Nonempty TopologyByExample.SpecRealSpace := by
  have h532 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition230 : Nonempty (sp31) := by
  have h533 : Nonempty TopologyByExample.SpecRealSpace := condition229
  let : Nonempty TopologyByExample.SpecRealSpace := h533
  have h531 : Nonempty (sp31) := inferInstance
  exact h531
private theorem fact231 : ¬(T1Space (sp13)) :=
  have _h534 : Nonempty (sp31) := condition230
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp31)))
private theorem fact232 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h537 : Nonempty (sp31) := condition230
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp31)))
private theorem fact233 : ¬(T2Space (sp13)) :=
  have _h540 : Nonempty (sp31) := condition230
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp31)))
private theorem fact234 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic39 _ _ fact99 («conditional_rule.open-extension-d-space» (X := (sp31)))
private theorem fact235 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic39 _ _ fact101 («conditional_rule.open-extension-well-filtered» (X := (sp31)))
private theorem fact236 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic39 _ _ fact106 («conditional_rule.open-extension-sober» (X := (sp31)))
private theorem fact237 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic39 _ _ fact111 («conditional_rule.open-extension-alexandrov» (X := (sp31)))
private theorem fact238 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic39 _ _ fact114 («conditional_rule.open-extension-scott» (X := (sp31)))
private theorem fact239 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic39 _ _ fact118 («conditional_rule.open-extension-b-space» (X := (sp31)))
private theorem fact240 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic39 _ _ fact120 («conditional_rule.open-extension-c-space» (X := (sp31)))
private theorem fact241 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic40 _ _ fact122 («conditional_rule.open-extension-core-compact» (X := (sp31)))
private theorem fact242 : CompactSpace (sp13) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp31)))
private theorem fact243 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic39 _ _ fact127 («conditional_rule.open-extension-locally-compact» (X := (sp31)))
private theorem fact244 : ¬(PrespectralSpace (sp13)) :=
  propLogic39 _ _ fact130 («conditional_rule.open-extension-compact-open-basis» (X := (sp31)))
private theorem fact245 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic39 _ _ fact132 («conditional_rule.open-extension-coherent» (X := (sp31)))
private theorem fact246 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic39 _ _ fact135 («conditional_rule.open-extension-noetherian» (X := (sp31)))
private theorem fact247 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h569 : Nonempty (sp31) := condition230
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact248 : ¬(Finite (sp13)) :=
  propLogic39 _ _ fact142 («conditional_rule.open-extension-finite» (X := (sp31)))
private theorem fact249 : ¬(Countable (sp13)) :=
  propLogic39 _ _ fact144 («conditional_rule.open-extension-countable» (X := (sp31)))
private theorem fact250 : ¬(FirstCountableTopology (sp13)) :=
  propLogic39 _ _ fact145 («conditional_rule.open-extension-first-countable» (X := (sp31)))
private theorem fact251 : ¬(SecondCountableTopology (sp13)) :=
  propLogic39 _ _ fact146 («conditional_rule.open-extension-second-countable» (X := (sp31)))
private theorem fact252 : ¬(BaireSpace (sp13)) :=
  propLogic39 _ _ fact149 («conditional_rule.open-extension-baire» (X := (sp31)))
private theorem fact253 : T0Space (sp13) :=
  propLogic40 _ _ fact151 («conditional_rule.open-extension-t0» (X := (sp31)))
private theorem fact254 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic64 _ _ _ Shared02.fact86 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact255 : ¬(T1Space (sp51)) :=
  propLogic64 _ _ _ Shared02.fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact256 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic64 _ _ _ Shared02.fact82 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact257 : ¬(T2Space (sp51)) :=
  propLogic64 _ _ _ Shared02.fact89 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact258 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic61 _ _ _ Shared02.fact745 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact259 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic64 _ _ _ Shared02.fact81 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact260 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic64 _ _ _ Shared02.fact85 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact261 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic64 _ _ _ Shared02.fact68 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact262 : TopologyByExample.ScottTopologySpace (sp51) :=
  propLogic76 _ _ _ Shared02.fact751 Shared02.fact84 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact263 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic64 _ _ _ Shared02.fact72 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact264 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic64 _ _ _ Shared02.fact71 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact265 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic64 _ _ _ Shared02.fact76 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact266 : ¬(CompactSpace (sp51)) :=
  propLogic64 _ _ _ Shared02.fact75 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact267 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic64 _ _ _ Shared02.fact77 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact268 : ¬(PrespectralSpace (sp51)) :=
  propLogic64 _ _ _ Shared02.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact269 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic76 _ _ _ Shared02.fact741 Shared02.fact74 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact270 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic64 _ _ _ Shared02.fact83 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact271 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic64 _ _ _ Shared02.fact91 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact272 : ¬(Finite (sp51)) :=
  propLogic64 _ _ _ Shared02.fact80 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact273 : ¬(Countable (sp51)) :=
  propLogic61 _ _ _ Shared02.fact735 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact274 : ¬(FirstCountableTopology (sp51)) :=
  propLogic64 _ _ _ Shared02.fact67 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact275 : ¬(SecondCountableTopology (sp51)) :=
  propLogic64 _ _ _ Shared02.fact70 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact276 : ¬(BaireSpace (sp51)) :=
  propLogic64 _ _ _ Shared02.fact73 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact277 : T0Space (sp51) :=
  propLogic76 _ _ _ Shared02.fact733 Shared02.fact87 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact278 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic64 _ _ _ Shared02.fact86 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact279 : ¬(T1Space (sp35)) :=
  propLogic61 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact280 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic61 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact281 : ¬(T2Space (sp35)) :=
  propLogic61 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact282 : TopologyByExample.DSpace (sp35) :=
  propLogic76 _ _ _ Shared01.fact223 Shared02.fact79 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact283 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic64 _ _ _ Shared02.fact81 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact284 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic64 _ _ _ Shared02.fact85 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact285 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic64 _ _ _ Shared02.fact68 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact286 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic76 _ _ _ Shared01.fact237 Shared02.fact84 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact287 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic64 _ _ _ Shared02.fact72 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact288 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic64 _ _ _ Shared02.fact71 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact289 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic64 _ _ _ Shared02.fact76 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact290 : ¬(CompactSpace (sp35)) :=
  propLogic64 _ _ _ Shared02.fact75 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact291 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic64 _ _ _ Shared02.fact77 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact292 : ¬(PrespectralSpace (sp35)) :=
  propLogic64 _ _ _ Shared02.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact293 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic76 _ _ _ Shared01.fact209 Shared02.fact74 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact294 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic61 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact295 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic61 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact296 : ¬(Finite (sp35)) :=
  propLogic61 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact297 : ¬(Countable (sp35)) :=
  propLogic61 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact298 : ¬(FirstCountableTopology (sp35)) :=
  propLogic64 _ _ _ Shared02.fact67 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact299 : ¬(SecondCountableTopology (sp35)) :=
  propLogic61 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact300 : ¬(BaireSpace (sp35)) :=
  propLogic64 _ _ _ Shared02.fact73 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact301 : T0Space (sp35) :=
  propLogic76 _ _ _ Shared01.fact247 Shared02.fact87 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact302 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic64 _ _ _ fact82 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact303 : ¬(T1Space (sp54)) :=
  propLogic64 _ _ _ fact87 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact304 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic64 _ _ _ fact92 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact305 : ¬(T2Space (sp54)) :=
  propLogic64 _ _ _ fact95 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact306 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic64 _ _ _ fact86 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact307 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic64 _ _ _ fact91 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact308 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic64 _ _ _ fact104 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact309 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic64 _ _ _ fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact310 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic64 _ _ _ fact112 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact311 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic64 _ _ _ fact116 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact312 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic64 _ _ _ fact115 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact313 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic76 _ _ _ Shared03.fact828 fact102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact314 : ¬(CompactSpace (sp54)) :=
  propLogic64 _ _ _ fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact315 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic64 _ _ _ fact103 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact316 : ¬(PrespectralSpace (sp54)) :=
  propLogic64 _ _ _ fact128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact317 : TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoherentSpace
private theorem fact318 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic76 _ _ _ Shared01.fact816 fact317 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact319 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic64 _ _ _ fact133 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact320 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic64 _ _ _ fact137 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact321 : ¬(Finite (sp54)) :=
  propLogic64 _ _ _ fact140 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact322 : ¬(Countable (sp54)) :=
  propLogic64 _ _ _ fact108 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact323 : ¬(FirstCountableTopology (sp54)) :=
  propLogic61 _ _ _ Shared03.fact833 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact324 : ¬(SecondCountableTopology (sp54)) :=
  propLogic61 _ _ _ Shared01.fact829 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact325 : ¬(BaireSpace (sp54)) :=
  propLogic64 _ _ _ fact147 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact326 : T0Space (sp54) :=
  propLogic76 _ _ _ Shared03.fact830 fact90 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact327 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic39 _ _ fact254 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition328 : Nonempty (sp51) := by
  have h731 : Nonempty TopologyByExample.RealScottSpace := condition178
  let : Nonempty TopologyByExample.RealScottSpace := h731
  have h730 : Nonempty (sp51) := inferInstance
  exact h730
private theorem fact329 : ¬(T1Space (sp30)) :=
  have _h732 : Nonempty (sp51) := condition328
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact330 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h735 : Nonempty (sp51) := condition328
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact331 : ¬(T2Space (sp30)) :=
  have _h738 : Nonempty (sp51) := condition328
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact332 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic39 _ _ fact258 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact333 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic39 _ _ fact259 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact334 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic39 _ _ fact260 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact335 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic39 _ _ fact261 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact336 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic40 _ _ fact262 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact337 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic39 _ _ fact263 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact338 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic39 _ _ fact264 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact339 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic39 _ _ fact265 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact340 : CompactSpace (sp30) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact341 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic39 _ _ fact267 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact342 : ¬(PrespectralSpace (sp30)) :=
  propLogic39 _ _ fact268 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact343 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic40 _ _ fact269 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact344 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic39 _ _ fact270 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact345 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h767 : Nonempty (sp51) := condition328
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact346 : ¬(Finite (sp30)) :=
  propLogic39 _ _ fact272 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact347 : ¬(Countable (sp30)) :=
  propLogic39 _ _ fact273 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact348 : ¬(FirstCountableTopology (sp30)) :=
  propLogic39 _ _ fact274 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact349 : ¬(SecondCountableTopology (sp30)) :=
  propLogic39 _ _ fact275 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact350 : ¬(BaireSpace (sp30)) :=
  propLogic39 _ _ fact276 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact351 : T0Space (sp30) :=
  propLogic40 _ _ fact277 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact352 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic39 _ _ fact278 («conditional_rule.open-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition353 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h786 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h786
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition354 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h787 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition353
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h787
  have h785 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h785
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition355 : Nonempty (sp35) := by
  have h788 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition354
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h788
  have h784 : Nonempty (sp35) := inferInstance
  exact h784
private theorem fact356 : ¬(T1Space (sp16)) :=
  have _h789 : Nonempty (sp35) := condition355
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact357 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h792 : Nonempty (sp35) := condition355
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact358 : ¬(T2Space (sp16)) :=
  have _h795 : Nonempty (sp35) := condition355
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact359 : TopologyByExample.DSpace (sp16) :=
  propLogic40 _ _ fact282 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact360 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic39 _ _ fact283 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact361 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic39 _ _ fact284 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact362 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic39 _ _ fact285 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact363 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic40 _ _ fact286 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact364 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic39 _ _ fact287 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact365 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic39 _ _ fact288 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact366 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic39 _ _ fact289 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact367 : CompactSpace (sp16) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact368 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic39 _ _ fact291 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact369 : ¬(PrespectralSpace (sp16)) :=
  propLogic39 _ _ fact292 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact370 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic40 _ _ fact293 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact371 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic39 _ _ fact294 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact372 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h824 : Nonempty (sp35) := condition355
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact373 : ¬(Finite (sp16)) :=
  propLogic39 _ _ fact296 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact374 : ¬(Countable (sp16)) :=
  propLogic39 _ _ fact297 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact375 : ¬(FirstCountableTopology (sp16)) :=
  propLogic39 _ _ fact298 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact376 : ¬(SecondCountableTopology (sp16)) :=
  propLogic39 _ _ fact299 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact377 : ¬(BaireSpace (sp16)) :=
  propLogic39 _ _ fact300 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact378 : T0Space (sp16) :=
  propLogic40 _ _ fact301 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact379 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic39 _ _ fact302 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition380 : Nonempty (sp54) := by
  have h842 : Nonempty TopologyByExample.SpecRealSpace := condition229
  let : Nonempty TopologyByExample.SpecRealSpace := h842
  have h841 : Nonempty (sp54) := inferInstance
  exact h841
private theorem fact381 : ¬(T1Space (sp34)) :=
  have _h843 : Nonempty (sp54) := condition380
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact382 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h846 : Nonempty (sp54) := condition380
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact383 : ¬(T2Space (sp34)) :=
  have _h849 : Nonempty (sp54) := condition380
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact384 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic39 _ _ fact306 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact385 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic39 _ _ fact307 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact386 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic39 _ _ fact308 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact387 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic39 _ _ fact309 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact388 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic39 _ _ fact310 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact389 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic39 _ _ fact311 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact390 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic39 _ _ fact312 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact391 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic40 _ _ fact313 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact392 : CompactSpace (sp34) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact393 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic39 _ _ fact315 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact394 : ¬(PrespectralSpace (sp34)) :=
  propLogic39 _ _ fact316 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact395 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic40 _ _ fact318 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact396 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic39 _ _ fact319 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact397 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h878 : Nonempty (sp54) := condition380
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact398 : ¬(Finite (sp34)) :=
  propLogic39 _ _ fact321 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact399 : ¬(Countable (sp34)) :=
  propLogic39 _ _ fact322 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact400 : ¬(FirstCountableTopology (sp34)) :=
  propLogic39 _ _ fact323 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact401 : ¬(SecondCountableTopology (sp34)) :=
  propLogic39 _ _ fact324 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact402 : ¬(BaireSpace (sp34)) :=
  propLogic39 _ _ fact325 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact403 : T0Space (sp34) :=
  propLogic40 _ _ fact326 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact404 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic61 _ _ _ Shared02.fact86 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact405 : ¬(T1Space (sp27)) :=
  propLogic61 _ _ _ Shared02.fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact406 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic61 _ _ _ Shared02.fact82 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact407 : ¬(T2Space (sp27)) :=
  propLogic61 _ _ _ Shared02.fact89 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact408 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic64 _ _ _ Shared03.fact1003 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact409 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic61 _ _ _ Shared02.fact81 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact410 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic61 _ _ _ Shared02.fact85 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact411 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic61 _ _ _ Shared02.fact68 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact412 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic76 _ _ _ Shared02.fact84 Shared03.fact1005 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact413 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic61 _ _ _ Shared02.fact72 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact414 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic61 _ _ _ Shared02.fact71 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic61 _ _ _ Shared02.fact76 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact416 : ¬(CompactSpace (sp27)) :=
  propLogic61 _ _ _ Shared02.fact75 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact417 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic61 _ _ _ Shared02.fact77 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact418 : ¬(PrespectralSpace (sp27)) :=
  propLogic61 _ _ _ Shared02.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact419 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic64 _ _ _ Shared03.fact1001 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact420 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic61 _ _ _ Shared02.fact83 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact421 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic61 _ _ _ Shared02.fact91 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact422 : ¬(Finite (sp27)) :=
  propLogic61 _ _ _ Shared02.fact80 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact423 : Countable (sp27) :=
  propLogic76 _ _ _ Shared02.fact69 Shared03.fact1002 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact424 : ¬(FirstCountableTopology (sp27)) :=
  propLogic61 _ _ _ Shared02.fact67 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact425 : ¬(SecondCountableTopology (sp27)) :=
  propLogic61 _ _ _ Shared02.fact70 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact426 : ¬(BaireSpace (sp27)) :=
  propLogic61 _ _ _ Shared02.fact73 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact427 : T0Space (sp27) :=
  propLogic76 _ _ _ Shared02.fact87 Shared03.fact1006 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact428 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact86 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact429 : ¬(T1Space (sp53)) :=
  propLogic48 _ _ _ Shared02.fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact430 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact82 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact431 : ¬(T2Space (sp53)) :=
  propLogic48 _ _ _ Shared02.fact89 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact432 : TopologyByExample.DSpace (sp53) :=
  propLogic72 _ _ _ Shared02.fact79 Shared03.fact717 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact433 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact81 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact434 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact85 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact435 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic48 _ _ _ Shared02.fact68 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact436 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact72 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact437 : ¬(CompactSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact75 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact438 : ¬(PrespectralSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact439 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact83 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact440 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact91 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact441 : ¬(Finite (sp53)) :=
  propLogic48 _ _ _ Shared02.fact80 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact442 : Countable (sp53) :=
  propLogic72 _ _ _ Shared02.fact69 Shared03.fact738 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact443 : ¬(BaireSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact73 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact444 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic39 _ _ fact404 («conditional_rule.open-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition445 : Nonempty (sp27) := by
  have h976 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h976
  have h975 : Nonempty (sp27) := inferInstance
  exact h975
private theorem fact446 : ¬(T1Space (sp8)) :=
  have _h977 : Nonempty (sp27) := condition445
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact447 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h980 : Nonempty (sp27) := condition445
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact448 : ¬(T2Space (sp8)) :=
  have _h983 : Nonempty (sp27) := condition445
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact449 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic39 _ _ fact408 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact450 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic39 _ _ fact409 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact451 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic39 _ _ fact410 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact452 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic39 _ _ fact411 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact453 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic40 _ _ fact412 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact454 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic39 _ _ fact413 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact455 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic39 _ _ fact414 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact456 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic39 _ _ fact415 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact457 : CompactSpace (sp8) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact458 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic39 _ _ fact417 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact459 : ¬(PrespectralSpace (sp8)) :=
  propLogic39 _ _ fact418 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact460 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic39 _ _ fact419 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact461 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic39 _ _ fact420 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact462 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1012 : Nonempty (sp27) := condition445
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact463 : ¬(Finite (sp8)) :=
  propLogic39 _ _ fact422 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact464 : Countable (sp8) :=
  propLogic40 _ _ fact423 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact465 : ¬(FirstCountableTopology (sp8)) :=
  propLogic39 _ _ fact424 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact466 : ¬(SecondCountableTopology (sp8)) :=
  propLogic39 _ _ fact425 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact467 : ¬(BaireSpace (sp8)) :=
  propLogic39 _ _ fact426 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact468 : T0Space (sp8) :=
  propLogic40 _ _ fact427 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact469 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic39 _ _ fact428 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition470 : Nonempty (sp53) := by
  have h1030 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1030
  have h1029 : Nonempty (sp53) := inferInstance
  exact h1029
private theorem fact471 : ¬(T1Space (sp33)) :=
  have _h1031 : Nonempty (sp53) := condition470
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact472 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h1034 : Nonempty (sp53) := condition470
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact473 : ¬(T2Space (sp33)) :=
  have _h1037 : Nonempty (sp53) := condition470
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact474 : TopologyByExample.DSpace (sp33) :=
  propLogic40 _ _ fact432 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact475 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic39 _ _ fact433 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact476 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic39 _ _ fact434 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact477 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic39 _ _ fact435 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact478 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic40 _ _ fact34 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact479 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic39 _ _ fact436 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact480 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic39 _ _ fact37 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact481 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic39 _ _ fact39 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact482 : CompactSpace (sp33) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact483 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic39 _ _ fact42 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact484 : ¬(PrespectralSpace (sp33)) :=
  propLogic39 _ _ fact438 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact485 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic39 _ _ fact45 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact486 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic39 _ _ fact439 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact487 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h1066 : Nonempty (sp53) := condition470
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact488 : ¬(Finite (sp33)) :=
  propLogic39 _ _ fact441 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact489 : Countable (sp33) :=
  propLogic40 _ _ fact442 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact490 : ¬(FirstCountableTopology (sp33)) :=
  propLogic39 _ _ fact51 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact491 : ¬(SecondCountableTopology (sp33)) :=
  propLogic39 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact492 : ¬(BaireSpace (sp33)) :=
  propLogic39 _ _ fact443 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact493 : T0Space (sp33) :=
  propLogic40 _ _ fact56 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact494 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic64 _ _ _ Shared02.fact86 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact495 : ¬(T1Space (sp66)) :=
  propLogic64 _ _ _ Shared02.fact88 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact496 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic64 _ _ _ Shared02.fact82 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact497 : ¬(T2Space (sp66)) :=
  propLogic64 _ _ _ Shared02.fact89 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact498 : TopologyByExample.DSpace (sp66) :=
  propLogic76 _ _ _ Shared01.fact800 Shared02.fact79 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact499 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic64 _ _ _ Shared02.fact81 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact500 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic64 _ _ _ Shared02.fact85 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact501 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic64 _ _ _ Shared02.fact68 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact502 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic61 _ _ _ Shared01.fact805 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact503 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic64 _ _ _ Shared02.fact72 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact504 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic64 _ _ _ Shared02.fact71 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact505 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic64 _ _ _ Shared02.fact76 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact506 : ¬(CompactSpace (sp66)) :=
  propLogic64 _ _ _ Shared02.fact75 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact507 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic64 _ _ _ Shared02.fact77 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact508 : ¬(PrespectralSpace (sp66)) :=
  propLogic64 _ _ _ Shared02.fact78 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact509 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic76 _ _ _ Shared01.fact788 Shared02.fact74 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact510 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic64 _ _ _ Shared02.fact83 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact511 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic64 _ _ _ Shared02.fact91 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact512 : ¬(Finite (sp66)) :=
  propLogic64 _ _ _ Shared02.fact80 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact513 : Countable (sp66) :=
  propLogic76 _ _ _ Shared02.fact564 Shared02.fact69 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact514 : ¬(FirstCountableTopology (sp66)) :=
  propLogic64 _ _ _ Shared02.fact67 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact515 : ¬(SecondCountableTopology (sp66)) :=
  propLogic64 _ _ _ Shared02.fact70 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact516 : ¬(BaireSpace (sp66)) :=
  propLogic64 _ _ _ Shared02.fact73 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact517 : T0Space (sp66) :=
  propLogic76 _ _ _ Shared02.fact598 Shared02.fact87 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact518 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic48 _ _ _ Shared02.fact86 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact519 : ¬(T1Space (sp52)) :=
  propLogic48 _ _ _ Shared02.fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact520 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic48 _ _ _ Shared02.fact82 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact521 : ¬(T2Space (sp52)) :=
  propLogic48 _ _ _ Shared02.fact89 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact522 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic42 _ _ _ Shared03.fact635 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact523 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic48 _ _ _ Shared02.fact81 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact524 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic48 _ _ _ Shared02.fact85 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact525 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic48 _ _ _ Shared02.fact68 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact526 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic72 _ _ _ Shared02.fact84 Shared03.fact977 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact527 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic48 _ _ _ Shared02.fact72 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact528 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic48 _ _ _ Shared02.fact71 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact529 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic48 _ _ _ Shared02.fact76 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact530 : ¬(CompactSpace (sp52)) :=
  propLogic48 _ _ _ Shared02.fact75 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact531 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic48 _ _ _ Shared02.fact77 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact532 : ¬(PrespectralSpace (sp52)) :=
  propLogic48 _ _ _ Shared02.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact533 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic72 _ _ _ Shared02.fact74 Shared03.fact966 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact534 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic48 _ _ _ Shared02.fact83 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact535 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic48 _ _ _ Shared02.fact91 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact536 : ¬(Finite (sp52)) :=
  propLogic48 _ _ _ Shared02.fact80 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact537 : Countable (sp52) :=
  propLogic72 _ _ _ Shared02.fact69 Shared03.fact633 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact538 : ¬(FirstCountableTopology (sp52)) :=
  propLogic48 _ _ _ Shared02.fact67 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact539 : ¬(SecondCountableTopology (sp52)) :=
  propLogic48 _ _ _ Shared02.fact70 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact540 : ¬(BaireSpace (sp52)) :=
  propLogic48 _ _ _ Shared02.fact73 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact541 : T0Space (sp52) :=
  propLogic72 _ _ _ Shared02.fact87 Shared03.fact644 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact542 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic39 _ _ fact494 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition543 : Nonempty ℚ := by
  have h1180 : Nonempty ℚ := inferInstance
  exact h1180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition544 : Nonempty (sp66) := by
  have h1181 : Nonempty ℚ := condition543
  let : Nonempty ℚ := h1181
  have h1179 : Nonempty (sp66) := inferInstance
  exact h1179
private theorem fact545 : ¬(T1Space (sp50)) :=
  have _h1182 : Nonempty (sp66) := condition544
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact546 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1185 : Nonempty (sp66) := condition544
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact547 : ¬(T2Space (sp50)) :=
  have _h1188 : Nonempty (sp66) := condition544
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact548 : TopologyByExample.DSpace (sp50) :=
  propLogic40 _ _ fact498 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact549 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic39 _ _ fact499 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact550 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic39 _ _ fact500 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact551 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic39 _ _ fact501 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact552 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic39 _ _ fact502 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact553 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic39 _ _ fact503 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact554 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic39 _ _ fact504 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact555 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic39 _ _ fact505 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact556 : CompactSpace (sp50) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact557 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic39 _ _ fact507 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact558 : ¬(PrespectralSpace (sp50)) :=
  propLogic39 _ _ fact508 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact559 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic40 _ _ fact509 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact560 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic39 _ _ fact510 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact561 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1217 : Nonempty (sp66) := condition544
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact562 : ¬(Finite (sp50)) :=
  propLogic39 _ _ fact512 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact563 : Countable (sp50) :=
  propLogic40 _ _ fact513 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact564 : ¬(FirstCountableTopology (sp50)) :=
  propLogic39 _ _ fact514 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact565 : ¬(SecondCountableTopology (sp50)) :=
  propLogic39 _ _ fact515 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact566 : ¬(BaireSpace (sp50)) :=
  propLogic39 _ _ fact516 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact567 : T0Space (sp50) :=
  propLogic40 _ _ fact517 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact568 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic39 _ _ fact518 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition569 : Nonempty (sp52) := by
  have h1235 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1235
  have h1234 : Nonempty (sp52) := inferInstance
  exact h1234
private theorem fact570 : ¬(T1Space (sp32)) :=
  have _h1236 : Nonempty (sp52) := condition569
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact571 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h1239 : Nonempty (sp52) := condition569
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact572 : ¬(T2Space (sp32)) :=
  have _h1242 : Nonempty (sp52) := condition569
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact573 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic39 _ _ fact522 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact574 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic39 _ _ fact523 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact575 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic39 _ _ fact524 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact576 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic39 _ _ fact525 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact577 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic40 _ _ fact526 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact578 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic39 _ _ fact527 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact579 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic39 _ _ fact528 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact580 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic39 _ _ fact529 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact581 : CompactSpace (sp32) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact582 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic39 _ _ fact531 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact583 : ¬(PrespectralSpace (sp32)) :=
  propLogic39 _ _ fact532 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact584 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic40 _ _ fact533 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact585 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic39 _ _ fact534 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact586 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h1271 : Nonempty (sp52) := condition569
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact587 : ¬(Finite (sp32)) :=
  propLogic39 _ _ fact536 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact588 : Countable (sp32) :=
  propLogic40 _ _ fact537 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact589 : ¬(FirstCountableTopology (sp32)) :=
  propLogic39 _ _ fact538 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact590 : ¬(SecondCountableTopology (sp32)) :=
  propLogic39 _ _ fact539 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact591 : ¬(BaireSpace (sp32)) :=
  propLogic39 _ _ fact540 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact592 : T0Space (sp32) :=
  propLogic40 _ _ fact541 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact593 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic39 _ _ Shared02.fact86 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact594 : ¬(T1Space (sp61)) :=
  have _h1288 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact595 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1291 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact596 : ¬(T2Space (sp61)) :=
  have _h1294 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact597 : TopologyByExample.DSpace (sp61) :=
  propLogic40 _ _ Shared02.fact79 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact598 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic39 _ _ Shared02.fact81 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact599 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic39 _ _ Shared02.fact85 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact600 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic39 _ _ Shared02.fact68 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact601 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic40 _ _ Shared02.fact84 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact602 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic39 _ _ Shared02.fact72 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact603 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic39 _ _ Shared02.fact71 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact604 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic39 _ _ Shared02.fact76 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact605 : CompactSpace (sp61) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact606 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic39 _ _ Shared02.fact77 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact607 : ¬(PrespectralSpace (sp61)) :=
  propLogic39 _ _ Shared02.fact78 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact608 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic40 _ _ Shared02.fact74 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact609 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic39 _ _ Shared02.fact83 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact610 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1323 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact611 : ¬(Finite (sp61)) :=
  propLogic39 _ _ Shared02.fact80 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact612 : Countable (sp61) :=
  propLogic40 _ _ Shared02.fact69 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact613 : ¬(FirstCountableTopology (sp61)) :=
  propLogic39 _ _ Shared02.fact67 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact614 : ¬(SecondCountableTopology (sp61)) :=
  propLogic39 _ _ Shared02.fact70 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact615 : ¬(BaireSpace (sp61)) :=
  propLogic39 _ _ Shared02.fact73 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact616 : T0Space (sp61) :=
  propLogic40 _ _ Shared02.fact87 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact617 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic64 _ _ _ fact84 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact618 : ¬(T1Space (sp45)) :=
  propLogic64 _ _ _ fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact619 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic64 _ _ _ fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact620 : ¬(T2Space (sp45)) :=
  propLogic64 _ _ _ fact96 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact621 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic64 _ _ _ fact98 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact622 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic64 _ _ _ fact100 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact623 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic64 _ _ _ fact105 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact624 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic61 _ _ _ Shared02.fact98 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact625 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic61 _ _ _ Shared02.fact124 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact626 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic61 _ _ _ Shared02.fact105 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact627 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic61 _ _ _ Shared02.fact112 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact628 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic76 _ _ _ Shared02.fact116 fact121 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact629 : ¬(CompactSpace (sp45)) :=
  propLogic61 _ _ _ Shared02.fact114 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact630 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic64 _ _ _ fact126 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact631 : ¬(PrespectralSpace (sp45)) :=
  propLogic61 _ _ _ Shared02.fact104 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact632 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic64 _ _ _ fact131 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact633 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic61 _ _ _ Shared02.fact123 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact634 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic61 _ _ _ Shared02.fact103 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact635 : ¬(Finite (sp45)) :=
  propLogic61 _ _ _ Shared02.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact636 : ¬(Countable (sp45)) :=
  propLogic61 _ _ _ Shared02.fact119 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact637 : FirstCountableTopology TopologyByExample.HofmannLawsonSpace :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact638 : FirstCountableTopology (sp58) :=
  propLogic62 _ _ _ Shared02.fact630 fact637 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact639 : FirstCountableTopology (sp45) :=
  propLogic76 _ _ _ Shared02.fact122 fact638 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact640 : ¬(SecondCountableTopology (sp45)) :=
  propLogic61 _ _ _ Shared02.fact125 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact641 : ¬(BaireSpace (sp45)) :=
  propLogic64 _ _ _ fact148 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact642 : T0Space (sp45) :=
  propLogic76 _ _ _ Shared02.fact127 fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (sp58)))
private theorem fact643 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic39 _ _ fact617 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition644 : Nonempty TopologyByExample.LongRay := by
  have h1393 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition645 : Nonempty (sp45) := by
  have h1394 : Nonempty TopologyByExample.LongRay := condition644
  let : Nonempty TopologyByExample.LongRay := h1394
  have h1392 : Nonempty (sp45) := inferInstance
  exact h1392
private theorem fact646 : ¬(T1Space (sp21)) :=
  have _h1395 : Nonempty (sp45) := condition645
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact647 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1398 : Nonempty (sp45) := condition645
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact648 : ¬(T2Space (sp21)) :=
  have _h1401 : Nonempty (sp45) := condition645
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact649 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic39 _ _ fact621 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact650 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic39 _ _ fact622 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact651 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic39 _ _ fact623 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact652 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic39 _ _ fact624 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact653 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic39 _ _ fact625 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact654 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic39 _ _ fact626 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact655 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic39 _ _ fact627 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact656 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic40 _ _ fact628 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact657 : CompactSpace (sp21) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact658 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic39 _ _ fact630 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact659 : ¬(PrespectralSpace (sp21)) :=
  propLogic39 _ _ fact631 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact660 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic39 _ _ fact632 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact661 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic39 _ _ fact633 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact662 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1430 : Nonempty (sp45) := condition645
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact663 : ¬(Finite (sp21)) :=
  propLogic39 _ _ fact635 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact664 : ¬(Countable (sp21)) :=
  propLogic39 _ _ fact636 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact665 : FirstCountableTopology (sp21) :=
  propLogic40 _ _ fact639 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact666 : ¬(SecondCountableTopology (sp21)) :=
  propLogic39 _ _ fact640 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact667 : ¬(BaireSpace (sp21)) :=
  propLogic39 _ _ fact641 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact668 : T0Space (sp21) :=
  propLogic40 _ _ fact642 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact669 : TopologyByExample.TDSpace (sp40) :=
  propLogic73 _ _ _ Shared02.fact39 Shared02.fact486 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact670 : ¬(T1Space (sp40)) :=
  propLogic74 _ _ _ Shared02.fact488 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact671 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic74 _ _ _ Shared02.fact480 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact672 : ¬(T2Space (sp40)) :=
  propLogic74 _ _ _ Shared02.fact490 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact673 : TopologyByExample.DSpace (sp40) :=
  propLogic73 _ _ _ Shared02.fact58 Shared02.fact476 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact674 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic74 _ _ _ Shared02.fact491 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact675 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic74 _ _ _ Shared02.fact485 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact676 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic75 _ _ _ Shared02.fact38 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact677 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic75 _ _ _ Shared02.fact64 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact678 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic75 _ _ _ Shared02.fact41 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact679 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic75 _ _ _ Shared02.fact40 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact680 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic73 _ _ _ Shared02.fact57 Shared02.fact474 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact681 : CompactSpace (sp40) :=
  propLogic73 _ _ _ Shared02.fact42 Shared02.fact472 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact682 : LocallyCompactSpace (sp40) :=
  propLogic73 _ _ _ Shared02.fact56 Shared02.fact481 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact683 : ¬(PrespectralSpace (sp40)) :=
  propLogic75 _ _ _ Shared02.fact55 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact684 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic74 _ _ _ Shared02.fact470 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact685 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic75 _ _ _ Shared02.fact63 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact686 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic75 _ _ _ Shared02.fact54 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact687 : ¬(Finite (sp40)) :=
  propLogic75 _ _ _ Shared02.fact60 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact688 : ¬(Countable (sp40)) :=
  propLogic75 _ _ _ Shared02.fact36 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact689 : FirstCountableTopology (sp40) :=
  propLogic73 _ _ _ Shared02.fact61 Shared02.fact478 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact690 : ¬(SecondCountableTopology (sp40)) :=
  propLogic75 _ _ _ Shared02.fact59 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact691 : ¬(BaireSpace (sp40)) :=
  propLogic74 _ _ _ Shared02.fact468 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact692 : T0Space (sp40) :=
  propLogic73 _ _ _ Shared02.fact65 Shared02.fact487 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact693 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic64 _ _ _ fact82 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact694 : ¬(T1Space (sp63)) :=
  propLogic64 _ _ _ fact87 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact695 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic64 _ _ _ fact92 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact696 : ¬(T2Space (sp63)) :=
  propLogic64 _ _ _ fact95 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact697 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic64 _ _ _ fact86 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact698 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic64 _ _ _ fact91 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact699 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic64 _ _ _ fact104 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact700 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic64 _ _ _ fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact701 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic64 _ _ _ fact112 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact702 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic64 _ _ _ fact116 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact703 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic64 _ _ _ fact115 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact704 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic76 _ _ _ Shared02.fact116 fact102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact705 : ¬(CompactSpace (sp63)) :=
  propLogic64 _ _ _ fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact706 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic64 _ _ _ fact103 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact707 : ¬(PrespectralSpace (sp63)) :=
  propLogic64 _ _ _ fact128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact708 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic76 _ _ _ Shared02.fact113 fact317 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact709 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic64 _ _ _ fact133 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact710 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic64 _ _ _ fact137 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact711 : ¬(Finite (sp63)) :=
  propLogic64 _ _ _ fact140 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact712 : ¬(Countable (sp63)) :=
  propLogic64 _ _ _ fact108 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact713 : FirstCountableTopology (sp63) :=
  propLogic76 _ _ _ Shared02.fact122 fact637 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact714 : ¬(SecondCountableTopology (sp63)) :=
  propLogic61 _ _ _ Shared02.fact125 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact715 : ¬(BaireSpace (sp63)) :=
  propLogic64 _ _ _ fact147 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact716 : T0Space (sp63) :=
  propLogic76 _ _ _ Shared02.fact127 fact90 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact717 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic39 _ _ fact693 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition718 : Nonempty (sp63) := by
  have h1544 : Nonempty TopologyByExample.LongRay := condition644
  let : Nonempty TopologyByExample.LongRay := h1544
  have h1543 : Nonempty (sp63) := inferInstance
  exact h1543
private theorem fact719 : ¬(T1Space (sp46)) :=
  have _h1545 : Nonempty (sp63) := condition718
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact720 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1548 : Nonempty (sp63) := condition718
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact721 : ¬(T2Space (sp46)) :=
  have _h1551 : Nonempty (sp63) := condition718
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact722 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic39 _ _ fact697 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact723 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic39 _ _ fact698 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact724 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic39 _ _ fact699 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact725 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic39 _ _ fact700 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact726 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic39 _ _ fact701 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact727 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic39 _ _ fact702 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact728 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic39 _ _ fact703 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact729 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic40 _ _ fact704 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact730 : CompactSpace (sp46) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact731 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic39 _ _ fact706 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact732 : ¬(PrespectralSpace (sp46)) :=
  propLogic39 _ _ fact707 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact733 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic40 _ _ fact708 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact734 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic39 _ _ fact709 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact735 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1580 : Nonempty (sp63) := condition718
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact736 : ¬(Finite (sp46)) :=
  propLogic39 _ _ fact711 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact737 : ¬(Countable (sp46)) :=
  propLogic39 _ _ fact712 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact738 : FirstCountableTopology (sp46) :=
  propLogic40 _ _ fact713 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact739 : ¬(SecondCountableTopology (sp46)) :=
  propLogic39 _ _ fact714 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact740 : ¬(BaireSpace (sp46)) :=
  propLogic39 _ _ fact715 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact741 : T0Space (sp46) :=
  propLogic40 _ _ fact716 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact742 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic74 _ _ _ Shared01.fact505 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact743 : ¬(T1Space (sp47)) :=
  propLogic74 _ _ _ Shared01.fact507 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact744 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic74 _ _ _ Shared01.fact500 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact745 : ¬(T2Space (sp47)) :=
  propLogic74 _ _ _ Shared01.fact508 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact746 : TopologyByExample.DSpace (sp47) :=
  propLogic73 _ _ _ Shared02.fact58 Shared01.fact497 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact747 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic74 _ _ _ Shared01.fact509 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact748 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic74 _ _ _ Shared01.fact504 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact749 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic75 _ _ _ Shared02.fact38 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact750 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic75 _ _ _ Shared02.fact64 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact751 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic75 _ _ _ Shared02.fact41 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact752 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic75 _ _ _ Shared02.fact40 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact753 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic73 _ _ _ Shared02.fact57 Shared01.fact495 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact754 : CompactSpace (sp47) :=
  propLogic73 _ _ _ Shared02.fact42 Shared01.fact493 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact755 : LocallyCompactSpace (sp47) :=
  propLogic73 _ _ _ Shared02.fact56 Shared01.fact501 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact756 : ¬(PrespectralSpace (sp47)) :=
  propLogic75 _ _ _ Shared02.fact55 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact757 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic73 _ _ _ Shared02.fact48 Shared01.fact492 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact758 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic75 _ _ _ Shared02.fact63 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact759 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic75 _ _ _ Shared02.fact54 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact760 : ¬(Finite (sp47)) :=
  propLogic75 _ _ _ Shared02.fact60 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact761 : ¬(Countable (sp47)) :=
  propLogic75 _ _ _ Shared02.fact36 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact762 : FirstCountableTopology (sp47) :=
  propLogic73 _ _ _ Shared02.fact61 Shared01.fact499 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact763 : ¬(SecondCountableTopology (sp47)) :=
  propLogic75 _ _ _ Shared02.fact59 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact764 : ¬(BaireSpace (sp47)) :=
  propLogic74 _ _ _ Shared01.fact489 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact765 : T0Space (sp47) :=
  propLogic73 _ _ _ Shared02.fact65 Shared01.fact506 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact766 : T1Space (sp65) :=
  propLogic76 _ _ _ Shared02.fact32 Shared03.fact359 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact767 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic64 _ _ _ Shared02.fact479 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact768 : ¬(T2Space (sp65)) :=
  propLogic64 _ _ _ Shared02.fact489 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact769 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic64 _ _ _ Shared02.fact493 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact770 : ¬(BaireSpace (sp65)) :=
  propLogic64 _ _ _ Shared03.fact574 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact771 : SecondCountableTopology (sp58) :=
  propLogic62 _ _ _ Shared02.fact629 fact107 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact772 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic39 _ _ fact84 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition773 : Nonempty (sp58) := by
  have h1658 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h1658
  have h1659 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1659
  have h1657 : Nonempty (sp58) := inferInstance
  exact h1657
private theorem fact774 : ¬(T1Space (sp42)) :=
  have _h1660 : Nonempty (sp58) := condition773
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact775 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h1663 : Nonempty (sp58) := condition773
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact776 : ¬(T2Space (sp42)) :=
  have _h1666 : Nonempty (sp58) := condition773
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact777 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic39 _ _ fact98 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact778 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic39 _ _ fact100 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact779 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic39 _ _ fact105 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact780 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic39 _ _ fact110 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact781 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic39 _ _ fact113 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact782 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic39 _ _ fact117 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact783 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic39 _ _ fact119 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact784 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic40 _ _ fact121 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact785 : CompactSpace (sp42) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact786 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic39 _ _ fact126 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact787 : ¬(PrespectralSpace (sp42)) :=
  propLogic39 _ _ fact129 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact788 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic39 _ _ fact131 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact789 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic39 _ _ fact134 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact790 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h1695 : Nonempty (sp58) := condition773
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact791 : ¬(Finite (sp42)) :=
  propLogic39 _ _ fact141 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact792 : ¬(Countable (sp42)) :=
  propLogic39 _ _ fact143 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact793 : FirstCountableTopology (sp42) :=
  propLogic40 _ _ fact638 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact794 : SecondCountableTopology (sp42) :=
  propLogic40 _ _ fact771 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact795 : ¬(BaireSpace (sp42)) :=
  propLogic39 _ _ fact148 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact796 : T0Space (sp42) :=
  propLogic40 _ _ fact150 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact797 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic39 _ _ fact82 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact798 : ¬(T1Space (sp60)) :=
  have _h1712 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact799 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1715 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact800 : ¬(T2Space (sp60)) :=
  have _h1718 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact801 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic39 _ _ fact86 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact802 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic39 _ _ fact91 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact803 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic39 _ _ fact104 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact804 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic39 _ _ fact109 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact805 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic39 _ _ fact112 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact806 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic39 _ _ fact116 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact807 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic39 _ _ fact115 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact808 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic40 _ _ fact102 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact809 : CompactSpace (sp60) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact810 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic39 _ _ fact103 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact811 : ¬(PrespectralSpace (sp60)) :=
  propLogic39 _ _ fact128 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact812 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic40 _ _ fact317 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact813 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic39 _ _ fact133 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact814 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1747 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact815 : ¬(Finite (sp60)) :=
  propLogic39 _ _ fact140 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact816 : ¬(Countable (sp60)) :=
  propLogic39 _ _ fact108 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact817 : FirstCountableTopology (sp60) :=
  propLogic40 _ _ fact637 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact818 : SecondCountableTopology (sp60) :=
  propLogic40 _ _ fact107 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact819 : ¬(BaireSpace (sp60)) :=
  propLogic39 _ _ fact147 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact820 : T0Space (sp60) :=
  propLogic40 _ _ fact90 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact821 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic39 _ _ fact2 («conditional_rule.closed-extension-t-d» (X := (sp59)))
private theorem fact822 : ¬(T1Space (sp37)) :=
  have _h1764 : Nonempty (sp59) := condition153
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact823 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h1767 : Nonempty (sp59) := condition153
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact824 : ¬(T2Space (sp37)) :=
  have _h1770 : Nonempty (sp59) := condition153
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact825 : TopologyByExample.DSpace (sp37) :=
  propLogic40 _ _ fact6 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact826 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic39 _ _ fact7 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact827 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic39 _ _ fact8 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact828 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic93 _ _ fact9 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact829 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic97 _ _ _ fact10 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact830 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic39 _ _ fact11 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact831 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic39 _ _ fact12 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact832 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic39 _ _ fact13 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact833 : ¬(CompactSpace (sp37)) :=
  propLogic39 _ _ fact14 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact834 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic39 _ _ fact15 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact835 : ¬(PrespectralSpace (sp37)) :=
  propLogic39 _ _ fact16 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact836 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic39 _ _ fact17 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact837 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic39 _ _ fact18 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact838 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h1799 : Nonempty (sp59) := condition153
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact839 : ¬(Finite (sp37)) :=
  propLogic39 _ _ fact20 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact840 : ¬(Countable (sp37)) :=
  propLogic39 _ _ fact21 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact841 : ¬(FirstCountableTopology (sp37)) :=
  propLogic39 _ _ fact22 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact842 : ¬(SecondCountableTopology (sp37)) :=
  propLogic39 _ _ fact23 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact843 : BaireSpace (sp37) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact844 : T0Space (sp37) :=
  propLogic40 _ _ fact25 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact845 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic39 _ _ fact58 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact846 : ¬(T1Space (sp17)) :=
  have _h1816 : Nonempty (sp44) := condition204
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact847 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h1819 : Nonempty (sp44) := condition204
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact848 : ¬(T2Space (sp17)) :=
  have _h1822 : Nonempty (sp44) := condition204
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact849 : TopologyByExample.DSpace (sp17) :=
  propLogic40 _ _ fact62 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact850 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic39 _ _ fact63 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact851 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic39 _ _ fact64 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact852 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic93 _ _ fact65 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact853 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic117 _ _ _ fact66 fact62 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact854 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic39 _ _ fact67 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact855 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic39 _ _ fact68 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact856 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic39 _ _ fact69 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact857 : ¬(CompactSpace (sp17)) :=
  propLogic39 _ _ fact70 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact858 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic39 _ _ fact71 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact859 : ¬(PrespectralSpace (sp17)) :=
  propLogic39 _ _ fact72 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact860 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic39 _ _ fact73 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact861 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic39 _ _ fact74 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact862 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h1851 : Nonempty (sp44) := condition204
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact863 : ¬(Finite (sp17)) :=
  propLogic39 _ _ fact76 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact864 : ¬(Countable (sp17)) :=
  propLogic39 _ _ fact77 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact865 : ¬(FirstCountableTopology (sp17)) :=
  propLogic39 _ _ fact78 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact866 : ¬(SecondCountableTopology (sp17)) :=
  propLogic39 _ _ fact79 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact867 : BaireSpace (sp17) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact868 : T0Space (sp17) :=
  propLogic40 _ _ fact81 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact869 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic39 _ _ fact85 («conditional_rule.closed-extension-t-d» (X := (sp31)))
private theorem fact870 : ¬(T1Space (sp9)) :=
  have _h1868 : Nonempty (sp31) := condition230
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact871 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h1871 : Nonempty (sp31) := condition230
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact872 : ¬(T2Space (sp9)) :=
  have _h1874 : Nonempty (sp31) := condition230
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact873 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic39 _ _ fact99 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact874 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic39 _ _ fact101 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact875 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic39 _ _ fact106 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact876 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic93 _ _ fact111 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact877 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic97 _ _ _ fact114 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact878 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic39 _ _ fact118 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact879 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic39 _ _ fact120 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact880 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic40 _ _ fact122 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact881 : ¬(CompactSpace (sp9)) :=
  propLogic39 _ _ fact125 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact882 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic39 _ _ fact127 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact883 : ¬(PrespectralSpace (sp9)) :=
  propLogic39 _ _ fact130 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact884 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic39 _ _ fact132 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact885 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic39 _ _ fact135 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact886 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1903 : Nonempty (sp31) := condition230
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact887 : ¬(Finite (sp9)) :=
  propLogic39 _ _ fact142 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact888 : ¬(Countable (sp9)) :=
  propLogic39 _ _ fact144 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact889 : ¬(FirstCountableTopology (sp9)) :=
  propLogic39 _ _ fact145 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact890 : ¬(SecondCountableTopology (sp9)) :=
  propLogic39 _ _ fact146 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact891 : BaireSpace (sp9) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact892 : T0Space (sp9) :=
  propLogic40 _ _ fact151 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact893 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic34 _ _ fact152 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact894 : ¬(T1Space (sp15)) :=
  propLogic3 _ _ fact893 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp15)))
private theorem fact895 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic34 _ _ fact168 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact896 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic3 _ _ fact895 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp15)))
private theorem fact897 : TopologyByExample.PathPreconnectedSpace (sp15) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp43)))
private theorem fact898 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp43)) :=
  have _h1930 : Nonempty (sp59) := condition153
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp59)))
private theorem fact899 : ¬(TopologyByExample.ArcConnectedSpace (sp15)) :=
  propLogic36 _ _ fact898 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp43)))
private theorem fact900 : ¬(T2Space (sp15)) :=
  propLogic20 _ _ _ fact897 fact899 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp15)))
private theorem fact901 : TopologyByExample.DSpace (sp15) :=
  propLogic33 _ _ fact157 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact902 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic34 _ _ fact158 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact903 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic34 _ _ fact159 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact904 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic36 _ _ fact160 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact905 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic98 _ _ _ fact161 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact906 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic34 _ _ fact162 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact907 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic34 _ _ fact163 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact908 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic34 _ _ fact164 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact909 : CompactSpace (sp15) :=
  propLogic33 _ _ fact165 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact910 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic34 _ _ fact166 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact911 : ¬(PrespectralSpace (sp15)) :=
  propLogic34 _ _ fact167 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact912 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic34 _ _ fact169 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact913 : LocallyPathConnectedSpace (sp15) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp43)))
private theorem fact914 : LocallyConnectedSpace (sp15) :=
  propLogic1 _ _ fact913 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp15)))
private theorem fact915 : CountablyCompactSpace (sp43) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp59)))
private theorem fact916 : CountablyCompactSpace (sp15) :=
  propLogic33 _ _ fact915 («conditional_rule.closed-extension-countably-compact» (X := (sp43)))
private theorem fact917 : ¬(FirstCountableTopology (sp15)) :=
  propLogic34 _ _ fact173 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact918 : ¬(PerfectlyNormalSpace (sp15)) :=
  propLogic12 _ _ _ fact916 fact917 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp15)))
private theorem fact919 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic12 _ _ _ fact914 fact918 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp15)))
private theorem fact920 : ¬(Finite (sp15)) :=
  propLogic34 _ _ fact171 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact921 : ¬(Countable (sp15)) :=
  propLogic34 _ _ fact172 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact922 : ¬(SecondCountableTopology (sp15)) :=
  propLogic34 _ _ fact174 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact923 : BaireSpace (sp15) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact924 : T0Space (sp15) :=
  propLogic33 _ _ fact176 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact925 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic34 _ _ fact203 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact926 : ¬(T1Space (sp3)) :=
  propLogic3 _ _ fact925 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact927 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic34 _ _ fact219 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact928 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic3 _ _ fact927 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp3)))
private theorem fact929 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp20)))
private theorem fact930 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp20)) :=
  have _h1995 : Nonempty (sp44) := condition204
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp44)))
private theorem fact931 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic36 _ _ fact930 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp20)))
private theorem fact932 : ¬(T2Space (sp3)) :=
  propLogic20 _ _ _ fact929 fact931 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact933 : TopologyByExample.DSpace (sp3) :=
  propLogic33 _ _ fact208 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact934 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic34 _ _ fact209 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact935 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic34 _ _ fact210 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact936 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic36 _ _ fact211 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact937 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic81 _ _ _ fact212 fact208 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact938 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic34 _ _ fact213 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact939 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic34 _ _ fact214 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact940 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic34 _ _ fact215 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact941 : CompactSpace (sp3) :=
  propLogic33 _ _ fact216 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact942 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic34 _ _ fact217 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact943 : ¬(PrespectralSpace (sp3)) :=
  propLogic34 _ _ fact218 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact944 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic34 _ _ fact220 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact945 : LocallyPathConnectedSpace (sp3) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp20)))
private theorem fact946 : LocallyConnectedSpace (sp3) :=
  propLogic1 _ _ fact945 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact947 : CountablyCompactSpace (sp20) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp44)))
private theorem fact948 : CountablyCompactSpace (sp3) :=
  propLogic33 _ _ fact947 («conditional_rule.closed-extension-countably-compact» (X := (sp20)))
private theorem fact949 : ¬(FirstCountableTopology (sp3)) :=
  propLogic34 _ _ fact224 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact950 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic12 _ _ _ fact948 fact949 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact951 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic12 _ _ _ fact946 fact950 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact952 : ¬(Finite (sp3)) :=
  propLogic34 _ _ fact222 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact953 : ¬(Countable (sp3)) :=
  propLogic34 _ _ fact223 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact954 : ¬(SecondCountableTopology (sp3)) :=
  propLogic34 _ _ fact225 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact955 : BaireSpace (sp3) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact956 : T0Space (sp3) :=
  propLogic33 _ _ fact227 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact957 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic34 _ _ fact228 («conditional_rule.closed-extension-t-d» (X := (sp13)))
private theorem fact958 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic34 _ _ fact234 («conditional_rule.closed-extension-d-space» (X := (sp13)))
private theorem fact959 : ¬(T1Space (sp1)) :=
  propLogic3 _ _ fact958 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact960 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic34 _ _ fact245 («conditional_rule.closed-extension-coherent» (X := (sp13)))
private theorem fact961 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic3 _ _ fact960 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact962 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp13)))
private theorem fact963 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp13)) :=
  have _h2062 : Nonempty (sp31) := condition230
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp31)))
private theorem fact964 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic36 _ _ fact963 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp13)))
private theorem fact965 : ¬(T2Space (sp1)) :=
  propLogic20 _ _ _ fact962 fact964 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact966 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic34 _ _ fact235 («conditional_rule.closed-extension-well-filtered» (X := (sp13)))
private theorem fact967 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic34 _ _ fact236 («conditional_rule.closed-extension-sober» (X := (sp13)))
private theorem fact968 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic36 _ _ fact237 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp13)))
private theorem fact969 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic98 _ _ _ fact238 («conditional_rule.closed-extension-scott» (X := (sp13)))
private theorem fact970 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic34 _ _ fact239 («conditional_rule.closed-extension-b-space» (X := (sp13)))
private theorem fact971 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic34 _ _ fact240 («conditional_rule.closed-extension-c-space» (X := (sp13)))
private theorem fact972 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic33 _ _ fact241 («conditional_rule.closed-extension-core-compact» (X := (sp13)))
private theorem fact973 : CompactSpace (sp1) :=
  propLogic33 _ _ fact242 («conditional_rule.closed-extension-compact» (X := (sp13)))
private theorem fact974 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic34 _ _ fact243 («conditional_rule.closed-extension-locally-compact» (X := (sp13)))
private theorem fact975 : ¬(PrespectralSpace (sp1)) :=
  propLogic34 _ _ fact244 («conditional_rule.closed-extension-compact-open-basis» (X := (sp13)))
private theorem fact976 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic34 _ _ fact246 («conditional_rule.closed-extension-noetherian» (X := (sp13)))
private theorem fact977 : LocallyPathConnectedSpace (sp1) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp13)))
private theorem fact978 : LocallyConnectedSpace (sp1) :=
  propLogic1 _ _ fact977 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact979 : CountablyCompactSpace (sp13) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp31)))
private theorem fact980 : CountablyCompactSpace (sp1) :=
  propLogic33 _ _ fact979 («conditional_rule.closed-extension-countably-compact» (X := (sp13)))
private theorem fact981 : ¬(FirstCountableTopology (sp1)) :=
  propLogic34 _ _ fact250 («conditional_rule.closed-extension-first-countable» (X := (sp13)))
private theorem fact982 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic12 _ _ _ fact980 fact981 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact983 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic12 _ _ _ fact978 fact982 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact984 : ¬(Finite (sp1)) :=
  propLogic34 _ _ fact248 («conditional_rule.closed-extension-finite» (X := (sp13)))
private theorem fact985 : ¬(Countable (sp1)) :=
  propLogic34 _ _ fact249 («conditional_rule.closed-extension-countable» (X := (sp13)))
private theorem fact986 : ¬(SecondCountableTopology (sp1)) :=
  propLogic34 _ _ fact251 («conditional_rule.closed-extension-second-countable» (X := (sp13)))
private theorem fact987 : BaireSpace (sp1) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp13)))
private theorem fact988 : T0Space (sp1) :=
  propLogic33 _ _ fact253 («conditional_rule.closed-extension-t0» (X := (sp13)))
private theorem fact989 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic39 _ _ fact278 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact990 : ¬(T1Space (sp12)) :=
  have _h2115 : Nonempty (sp35) := condition355
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact991 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2118 : Nonempty (sp35) := condition355
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact992 : ¬(T2Space (sp12)) :=
  have _h2121 : Nonempty (sp35) := condition355
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact993 : TopologyByExample.DSpace (sp12) :=
  propLogic40 _ _ fact282 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact994 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic39 _ _ fact283 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact995 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic39 _ _ fact284 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact996 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic93 _ _ fact285 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact997 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic117 _ _ _ fact286 fact282 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact998 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic39 _ _ fact287 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact999 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic39 _ _ fact288 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1000 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic39 _ _ fact289 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1001 : ¬(CompactSpace (sp12)) :=
  propLogic39 _ _ fact290 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1002 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic39 _ _ fact291 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1003 : ¬(PrespectralSpace (sp12)) :=
  propLogic39 _ _ fact292 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1004 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic40 _ _ fact293 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1005 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic39 _ _ fact294 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1006 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2150 : Nonempty (sp35) := condition355
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1007 : ¬(Finite (sp12)) :=
  propLogic39 _ _ fact296 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1008 : ¬(Countable (sp12)) :=
  propLogic39 _ _ fact297 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1009 : ¬(FirstCountableTopology (sp12)) :=
  propLogic39 _ _ fact298 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1010 : ¬(SecondCountableTopology (sp12)) :=
  propLogic39 _ _ fact299 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1011 : BaireSpace (sp12) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1012 : T0Space (sp12) :=
  propLogic40 _ _ fact301 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1013 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic39 _ _ fact302 («conditional_rule.closed-extension-t-d» (X := (sp54)))
private theorem fact1014 : ¬(T1Space (sp29)) :=
  have _h2167 : Nonempty (sp54) := condition380
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1015 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h2170 : Nonempty (sp54) := condition380
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1016 : ¬(T2Space (sp29)) :=
  have _h2173 : Nonempty (sp54) := condition380
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1017 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic39 _ _ fact306 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1018 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic39 _ _ fact307 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1019 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic39 _ _ fact308 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1020 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic93 _ _ fact309 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1021 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic97 _ _ _ fact310 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1022 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic39 _ _ fact311 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1023 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic39 _ _ fact312 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1024 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic40 _ _ fact313 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1025 : ¬(CompactSpace (sp29)) :=
  propLogic39 _ _ fact314 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1026 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic39 _ _ fact315 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1027 : ¬(PrespectralSpace (sp29)) :=
  propLogic39 _ _ fact316 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1028 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic40 _ _ fact318 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1029 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic39 _ _ fact319 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1030 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h2202 : Nonempty (sp54) := condition380
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1031 : ¬(Finite (sp29)) :=
  propLogic39 _ _ fact321 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1032 : ¬(Countable (sp29)) :=
  propLogic39 _ _ fact322 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1033 : ¬(FirstCountableTopology (sp29)) :=
  propLogic39 _ _ fact323 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1034 : ¬(SecondCountableTopology (sp29)) :=
  propLogic39 _ _ fact324 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1035 : BaireSpace (sp29) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1036 : T0Space (sp29) :=
  propLogic40 _ _ fact326 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1037 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic34 _ _ fact352 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1038 : ¬(T1Space (sp2)) :=
  propLogic3 _ _ fact1037 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1039 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic34 _ _ fact360 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1040 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic0 _ _ fact1039 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1041 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp16)))
private theorem fact1042 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp16)) :=
  have _h2229 : Nonempty (sp35) := condition355
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp35)))
private theorem fact1043 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic36 _ _ fact1042 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp16)))
private theorem fact1044 : ¬(T2Space (sp2)) :=
  propLogic20 _ _ _ fact1041 fact1043 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1045 : TopologyByExample.DSpace (sp2) :=
  propLogic33 _ _ fact359 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1046 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic34 _ _ fact361 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1047 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic36 _ _ fact362 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1048 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic81 _ _ _ fact363 fact359 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1049 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic34 _ _ fact364 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1050 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic34 _ _ fact365 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1051 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic34 _ _ fact366 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1052 : CompactSpace (sp2) :=
  propLogic33 _ _ fact367 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1053 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic34 _ _ fact368 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1054 : ¬(PrespectralSpace (sp2)) :=
  propLogic34 _ _ fact369 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1055 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic33 _ _ fact370 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1056 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic34 _ _ fact371 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1057 : LocallyPathConnectedSpace (sp2) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp16)))
private theorem fact1058 : LocallyConnectedSpace (sp2) :=
  propLogic1 _ _ fact1057 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact1059 : CountablyCompactSpace (sp16) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp35)))
private theorem fact1060 : CountablyCompactSpace (sp2) :=
  propLogic33 _ _ fact1059 («conditional_rule.closed-extension-countably-compact» (X := (sp16)))
private theorem fact1061 : ¬(FirstCountableTopology (sp2)) :=
  propLogic34 _ _ fact375 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1062 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic12 _ _ _ fact1060 fact1061 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp2)))
private theorem fact1063 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic12 _ _ _ fact1058 fact1062 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp2)))
private theorem fact1064 : ¬(Finite (sp2)) :=
  propLogic34 _ _ fact373 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1065 : ¬(Countable (sp2)) :=
  propLogic34 _ _ fact374 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1066 : ¬(SecondCountableTopology (sp2)) :=
  propLogic34 _ _ fact376 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1067 : BaireSpace (sp2) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1068 : T0Space (sp2) :=
  propLogic33 _ _ fact378 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1069 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic34 _ _ fact379 («conditional_rule.closed-extension-t-d» (X := (sp34)))
private theorem fact1070 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic34 _ _ fact384 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1071 : ¬(T1Space (sp11)) :=
  propLogic3 _ _ fact1070 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp11)))
private theorem fact1072 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic34 _ _ fact385 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1073 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic0 _ _ fact1072 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp11)))
private theorem fact1074 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp34)))
private theorem fact1075 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp34)) :=
  have _h2296 : Nonempty (sp54) := condition380
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp54)))
private theorem fact1076 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic36 _ _ fact1075 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp34)))
private theorem fact1077 : ¬(T2Space (sp11)) :=
  propLogic20 _ _ _ fact1074 fact1076 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1078 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic34 _ _ fact386 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1079 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic36 _ _ fact387 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1080 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic98 _ _ _ fact388 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1081 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic34 _ _ fact389 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1082 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic34 _ _ fact390 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1083 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic33 _ _ fact391 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1084 : CompactSpace (sp11) :=
  propLogic33 _ _ fact392 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1085 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic34 _ _ fact393 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1086 : ¬(PrespectralSpace (sp11)) :=
  propLogic34 _ _ fact394 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1087 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic33 _ _ fact395 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1088 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic34 _ _ fact396 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1089 : LocallyPathConnectedSpace (sp11) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp34)))
private theorem fact1090 : LocallyConnectedSpace (sp11) :=
  propLogic1 _ _ fact1089 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1091 : CountablyCompactSpace (sp34) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp54)))
private theorem fact1092 : CountablyCompactSpace (sp11) :=
  propLogic33 _ _ fact1091 («conditional_rule.closed-extension-countably-compact» (X := (sp34)))
private theorem fact1093 : ¬(FirstCountableTopology (sp11)) :=
  propLogic34 _ _ fact400 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1094 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic12 _ _ _ fact1092 fact1093 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact1095 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic12 _ _ _ fact1090 fact1094 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact1096 : ¬(Finite (sp11)) :=
  propLogic34 _ _ fact398 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1097 : ¬(Countable (sp11)) :=
  propLogic34 _ _ fact399 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1098 : ¬(SecondCountableTopology (sp11)) :=
  propLogic34 _ _ fact401 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1099 : BaireSpace (sp11) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1100 : T0Space (sp11) :=
  propLogic33 _ _ fact403 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1101 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic64 _ _ _ Shared01.fact119 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1102 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic74 _ _ _ fact1101 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1103 : ¬(T1Space (sp5)) :=
  propLogic75 _ _ _ Shared03.fact742 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1104 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic75 _ _ _ Shared03.fact769 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1105 : ¬(T2Space (sp5)) :=
  propLogic75 _ _ _ Shared03.fact779 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1106 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic61 _ _ _ Shared03.fact270 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1107 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic74 _ _ _ fact1106 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1108 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic64 _ _ _ Shared01.fact124 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1109 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic74 _ _ _ fact1108 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1110 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic64 _ _ _ Shared01.fact117 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1111 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic74 _ _ _ fact1110 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1112 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic64 _ _ _ Shared01.fact86 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1113 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic74 _ _ _ fact1112 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1114 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic76 _ _ _ Shared03.fact274 Shared01.fact113 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1115 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic73 _ _ _ Shared03.fact1004 fact1114 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1116 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic64 _ _ _ Shared01.fact91 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1117 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic74 _ _ _ fact1116 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1118 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic64 _ _ _ Shared01.fact93 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1119 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic74 _ _ _ fact1118 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1120 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic64 _ _ _ Shared01.fact102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1121 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic74 _ _ _ fact1120 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1122 : ¬(CompactSpace (sp24)) :=
  propLogic64 _ _ _ Shared01.fact97 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1123 : ¬(CompactSpace (sp5)) :=
  propLogic74 _ _ _ fact1122 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1124 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic64 _ _ _ Shared01.fact108 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1125 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic74 _ _ _ fact1124 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1126 : ¬(PrespectralSpace (sp24)) :=
  propLogic64 _ _ _ Shared01.fact101 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1127 : ¬(PrespectralSpace (sp5)) :=
  propLogic74 _ _ _ fact1126 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1128 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic75 _ _ _ Shared03.fact705 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1129 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic75 _ _ _ Shared03.fact803 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1130 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic75 _ _ _ Shared03.fact784 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1131 : ¬(Finite (sp5)) :=
  propLogic75 _ _ _ Shared01.fact376 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1132 : Countable (sp56) :=
  propLogic33 _ _ Shared02.fact69 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1133 : Countable (sp24) :=
  propLogic76 _ _ _ Shared03.fact269 fact1132 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1134 : Countable (sp5) :=
  propLogic73 _ _ _ Shared03.fact738 fact1133 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1135 : ¬(FirstCountableTopology (sp24)) :=
  propLogic64 _ _ _ Shared01.fact105 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1136 : ¬(FirstCountableTopology (sp5)) :=
  propLogic74 _ _ _ fact1135 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1137 : ¬(SecondCountableTopology (sp24)) :=
  propLogic64 _ _ _ Shared01.fact114 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1138 : ¬(SecondCountableTopology (sp5)) :=
  propLogic74 _ _ _ fact1137 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1139 : BaireSpace (sp24) :=
  propLogic76 _ _ _ Shared03.fact261 Shared01.fact92 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1140 : BaireSpace (sp5) :=
  propLogic73 _ _ _ Shared03.fact755 fact1139 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1141 : T0Space (sp24) :=
  propLogic76 _ _ _ Shared03.fact276 Shared01.fact121 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1142 : T0Space (sp5) :=
  propLogic73 _ _ _ Shared03.fact732 fact1141 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp24)))
private theorem fact1143 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic39 _ _ fact428 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact1144 : ¬(T1Space (sp28)) :=
  have _h2433 : Nonempty (sp53) := condition470
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1145 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2436 : Nonempty (sp53) := condition470
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1146 : ¬(T2Space (sp28)) :=
  have _h2439 : Nonempty (sp53) := condition470
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1147 : TopologyByExample.DSpace (sp28) :=
  propLogic40 _ _ fact432 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1148 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic39 _ _ fact433 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1149 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic39 _ _ fact434 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1150 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic93 _ _ fact435 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1151 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic117 _ _ _ fact34 fact432 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1152 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic39 _ _ fact436 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1153 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic39 _ _ fact37 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1154 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic39 _ _ fact39 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1155 : ¬(CompactSpace (sp28)) :=
  propLogic39 _ _ fact437 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1156 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic39 _ _ fact42 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1157 : ¬(PrespectralSpace (sp28)) :=
  propLogic39 _ _ fact438 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1158 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic39 _ _ fact45 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1159 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic39 _ _ fact439 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1160 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2468 : Nonempty (sp53) := condition470
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1161 : ¬(Finite (sp28)) :=
  propLogic39 _ _ fact441 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1162 : Countable (sp28) :=
  propLogic40 _ _ fact442 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1163 : ¬(FirstCountableTopology (sp28)) :=
  propLogic39 _ _ fact51 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1164 : ¬(SecondCountableTopology (sp28)) :=
  propLogic39 _ _ fact53 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1165 : BaireSpace (sp28) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1166 : T0Space (sp28) :=
  propLogic40 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1167 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic39 _ _ fact1102 («conditional_rule.open-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1168 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2486 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1169 : Nonempty (sp5) := by
  have h2487 : Nonempty TopologyByExample.PosetTwoZeros := condition1168
  let : Nonempty TopologyByExample.PosetTwoZeros := h2487
  have h2485 : Nonempty (sp5) := inferInstance
  exact h2485
private theorem fact1170 : ¬(T1Space (sp0)) :=
  have _h2488 : Nonempty (sp5) := condition1169
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp5)))
private theorem fact1171 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2491 : Nonempty (sp5) := condition1169
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp5)))
private theorem fact1172 : ¬(T2Space (sp0)) :=
  have _h2494 : Nonempty (sp5) := condition1169
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp5)))
private theorem fact1173 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic39 _ _ fact1107 («conditional_rule.open-extension-d-space» (X := (sp5)))
private theorem fact1174 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic39 _ _ fact1109 («conditional_rule.open-extension-well-filtered» (X := (sp5)))
private theorem fact1175 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic39 _ _ fact1111 («conditional_rule.open-extension-sober» (X := (sp5)))
private theorem fact1176 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic39 _ _ fact1113 («conditional_rule.open-extension-alexandrov» (X := (sp5)))
private theorem fact1177 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic40 _ _ fact1115 («conditional_rule.open-extension-scott» (X := (sp5)))
private theorem fact1178 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic39 _ _ fact1117 («conditional_rule.open-extension-b-space» (X := (sp5)))
private theorem fact1179 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic39 _ _ fact1119 («conditional_rule.open-extension-c-space» (X := (sp5)))
private theorem fact1180 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic39 _ _ fact1121 («conditional_rule.open-extension-core-compact» (X := (sp5)))
private theorem fact1181 : CompactSpace (sp0) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp5)))
private theorem fact1182 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic39 _ _ fact1125 («conditional_rule.open-extension-locally-compact» (X := (sp5)))
private theorem fact1183 : ¬(PrespectralSpace (sp0)) :=
  propLogic39 _ _ fact1127 («conditional_rule.open-extension-compact-open-basis» (X := (sp5)))
private theorem fact1184 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic39 _ _ fact1128 («conditional_rule.open-extension-coherent» (X := (sp5)))
private theorem fact1185 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic39 _ _ fact1129 («conditional_rule.open-extension-noetherian» (X := (sp5)))
private theorem fact1186 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2523 : Nonempty (sp5) := condition1169
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact1187 : ¬(Finite (sp0)) :=
  propLogic39 _ _ fact1131 («conditional_rule.open-extension-finite» (X := (sp5)))
private theorem fact1188 : Countable (sp0) :=
  propLogic40 _ _ fact1134 («conditional_rule.open-extension-countable» (X := (sp5)))
private theorem fact1189 : ¬(FirstCountableTopology (sp0)) :=
  propLogic39 _ _ fact1136 («conditional_rule.open-extension-first-countable» (X := (sp5)))
private theorem fact1190 : ¬(SecondCountableTopology (sp0)) :=
  propLogic39 _ _ fact1138 («conditional_rule.open-extension-second-countable» (X := (sp5)))
private theorem fact1191 : BaireSpace (sp0) :=
  propLogic40 _ _ fact1140 («conditional_rule.open-extension-baire» (X := (sp5)))
private theorem fact1192 : T0Space (sp0) :=
  propLogic40 _ _ fact1142 («conditional_rule.open-extension-t0» (X := (sp5)))
private theorem fact1193 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic34 _ _ fact469 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact1194 : ¬(T1Space (sp10)) :=
  propLogic3 _ _ fact1193 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp10)))
private theorem fact1195 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic34 _ _ fact485 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1196 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic3 _ _ fact1195 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp10)))
private theorem fact1197 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp33)))
private theorem fact1198 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp33)) :=
  have _h2550 : Nonempty (sp53) := condition470
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp53)))
private theorem fact1199 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  propLogic36 _ _ fact1198 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp33)))
private theorem fact1200 : ¬(T2Space (sp10)) :=
  propLogic20 _ _ _ fact1197 fact1199 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact1201 : TopologyByExample.DSpace (sp10) :=
  propLogic33 _ _ fact474 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1202 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic34 _ _ fact475 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1203 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic34 _ _ fact476 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1204 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic36 _ _ fact477 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1205 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic81 _ _ _ fact478 fact474 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1206 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic34 _ _ fact479 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1207 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic34 _ _ fact480 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1208 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic34 _ _ fact481 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1209 : CompactSpace (sp10) :=
  propLogic33 _ _ fact482 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1210 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic34 _ _ fact483 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1211 : ¬(PrespectralSpace (sp10)) :=
  propLogic34 _ _ fact484 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1212 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic34 _ _ fact486 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1213 : LocallyPathConnectedSpace (sp10) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp33)))
private theorem fact1214 : LocallyConnectedSpace (sp10) :=
  propLogic1 _ _ fact1213 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp10)))
private theorem fact1215 : CountablyCompactSpace (sp33) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp53)))
private theorem fact1216 : CountablyCompactSpace (sp10) :=
  propLogic33 _ _ fact1215 («conditional_rule.closed-extension-countably-compact» (X := (sp33)))
private theorem fact1217 : ¬(FirstCountableTopology (sp10)) :=
  propLogic34 _ _ fact490 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1218 : ¬(PerfectlyNormalSpace (sp10)) :=
  propLogic12 _ _ _ fact1216 fact1217 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp10)))
private theorem fact1219 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic12 _ _ _ fact1214 fact1218 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp10)))
private theorem fact1220 : ¬(Finite (sp10)) :=
  propLogic34 _ _ fact488 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1221 : Countable (sp10) :=
  propLogic33 _ _ fact489 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1222 : ¬(SecondCountableTopology (sp10)) :=
  propLogic34 _ _ fact491 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1223 : BaireSpace (sp10) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1224 : T0Space (sp10) :=
  propLogic33 _ _ fact493 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1225 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic39 _ _ fact494 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1226 : ¬(T1Space (sp49)) :=
  have _h2605 : Nonempty (sp66) := condition544
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1227 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2608 : Nonempty (sp66) := condition544
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1228 : ¬(T2Space (sp49)) :=
  have _h2611 : Nonempty (sp66) := condition544
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1229 : TopologyByExample.DSpace (sp49) :=
  propLogic40 _ _ fact498 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1230 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic39 _ _ fact499 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1231 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic39 _ _ fact500 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1232 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic93 _ _ fact501 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1233 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic97 _ _ _ fact502 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1234 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic39 _ _ fact503 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1235 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic39 _ _ fact504 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1236 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic39 _ _ fact505 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1237 : ¬(CompactSpace (sp49)) :=
  propLogic39 _ _ fact506 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1238 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic39 _ _ fact507 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1239 : ¬(PrespectralSpace (sp49)) :=
  propLogic39 _ _ fact508 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1240 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic40 _ _ fact509 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1241 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic39 _ _ fact510 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1242 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2640 : Nonempty (sp66) := condition544
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1243 : ¬(Finite (sp49)) :=
  propLogic39 _ _ fact512 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1244 : Countable (sp49) :=
  propLogic40 _ _ fact513 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1245 : ¬(FirstCountableTopology (sp49)) :=
  propLogic39 _ _ fact514 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1246 : ¬(SecondCountableTopology (sp49)) :=
  propLogic39 _ _ fact515 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1247 : BaireSpace (sp49) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1248 : T0Space (sp49) :=
  propLogic40 _ _ fact517 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1249 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
private theorem fact1250 : T2Space TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1249 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1251 : T1Space TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1250 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1252 : TopologyByExample.TDSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1251 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1253 : TopologyByExample.TDSpace (sp62) :=
  propLogic72 _ _ _ Shared00.fact53 fact1252 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1254 : T1Space (sp62) :=
  propLogic72 _ _ _ Shared00.fact49 fact1251 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1255 : TopologyByExample.KCSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1250 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1256 : TopologyByExample.KCSpace (sp62) :=
  propLogic72 _ _ _ Shared00.fact39 fact1255 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1257 : T2Space (sp62) :=
  propLogic72 _ _ _ Shared00.fact38 fact1250 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1258 : TopologyByExample.DSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1251 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1259 : TopologyByExample.DSpace (sp62) :=
  propLogic72 _ _ _ Shared00.fact50 fact1258 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1260 : TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact1255 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1261 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic72 _ _ _ Shared00.fact55 fact1260 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1262 : TopologyByExample.SoberSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1250 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1263 : TopologyByExample.SoberSpace (sp62) :=
  propLogic72 _ _ _ Shared00.fact47 fact1262 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1264 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic48 _ _ _ Shared00.fact28 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1265 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic48 _ _ _ Shared00.fact54 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1266 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic48 _ _ _ Shared00.fact32 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1267 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic48 _ _ _ Shared00.fact31 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1268 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic48 _ _ _ Shared00.fact48 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1269 : ¬(CompactSpace (sp62)) :=
  propLogic48 _ _ _ Shared00.fact44 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1270 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic48 _ _ _ Shared00.fact45 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1271 : ¬(PrespectralSpace (sp62)) :=
  propLogic48 _ _ _ Shared00.fact46 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1272 : TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1255 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1273 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic72 _ _ _ Shared00.fact40 fact1272 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1274 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic48 _ _ _ Shared00.fact52 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1275 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
private theorem fact1276 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1275 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1277 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1276 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1278 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1277 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1279 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic42 _ _ _ fact1278 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1280 : ¬(Finite (sp62)) :=
  propLogic48 _ _ _ Shared00.fact51 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1281 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
private theorem fact1282 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
private theorem fact1283 : Countable TopologyByExample.IrregularLattice :=
  propLogic62 _ _ _ fact1281 fact1282 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1284 : Countable (sp62) :=
  propLogic72 _ _ _ Shared00.fact29 fact1283 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1285 : ¬(FirstCountableTopology (sp62)) :=
  propLogic48 _ _ _ Shared00.fact27 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1286 : ¬(SecondCountableTopology (sp62)) :=
  propLogic48 _ _ _ Shared00.fact30 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1287 : BaireSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1282 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1288 : BaireSpace (sp62) :=
  propLogic72 _ _ _ Shared00.fact34 fact1287 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1289 : T0Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact1282 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1290 : T0Space (sp62) :=
  propLogic72 _ _ _ Shared00.fact36 fact1289 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1291 : ¬(T1Space (sp24)) :=
  propLogic64 _ _ _ Shared01.fact122 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1292 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic64 _ _ _ Shared01.fact107 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1293 : ¬(T2Space (sp24)) :=
  propLogic64 _ _ _ Shared01.fact123 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1294 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic76 _ _ _ Shared03.fact264 Shared01.fact95 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1295 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic64 _ _ _ Shared01.fact110 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1296 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic64 _ _ _ Shared01.fact125 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1297 : ¬(Finite (sp24)) :=
  propLogic64 _ _ _ Shared01.fact104 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1298 : TopologyByExample.DSpace (sp56) :=
  propLogic33 _ _ Shared02.fact79 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1299 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic34 _ _ fact542 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1300 : ¬(T1Space (sp25)) :=
  propLogic3 _ _ fact1299 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp25)))
private theorem fact1301 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic34 _ _ fact549 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1302 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic0 _ _ fact1301 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp25)))
private theorem fact1303 : TopologyByExample.PathPreconnectedSpace (sp25) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp50)))
private theorem fact1304 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp50)) :=
  have _h2759 : Nonempty (sp66) := condition544
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp66)))
private theorem fact1305 : ¬(TopologyByExample.ArcConnectedSpace (sp25)) :=
  propLogic36 _ _ fact1304 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp50)))
private theorem fact1306 : ¬(T2Space (sp25)) :=
  propLogic20 _ _ _ fact1303 fact1305 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp25)))
private theorem fact1307 : TopologyByExample.DSpace (sp25) :=
  propLogic33 _ _ fact548 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1308 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic34 _ _ fact550 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1309 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic36 _ _ fact551 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1310 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic98 _ _ _ fact552 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1311 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic34 _ _ fact553 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1312 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic34 _ _ fact554 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1313 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic34 _ _ fact555 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1314 : CompactSpace (sp25) :=
  propLogic33 _ _ fact556 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1315 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic34 _ _ fact557 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1316 : ¬(PrespectralSpace (sp25)) :=
  propLogic34 _ _ fact558 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1317 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic33 _ _ fact559 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1318 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic34 _ _ fact560 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1319 : LocallyPathConnectedSpace (sp25) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp50)))
private theorem fact1320 : LocallyConnectedSpace (sp25) :=
  propLogic1 _ _ fact1319 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp25)))
private theorem fact1321 : CountablyCompactSpace (sp50) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp66)))
private theorem fact1322 : CountablyCompactSpace (sp25) :=
  propLogic33 _ _ fact1321 («conditional_rule.closed-extension-countably-compact» (X := (sp50)))
private theorem fact1323 : ¬(FirstCountableTopology (sp25)) :=
  propLogic34 _ _ fact564 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1324 : ¬(PerfectlyNormalSpace (sp25)) :=
  propLogic12 _ _ _ fact1322 fact1323 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp25)))
private theorem fact1325 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic12 _ _ _ fact1320 fact1324 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp25)))
private theorem fact1326 : ¬(Finite (sp25)) :=
  propLogic34 _ _ fact562 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1327 : Countable (sp25) :=
  propLogic33 _ _ fact563 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1328 : ¬(SecondCountableTopology (sp25)) :=
  propLogic34 _ _ fact565 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1329 : BaireSpace (sp25) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1330 : T0Space (sp25) :=
  propLogic33 _ _ fact567 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1331 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic39 _ _ fact1101 («conditional_rule.open-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1332 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2815 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2815
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1333 : Nonempty (sp24) := by
  have h2816 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1332
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2816
  have h2814 : Nonempty (sp24) := inferInstance
  exact h2814
private theorem fact1334 : ¬(T1Space (sp6)) :=
  have _h2817 : Nonempty (sp24) := condition1333
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp24)))
private theorem fact1335 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2820 : Nonempty (sp24) := condition1333
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp24)))
private theorem fact1336 : ¬(T2Space (sp6)) :=
  have _h2823 : Nonempty (sp24) := condition1333
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp24)))
private theorem fact1337 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic39 _ _ fact1106 («conditional_rule.open-extension-d-space» (X := (sp24)))
private theorem fact1338 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic39 _ _ fact1108 («conditional_rule.open-extension-well-filtered» (X := (sp24)))
private theorem fact1339 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic39 _ _ fact1110 («conditional_rule.open-extension-sober» (X := (sp24)))
private theorem fact1340 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic39 _ _ fact1112 («conditional_rule.open-extension-alexandrov» (X := (sp24)))
private theorem fact1341 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic40 _ _ fact1114 («conditional_rule.open-extension-scott» (X := (sp24)))
private theorem fact1342 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic39 _ _ fact1116 («conditional_rule.open-extension-b-space» (X := (sp24)))
private theorem fact1343 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic39 _ _ fact1118 («conditional_rule.open-extension-c-space» (X := (sp24)))
private theorem fact1344 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic39 _ _ fact1120 («conditional_rule.open-extension-core-compact» (X := (sp24)))
private theorem fact1345 : CompactSpace (sp6) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp24)))
private theorem fact1346 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic39 _ _ fact1124 («conditional_rule.open-extension-locally-compact» (X := (sp24)))
private theorem fact1347 : ¬(PrespectralSpace (sp6)) :=
  propLogic39 _ _ fact1126 («conditional_rule.open-extension-compact-open-basis» (X := (sp24)))
private theorem fact1348 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic40 _ _ fact1294 («conditional_rule.open-extension-coherent» (X := (sp24)))
private theorem fact1349 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic39 _ _ fact1295 («conditional_rule.open-extension-noetherian» (X := (sp24)))
private theorem fact1350 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2852 : Nonempty (sp24) := condition1333
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact1351 : ¬(Finite (sp6)) :=
  propLogic39 _ _ fact1297 («conditional_rule.open-extension-finite» (X := (sp24)))
private theorem fact1352 : Countable (sp6) :=
  propLogic40 _ _ fact1133 («conditional_rule.open-extension-countable» (X := (sp24)))
private theorem fact1353 : ¬(FirstCountableTopology (sp6)) :=
  propLogic39 _ _ fact1135 («conditional_rule.open-extension-first-countable» (X := (sp24)))
private theorem fact1354 : ¬(SecondCountableTopology (sp6)) :=
  propLogic39 _ _ fact1137 («conditional_rule.open-extension-second-countable» (X := (sp24)))
private theorem fact1355 : BaireSpace (sp6) :=
  propLogic40 _ _ fact1139 («conditional_rule.open-extension-baire» (X := (sp24)))
private theorem fact1356 : T0Space (sp6) :=
  propLogic40 _ _ fact1141 («conditional_rule.open-extension-t0» (X := (sp24)))
private theorem fact1357 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic34 _ _ fact593 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1358 : ¬(T1Space (sp39)) :=
  propLogic3 _ _ fact1357 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp39)))
private theorem fact1359 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic34 _ _ fact598 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1360 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic0 _ _ fact1359 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp39)))
private theorem fact1361 : TopologyByExample.PathPreconnectedSpace (sp39) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp61)))
private theorem fact1362 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp61)) :=
  have _h2879 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1363 : ¬(TopologyByExample.ArcConnectedSpace (sp39)) :=
  propLogic36 _ _ fact1362 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp61)))
private theorem fact1364 : ¬(T2Space (sp39)) :=
  propLogic20 _ _ _ fact1361 fact1363 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp39)))
private theorem fact1365 : TopologyByExample.DSpace (sp39) :=
  propLogic33 _ _ fact597 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1366 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic34 _ _ fact599 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1367 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic36 _ _ fact600 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1368 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic81 _ _ _ fact601 fact597 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1369 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic34 _ _ fact602 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1370 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic34 _ _ fact603 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1371 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic34 _ _ fact604 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1372 : CompactSpace (sp39) :=
  propLogic33 _ _ fact605 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1373 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic34 _ _ fact606 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1374 : ¬(PrespectralSpace (sp39)) :=
  propLogic34 _ _ fact607 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1375 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic33 _ _ fact608 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1376 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic34 _ _ fact609 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1377 : LocallyPathConnectedSpace (sp39) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp61)))
private theorem fact1378 : LocallyConnectedSpace (sp39) :=
  propLogic1 _ _ fact1377 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp39)))
private theorem fact1379 : CountablyCompactSpace (sp61) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1380 : CountablyCompactSpace (sp39) :=
  propLogic33 _ _ fact1379 («conditional_rule.closed-extension-countably-compact» (X := (sp61)))
private theorem fact1381 : ¬(FirstCountableTopology (sp39)) :=
  propLogic34 _ _ fact613 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1382 : ¬(PerfectlyNormalSpace (sp39)) :=
  propLogic12 _ _ _ fact1380 fact1381 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp39)))
private theorem fact1383 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic12 _ _ _ fact1378 fact1382 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp39)))
private theorem fact1384 : ¬(Finite (sp39)) :=
  propLogic34 _ _ fact611 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1385 : Countable (sp39) :=
  propLogic33 _ _ fact612 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1386 : ¬(SecondCountableTopology (sp39)) :=
  propLogic34 _ _ fact614 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1387 : BaireSpace (sp39) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1388 : T0Space (sp39) :=
  propLogic33 _ _ fact616 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1389 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic39 _ _ fact617 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1390 : ¬(T1Space (sp18)) :=
  have _h2934 : Nonempty (sp45) := condition645
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1391 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2937 : Nonempty (sp45) := condition645
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1392 : ¬(T2Space (sp18)) :=
  have _h2940 : Nonempty (sp45) := condition645
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1393 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic39 _ _ fact621 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1394 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic39 _ _ fact622 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1395 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic39 _ _ fact623 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1396 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic93 _ _ fact624 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1397 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic97 _ _ _ fact625 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1398 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic39 _ _ fact626 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1399 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic39 _ _ fact627 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1400 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic40 _ _ fact628 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1401 : ¬(CompactSpace (sp18)) :=
  propLogic39 _ _ fact629 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1402 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic39 _ _ fact630 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1403 : ¬(PrespectralSpace (sp18)) :=
  propLogic39 _ _ fact631 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1404 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic39 _ _ fact632 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1405 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic39 _ _ fact633 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1406 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2969 : Nonempty (sp45) := condition645
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1407 : ¬(Finite (sp18)) :=
  propLogic39 _ _ fact635 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1408 : ¬(Countable (sp18)) :=
  propLogic39 _ _ fact636 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1409 : FirstCountableTopology (sp18) :=
  propLogic40 _ _ fact639 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1410 : ¬(SecondCountableTopology (sp18)) :=
  propLogic39 _ _ fact640 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1411 : BaireSpace (sp18) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1412 : T0Space (sp18) :=
  propLogic40 _ _ fact642 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1413 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic34 _ _ fact643 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact1414 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic34 _ _ fact649 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1415 : ¬(T1Space (sp4)) :=
  propLogic3 _ _ fact1414 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp4)))
private theorem fact1416 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic34 _ _ fact660 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1417 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic3 _ _ fact1416 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact1418 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact1419 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h2998 : Nonempty (sp45) := condition645
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp45)))
private theorem fact1420 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic36 _ _ fact1419 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact1421 : ¬(T2Space (sp4)) :=
  propLogic20 _ _ _ fact1418 fact1420 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1422 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic34 _ _ fact650 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1423 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic34 _ _ fact651 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1424 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic36 _ _ fact652 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1425 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic98 _ _ _ fact653 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1426 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic34 _ _ fact654 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1427 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic34 _ _ fact655 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1428 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic33 _ _ fact656 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1429 : CompactSpace (sp4) :=
  propLogic33 _ _ fact657 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1430 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic34 _ _ fact658 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1431 : ¬(PrespectralSpace (sp4)) :=
  propLogic34 _ _ fact659 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1432 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic34 _ _ fact661 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1433 : PreconnectedSpace (sp4) :=
  propLogic1 _ _ fact1418 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1434 : ¬(SecondCountableTopology (sp4)) :=
  propLogic34 _ _ fact666 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1435 : ¬(IndiscreteTopology (sp4)) :=
  propLogic0 _ _ fact1434 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp4)))
private theorem fact1436 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic12 _ _ _ fact1433 fact1435 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1437 : ¬(Finite (sp4)) :=
  propLogic34 _ _ fact663 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1438 : ¬(Countable (sp4)) :=
  propLogic34 _ _ fact664 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1439 : FirstCountableTopology (sp4) :=
  propLogic33 _ _ fact665 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1440 : BaireSpace (sp4) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1441 : T0Space (sp4) :=
  propLogic33 _ _ fact668 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1442 : TopologyByExample.TDSpace (sp48) :=
  propLogic46 _ _ _ Shared02.fact39 Shared02.fact171 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1443 : Nonempty TopologyByExample.Helly.Space := by
  have h3045 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h3045
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1444 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h3047 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h3047
private theorem fact1445 : ¬(T1Space (sp48)) :=
  have _h3046 : Nonempty TopologyByExample.Helly.Space := condition1443
  have _h3048 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1444
  propLogic42 _ _ _ Shared02.fact172 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1446 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h3051 : Nonempty TopologyByExample.Helly.Space := condition1443
  have _h3052 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1444
  propLogic55 _ _ _ Shared02.fact166 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1447 : ¬(T2Space (sp48)) :=
  have _h3055 : Nonempty TopologyByExample.Helly.Space := condition1443
  have _h3056 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1444
  propLogic42 _ _ _ Shared02.fact173 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1448 : TopologyByExample.DSpace (sp48) :=
  propLogic46 _ _ _ Shared02.fact58 Shared02.fact163 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1449 : TopologyByExample.SoberSpace (sp48) :=
  propLogic46 _ _ _ Shared02.fact62 Shared02.fact169 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1450 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic2 _ _ fact1449 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact1451 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h3065 : Nonempty TopologyByExample.Helly.Space := condition1443
  have _h3066 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1444
  propLogic48 _ _ _ Shared02.fact38 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1452 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h3069 : Nonempty TopologyByExample.Helly.Space := condition1443
  have _h3070 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1444
  propLogic49 _ _ _ _ _ Shared02.fact64 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1453 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h3073 : Nonempty TopologyByExample.Helly.Space := condition1443
  have _h3074 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1444
  propLogic48 _ _ _ Shared02.fact41 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1454 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h3077 : Nonempty TopologyByExample.Helly.Space := condition1443
  have _h3078 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1444
  propLogic48 _ _ _ Shared02.fact40 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1455 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic46 _ _ _ Shared02.fact57 Shared02.fact161 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1456 : CompactSpace (sp48) :=
  propLogic46 _ _ _ Shared02.fact42 Shared02.fact158 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1457 : LocallyCompactSpace (sp48) :=
  propLogic46 _ _ _ Shared02.fact56 Shared02.fact160 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1458 : ¬(PrespectralSpace (sp48)) :=
  have _h3087 : Nonempty TopologyByExample.Helly.Space := condition1443
  have _h3088 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1444
  propLogic48 _ _ _ Shared02.fact55 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1459 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h3091 : Nonempty TopologyByExample.Helly.Space := condition1443
  have _h3092 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1444
  propLogic45 _ _ _ _ _ Shared02.fact157 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1460 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h3095 : Nonempty TopologyByExample.Helly.Space := condition1443
  have _h3096 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1444
  propLogic48 _ _ _ Shared02.fact63 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1461 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h3099 : Nonempty TopologyByExample.Helly.Space := condition1443
  have _h3100 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1444
  propLogic48 _ _ _ Shared02.fact54 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1462 : ¬(Finite (sp48)) :=
  have _h3103 : Nonempty TopologyByExample.Helly.Space := condition1443
  have _h3104 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1444
  propLogic48 _ _ _ Shared02.fact60 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1463 : ¬(Countable (sp48)) :=
  have _h3107 : Nonempty TopologyByExample.Helly.Space := condition1443
  have _h3108 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1444
  propLogic48 _ _ _ Shared02.fact36 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1464 : FirstCountableTopology (sp48) :=
  propLogic46 _ _ _ Shared02.fact61 Shared02.fact165 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1465 : ¬(SecondCountableTopology (sp48)) :=
  have _h3113 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1444
  propLogic36 _ _ Shared02.fact59 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1466 : BaireSpace (sp48) :=
  have _h3116 : Nonempty TopologyByExample.Helly.Space := condition1443
  have _h3117 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1444
  propLogic54 _ _ _ _ _ _ _ Shared02.fact46 Shared02.fact160 Shared02.fact175 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1467 : T0Space (sp48) :=
  propLogic46 _ _ _ Shared02.fact65 Shared02.fact170 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1468 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic39 _ _ fact693 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1469 : ¬(T1Space (sp41)) :=
  have _h3124 : Nonempty (sp63) := condition718
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1470 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h3127 : Nonempty (sp63) := condition718
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1471 : ¬(T2Space (sp41)) :=
  have _h3130 : Nonempty (sp63) := condition718
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1472 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic39 _ _ fact697 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1473 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic39 _ _ fact698 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1474 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic39 _ _ fact699 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1475 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic93 _ _ fact700 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1476 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic97 _ _ _ fact701 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1477 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic39 _ _ fact702 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1478 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic39 _ _ fact703 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1479 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic40 _ _ fact704 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1480 : ¬(CompactSpace (sp41)) :=
  propLogic39 _ _ fact705 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1481 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic39 _ _ fact706 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1482 : ¬(PrespectralSpace (sp41)) :=
  propLogic39 _ _ fact707 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1483 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic40 _ _ fact708 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1484 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic39 _ _ fact709 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1485 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h3159 : Nonempty (sp63) := condition718
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1486 : ¬(Finite (sp41)) :=
  propLogic39 _ _ fact711 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1487 : ¬(Countable (sp41)) :=
  propLogic39 _ _ fact712 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1488 : FirstCountableTopology (sp41) :=
  propLogic40 _ _ fact713 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1489 : ¬(SecondCountableTopology (sp41)) :=
  propLogic39 _ _ fact714 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1490 : BaireSpace (sp41) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1491 : T0Space (sp41) :=
  propLogic40 _ _ fact716 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1492 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic34 _ _ fact717 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1493 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic34 _ _ fact722 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1494 : ¬(T1Space (sp19)) :=
  propLogic3 _ _ fact1493 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp19)))
private theorem fact1495 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic34 _ _ fact723 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1496 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic0 _ _ fact1495 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp19)))
private theorem fact1497 : TopologyByExample.PathPreconnectedSpace (sp19) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp46)))
private theorem fact1498 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp46)) :=
  have _h3188 : Nonempty (sp63) := condition718
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact1499 : ¬(TopologyByExample.ArcConnectedSpace (sp19)) :=
  propLogic36 _ _ fact1498 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp46)))
private theorem fact1500 : ¬(T2Space (sp19)) :=
  propLogic20 _ _ _ fact1497 fact1499 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp19)))
private theorem fact1501 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic34 _ _ fact724 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1502 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic36 _ _ fact725 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1503 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic98 _ _ _ fact726 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1504 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic34 _ _ fact727 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1505 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic34 _ _ fact728 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1506 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic33 _ _ fact729 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1507 : CompactSpace (sp19) :=
  propLogic33 _ _ fact730 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1508 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic34 _ _ fact731 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1509 : ¬(PrespectralSpace (sp19)) :=
  propLogic34 _ _ fact732 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1510 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic33 _ _ fact733 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1511 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic34 _ _ fact734 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1512 : PreconnectedSpace (sp19) :=
  propLogic1 _ _ fact1497 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp19)))
private theorem fact1513 : ¬(SecondCountableTopology (sp19)) :=
  propLogic34 _ _ fact739 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1514 : ¬(IndiscreteTopology (sp19)) :=
  propLogic0 _ _ fact1513 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp19)))
private theorem fact1515 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic12 _ _ _ fact1512 fact1514 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp19)))
private theorem fact1516 : ¬(Finite (sp19)) :=
  propLogic34 _ _ fact736 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1517 : ¬(Countable (sp19)) :=
  propLogic34 _ _ fact737 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1518 : FirstCountableTopology (sp19) :=
  propLogic33 _ _ fact738 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1519 : BaireSpace (sp19) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1520 : T0Space (sp19) :=
  propLogic33 _ _ fact741 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1521 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic39 _ _ fact742 («conditional_rule.closed-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1522 : Nonempty (sp47) := by
  have h3236 : Nonempty TopologyByExample.Helly.Space := condition1443
  let : Nonempty TopologyByExample.Helly.Space := h3236
  have h3235 : Nonempty (sp47) := inferInstance
  exact h3235
private theorem fact1523 : ¬(T1Space (sp22)) :=
  have _h3237 : Nonempty (sp47) := condition1522
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1524 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h3240 : Nonempty (sp47) := condition1522
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1525 : ¬(T2Space (sp22)) :=
  have _h3243 : Nonempty (sp47) := condition1522
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1526 : TopologyByExample.DSpace (sp22) :=
  propLogic40 _ _ fact746 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1527 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic39 _ _ fact747 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1528 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic39 _ _ fact748 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1529 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic93 _ _ fact749 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1530 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic97 _ _ _ fact750 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1531 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic39 _ _ fact751 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1532 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic39 _ _ fact752 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1533 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic40 _ _ fact753 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1534 : CompactSpace (sp22) :=
  propLogic40 _ _ fact754 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1535 : LocallyCompactSpace (sp22) :=
  propLogic40 _ _ fact755 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1536 : ¬(PrespectralSpace (sp22)) :=
  propLogic39 _ _ fact756 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1537 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic40 _ _ fact757 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1538 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic39 _ _ fact758 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1539 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h3272 : Nonempty (sp47) := condition1522
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1540 : ¬(Finite (sp22)) :=
  propLogic39 _ _ fact760 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1541 : ¬(Countable (sp22)) :=
  propLogic39 _ _ fact761 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1542 : FirstCountableTopology (sp22) :=
  propLogic40 _ _ fact762 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1543 : ¬(SecondCountableTopology (sp22)) :=
  propLogic39 _ _ fact763 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1544 : BaireSpace (sp22) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1545 : T0Space (sp22) :=
  propLogic40 _ _ fact765 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1546 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic42 _ _ _ Shared03.fact461 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1547 : ¬(T1Space (sp57)) :=
  propLogic42 _ _ _ Shared03.fact811 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1548 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic42 _ _ _ Shared03.fact800 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1549 : ¬(T2Space (sp57)) :=
  propLogic42 _ _ _ Shared03.fact813 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1550 : TopologyByExample.DSpace (sp57) :=
  propLogic72 _ _ _ Shared02.fact58 Shared03.fact473 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1551 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic72 _ _ _ Shared02.fact66 Shared03.fact475 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1552 : TopologyByExample.SoberSpace (sp57) :=
  propLogic72 _ _ _ Shared02.fact62 Shared03.fact474 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1553 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic48 _ _ _ Shared02.fact38 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1554 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact64 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1555 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact41 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1556 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact40 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1557 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic72 _ _ _ Shared02.fact57 Shared03.fact491 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1558 : CompactSpace (sp57) :=
  propLogic72 _ _ _ Shared02.fact42 Shared03.fact484 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1559 : LocallyCompactSpace (sp57) :=
  propLogic72 _ _ _ Shared02.fact56 Shared03.fact472 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1560 : ¬(PrespectralSpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact55 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1561 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic72 _ _ _ Shared02.fact48 Shared03.fact965 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1562 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact63 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1563 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact54 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1564 : ¬(Finite (sp57)) :=
  propLogic48 _ _ _ Shared02.fact60 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1565 : ¬(Countable (sp57)) :=
  propLogic48 _ _ _ Shared02.fact36 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1566 : FirstCountableTopology (sp57) :=
  propLogic72 _ _ _ Shared02.fact61 Shared03.fact504 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1567 : ¬(SecondCountableTopology (sp57)) :=
  propLogic48 _ _ _ Shared02.fact59 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1568 : BaireSpace (sp57) :=
  propLogic72 _ _ _ Shared02.fact46 Shared02.fact864 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1569 : T0Space (sp57) :=
  propLogic72 _ _ _ Shared02.fact65 Shared03.fact460 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1570 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic39 _ _ fact84 («conditional_rule.closed-extension-t-d» (X := (sp58)))
private theorem fact1571 : ¬(T1Space (sp36)) :=
  have _h3337 : Nonempty (sp58) := condition773
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1572 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h3340 : Nonempty (sp58) := condition773
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1573 : ¬(T2Space (sp36)) :=
  have _h3343 : Nonempty (sp58) := condition773
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1574 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic39 _ _ fact98 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1575 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic39 _ _ fact100 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1576 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic39 _ _ fact105 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1577 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic93 _ _ fact110 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1578 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic97 _ _ _ fact113 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1579 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic39 _ _ fact117 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1580 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic39 _ _ fact119 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1581 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic40 _ _ fact121 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1582 : ¬(CompactSpace (sp36)) :=
  propLogic39 _ _ fact124 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1583 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic39 _ _ fact126 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1584 : ¬(PrespectralSpace (sp36)) :=
  propLogic39 _ _ fact129 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1585 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic39 _ _ fact131 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1586 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic39 _ _ fact134 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1587 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h3372 : Nonempty (sp58) := condition773
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1588 : ¬(Finite (sp36)) :=
  propLogic39 _ _ fact141 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1589 : ¬(Countable (sp36)) :=
  propLogic39 _ _ fact143 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1590 : FirstCountableTopology (sp36) :=
  propLogic40 _ _ fact638 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1591 : SecondCountableTopology (sp36) :=
  propLogic40 _ _ fact771 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1592 : BaireSpace (sp36) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1593 : T0Space (sp36) :=
  propLogic40 _ _ fact150 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1594 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic34 _ _ fact772 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1595 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic34 _ _ fact777 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1596 : ¬(T1Space (sp14)) :=
  propLogic3 _ _ fact1595 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp14)))
private theorem fact1597 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic34 _ _ fact788 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1598 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic3 _ _ fact1597 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp14)))
private theorem fact1599 : TopologyByExample.PathPreconnectedSpace (sp14) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp42)))
private theorem fact1600 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp42)) :=
  have _h3401 : Nonempty (sp58) := condition773
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp58)))
private theorem fact1601 : ¬(TopologyByExample.ArcConnectedSpace (sp14)) :=
  propLogic36 _ _ fact1600 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp42)))
private theorem fact1602 : ¬(T2Space (sp14)) :=
  propLogic20 _ _ _ fact1599 fact1601 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp14)))
private theorem fact1603 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic34 _ _ fact778 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1604 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic34 _ _ fact779 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1605 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic36 _ _ fact780 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1606 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic98 _ _ _ fact781 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1607 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic34 _ _ fact782 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1608 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic34 _ _ fact783 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1609 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic33 _ _ fact784 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1610 : CompactSpace (sp14) :=
  propLogic33 _ _ fact785 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1611 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic34 _ _ fact786 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1612 : ¬(PrespectralSpace (sp14)) :=
  propLogic34 _ _ fact787 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1613 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic34 _ _ fact789 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1614 : PreconnectedSpace (sp14) :=
  propLogic1 _ _ fact1599 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp14)))
private theorem fact1615 : ¬(IndiscreteTopology (sp14)) :=
  propLogic0 _ _ fact1613 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp14)))
private theorem fact1616 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic12 _ _ _ fact1614 fact1615 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp14)))
private theorem fact1617 : ¬(Finite (sp14)) :=
  propLogic34 _ _ fact791 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1618 : ¬(Countable (sp14)) :=
  propLogic34 _ _ fact792 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1619 : FirstCountableTopology (sp14) :=
  propLogic33 _ _ fact793 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1620 : SecondCountableTopology (sp14) :=
  propLogic33 _ _ fact794 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1621 : BaireSpace (sp14) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1622 : T0Space (sp14) :=
  propLogic33 _ _ fact796 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1623 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic34 _ _ fact82 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1624 : ¬(T1Space (sp55)) :=
  have _h3448 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1625 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h3451 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1626 : ¬(T2Space (sp55)) :=
  have _h3454 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1627 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic34 _ _ fact86 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1628 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic34 _ _ fact91 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1629 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic34 _ _ fact104 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1630 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic36 _ _ fact109 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1631 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic98 _ _ _ fact112 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1632 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic34 _ _ fact116 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1633 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic34 _ _ fact115 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1634 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic33 _ _ fact102 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1635 : ¬(CompactSpace (sp55)) :=
  propLogic34 _ _ fact123 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1636 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic34 _ _ fact103 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1637 : ¬(PrespectralSpace (sp55)) :=
  propLogic34 _ _ fact128 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1638 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic33 _ _ fact317 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1639 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic34 _ _ fact133 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1640 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h3483 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1641 : ¬(Finite (sp55)) :=
  propLogic34 _ _ fact140 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1642 : ¬(Countable (sp55)) :=
  propLogic34 _ _ fact108 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1643 : FirstCountableTopology (sp55) :=
  propLogic33 _ _ fact637 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1644 : SecondCountableTopology (sp55) :=
  propLogic33 _ _ fact107 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1645 : BaireSpace (sp55) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1646 : T0Space (sp55) :=
  propLogic33 _ _ fact90 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1647 : TopologyByExample.TDSpace (sp23) :=
  propLogic33 _ _ Shared03.fact424 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1648 : TopologyByExample.PathPreconnectedSpace (sp23) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1649 : PreconnectedSpace (sp23) :=
  propLogic1 _ _ fact1648 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp23)))
private theorem fact1650 : TopologyByExample.HasIsolatedPoint (sp23) :=
  propLogic29 _ («conditional_rule.closed-extension-isolated-point» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1651 : PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))
private theorem fact1652 : ¬(TotallyDisconnectedSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic64 _ _ _ Shared01.fact194 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1653 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) :=
  propLogic113 _ _ fact1652 («conditional_rule.open-extension-dispersion-point» (X := ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))
private theorem fact1654 : ¬(CompletelyNormalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic64 _ _ _ Shared01.fact179 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1655 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) :=
  propLogic39 _ _ fact1654 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))
private theorem fact1656 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) :=
  propLogic115 _ _ _ _ Shared03.fact431 fact1653 fact1655 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) (h1 := h1) (h3 := h3))
private theorem fact1657 : ¬(TopologyByExample.BiconnectedSpace (sp23)) :=
  propLogic116 _ _ _ fact1651 fact1656 («conditional_rule.closed-extension-biconnected-reflection» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1658 : ¬(Subsingleton (sp23)) :=
  propLogic3 _ _ fact1657 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp23)))
private theorem fact1659 : ¬(T1Space (sp23)) :=
  propLogic4 _ _ _ _ fact1649 fact1650 fact1658 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp23)))
private theorem fact1660 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic34 _ _ Shared03.fact433 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1661 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic0 _ _ fact1660 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1662 : Nonempty (CofiniteTopology ℕ) := by
  have h3532 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3532
  have h3531 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3532
    exact (inferInstance))
  exact h3531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1663 : Nonempty ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) := by
  have h3533 : Nonempty (CofiniteTopology ℕ) := condition1662
  let : Nonempty (CofiniteTopology ℕ) := h3533
  have h3530 : Nonempty ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) := inferInstance
  exact h3530
private theorem fact1664 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) :=
  have _h3534 : Nonempty ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) := condition1663
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))
private theorem fact1665 : ¬(TopologyByExample.ArcConnectedSpace (sp23)) :=
  propLogic36 _ _ fact1664 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1666 : ¬(T2Space (sp23)) :=
  propLogic20 _ _ _ fact1648 fact1665 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp23)))
private theorem fact1667 : TopologyByExample.DSpace (sp23) :=
  propLogic33 _ _ Shared03.fact394 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1668 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic34 _ _ Shared03.fact421 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1669 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic36 _ _ Shared03.fact358 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1670 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic98 _ _ _ Shared03.fact417 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1671 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic34 _ _ Shared03.fact366 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1672 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic34 _ _ Shared03.fact368 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1673 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic34 _ _ Shared03.fact386 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1674 : CompactSpace (sp23) :=
  propLogic33 _ _ Shared03.fact376 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1675 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic34 _ _ Shared03.fact407 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1676 : ¬(PrespectralSpace (sp23)) :=
  propLogic34 _ _ Shared03.fact382 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1677 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic33 _ _ Shared03.fact375 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1678 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic34 _ _ Shared03.fact413 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1679 : ¬(IndiscreteTopology (sp23)) :=
  propLogic0 _ _ fact1678 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp23)))
private theorem fact1680 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic12 _ _ _ fact1649 fact1679 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp23)))
private theorem fact1681 : ¬(Finite (sp23)) :=
  propLogic34 _ _ Shared03.fact399 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1682 : ¬(Countable (sp23)) :=
  propLogic34 _ _ Shared03.fact391 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1683 : FirstCountableTopology (sp23) :=
  propLogic33 _ _ Shared03.fact405 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1684 : SecondCountableTopology (sp23) :=
  propLogic33 _ _ Shared03.fact419 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1685 : BaireSpace (sp23) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1686 : T0Space (sp23) :=
  propLogic33 _ _ Shared03.fact428 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1687 : TopologyByExample.TDSpace (sp64) :=
  propLogic40 _ _ Shared03.fact422 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact1688 : TopologyByExample.UltraconnectedSpace (sp64) :=
  propLogic29 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.KTopology)))
private theorem fact1689 : ¬(LocallyPathConnectedSpace (sp64)) :=
  propLogic39 _ _ Shared00.fact191 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1690 : ¬(IndiscreteTopology (sp64)) :=
  propLogic0 _ _ fact1689 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp64)))
private theorem fact1691 : ¬(R0Space (sp64)) :=
  propLogic11 _ _ _ fact1688 fact1690 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (sp64)))
private theorem fact1692 : ¬(T1Space (sp64)) :=
  propLogic3 _ _ fact1691 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp64)))
private theorem fact1693 : FirstCountableTopology (sp64) :=
  propLogic40 _ _ Shared03.fact401 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1694 : WeaklyLocallyCompactSpace (sp64) :=
  propLogic29 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1695 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact1696 : ¬(TopologyByExample.SemiregularSpace (sp64)) :=
  propLogic93 _ _ fact1695 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact1697 : ¬(RegularSpace (sp64)) :=
  propLogic0 _ _ fact1696 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp64)))
private theorem fact1698 : ¬(T2Space (sp64)) :=
  propLogic95 _ _ _ fact1694 fact1697 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp64)))
private theorem fact1699 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp64)) :=
  propLogic12 _ _ _ fact1693 fact1698 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp64)))
private theorem fact1700 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic0 _ _ fact1699 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp64)))
private theorem fact1701 : TopologyByExample.DSpace (sp64) :=
  propLogic40 _ _ Shared03.fact392 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact1702 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic40 _ _ Shared00.fact222 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1703 : TopologyByExample.SoberSpace (sp64) :=
  propLogic40 _ _ Shared03.fact383 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact1704 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic39 _ _ Shared00.fact192 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact1705 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic39 _ _ Shared00.fact220 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact1706 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic39 _ _ Shared00.fact198 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact1707 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic39 _ _ Shared00.fact197 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact1708 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic39 _ _ Shared03.fact384 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1709 : CompactSpace (sp64) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1710 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic39 _ _ Shared03.fact379 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1711 : ¬(PrespectralSpace (sp64)) :=
  propLogic39 _ _ Shared03.fact380 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact1712 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic40 _ _ Shared03.fact371 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact1713 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic39 _ _ Shared03.fact411 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact1714 : PreconnectedSpace (sp64) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1715 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic12 _ _ _ fact1714 fact1690 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp64)))
private theorem fact1716 : ¬(Finite (sp64)) :=
  propLogic39 _ _ Shared00.fact215 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact1717 : ¬(Countable (sp64)) :=
  propLogic39 _ _ Shared03.fact389 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1718 : SecondCountableTopology (sp64) :=
  propLogic40 _ _ Shared03.fact400 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1719 : BaireSpace (sp64) :=
  propLogic40 _ _ Shared00.fact199 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact1720 : T0Space (sp64) :=
  propLogic40 _ _ Shared03.fact425 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact1721 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic34 _ _ fact797 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact1722 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic34 _ _ fact801 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1723 : ¬(T1Space (sp38)) :=
  propLogic3 _ _ fact1722 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp38)))
private theorem fact1724 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic34 _ _ fact802 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1725 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic0 _ _ fact1724 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp38)))
private theorem fact1726 : TopologyByExample.PathPreconnectedSpace (sp38) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp60)))
private theorem fact1727 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp60)) :=
  have _h3659 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1728 : ¬(TopologyByExample.ArcConnectedSpace (sp38)) :=
  propLogic36 _ _ fact1727 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp60)))
private theorem fact1729 : ¬(T2Space (sp38)) :=
  propLogic20 _ _ _ fact1726 fact1728 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp38)))
private theorem fact1730 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic34 _ _ fact803 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1731 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic36 _ _ fact804 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1732 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic98 _ _ _ fact805 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1733 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic34 _ _ fact806 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1734 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic34 _ _ fact807 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1735 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic33 _ _ fact808 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1736 : CompactSpace (sp38) :=
  propLogic33 _ _ fact809 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1737 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic34 _ _ fact810 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1738 : ¬(PrespectralSpace (sp38)) :=
  propLogic34 _ _ fact811 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1739 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic33 _ _ fact812 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1740 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic34 _ _ fact813 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1741 : PreconnectedSpace (sp38) :=
  propLogic1 _ _ fact1726 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp38)))
private theorem fact1742 : ¬(IndiscreteTopology (sp38)) :=
  propLogic0 _ _ fact1740 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp38)))
private theorem fact1743 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic12 _ _ _ fact1741 fact1742 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp38)))
private theorem fact1744 : ¬(Finite (sp38)) :=
  propLogic34 _ _ fact815 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1745 : ¬(Countable (sp38)) :=
  propLogic34 _ _ fact816 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1746 : FirstCountableTopology (sp38) :=
  propLogic33 _ _ fact817 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1747 : SecondCountableTopology (sp38) :=
  propLogic33 _ _ fact818 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1748 : BaireSpace (sp38) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1749 : T0Space (sp38) :=
  propLogic33 _ _ fact820 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1750 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1281 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1751 : ¬(TopologyByExample.PSpace TopologyByExample.IrregularLattice) :=
  propLogic118 _ _ _ _ fact1250 fact1750 fact1276 (fun _ _ _ ↦ «conditional_rule.p-space-lindelof-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1752 : ¬(AlexandrovDiscrete TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1751 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1753 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice) :=
  propLogic11 _ _ _ fact1252 fact1752 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1754 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic15 _ _ _ fact1250 fact1276 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1755 : ¬(LocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1754 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1756 : ¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1755 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1757 : ¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1756 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1758 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic10 _ _ _ fact1262 fact1755 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1759 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
private theorem fact1760 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1759 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1761 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1760 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1762 : ¬(PrespectralSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1755 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1763 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1761 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1764 : ¬(Finite TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1761 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1765 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1281 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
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
theorem witness13 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact85, fact89, fact94, fact97, fact99, fact101, fact106, fact111, fact114, fact118, fact120, fact122, fact125, fact127, fact130, fact132, fact135, fact139, fact142, fact144, fact145, fact146, fact149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (2048 : Nat).testBit i.val) :=
  Core.mk_realises 2048 (dec_false fact85) (dec_false fact89) (dec_false fact94) (dec_false fact97) (dec_false fact99) (dec_false fact101) (dec_false fact106) (dec_false fact111) (dec_false fact114) (dec_false fact118) (dec_false fact120) (dec_true fact122) (dec_false fact125) (dec_false fact127) (dec_false fact130) (dec_false fact132) (dec_false fact135) (dec_false fact139) (dec_false fact142) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact151, realises13⟩
-- 00001000000010000000000: open-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact152, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4112 : Nat).testBit i.val) :=
  Core.mk_realises 4112 (dec_false fact152) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_true fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact176, realises16⟩
-- 00000000100010000000000: open-extension(sum(real-scott, sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) := ⟨fact177, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4352 : Nat).testBit i.val) :=
  Core.mk_realises 4352 (dec_false fact177) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact202, realises24⟩
-- 00001000100010000000000: open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact203, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4368 : Nat).testBit i.val) :=
  Core.mk_realises 4368 (dec_false fact203) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact227, realises25⟩
-- 00000000000110000000000: open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact228, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (6144 : Nat).testBit i.val) :=
  Core.mk_realises 6144 (dec_false fact228) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_true fact241) (dec_true fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact253, realises26⟩
-- 00000000100000010000000: sum(real-scott, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33024 : Nat).testBit i.val) :=
  Core.mk_realises 33024 (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_true fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact277, realises73⟩
-- 00001000100000010000000: sum(either-or, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33040 : Nat).testBit i.val) :=
  Core.mk_realises 33040 (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact301, realises74⟩
-- 00000000000100010000000: sum(spec-reals, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (34816 : Nat).testBit i.val) :=
  Core.mk_realises 34816 (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (34816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact326, realises75⟩
-- 00000000100010010000000: open-extension(sum(real-scott, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact327, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37120 : Nat).testBit i.val) :=
  Core.mk_realises 37120 (dec_false fact327) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact351, realises87⟩
-- 00001000100010010000000: open-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact352, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37136 : Nat).testBit i.val) :=
  Core.mk_realises 37136 (dec_false fact352) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact378, realises88⟩
-- 00000000000110010000000: open-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact379, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (38912 : Nat).testBit i.val) :=
  Core.mk_realises 38912 (dec_false fact379) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_true fact392) (dec_false fact393) (dec_false fact394) (dec_true fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (38912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact403, realises89⟩
-- 00000000100000000001000: sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524544 : Nat).testBit i.val) :=
  Core.mk_realises 524544 (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_true fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_true fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524544 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact427, realises142⟩
-- 00001000100000000001000: sum(johnstone-dcpo, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact34, fact436, fact37, fact39, fact437, fact42, fact438, fact45, fact439, fact440, fact441, fact442, fact51, fact53, fact443⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (524560 : Nat).testBit i.val) :=
  Core.mk_realises 524560 (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact34) (dec_false fact436) (dec_false fact37) (dec_false fact39) (dec_false fact437) (dec_false fact42) (dec_false fact438) (dec_false fact45) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_true fact442) (dec_false fact51) (dec_false fact53) (dec_false fact443)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact56, realises143⟩
-- 00000000100010000001000: open-extension(sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact444, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528640 : Nat).testBit i.val) :=
  Core.mk_realises 528640 (dec_false fact444) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact468, realises154⟩
-- 00001000100010000001000: open-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact469, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (528656 : Nat).testBit i.val) :=
  Core.mk_realises 528656 (dec_false fact469) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_true fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_true fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_true fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_true fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact493, realises155⟩
-- 00001000000000010001000: sum(rationals, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (557072 : Nat).testBit i.val) :=
  Core.mk_realises 557072 (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_true fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_true fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_true fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557072 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact517, realises168⟩
-- 00000000100000010001000: sum(johnstone-dcpo, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (557312 : Nat).testBit i.val) :=
  Core.mk_realises 557312 (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_true fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_true fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact541, realises180⟩
-- 00001000100000010001000: johnstone-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T1Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T2Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(Finite TopologyByExample.JohnstoneDcpoSpace)) ∧ (Countable TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace)) := ⟨Shared02.fact86, Shared02.fact88, Shared02.fact82, Shared02.fact89, Shared02.fact79, Shared02.fact81, Shared02.fact85, Shared02.fact68, Shared02.fact84, Shared02.fact72, Shared02.fact71, Shared02.fact76, Shared02.fact75, Shared02.fact77, Shared02.fact78, Shared02.fact74, Shared02.fact83, Shared02.fact91, Shared02.fact80, Shared02.fact69, Shared02.fact67, Shared02.fact70, Shared02.fact73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow (TopologyByExample.JohnstoneDcpoSpace) = (fun i ↦ (557328 : Nat).testBit i.val) :=
  Core.mk_realises 557328 (dec_false Shared02.fact86) (dec_false Shared02.fact88) (dec_false Shared02.fact82) (dec_false Shared02.fact89) (dec_true Shared02.fact79) (dec_false Shared02.fact81) (dec_false Shared02.fact85) (dec_false Shared02.fact68) (dec_true Shared02.fact84) (dec_false Shared02.fact72) (dec_false Shared02.fact71) (dec_false Shared02.fact76) (dec_false Shared02.fact75) (dec_false Shared02.fact77) (dec_false Shared02.fact78) (dec_true Shared02.fact74) (dec_false Shared02.fact83) (dec_false Shared02.fact91) (dec_false Shared02.fact80) (dec_true Shared02.fact69) (dec_false Shared02.fact67) (dec_false Shared02.fact70) (dec_false Shared02.fact73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JohnstoneDcpoSpace), inferInstance, Shared02.fact87, realises181⟩
-- 00001000000010010001000: open-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact542, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (561168 : Nat).testBit i.val) :=
  Core.mk_realises 561168 (dec_false fact542) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_true fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_true fact556) (dec_false fact557) (dec_false fact558) (dec_true fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_true fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact567, realises184⟩
-- 00000000100010010001000: open-extension(sum(johnstone-dcpo, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact568, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (561408 : Nat).testBit i.val) :=
  Core.mk_realises 561408 (dec_false fact568) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_true fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_true fact581) (dec_false fact582) (dec_false fact583) (dec_true fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_true fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact592, realises193⟩
-- 00001000100010010001000: open-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (561424 : Nat).testBit i.val) :=
  Core.mk_realises 561424 (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_true fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_true fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_true fact605) (dec_false fact606) (dec_false fact607) (dec_true fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_true fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact616, realises194⟩
-- 00000000000100000000100: sum(long-ray, product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness219 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact639, fact640, fact641⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises219 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  Core.mk_realises 1050624 (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_true fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_true fact639) (dec_false fact640) (dec_false fact641)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact642, realises219⟩
-- 00000000000110000000100: open-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness226 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact643, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises226 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  Core.mk_realises 1054720 (dec_false fact643) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_true fact656) (dec_true fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_true fact665) (dec_false fact666) (dec_false fact667)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact668, realises226⟩
-- 10001000000111000000100: sum(helly-space, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness238 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises238 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  Core.mk_realises 1062929 (dec_true fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_true fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_true fact680) (dec_true fact681) (dec_true fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_true fact689) (dec_false fact690) (dec_false fact691)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact692, realises238⟩
-- 00000000000100010000100: sum(long-ray, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness271 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises271 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  Core.mk_realises 1083392 (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_true fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_true fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow271 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact716, realises271⟩
-- 00000000000110010000100: open-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness278 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact717, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises278 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  Core.mk_realises 1087488 (dec_false fact717) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_true fact730) (dec_false fact731) (dec_false fact732) (dec_true fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_true fact738) (dec_false fact739) (dec_false fact740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow278 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact741, realises278⟩
-- 00001000000111010000100: sum(helly-space, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness289 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises289 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  Core.mk_realises 1095696 (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_true fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_true fact754) (dec_true fact755) (dec_false fact756) (dec_true fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_true fact762) (dec_false fact763) (dec_false fact764)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact765, realises289⟩
-- 11001000000111010000100: sum(helly-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness291 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨Shared02.fact773, fact766, fact767, fact768, Shared02.fact765, Shared02.fact775, Shared02.fact772, Shared02.fact757, Shared02.fact770, Shared02.fact758, Shared02.fact759, Shared02.fact763, Shared02.fact761, Shared02.fact768, Shared02.fact762, Shared02.fact760, Shared02.fact769, fact769, Shared02.fact766, Shared02.fact764, Shared02.fact767, Shared02.fact771, fact770⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises291 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  Core.mk_realises 1095699 (dec_true Shared02.fact773) (dec_true fact766) (dec_false fact767) (dec_false fact768) (dec_true Shared02.fact765) (dec_false Shared02.fact775) (dec_false Shared02.fact772) (dec_false Shared02.fact757) (dec_false Shared02.fact770) (dec_false Shared02.fact758) (dec_false Shared02.fact759) (dec_true Shared02.fact763) (dec_true Shared02.fact761) (dec_true Shared02.fact768) (dec_false Shared02.fact762) (dec_true Shared02.fact760) (dec_false Shared02.fact769) (dec_false fact769) (dec_false Shared02.fact766) (dec_false Shared02.fact764) (dec_true Shared02.fact767) (dec_false Shared02.fact771) (dec_false fact770)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, Shared02.fact774, realises291⟩
-- 00000000000100000000110: product(telophase, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness331 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact84, fact88, fact93, fact96, fact98, fact100, fact105, fact110, fact113, fact117, fact119, fact121, fact124, fact126, fact129, fact131, fact134, fact138, fact141, fact143, fact638, fact771, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises331 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  Core.mk_realises 3147776 (dec_false fact84) (dec_false fact88) (dec_false fact93) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_false fact105) (dec_false fact110) (dec_false fact113) (dec_false fact117) (dec_false fact119) (dec_true fact121) (dec_false fact124) (dec_false fact126) (dec_false fact129) (dec_false fact131) (dec_false fact134) (dec_false fact138) (dec_false fact141) (dec_false fact143) (dec_true fact638) (dec_true fact771) (dec_false fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow331 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact150, realises331⟩
-- 00000000000110000000110: open-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness338 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact772, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises338 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  Core.mk_realises 3151872 (dec_false fact772) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_true fact784) (dec_true fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_true fact793) (dec_true fact794) (dec_false fact795)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow338 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact796, realises338⟩
-- 00000000000100010000110: hofmann-lawson-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness379 : (¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T1Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T2Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(CompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Finite TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Countable TopologyByExample.HofmannLawsonSpace)) ∧ (FirstCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (SecondCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (¬(BaireSpace TopologyByExample.HofmannLawsonSpace)) := ⟨fact82, fact87, fact92, fact95, fact86, fact91, fact104, fact109, fact112, fact116, fact115, fact102, fact123, fact103, fact128, fact317, fact133, fact137, fact140, fact108, fact637, fact107, fact147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises379 : Core.studyRow (TopologyByExample.HofmannLawsonSpace) = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  Core.mk_realises 3180544 (dec_false fact82) (dec_false fact87) (dec_false fact92) (dec_false fact95) (dec_false fact86) (dec_false fact91) (dec_false fact104) (dec_false fact109) (dec_false fact112) (dec_false fact116) (dec_false fact115) (dec_true fact102) (dec_false fact123) (dec_false fact103) (dec_false fact128) (dec_true fact317) (dec_false fact133) (dec_false fact137) (dec_false fact140) (dec_false fact108) (dec_true fact637) (dec_true fact107) (dec_false fact147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow379 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HofmannLawsonSpace), inferInstance, fact90, realises379⟩
-- 00000000000110010000110: open-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness386 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises386 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  Core.mk_realises 3184640 (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_true fact808) (dec_true fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_true fact817) (dec_true fact818) (dec_false fact819)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow386 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact820, realises386⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_true fact843)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact844, realises501⟩
-- 00001000100000000000001: closed-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness511 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises511 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  Core.mk_realises 4194576 (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_true fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_true fact867)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow511 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact868, realises511⟩
-- 00000000000100000000001: closed-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness512 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises512 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  Core.mk_realises 4196352 (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow512 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact892, realises512⟩
-- 00001000000010000000001: closed-extension(open-extension(product(telophase, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness515 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact893, fact894, fact896, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact895, fact912, fact919, fact920, fact921, fact917, fact922, fact923⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises515 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  Core.mk_realises 4198416 (dec_false fact893) (dec_false fact894) (dec_false fact896) (dec_false fact900) (dec_true fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_true fact909) (dec_false fact910) (dec_false fact911) (dec_false fact895) (dec_false fact912) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact917) (dec_false fact922) (dec_true fact923)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow515 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact924, realises515⟩
-- 00001000100010000000001: closed-extension(open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness524 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact925, fact926, fact928, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact927, fact944, fact951, fact952, fact953, fact949, fact954, fact955⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises524 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  Core.mk_realises 4198672 (dec_false fact925) (dec_false fact926) (dec_false fact928) (dec_false fact932) (dec_true fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_true fact941) (dec_false fact942) (dec_false fact943) (dec_false fact927) (dec_false fact944) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact949) (dec_false fact954) (dec_true fact955)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow524 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact956, realises524⟩
-- 00000000000110000000001: closed-extension(open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness525 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact957, fact959, fact961, fact965, fact958, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact960, fact976, fact983, fact984, fact985, fact981, fact986, fact987⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises525 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  Core.mk_realises 4200448 (dec_false fact957) (dec_false fact959) (dec_false fact961) (dec_false fact965) (dec_false fact958) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_true fact972) (dec_true fact973) (dec_false fact974) (dec_false fact975) (dec_false fact960) (dec_false fact976) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact981) (dec_false fact986) (dec_true fact987)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow525 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact988, realises525⟩
-- 00001000100000010000001: closed-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness593 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises593 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  Core.mk_realises 4227344 (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_true fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_true fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_true fact1011)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow593 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1012, realises593⟩
-- 00000000000100010000001: closed-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness594 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises594 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  Core.mk_realises 4229120 (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_true fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_true fact1035)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow594 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1036, realises594⟩
-- 00001000100010010000001: closed-extension(open-extension(sum(either-or, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness607 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1037, fact1038, fact1040, fact1044, fact1045, fact1039, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1063, fact1064, fact1065, fact1061, fact1066, fact1067⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises607 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  Core.mk_realises 4231440 (dec_false fact1037) (dec_false fact1038) (dec_false fact1040) (dec_false fact1044) (dec_true fact1045) (dec_false fact1039) (dec_false fact1046) (dec_false fact1047) (dec_true fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_true fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055) (dec_false fact1056) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1061) (dec_false fact1066) (dec_true fact1067)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow607 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1068, realises607⟩
-- 00000000000110010000001: closed-extension(open-extension(sum(spec-reals, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness608 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1069, fact1071, fact1073, fact1077, fact1070, fact1072, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1095, fact1096, fact1097, fact1093, fact1098, fact1099⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises608 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  Core.mk_realises 4233216 (dec_false fact1069) (dec_false fact1071) (dec_false fact1073) (dec_false fact1077) (dec_false fact1070) (dec_false fact1072) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_true fact1083) (dec_true fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_false fact1088) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1093) (dec_false fact1098) (dec_true fact1099)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow608 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1100, realises608⟩
-- 00000000100000000001001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness682 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1102, fact1103, fact1104, fact1105, fact1107, fact1109, fact1111, fact1113, fact1115, fact1117, fact1119, fact1121, fact1123, fact1125, fact1127, fact1128, fact1129, fact1130, fact1131, fact1134, fact1136, fact1138, fact1140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises682 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  Core.mk_realises 4718848 (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1107) (dec_false fact1109) (dec_false fact1111) (dec_false fact1113) (dec_true fact1115) (dec_false fact1117) (dec_false fact1119) (dec_false fact1121) (dec_false fact1123) (dec_false fact1125) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_true fact1134) (dec_false fact1136) (dec_false fact1138) (dec_true fact1140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow682 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1142, realises682⟩
-- 00001000100000000001001: closed-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness683 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises683 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  Core.mk_realises 4718864 (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_true fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_true fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_true fact1162) (dec_false fact1163) (dec_false fact1164) (dec_true fact1165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow683 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact1166, realises683⟩
-- 00000000100010000001001: open-extension(sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness693 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact1167, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises693 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  Core.mk_realises 4722944 (dec_false fact1167) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_true fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_true fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow693 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact1192, realises693⟩
-- 00001000100010000001001: closed-extension(open-extension(sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness694 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact1193, fact1194, fact1196, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1195, fact1212, fact1219, fact1220, fact1221, fact1217, fact1222, fact1223⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises694 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  Core.mk_realises 4722960 (dec_false fact1193) (dec_false fact1194) (dec_false fact1196) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_true fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_true fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1195) (dec_false fact1212) (dec_false fact1219) (dec_false fact1220) (dec_true fact1221) (dec_false fact1217) (dec_false fact1222) (dec_true fact1223)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow694 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact1224, realises694⟩
-- 00001000000000010001001: closed-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness705 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises705 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  Core.mk_realises 4751376 (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_true fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_true fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_false fact1245) (dec_false fact1246) (dec_true fact1247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow705 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1248, realises705⟩
-- 11111110000000010001001: sum(arens-space, irregular-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness713 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) := ⟨fact1253, fact1254, fact1256, fact1257, fact1259, fact1261, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1273, fact1274, fact1279, fact1280, fact1284, fact1285, fact1286, fact1288⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises713 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)) = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  Core.mk_realises 4751487 (dec_true fact1253) (dec_true fact1254) (dec_true fact1256) (dec_true fact1257) (dec_true fact1259) (dec_true fact1261) (dec_true fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_true fact1273) (dec_false fact1274) (dec_false fact1279) (dec_false fact1280) (dec_true fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1288)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow713 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)), inferInstance, fact1290, realises713⟩
-- 00000000100000010001001: sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness714 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1101, fact1291, fact1292, fact1293, fact1106, fact1108, fact1110, fact1112, fact1114, fact1116, fact1118, fact1120, fact1122, fact1124, fact1126, fact1294, fact1295, fact1296, fact1297, fact1133, fact1135, fact1137, fact1139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises714 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  Core.mk_realises 4751616 (dec_false fact1101) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1106) (dec_false fact1108) (dec_false fact1110) (dec_false fact1112) (dec_true fact1114) (dec_false fact1116) (dec_false fact1118) (dec_false fact1120) (dec_false fact1122) (dec_false fact1124) (dec_false fact1126) (dec_true fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_true fact1133) (dec_false fact1135) (dec_false fact1137) (dec_true fact1139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow714 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1141, realises714⟩
-- 00001000100000010001001: closed-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness715 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) := ⟨Shared01.fact119, Shared01.fact122, Shared01.fact107, Shared01.fact123, fact1298, Shared01.fact124, Shared01.fact117, Shared01.fact86, Shared01.fact113, Shared01.fact91, Shared01.fact93, Shared01.fact102, Shared01.fact97, Shared01.fact108, Shared01.fact101, Shared01.fact95, Shared01.fact110, Shared01.fact125, Shared01.fact104, fact1132, Shared01.fact105, Shared01.fact114, Shared01.fact92⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises715 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  Core.mk_realises 4751632 (dec_false Shared01.fact119) (dec_false Shared01.fact122) (dec_false Shared01.fact107) (dec_false Shared01.fact123) (dec_true fact1298) (dec_false Shared01.fact124) (dec_false Shared01.fact117) (dec_false Shared01.fact86) (dec_true Shared01.fact113) (dec_false Shared01.fact91) (dec_false Shared01.fact93) (dec_false Shared01.fact102) (dec_false Shared01.fact97) (dec_false Shared01.fact108) (dec_false Shared01.fact101) (dec_true Shared01.fact95) (dec_false Shared01.fact110) (dec_false Shared01.fact125) (dec_false Shared01.fact104) (dec_true fact1132) (dec_false Shared01.fact105) (dec_false Shared01.fact114) (dec_true Shared01.fact92)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow715 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared01.fact121, realises715⟩
-- 00001000000010010001001: closed-extension(open-extension(sum(rationals, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness718 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1299, fact1300, fact1302, fact1306, fact1307, fact1301, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1325, fact1326, fact1327, fact1323, fact1328, fact1329⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises718 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  Core.mk_realises 4755472 (dec_false fact1299) (dec_false fact1300) (dec_false fact1302) (dec_false fact1306) (dec_true fact1307) (dec_false fact1301) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_true fact1314) (dec_false fact1315) (dec_false fact1316) (dec_true fact1317) (dec_false fact1318) (dec_false fact1325) (dec_false fact1326) (dec_true fact1327) (dec_false fact1323) (dec_false fact1328) (dec_true fact1329)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow718 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1330, realises718⟩
-- 00000000100010010001001: open-extension(sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness726 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1331, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises726 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  Core.mk_realises 4755712 (dec_false fact1331) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_true fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352) (dec_false fact1353) (dec_false fact1354) (dec_true fact1355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow726 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1356, realises726⟩
-- 00001000100010010001001: closed-extension(open-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness727 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1357, fact1358, fact1360, fact1364, fact1365, fact1359, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1383, fact1384, fact1385, fact1381, fact1386, fact1387⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises727 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  Core.mk_realises 4755728 (dec_false fact1357) (dec_false fact1358) (dec_false fact1360) (dec_false fact1364) (dec_true fact1365) (dec_false fact1359) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_true fact1372) (dec_false fact1373) (dec_false fact1374) (dec_true fact1375) (dec_false fact1376) (dec_false fact1383) (dec_false fact1384) (dec_true fact1385) (dec_false fact1381) (dec_false fact1386) (dec_true fact1387)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow727 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1388, realises727⟩
-- 00000000000100000000101: closed-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness748 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises748 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  Core.mk_realises 5244928 (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_true fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_true fact1409) (dec_false fact1410) (dec_true fact1411)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow748 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1412, realises748⟩
-- 00000000000110000000101: closed-extension(open-extension(sum(long-ray, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness755 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1413, fact1415, fact1417, fact1421, fact1414, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1416, fact1432, fact1436, fact1437, fact1438, fact1439, fact1434, fact1440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises755 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  Core.mk_realises 5249024 (dec_false fact1413) (dec_false fact1415) (dec_false fact1417) (dec_false fact1421) (dec_false fact1414) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_true fact1428) (dec_true fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1416) (dec_false fact1432) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_true fact1439) (dec_false fact1434) (dec_true fact1440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow755 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1441, realises755⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1442, fact1445, fact1446, fact1447, fact1448, fact1450, fact1449, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1442) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_true fact1450) (dec_true fact1449) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_true fact1455) (dec_true fact1456) (dec_true fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_false fact1465) (dec_true fact1466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1467, realises773⟩
-- 00000000000100010000101: closed-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness817 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises817 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  Core.mk_realises 5277696 (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_true fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_true fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_true fact1488) (dec_false fact1489) (dec_true fact1490)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow817 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1491, realises817⟩
-- 00000000000110010000101: closed-extension(open-extension(sum(long-ray, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness824 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1492, fact1494, fact1496, fact1500, fact1493, fact1495, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1515, fact1516, fact1517, fact1518, fact1513, fact1519⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises824 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  Core.mk_realises 5281792 (dec_false fact1492) (dec_false fact1494) (dec_false fact1496) (dec_false fact1500) (dec_false fact1493) (dec_false fact1495) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_true fact1507) (dec_false fact1508) (dec_false fact1509) (dec_true fact1510) (dec_false fact1511) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_true fact1518) (dec_false fact1513) (dec_true fact1519)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow824 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1520, realises824⟩
-- 00001000000111010000101: closed-extension(sum(helly-space, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness839 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1521, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises839 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  Core.mk_realises 5290000 (dec_false fact1521) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_true fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_true fact1533) (dec_true fact1534) (dec_true fact1535) (dec_false fact1536) (dec_true fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_true fact1542) (dec_false fact1543) (dec_true fact1544)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow839 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1545, realises839⟩
-- 00001110000111010000101: sum(helly-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness841 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises841 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  Core.mk_realises 5290096 (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_true fact1550) (dec_true fact1551) (dec_true fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_true fact1558) (dec_true fact1559) (dec_false fact1560) (dec_true fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_true fact1566) (dec_false fact1567) (dec_true fact1568)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow841 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1569, realises841⟩
-- 00000000000100000000111: closed-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness895 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises895 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  Core.mk_realises 7342080 (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_true fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_true fact1590) (dec_true fact1591) (dec_true fact1592)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow895 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1593, realises895⟩
-- 00000000000110000000111: closed-extension(open-extension(product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness902 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1594, fact1596, fact1598, fact1602, fact1595, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1597, fact1613, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises902 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  Core.mk_realises 7346176 (dec_false fact1594) (dec_false fact1596) (dec_false fact1598) (dec_false fact1602) (dec_false fact1595) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_true fact1609) (dec_true fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1597) (dec_false fact1613) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_true fact1620) (dec_true fact1621)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow902 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1622, realises902⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨Shared03.fact422, Shared03.fact387, Shared03.fact370, Shared03.fact369, Shared03.fact392, Shared00.fact222, Shared03.fact383, Shared00.fact192, Shared00.fact220, Shared00.fact198, Shared00.fact197, Shared03.fact384, Shared03.fact410, Shared03.fact379, Shared03.fact380, Shared03.fact371, Shared03.fact411, Shared00.fact223, Shared00.fact215, Shared03.fact389, Shared03.fact401, Shared03.fact400, Shared00.fact199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true Shared03.fact422) (dec_true Shared03.fact387) (dec_true Shared03.fact370) (dec_true Shared03.fact369) (dec_true Shared03.fact392) (dec_true Shared00.fact222) (dec_true Shared03.fact383) (dec_false Shared00.fact192) (dec_false Shared00.fact220) (dec_false Shared00.fact198) (dec_false Shared00.fact197) (dec_false Shared03.fact384) (dec_false Shared03.fact410) (dec_false Shared03.fact379) (dec_false Shared03.fact380) (dec_true Shared03.fact371) (dec_false Shared03.fact411) (dec_false Shared00.fact223) (dec_false Shared00.fact215) (dec_false Shared03.fact389) (dec_true Shared03.fact401) (dec_true Shared03.fact400) (dec_true Shared00.fact199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, Shared03.fact425, realises957⟩
-- 00000000000100010000111: closed-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness958 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) := ⟨fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises958 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  Core.mk_realises 7374848 (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_true fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_true fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_true fact1643) (dec_true fact1644) (dec_true fact1645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow958 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact1646, realises958⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1647, fact1659, fact1661, fact1666, fact1667, fact1660, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1647) (dec_false fact1659) (dec_false fact1661) (dec_false fact1666) (dec_true fact1667) (dec_false fact1660) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_true fact1674) (dec_false fact1675) (dec_false fact1676) (dec_true fact1677) (dec_false fact1678) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_true fact1683) (dec_true fact1684) (dec_true fact1685)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1686, realises962⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact1687, fact1692, fact1700, fact1698, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1715, fact1716, fact1717, fact1693, fact1718, fact1719⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact1687) (dec_false fact1692) (dec_false fact1700) (dec_false fact1698) (dec_true fact1701) (dec_true fact1702) (dec_true fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_true fact1709) (dec_false fact1710) (dec_false fact1711) (dec_true fact1712) (dec_false fact1713) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_true fact1693) (dec_true fact1718) (dec_true fact1719)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact1720, realises964⟩
-- 00000000000110010000111: closed-extension(open-extension(hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness965 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1721, fact1723, fact1725, fact1729, fact1722, fact1724, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises965 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  Core.mk_realises 7378944 (dec_false fact1721) (dec_false fact1723) (dec_false fact1725) (dec_false fact1729) (dec_false fact1722) (dec_false fact1724) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_true fact1735) (dec_true fact1736) (dec_false fact1737) (dec_false fact1738) (dec_true fact1739) (dec_false fact1740) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_true fact1746) (dec_true fact1747) (dec_true fact1748)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow965 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1749, realises965⟩
-- 11111110000000010001111: irregular-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1064 : (TopologyByExample.TDSpace TopologyByExample.IrregularLattice) ∧ (T1Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.KCSpace TopologyByExample.IrregularLattice) ∧ (T2Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.DSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.SoberSpace TopologyByExample.IrregularLattice) ∧ (¬(AlexandrovDiscrete TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(CompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(LocallyCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(PrespectralSpace TopologyByExample.IrregularLattice)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice)) ∧ (¬(Finite TopologyByExample.IrregularLattice)) ∧ (Countable TopologyByExample.IrregularLattice) ∧ (FirstCountableTopology TopologyByExample.IrregularLattice) ∧ (SecondCountableTopology TopologyByExample.IrregularLattice) ∧ (BaireSpace TopologyByExample.IrregularLattice) := ⟨fact1252, fact1251, fact1255, fact1250, fact1258, fact1260, fact1262, fact1752, fact1753, fact1757, fact1756, fact1758, fact1761, fact1755, fact1762, fact1272, fact1763, fact1278, fact1764, fact1283, fact1765, fact1281, fact1287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1064 : Core.studyRow (TopologyByExample.IrregularLattice) = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  Core.mk_realises 7897215 (dec_true fact1252) (dec_true fact1251) (dec_true fact1255) (dec_true fact1250) (dec_true fact1258) (dec_true fact1260) (dec_true fact1262) (dec_false fact1752) (dec_false fact1753) (dec_false fact1757) (dec_false fact1756) (dec_false fact1758) (dec_false fact1761) (dec_false fact1755) (dec_false fact1762) (dec_true fact1272) (dec_false fact1763) (dec_false fact1278) (dec_false fact1764) (dec_true fact1283) (dec_true fact1765) (dec_true fact1281) (dec_true fact1287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1064 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IrregularLattice), inferInstance, fact1289, realises1064⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
