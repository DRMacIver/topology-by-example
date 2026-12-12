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
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp23 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp25 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp26 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp30 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp34 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp35 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp37 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp38 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp39 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp40 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp41 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp42 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp43 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp44 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp45 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp46 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp47 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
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
private noncomputable abbrev sp60 := (TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp61 := TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp63 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)
private noncomputable abbrev sp64 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (TopologyByExample.KTopology)
private noncomputable abbrev sp66 := (TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp67 := (ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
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
private theorem fact2 : ¬(TopologyByExample.TDSpace (sp60)) :=
  have _h3 : Nonempty TopologyByExample.Telophase := condition0
  have _h5 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic55 _ _ _ Shared02.fact127 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(T1Space (sp60)) :=
  have _h8 : Nonempty TopologyByExample.Telophase := condition0
  have _h9 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic55 _ _ _ Shared02.fact129 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h12 : Nonempty TopologyByExample.Telophase := condition0
  have _h13 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic59 _ _ _ Shared02.fact123 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(T2Space (sp60)) :=
  have _h16 : Nonempty TopologyByExample.Telophase := condition0
  have _h17 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic55 _ _ _ Shared02.fact130 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : TopologyByExample.DSpace (sp60) :=
  propLogic56 _ _ _ Shared03.fact807 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  have _h22 : Nonempty TopologyByExample.Telophase := condition0
  have _h23 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic77 _ _ _ _ _ Shared02.fact122 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  have _h26 : Nonempty TopologyByExample.Telophase := condition0
  have _h27 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic55 _ _ _ Shared02.fact126 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h30 : Nonempty TopologyByExample.Telophase := condition0
  have _h31 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic55 _ _ _ Shared02.fact109 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h34 : Nonempty TopologyByExample.Telophase := condition0
  have _h35 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic78 _ _ _ _ _ Shared03.fact816 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h38 : Nonempty TopologyByExample.Telophase := condition0
  have _h39 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic55 _ _ _ Shared02.fact113 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h42 : Nonempty TopologyByExample.Telophase := condition0
  have _h43 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic55 _ _ _ Shared02.fact112 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  have _h46 : Nonempty TopologyByExample.Telophase := condition0
  have _h47 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic55 _ _ _ Shared02.fact117 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact14 : ¬(CompactSpace (sp60)) :=
  have _h50 : Nonempty TopologyByExample.Telophase := condition0
  have _h51 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic55 _ _ _ Shared02.fact116 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact15 : ¬(LocallyCompactSpace (sp60)) :=
  have _h54 : Nonempty TopologyByExample.Telophase := condition0
  have _h55 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic59 _ _ _ Shared02.fact118 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact16 : ¬(PrespectralSpace (sp60)) :=
  have _h58 : Nonempty TopologyByExample.Telophase := condition0
  have _h59 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic55 _ _ _ Shared02.fact119 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h62 : Nonempty TopologyByExample.Telophase := condition0
  have _h63 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic58 _ _ _ _ _ Shared03.fact799 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact18 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h66 : Nonempty TopologyByExample.Telophase := condition0
  have _h67 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic55 _ _ _ Shared02.fact124 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h70 : Nonempty TopologyByExample.Telophase := condition0
  have _h71 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic55 _ _ _ Shared02.fact132 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact20 : ¬(Finite (sp60)) :=
  have _h74 : Nonempty TopologyByExample.Telophase := condition0
  have _h75 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic55 _ _ _ Shared02.fact121 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact21 : ¬(Countable (sp60)) :=
  have _h78 : Nonempty TopologyByExample.Telophase := condition0
  have _h79 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic60 _ _ _ Shared01.fact647 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact22 : ¬(FirstCountableTopology (sp60)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition0
  propLogic32 _ _ Shared02.fact108 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : ¬(SecondCountableTopology (sp60)) :=
  have _h85 : Nonempty TopologyByExample.Telophase := condition0
  propLogic32 _ _ Shared02.fact111 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(BaireSpace (sp60)) :=
  have _h88 : Nonempty TopologyByExample.Telophase := condition0
  have _h89 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic76 _ _ _ _ _ _ _ Shared02.fact114 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact25 : T0Space (sp60) :=
  propLogic56 _ _ _ Shared03.fact822 Shared02.fact128 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact26 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic65 _ _ _ Shared02.fact629 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact27 : ¬(T1Space (sp25)) :=
  propLogic65 _ _ _ Shared02.fact632 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic65 _ _ _ Shared01.fact760 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact29 : ¬(T2Space (sp25)) :=
  propLogic65 _ _ _ Shared01.fact766 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact30 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic65 _ _ _ Shared02.fact618 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic65 _ _ _ Shared02.fact626 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic65 _ _ _ Shared02.fact627 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact33 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic65 _ _ _ Shared02.fact963 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact34 : TopologyByExample.ScottTopologySpace (sp54) :=
  propLogic70 _ _ _ Shared02.fact125 Shared02.fact303 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact35 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic66 _ _ _ Shared02.fact987 fact34 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact36 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic65 _ _ _ Shared02.fact966 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact37 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact112 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact38 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic69 _ _ _ fact37 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact39 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact117 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact40 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic69 _ _ _ fact39 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact41 : ¬(CompactSpace (sp25)) :=
  propLogic65 _ _ _ Shared02.fact975 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact42 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact118 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact43 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic69 _ _ _ fact42 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact44 : ¬(PrespectralSpace (sp25)) :=
  propLogic65 _ _ _ Shared02.fact965 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact45 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic47 _ _ _ Shared03.fact705 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact46 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic69 _ _ _ fact45 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact47 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic65 _ _ _ Shared01.fact761 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact48 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic65 _ _ _ Shared01.fact767 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact49 : ¬(Finite (sp25)) :=
  propLogic65 _ _ _ Shared01.fact757 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact50 : ¬(Countable (sp25)) :=
  propLogic65 _ _ _ Shared02.fact962 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact51 : ¬(FirstCountableTopology (sp54)) :=
  propLogic44 _ _ _ Shared02.fact108 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact52 : ¬(FirstCountableTopology (sp25)) :=
  propLogic69 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact53 : ¬(SecondCountableTopology (sp54)) :=
  propLogic44 _ _ _ Shared02.fact111 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact54 : ¬(SecondCountableTopology (sp25)) :=
  propLogic69 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact55 : ¬(BaireSpace (sp25)) :=
  propLogic65 _ _ _ Shared02.fact610 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact56 : T0Space (sp54) :=
  propLogic70 _ _ _ Shared02.fact128 Shared03.fact727 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact57 : T0Space (sp25) :=
  propLogic66 _ _ _ Shared02.fact625 fact56 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact58 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic60 _ _ _ Shared02.fact127 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact59 : ¬(T1Space (sp43)) :=
  propLogic60 _ _ _ Shared02.fact129 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact60 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic60 _ _ _ Shared02.fact123 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact61 : ¬(T2Space (sp43)) :=
  propLogic60 _ _ _ Shared02.fact130 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact62 : TopologyByExample.DSpace (sp43) :=
  propLogic71 _ _ _ Shared02.fact120 Shared03.fact715 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic60 _ _ _ Shared02.fact122 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact64 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic60 _ _ _ Shared02.fact126 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact65 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic60 _ _ _ Shared02.fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact66 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic71 _ _ _ Shared02.fact125 Shared03.fact723 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic60 _ _ _ Shared02.fact113 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact68 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic60 _ _ _ Shared02.fact112 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact69 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic60 _ _ _ Shared02.fact117 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact70 : ¬(CompactSpace (sp43)) :=
  propLogic60 _ _ _ Shared02.fact116 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact71 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic60 _ _ _ Shared02.fact118 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact72 : ¬(PrespectralSpace (sp43)) :=
  propLogic60 _ _ _ Shared02.fact119 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact73 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic55 _ _ _ Shared03.fact706 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic60 _ _ _ Shared02.fact124 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic60 _ _ _ Shared02.fact132 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact76 : ¬(Finite (sp43)) :=
  propLogic60 _ _ _ Shared02.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact77 : ¬(Countable (sp43)) :=
  propLogic55 _ _ _ Shared03.fact713 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact78 : ¬(FirstCountableTopology (sp43)) :=
  propLogic60 _ _ _ Shared02.fact108 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact79 : ¬(SecondCountableTopology (sp43)) :=
  propLogic60 _ _ _ Shared02.fact111 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact80 : ¬(BaireSpace (sp43)) :=
  propLogic60 _ _ _ Shared02.fact114 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact81 : T0Space (sp43) :=
  propLogic71 _ _ _ Shared02.fact128 Shared03.fact728 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact82 : ¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_tdSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h208 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h208
private theorem fact84 : ¬(TopologyByExample.TDSpace (sp59)) :=
  have _h207 : Nonempty TopologyByExample.Telophase := condition0
  have _h209 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic55 _ _ _ fact82 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact85 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic55 _ _ _ fact84 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact86 : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_dSpace
private theorem fact87 : ¬(T1Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic3 _ _ fact86 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact88 : ¬(T1Space (sp59)) :=
  have _h216 : Nonempty TopologyByExample.Telophase := condition0
  have _h217 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic55 _ _ _ fact87 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact89 : ¬(T1Space (sp30)) :=
  propLogic55 _ _ _ fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact90 : T0Space TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instT0Space
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic21 _ _ _ fact90 fact86 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact92 : ¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact93 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h226 : Nonempty TopologyByExample.Telophase := condition0
  have _h227 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic59 _ _ _ fact92 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact94 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic55 _ _ _ fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact95 : ¬(T2Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact96 : ¬(T2Space (sp59)) :=
  have _h234 : Nonempty TopologyByExample.Telophase := condition0
  have _h235 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic55 _ _ _ fact95 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact97 : ¬(T2Space (sp30)) :=
  propLogic55 _ _ _ fact96 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact98 : ¬(TopologyByExample.DSpace (sp59)) :=
  have _h240 : Nonempty TopologyByExample.Telophase := condition0
  have _h241 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic55 _ _ _ fact86 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact99 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic55 _ _ _ fact98 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact100 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  have _h246 : Nonempty TopologyByExample.Telophase := condition0
  have _h247 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic77 _ _ _ _ _ fact91 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact101 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic55 _ _ _ fact100 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact102 : TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoreCompactSpace
private theorem fact103 : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
private theorem fact104 : ¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic5 _ _ _ fact102 fact103 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact105 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  have _h254 : Nonempty TopologyByExample.Telophase := condition0
  have _h255 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic55 _ _ _ fact104 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact106 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic55 _ _ _ fact105 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact107 : SecondCountableTopology TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
private theorem fact108 : ¬(Countable TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_countable
private theorem fact109 : ¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace) :=
  propLogic61 _ _ _ _ fact90 fact107 fact108 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact110 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h262 : Nonempty TopologyByExample.Telophase := condition0
  have _h263 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic55 _ _ _ fact109 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact111 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic55 _ _ _ fact110 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact112 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_scottTopologySpace
private theorem fact113 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h268 : Nonempty TopologyByExample.Telophase := condition0
  have _h269 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic77 _ _ _ _ _ fact112 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact114 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic55 _ _ _ fact113 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact115 : ¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact116 : ¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact117 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h278 : Nonempty TopologyByExample.Telophase := condition0
  have _h279 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic55 _ _ _ fact116 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact118 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic55 _ _ _ fact117 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact119 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h284 : Nonempty TopologyByExample.Telophase := condition0
  have _h285 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic55 _ _ _ fact115 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact120 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic55 _ _ _ fact119 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact121 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic56 _ _ _ Shared03.fact805 fact102 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact122 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic71 _ _ _ Shared03.fact649 fact121 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact123 : ¬(CompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_compactSpace
private theorem fact124 : ¬(CompactSpace (sp59)) :=
  have _h294 : Nonempty TopologyByExample.Telophase := condition0
  have _h295 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic55 _ _ _ fact123 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact125 : ¬(CompactSpace (sp30)) :=
  propLogic55 _ _ _ fact124 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact126 : ¬(LocallyCompactSpace (sp59)) :=
  have _h300 : Nonempty TopologyByExample.Telophase := condition0
  have _h301 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic59 _ _ _ fact103 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact127 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic55 _ _ _ fact126 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact128 : ¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact129 : ¬(PrespectralSpace (sp59)) :=
  have _h308 : Nonempty TopologyByExample.Telophase := condition0
  have _h309 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic55 _ _ _ fact128 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact130 : ¬(PrespectralSpace (sp30)) :=
  propLogic55 _ _ _ fact129 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact131 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h314 : Nonempty TopologyByExample.Telophase := condition0
  have _h315 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic58 _ _ _ _ _ Shared03.fact799 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact132 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic55 _ _ _ fact131 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact133 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact134 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h322 : Nonempty TopologyByExample.Telophase := condition0
  have _h323 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic55 _ _ _ fact133 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact135 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic55 _ _ _ fact134 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact136 : ¬(TotallySeparatedSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact137 : ¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic5 _ _ _ fact90 fact136 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact138 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h332 : Nonempty TopologyByExample.Telophase := condition0
  have _h333 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic55 _ _ _ fact137 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic55 _ _ _ fact138 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact140 : ¬(Finite TopologyByExample.HofmannLawsonSpace) :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact141 : ¬(Finite (sp59)) :=
  have _h340 : Nonempty TopologyByExample.Telophase := condition0
  have _h341 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic55 _ _ _ fact140 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact142 : ¬(Finite (sp30)) :=
  propLogic55 _ _ _ fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact143 : ¬(Countable (sp59)) :=
  have _h346 : Nonempty TopologyByExample.Telophase := condition0
  have _h347 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic55 _ _ _ fact108 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact144 : ¬(Countable (sp30)) :=
  propLogic55 _ _ _ fact143 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact145 : ¬(FirstCountableTopology (sp30)) :=
  propLogic60 _ _ _ Shared03.fact775 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact146 : ¬(SecondCountableTopology (sp30)) :=
  propLogic60 _ _ _ Shared02.fact466 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact147 : ¬(BaireSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_baireSpace
private theorem fact148 : ¬(BaireSpace (sp59)) :=
  have _h356 : Nonempty TopologyByExample.Telophase := condition0
  have _h357 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic76 _ _ _ _ _ _ _ fact147 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact149 : ¬(BaireSpace (sp30)) :=
  propLogic55 _ _ _ fact148 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact150 : T0Space (sp59) :=
  propLogic56 _ _ _ Shared03.fact822 fact90 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact151 : T0Space (sp30) :=
  propLogic71 _ _ _ Shared03.fact655 fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact152 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic35 _ _ fact2 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition153 : Nonempty (sp60) := by
  have h368 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h368
  have h369 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h369
  have h367 : Nonempty (sp60) := inferInstance
  exact h367
private theorem fact154 : ¬(T1Space (sp42)) :=
  have _h370 : Nonempty (sp60) := condition153
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact155 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h373 : Nonempty (sp60) := condition153
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact156 : ¬(T2Space (sp42)) :=
  have _h376 : Nonempty (sp60) := condition153
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact157 : TopologyByExample.DSpace (sp42) :=
  propLogic36 _ _ fact6 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact158 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic35 _ _ fact7 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact159 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic35 _ _ fact8 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact160 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic35 _ _ fact9 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact161 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic35 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact162 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic35 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact163 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic35 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact164 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic35 _ _ fact13 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact165 : CompactSpace (sp42) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact166 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic35 _ _ fact15 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact167 : ¬(PrespectralSpace (sp42)) :=
  propLogic35 _ _ fact16 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact168 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic35 _ _ fact17 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact169 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic35 _ _ fact18 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact170 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h405 : Nonempty (sp60) := condition153
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact171 : ¬(Finite (sp42)) :=
  propLogic35 _ _ fact20 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact172 : ¬(Countable (sp42)) :=
  propLogic35 _ _ fact21 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact173 : ¬(FirstCountableTopology (sp42)) :=
  propLogic35 _ _ fact22 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact174 : ¬(SecondCountableTopology (sp42)) :=
  propLogic35 _ _ fact23 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact175 : ¬(BaireSpace (sp42)) :=
  propLogic35 _ _ fact24 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact176 : T0Space (sp42) :=
  propLogic36 _ _ fact25 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact177 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic35 _ _ fact26 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition178 : Nonempty TopologyByExample.RealScottSpace := by
  have h423 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition179 : Nonempty (sp25) := by
  have h424 : Nonempty TopologyByExample.RealScottSpace := condition178
  let : Nonempty TopologyByExample.RealScottSpace := h424
  have h422 : Nonempty (sp25) := inferInstance
  exact h422
private theorem fact180 : ¬(T1Space (sp7)) :=
  have _h425 : Nonempty (sp25) := condition179
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact181 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h428 : Nonempty (sp25) := condition179
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact182 : ¬(T2Space (sp7)) :=
  have _h431 : Nonempty (sp25) := condition179
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact183 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic35 _ _ fact30 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact184 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic35 _ _ fact31 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact185 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic35 _ _ fact32 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact186 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic35 _ _ fact33 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact187 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic36 _ _ fact35 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact188 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic35 _ _ fact36 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact189 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic35 _ _ fact38 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact190 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic35 _ _ fact40 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact191 : CompactSpace (sp7) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact192 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic35 _ _ fact43 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact193 : ¬(PrespectralSpace (sp7)) :=
  propLogic35 _ _ fact44 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact194 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic35 _ _ fact46 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact195 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic35 _ _ fact47 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h460 : Nonempty (sp25) := condition179
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact197 : ¬(Finite (sp7)) :=
  propLogic35 _ _ fact49 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact198 : ¬(Countable (sp7)) :=
  propLogic35 _ _ fact50 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact199 : ¬(FirstCountableTopology (sp7)) :=
  propLogic35 _ _ fact52 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact200 : ¬(SecondCountableTopology (sp7)) :=
  propLogic35 _ _ fact54 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact201 : ¬(BaireSpace (sp7)) :=
  propLogic35 _ _ fact55 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact202 : T0Space (sp7) :=
  propLogic36 _ _ fact57 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact203 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic35 _ _ fact58 («conditional_rule.open-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition204 : Nonempty (sp43) := by
  have h478 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h478
  have h477 : Nonempty (sp43) := inferInstance
  exact h477
private theorem fact205 : ¬(T1Space (sp20)) :=
  have _h479 : Nonempty (sp43) := condition204
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact206 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h482 : Nonempty (sp43) := condition204
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact207 : ¬(T2Space (sp20)) :=
  have _h485 : Nonempty (sp43) := condition204
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact208 : TopologyByExample.DSpace (sp20) :=
  propLogic36 _ _ fact62 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact209 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic35 _ _ fact63 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact210 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic35 _ _ fact64 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact211 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic35 _ _ fact65 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact212 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic36 _ _ fact66 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact213 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic35 _ _ fact67 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact214 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic35 _ _ fact68 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact215 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic35 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact216 : CompactSpace (sp20) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact217 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic35 _ _ fact71 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact218 : ¬(PrespectralSpace (sp20)) :=
  propLogic35 _ _ fact72 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact219 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic35 _ _ fact73 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact220 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic35 _ _ fact74 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact221 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h514 : Nonempty (sp43) := condition204
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact222 : ¬(Finite (sp20)) :=
  propLogic35 _ _ fact76 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact223 : ¬(Countable (sp20)) :=
  propLogic35 _ _ fact77 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact224 : ¬(FirstCountableTopology (sp20)) :=
  propLogic35 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact225 : ¬(SecondCountableTopology (sp20)) :=
  propLogic35 _ _ fact79 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact226 : ¬(BaireSpace (sp20)) :=
  propLogic35 _ _ fact80 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact227 : T0Space (sp20) :=
  propLogic36 _ _ fact81 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact228 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic35 _ _ fact85 («conditional_rule.open-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition229 : Nonempty TopologyByExample.SpecRealSpace := by
  have h532 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition230 : Nonempty (sp30) := by
  have h533 : Nonempty TopologyByExample.SpecRealSpace := condition229
  let : Nonempty TopologyByExample.SpecRealSpace := h533
  have h531 : Nonempty (sp30) := inferInstance
  exact h531
private theorem fact231 : ¬(T1Space (sp13)) :=
  have _h534 : Nonempty (sp30) := condition230
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp30)))
private theorem fact232 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h537 : Nonempty (sp30) := condition230
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp30)))
private theorem fact233 : ¬(T2Space (sp13)) :=
  have _h540 : Nonempty (sp30) := condition230
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp30)))
private theorem fact234 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic35 _ _ fact99 («conditional_rule.open-extension-d-space» (X := (sp30)))
private theorem fact235 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic35 _ _ fact101 («conditional_rule.open-extension-well-filtered» (X := (sp30)))
private theorem fact236 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic35 _ _ fact106 («conditional_rule.open-extension-sober» (X := (sp30)))
private theorem fact237 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic35 _ _ fact111 («conditional_rule.open-extension-alexandrov» (X := (sp30)))
private theorem fact238 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic35 _ _ fact114 («conditional_rule.open-extension-scott» (X := (sp30)))
private theorem fact239 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic35 _ _ fact118 («conditional_rule.open-extension-b-space» (X := (sp30)))
private theorem fact240 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic35 _ _ fact120 («conditional_rule.open-extension-c-space» (X := (sp30)))
private theorem fact241 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic36 _ _ fact122 («conditional_rule.open-extension-core-compact» (X := (sp30)))
private theorem fact242 : CompactSpace (sp13) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp30)))
private theorem fact243 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic35 _ _ fact127 («conditional_rule.open-extension-locally-compact» (X := (sp30)))
private theorem fact244 : ¬(PrespectralSpace (sp13)) :=
  propLogic35 _ _ fact130 («conditional_rule.open-extension-compact-open-basis» (X := (sp30)))
private theorem fact245 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic35 _ _ fact132 («conditional_rule.open-extension-coherent» (X := (sp30)))
private theorem fact246 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic35 _ _ fact135 («conditional_rule.open-extension-noetherian» (X := (sp30)))
private theorem fact247 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h569 : Nonempty (sp30) := condition230
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact248 : ¬(Finite (sp13)) :=
  propLogic35 _ _ fact142 («conditional_rule.open-extension-finite» (X := (sp30)))
private theorem fact249 : ¬(Countable (sp13)) :=
  propLogic35 _ _ fact144 («conditional_rule.open-extension-countable» (X := (sp30)))
private theorem fact250 : ¬(FirstCountableTopology (sp13)) :=
  propLogic35 _ _ fact145 («conditional_rule.open-extension-first-countable» (X := (sp30)))
private theorem fact251 : ¬(SecondCountableTopology (sp13)) :=
  propLogic35 _ _ fact146 («conditional_rule.open-extension-second-countable» (X := (sp30)))
private theorem fact252 : ¬(BaireSpace (sp13)) :=
  propLogic35 _ _ fact149 («conditional_rule.open-extension-baire» (X := (sp30)))
private theorem fact253 : T0Space (sp13) :=
  propLogic36 _ _ fact151 («conditional_rule.open-extension-t0» (X := (sp30)))
private theorem fact254 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact127 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact255 : ¬(T1Space (sp52)) :=
  propLogic55 _ _ _ Shared02.fact129 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact256 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact123 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact257 : ¬(T2Space (sp52)) :=
  propLogic55 _ _ _ Shared02.fact130 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact258 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic60 _ _ _ Shared02.fact618 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact259 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact122 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact260 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact126 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact261 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic55 _ _ _ Shared02.fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact262 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic71 _ _ _ Shared02.fact987 Shared02.fact125 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact263 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact113 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact264 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact112 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact265 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact117 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact266 : ¬(CompactSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact116 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact267 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact118 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact268 : ¬(PrespectralSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact119 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact269 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic71 _ _ _ Shared02.fact971 Shared02.fact115 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact270 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact124 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact271 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact132 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact272 : ¬(Finite (sp52)) :=
  propLogic55 _ _ _ Shared02.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact273 : ¬(Countable (sp52)) :=
  propLogic60 _ _ _ Shared02.fact962 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact274 : ¬(FirstCountableTopology (sp52)) :=
  propLogic55 _ _ _ Shared02.fact108 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact275 : ¬(SecondCountableTopology (sp52)) :=
  propLogic55 _ _ _ Shared02.fact111 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact276 : ¬(BaireSpace (sp52)) :=
  propLogic55 _ _ _ Shared02.fact114 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact277 : T0Space (sp52) :=
  propLogic71 _ _ _ Shared02.fact625 Shared02.fact128 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact278 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic55 _ _ _ Shared02.fact127 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact279 : ¬(T1Space (sp34)) :=
  propLogic60 _ _ _ Shared03.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact280 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic60 _ _ _ Shared03.fact133 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact281 : ¬(T2Space (sp34)) :=
  propLogic60 _ _ _ Shared03.fact155 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact282 : TopologyByExample.DSpace (sp34) :=
  propLogic71 _ _ _ Shared03.fact121 Shared02.fact120 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact283 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic55 _ _ _ Shared02.fact122 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact284 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic55 _ _ _ Shared02.fact126 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact285 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic55 _ _ _ Shared02.fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact286 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic71 _ _ _ Shared03.fact138 Shared02.fact125 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact287 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic55 _ _ _ Shared02.fact113 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact288 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic55 _ _ _ Shared02.fact112 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact289 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic55 _ _ _ Shared02.fact117 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact290 : ¬(CompactSpace (sp34)) :=
  propLogic55 _ _ _ Shared02.fact116 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact291 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic55 _ _ _ Shared02.fact118 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact292 : ¬(PrespectralSpace (sp34)) :=
  propLogic55 _ _ _ Shared02.fact119 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact293 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic71 _ _ _ Shared03.fact106 Shared02.fact115 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact294 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic60 _ _ _ Shared03.fact122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact295 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic60 _ _ _ Shared03.fact166 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact296 : ¬(Finite (sp34)) :=
  propLogic60 _ _ _ Shared03.fact123 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact297 : ¬(Countable (sp34)) :=
  propLogic60 _ _ _ Shared03.fact120 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact298 : ¬(FirstCountableTopology (sp34)) :=
  propLogic55 _ _ _ Shared02.fact108 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact299 : ¬(SecondCountableTopology (sp34)) :=
  propLogic60 _ _ _ Shared03.fact140 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact300 : ¬(BaireSpace (sp34)) :=
  propLogic55 _ _ _ Shared02.fact114 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact301 : T0Space (sp34) :=
  propLogic71 _ _ _ Shared03.fact152 Shared02.fact128 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact302 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic55 _ _ _ fact82 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact303 : ¬(T1Space (sp55)) :=
  propLogic55 _ _ _ fact87 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact304 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic55 _ _ _ fact92 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact305 : ¬(T2Space (sp55)) :=
  propLogic55 _ _ _ fact95 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact306 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic55 _ _ _ fact86 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact307 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic55 _ _ _ fact91 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact308 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic55 _ _ _ fact104 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact309 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic55 _ _ _ fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact310 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic55 _ _ _ fact112 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact311 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic55 _ _ _ fact116 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact312 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic55 _ _ _ fact115 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact313 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic71 _ _ _ Shared03.fact649 fact102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact314 : ¬(CompactSpace (sp55)) :=
  propLogic55 _ _ _ fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact315 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic55 _ _ _ fact103 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact316 : ¬(PrespectralSpace (sp55)) :=
  propLogic55 _ _ _ fact128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact317 : TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoherentSpace
private theorem fact318 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic71 _ _ _ Shared00.fact782 fact317 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact319 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic55 _ _ _ fact133 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact320 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic55 _ _ _ fact137 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact321 : ¬(Finite (sp55)) :=
  propLogic55 _ _ _ fact140 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact322 : ¬(Countable (sp55)) :=
  propLogic55 _ _ _ fact108 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact323 : ¬(FirstCountableTopology (sp55)) :=
  propLogic60 _ _ _ Shared03.fact775 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact324 : ¬(SecondCountableTopology (sp55)) :=
  propLogic60 _ _ _ Shared02.fact466 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact325 : ¬(BaireSpace (sp55)) :=
  propLogic55 _ _ _ fact147 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact326 : T0Space (sp55) :=
  propLogic71 _ _ _ Shared03.fact655 fact90 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact327 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic35 _ _ fact254 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition328 : Nonempty (sp52) := by
  have h731 : Nonempty TopologyByExample.RealScottSpace := condition178
  let : Nonempty TopologyByExample.RealScottSpace := h731
  have h730 : Nonempty (sp52) := inferInstance
  exact h730
private theorem fact329 : ¬(T1Space (sp29)) :=
  have _h732 : Nonempty (sp52) := condition328
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact330 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h735 : Nonempty (sp52) := condition328
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact331 : ¬(T2Space (sp29)) :=
  have _h738 : Nonempty (sp52) := condition328
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact332 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic35 _ _ fact258 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact333 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic35 _ _ fact259 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact334 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic35 _ _ fact260 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact335 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic35 _ _ fact261 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact336 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic36 _ _ fact262 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact337 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic35 _ _ fact263 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact338 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic35 _ _ fact264 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact339 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic35 _ _ fact265 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact340 : CompactSpace (sp29) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact341 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic35 _ _ fact267 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact342 : ¬(PrespectralSpace (sp29)) :=
  propLogic35 _ _ fact268 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact343 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic36 _ _ fact269 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact344 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic35 _ _ fact270 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact345 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h767 : Nonempty (sp52) := condition328
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact346 : ¬(Finite (sp29)) :=
  propLogic35 _ _ fact272 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact347 : ¬(Countable (sp29)) :=
  propLogic35 _ _ fact273 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact348 : ¬(FirstCountableTopology (sp29)) :=
  propLogic35 _ _ fact274 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact349 : ¬(SecondCountableTopology (sp29)) :=
  propLogic35 _ _ fact275 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact350 : ¬(BaireSpace (sp29)) :=
  propLogic35 _ _ fact276 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact351 : T0Space (sp29) :=
  propLogic36 _ _ fact277 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact352 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic35 _ _ fact278 («conditional_rule.open-extension-t-d» (X := (sp34)))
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
private theorem condition355 : Nonempty (sp34) := by
  have h788 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition354
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h788
  have h784 : Nonempty (sp34) := inferInstance
  exact h784
private theorem fact356 : ¬(T1Space (sp16)) :=
  have _h789 : Nonempty (sp34) := condition355
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact357 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h792 : Nonempty (sp34) := condition355
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact358 : ¬(T2Space (sp16)) :=
  have _h795 : Nonempty (sp34) := condition355
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact359 : TopologyByExample.DSpace (sp16) :=
  propLogic36 _ _ fact282 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact360 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic35 _ _ fact283 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact361 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic35 _ _ fact284 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact362 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic35 _ _ fact285 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact363 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic36 _ _ fact286 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact364 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic35 _ _ fact287 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact365 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic35 _ _ fact288 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact366 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic35 _ _ fact289 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact367 : CompactSpace (sp16) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact368 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic35 _ _ fact291 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact369 : ¬(PrespectralSpace (sp16)) :=
  propLogic35 _ _ fact292 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact370 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic36 _ _ fact293 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact371 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic35 _ _ fact294 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact372 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h824 : Nonempty (sp34) := condition355
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact373 : ¬(Finite (sp16)) :=
  propLogic35 _ _ fact296 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact374 : ¬(Countable (sp16)) :=
  propLogic35 _ _ fact297 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact375 : ¬(FirstCountableTopology (sp16)) :=
  propLogic35 _ _ fact298 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact376 : ¬(SecondCountableTopology (sp16)) :=
  propLogic35 _ _ fact299 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact377 : ¬(BaireSpace (sp16)) :=
  propLogic35 _ _ fact300 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact378 : T0Space (sp16) :=
  propLogic36 _ _ fact301 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact379 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic35 _ _ fact302 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition380 : Nonempty (sp55) := by
  have h842 : Nonempty TopologyByExample.SpecRealSpace := condition229
  let : Nonempty TopologyByExample.SpecRealSpace := h842
  have h841 : Nonempty (sp55) := inferInstance
  exact h841
private theorem fact381 : ¬(T1Space (sp33)) :=
  have _h843 : Nonempty (sp55) := condition380
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact382 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h846 : Nonempty (sp55) := condition380
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact383 : ¬(T2Space (sp33)) :=
  have _h849 : Nonempty (sp55) := condition380
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact384 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic35 _ _ fact306 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact385 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic35 _ _ fact307 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact386 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic35 _ _ fact308 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact387 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic35 _ _ fact309 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact388 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic35 _ _ fact310 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact389 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic35 _ _ fact311 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact390 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic35 _ _ fact312 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact391 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic36 _ _ fact313 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact392 : CompactSpace (sp33) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact393 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic35 _ _ fact315 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact394 : ¬(PrespectralSpace (sp33)) :=
  propLogic35 _ _ fact316 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact395 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic36 _ _ fact318 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact396 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic35 _ _ fact319 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact397 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h878 : Nonempty (sp55) := condition380
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact398 : ¬(Finite (sp33)) :=
  propLogic35 _ _ fact321 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact399 : ¬(Countable (sp33)) :=
  propLogic35 _ _ fact322 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact400 : ¬(FirstCountableTopology (sp33)) :=
  propLogic35 _ _ fact323 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact401 : ¬(SecondCountableTopology (sp33)) :=
  propLogic35 _ _ fact324 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact402 : ¬(BaireSpace (sp33)) :=
  propLogic35 _ _ fact325 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact403 : T0Space (sp33) :=
  propLogic36 _ _ fact326 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact404 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic60 _ _ _ Shared02.fact127 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact405 : ¬(T1Space (sp26)) :=
  propLogic60 _ _ _ Shared02.fact129 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact406 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic60 _ _ _ Shared02.fact123 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact407 : ¬(T2Space (sp26)) :=
  propLogic60 _ _ _ Shared02.fact130 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact408 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic55 _ _ _ Shared01.fact1028 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact409 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic60 _ _ _ Shared02.fact122 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact410 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic60 _ _ _ Shared02.fact126 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact411 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic60 _ _ _ Shared02.fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact412 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic71 _ _ _ Shared02.fact125 Shared01.fact1031 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact413 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic60 _ _ _ Shared02.fact113 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact414 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic60 _ _ _ Shared02.fact112 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic60 _ _ _ Shared02.fact117 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact416 : ¬(CompactSpace (sp26)) :=
  propLogic60 _ _ _ Shared02.fact116 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact417 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic60 _ _ _ Shared02.fact118 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact418 : ¬(PrespectralSpace (sp26)) :=
  propLogic60 _ _ _ Shared02.fact119 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact419 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic55 _ _ _ Shared01.fact1025 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact420 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic60 _ _ _ Shared02.fact124 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact421 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic60 _ _ _ Shared02.fact132 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact422 : ¬(Finite (sp26)) :=
  propLogic60 _ _ _ Shared02.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact423 : Countable (sp26) :=
  propLogic71 _ _ _ Shared02.fact110 Shared01.fact1027 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact424 : ¬(FirstCountableTopology (sp26)) :=
  propLogic60 _ _ _ Shared02.fact108 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact425 : ¬(SecondCountableTopology (sp26)) :=
  propLogic60 _ _ _ Shared02.fact111 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact426 : ¬(BaireSpace (sp26)) :=
  propLogic60 _ _ _ Shared02.fact114 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact427 : T0Space (sp26) :=
  propLogic71 _ _ _ Shared02.fact128 Shared01.fact1032 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact428 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact127 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact429 : ¬(T1Space (sp54)) :=
  propLogic44 _ _ _ Shared02.fact129 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact430 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact123 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact431 : ¬(T2Space (sp54)) :=
  propLogic44 _ _ _ Shared02.fact130 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact432 : TopologyByExample.DSpace (sp54) :=
  propLogic70 _ _ _ Shared02.fact120 Shared03.fact714 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact433 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact122 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact434 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact126 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact435 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic44 _ _ _ Shared02.fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact436 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact113 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact437 : ¬(CompactSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact116 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact438 : ¬(PrespectralSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact119 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact439 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact124 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact440 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact132 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact441 : ¬(Finite (sp54)) :=
  propLogic44 _ _ _ Shared02.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact442 : Countable (sp54) :=
  propLogic70 _ _ _ Shared02.fact110 Shared03.fact729 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact443 : ¬(BaireSpace (sp54)) :=
  propLogic44 _ _ _ Shared02.fact114 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact444 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic35 _ _ fact404 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition445 : Nonempty (sp26) := by
  have h976 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h976
  have h975 : Nonempty (sp26) := inferInstance
  exact h975
private theorem fact446 : ¬(T1Space (sp8)) :=
  have _h977 : Nonempty (sp26) := condition445
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact447 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h980 : Nonempty (sp26) := condition445
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact448 : ¬(T2Space (sp8)) :=
  have _h983 : Nonempty (sp26) := condition445
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact449 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic35 _ _ fact408 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact450 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic35 _ _ fact409 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact451 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic35 _ _ fact410 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact452 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic35 _ _ fact411 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact453 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic36 _ _ fact412 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact454 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic35 _ _ fact413 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact455 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic35 _ _ fact414 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact456 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic35 _ _ fact415 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact457 : CompactSpace (sp8) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact458 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic35 _ _ fact417 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact459 : ¬(PrespectralSpace (sp8)) :=
  propLogic35 _ _ fact418 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact460 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic35 _ _ fact419 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact461 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic35 _ _ fact420 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact462 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1012 : Nonempty (sp26) := condition445
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact463 : ¬(Finite (sp8)) :=
  propLogic35 _ _ fact422 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact464 : Countable (sp8) :=
  propLogic36 _ _ fact423 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact465 : ¬(FirstCountableTopology (sp8)) :=
  propLogic35 _ _ fact424 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact466 : ¬(SecondCountableTopology (sp8)) :=
  propLogic35 _ _ fact425 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact467 : ¬(BaireSpace (sp8)) :=
  propLogic35 _ _ fact426 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact468 : T0Space (sp8) :=
  propLogic36 _ _ fact427 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact469 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic35 _ _ fact428 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition470 : Nonempty (sp54) := by
  have h1030 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1030
  have h1029 : Nonempty (sp54) := inferInstance
  exact h1029
private theorem fact471 : ¬(T1Space (sp32)) :=
  have _h1031 : Nonempty (sp54) := condition470
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact472 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h1034 : Nonempty (sp54) := condition470
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact473 : ¬(T2Space (sp32)) :=
  have _h1037 : Nonempty (sp54) := condition470
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact474 : TopologyByExample.DSpace (sp32) :=
  propLogic36 _ _ fact432 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact475 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic35 _ _ fact433 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact476 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic35 _ _ fact434 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact477 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic35 _ _ fact435 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact478 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic36 _ _ fact34 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact479 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic35 _ _ fact436 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact480 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic35 _ _ fact37 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact481 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic35 _ _ fact39 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact482 : CompactSpace (sp32) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact483 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic35 _ _ fact42 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact484 : ¬(PrespectralSpace (sp32)) :=
  propLogic35 _ _ fact438 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact485 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic35 _ _ fact45 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact486 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic35 _ _ fact439 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact487 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h1066 : Nonempty (sp54) := condition470
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact488 : ¬(Finite (sp32)) :=
  propLogic35 _ _ fact441 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact489 : Countable (sp32) :=
  propLogic36 _ _ fact442 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact490 : ¬(FirstCountableTopology (sp32)) :=
  propLogic35 _ _ fact51 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact491 : ¬(SecondCountableTopology (sp32)) :=
  propLogic35 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact492 : ¬(BaireSpace (sp32)) :=
  propLogic35 _ _ fact443 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact493 : T0Space (sp32) :=
  propLogic36 _ _ fact56 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact494 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic55 _ _ _ Shared02.fact127 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact495 : ¬(T1Space (sp67)) :=
  propLogic55 _ _ _ Shared02.fact129 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact496 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic55 _ _ _ Shared02.fact123 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact497 : ¬(T2Space (sp67)) :=
  propLogic55 _ _ _ Shared02.fact130 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact498 : TopologyByExample.DSpace (sp67) :=
  propLogic71 _ _ _ Shared01.fact734 Shared02.fact120 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact499 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic55 _ _ _ Shared02.fact122 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact500 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic55 _ _ _ Shared02.fact126 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact501 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic55 _ _ _ Shared02.fact109 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact502 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic60 _ _ _ Shared01.fact739 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact503 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic55 _ _ _ Shared02.fact113 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact504 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic55 _ _ _ Shared02.fact112 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact505 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic55 _ _ _ Shared02.fact117 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact506 : ¬(CompactSpace (sp67)) :=
  propLogic55 _ _ _ Shared02.fact116 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact507 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic55 _ _ _ Shared02.fact118 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact508 : ¬(PrespectralSpace (sp67)) :=
  propLogic55 _ _ _ Shared02.fact119 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact509 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic71 _ _ _ Shared01.fact722 Shared02.fact115 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact510 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic55 _ _ _ Shared02.fact124 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact511 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic55 _ _ _ Shared02.fact132 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact512 : ¬(Finite (sp67)) :=
  propLogic55 _ _ _ Shared02.fact121 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact513 : Countable (sp67) :=
  propLogic71 _ _ _ Shared02.fact678 Shared02.fact110 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact514 : ¬(FirstCountableTopology (sp67)) :=
  propLogic55 _ _ _ Shared02.fact108 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact515 : ¬(SecondCountableTopology (sp67)) :=
  propLogic55 _ _ _ Shared02.fact111 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact516 : ¬(BaireSpace (sp67)) :=
  propLogic55 _ _ _ Shared02.fact114 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact517 : T0Space (sp67) :=
  propLogic71 _ _ _ Shared01.fact741 Shared02.fact128 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact518 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact127 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact519 : ¬(T1Space (sp53)) :=
  propLogic44 _ _ _ Shared02.fact129 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact520 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact123 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact521 : ¬(T2Space (sp53)) :=
  propLogic44 _ _ _ Shared02.fact130 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact522 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic47 _ _ _ Shared03.fact477 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact523 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact122 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact524 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact126 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact525 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic44 _ _ _ Shared02.fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact526 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic70 _ _ _ Shared02.fact125 Shared03.fact944 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact527 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact113 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact528 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact112 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact529 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact117 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact530 : ¬(CompactSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact116 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact531 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact118 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact532 : ¬(PrespectralSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact119 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact533 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic70 _ _ _ Shared02.fact115 Shared03.fact933 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact534 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact124 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact535 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact132 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact536 : ¬(Finite (sp53)) :=
  propLogic44 _ _ _ Shared02.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact537 : Countable (sp53) :=
  propLogic70 _ _ _ Shared02.fact110 Shared03.fact487 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact538 : ¬(FirstCountableTopology (sp53)) :=
  propLogic44 _ _ _ Shared02.fact108 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact539 : ¬(SecondCountableTopology (sp53)) :=
  propLogic44 _ _ _ Shared02.fact111 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact540 : ¬(BaireSpace (sp53)) :=
  propLogic44 _ _ _ Shared02.fact114 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact541 : T0Space (sp53) :=
  propLogic70 _ _ _ Shared02.fact128 Shared03.fact490 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact542 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic35 _ _ fact494 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition543 : Nonempty ℚ := by
  have h1180 : Nonempty ℚ := inferInstance
  exact h1180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition544 : Nonempty (sp67) := by
  have h1181 : Nonempty ℚ := condition543
  let : Nonempty ℚ := h1181
  have h1179 : Nonempty (sp67) := inferInstance
  exact h1179
private theorem fact545 : ¬(T1Space (sp51)) :=
  have _h1182 : Nonempty (sp67) := condition544
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact546 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1185 : Nonempty (sp67) := condition544
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact547 : ¬(T2Space (sp51)) :=
  have _h1188 : Nonempty (sp67) := condition544
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact548 : TopologyByExample.DSpace (sp51) :=
  propLogic36 _ _ fact498 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact549 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic35 _ _ fact499 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact550 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic35 _ _ fact500 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact551 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic35 _ _ fact501 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact552 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic35 _ _ fact502 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact553 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic35 _ _ fact503 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact554 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic35 _ _ fact504 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact555 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic35 _ _ fact505 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact556 : CompactSpace (sp51) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact557 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic35 _ _ fact507 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact558 : ¬(PrespectralSpace (sp51)) :=
  propLogic35 _ _ fact508 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact559 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic36 _ _ fact509 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact560 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic35 _ _ fact510 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact561 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1217 : Nonempty (sp67) := condition544
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact562 : ¬(Finite (sp51)) :=
  propLogic35 _ _ fact512 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact563 : Countable (sp51) :=
  propLogic36 _ _ fact513 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact564 : ¬(FirstCountableTopology (sp51)) :=
  propLogic35 _ _ fact514 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact565 : ¬(SecondCountableTopology (sp51)) :=
  propLogic35 _ _ fact515 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact566 : ¬(BaireSpace (sp51)) :=
  propLogic35 _ _ fact516 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact567 : T0Space (sp51) :=
  propLogic36 _ _ fact517 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact568 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic35 _ _ fact518 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition569 : Nonempty (sp53) := by
  have h1235 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1235
  have h1234 : Nonempty (sp53) := inferInstance
  exact h1234
private theorem fact570 : ¬(T1Space (sp31)) :=
  have _h1236 : Nonempty (sp53) := condition569
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact571 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h1239 : Nonempty (sp53) := condition569
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact572 : ¬(T2Space (sp31)) :=
  have _h1242 : Nonempty (sp53) := condition569
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact573 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic35 _ _ fact522 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact574 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic35 _ _ fact523 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact575 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic35 _ _ fact524 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact576 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic35 _ _ fact525 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact577 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic36 _ _ fact526 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact578 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic35 _ _ fact527 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact579 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic35 _ _ fact528 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact580 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic35 _ _ fact529 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact581 : CompactSpace (sp31) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact582 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic35 _ _ fact531 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact583 : ¬(PrespectralSpace (sp31)) :=
  propLogic35 _ _ fact532 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact584 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic36 _ _ fact533 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact585 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic35 _ _ fact534 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact586 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h1271 : Nonempty (sp53) := condition569
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact587 : ¬(Finite (sp31)) :=
  propLogic35 _ _ fact536 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact588 : Countable (sp31) :=
  propLogic36 _ _ fact537 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact589 : ¬(FirstCountableTopology (sp31)) :=
  propLogic35 _ _ fact538 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact590 : ¬(SecondCountableTopology (sp31)) :=
  propLogic35 _ _ fact539 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact591 : ¬(BaireSpace (sp31)) :=
  propLogic35 _ _ fact540 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact592 : T0Space (sp31) :=
  propLogic36 _ _ fact541 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact593 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic35 _ _ Shared02.fact127 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact594 : ¬(T1Space (sp62)) :=
  have _h1288 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact595 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1291 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact596 : ¬(T2Space (sp62)) :=
  have _h1294 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact597 : TopologyByExample.DSpace (sp62) :=
  propLogic36 _ _ Shared02.fact120 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact598 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic35 _ _ Shared02.fact122 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact599 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic35 _ _ Shared02.fact126 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact600 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic35 _ _ Shared02.fact109 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact601 : TopologyByExample.ScottTopologySpace (sp62) :=
  propLogic36 _ _ Shared02.fact125 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact602 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic35 _ _ Shared02.fact113 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact603 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic35 _ _ Shared02.fact112 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact604 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic35 _ _ Shared02.fact117 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact605 : CompactSpace (sp62) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact606 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic35 _ _ Shared02.fact118 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact607 : ¬(PrespectralSpace (sp62)) :=
  propLogic35 _ _ Shared02.fact119 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact608 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic36 _ _ Shared02.fact115 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact609 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic35 _ _ Shared02.fact124 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact610 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h1323 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact611 : ¬(Finite (sp62)) :=
  propLogic35 _ _ Shared02.fact121 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact612 : Countable (sp62) :=
  propLogic36 _ _ Shared02.fact110 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact613 : ¬(FirstCountableTopology (sp62)) :=
  propLogic35 _ _ Shared02.fact108 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact614 : ¬(SecondCountableTopology (sp62)) :=
  propLogic35 _ _ Shared02.fact111 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact615 : ¬(BaireSpace (sp62)) :=
  propLogic35 _ _ Shared02.fact114 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact616 : T0Space (sp62) :=
  propLogic36 _ _ Shared02.fact128 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact617 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic55 _ _ _ fact84 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact618 : ¬(T1Space (sp44)) :=
  propLogic55 _ _ _ fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact619 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic55 _ _ _ fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact620 : ¬(T2Space (sp44)) :=
  propLogic55 _ _ _ fact96 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact621 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic55 _ _ _ fact98 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact622 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic55 _ _ _ fact100 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact623 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic55 _ _ _ fact105 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact624 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic60 _ _ _ Shared02.fact139 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact625 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic60 _ _ _ Shared02.fact165 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact626 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic60 _ _ _ Shared02.fact146 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact627 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic60 _ _ _ Shared02.fact153 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact628 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic71 _ _ _ Shared02.fact157 fact121 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact629 : ¬(CompactSpace (sp44)) :=
  propLogic60 _ _ _ Shared02.fact155 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact630 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic55 _ _ _ fact126 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact631 : ¬(PrespectralSpace (sp44)) :=
  propLogic60 _ _ _ Shared02.fact145 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact632 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic55 _ _ _ fact131 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact633 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic60 _ _ _ Shared02.fact164 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact634 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic60 _ _ _ Shared02.fact144 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact635 : ¬(Finite (sp44)) :=
  propLogic60 _ _ _ Shared02.fact162 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact636 : ¬(Countable (sp44)) :=
  propLogic60 _ _ _ Shared02.fact160 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact637 : FirstCountableTopology TopologyByExample.HofmannLawsonSpace :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact638 : FirstCountableTopology (sp59) :=
  propLogic56 _ _ _ Shared03.fact810 fact637 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact639 : FirstCountableTopology (sp44) :=
  propLogic71 _ _ _ Shared02.fact163 fact638 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact640 : ¬(SecondCountableTopology (sp44)) :=
  propLogic60 _ _ _ Shared02.fact166 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact641 : ¬(BaireSpace (sp44)) :=
  propLogic55 _ _ _ fact148 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact642 : T0Space (sp44) :=
  propLogic71 _ _ _ Shared02.fact168 fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (sp59)))
private theorem fact643 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic35 _ _ fact617 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition644 : Nonempty TopologyByExample.LongRay := by
  have h1393 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition645 : Nonempty (sp44) := by
  have h1394 : Nonempty TopologyByExample.LongRay := condition644
  let : Nonempty TopologyByExample.LongRay := h1394
  have h1392 : Nonempty (sp44) := inferInstance
  exact h1392
private theorem fact646 : ¬(T1Space (sp21)) :=
  have _h1395 : Nonempty (sp44) := condition645
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact647 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1398 : Nonempty (sp44) := condition645
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact648 : ¬(T2Space (sp21)) :=
  have _h1401 : Nonempty (sp44) := condition645
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact649 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic35 _ _ fact621 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact650 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic35 _ _ fact622 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact651 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic35 _ _ fact623 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact652 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic35 _ _ fact624 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact653 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic35 _ _ fact625 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact654 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic35 _ _ fact626 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact655 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic35 _ _ fact627 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact656 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic36 _ _ fact628 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact657 : CompactSpace (sp21) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact658 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic35 _ _ fact630 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact659 : ¬(PrespectralSpace (sp21)) :=
  propLogic35 _ _ fact631 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact660 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic35 _ _ fact632 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact661 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic35 _ _ fact633 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact662 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1430 : Nonempty (sp44) := condition645
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact663 : ¬(Finite (sp21)) :=
  propLogic35 _ _ fact635 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact664 : ¬(Countable (sp21)) :=
  propLogic35 _ _ fact636 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact665 : FirstCountableTopology (sp21) :=
  propLogic36 _ _ fact639 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact666 : ¬(SecondCountableTopology (sp21)) :=
  propLogic35 _ _ fact640 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact667 : ¬(BaireSpace (sp21)) :=
  propLogic35 _ _ fact641 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact668 : T0Space (sp21) :=
  propLogic36 _ _ fact642 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact669 : TopologyByExample.TDSpace (sp39) :=
  propLogic66 _ _ _ Shared02.fact80 Shared03.fact609 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact670 : ¬(T1Space (sp39)) :=
  propLogic69 _ _ _ Shared03.fact612 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact671 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic69 _ _ _ Shared03.fact601 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact672 : ¬(T2Space (sp39)) :=
  propLogic69 _ _ _ Shared03.fact614 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact673 : TopologyByExample.DSpace (sp39) :=
  propLogic66 _ _ _ Shared02.fact99 Shared03.fact594 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact674 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic69 _ _ _ Shared03.fact615 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact675 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic69 _ _ _ Shared03.fact608 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact676 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic65 _ _ _ Shared02.fact79 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact677 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic65 _ _ _ Shared02.fact105 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact678 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic65 _ _ _ Shared02.fact82 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact679 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic65 _ _ _ Shared02.fact81 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact680 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic66 _ _ _ Shared02.fact98 Shared03.fact591 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact681 : CompactSpace (sp39) :=
  propLogic66 _ _ _ Shared02.fact83 Shared03.fact585 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact682 : LocallyCompactSpace (sp39) :=
  propLogic66 _ _ _ Shared02.fact97 Shared03.fact602 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact683 : ¬(PrespectralSpace (sp39)) :=
  propLogic65 _ _ _ Shared02.fact96 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact684 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic69 _ _ _ Shared03.fact583 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact685 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic65 _ _ _ Shared02.fact104 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact686 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic65 _ _ _ Shared02.fact95 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact687 : ¬(Finite (sp39)) :=
  propLogic65 _ _ _ Shared02.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact688 : ¬(Countable (sp39)) :=
  propLogic65 _ _ _ Shared02.fact77 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact689 : FirstCountableTopology (sp39) :=
  propLogic66 _ _ _ Shared02.fact102 Shared03.fact599 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact690 : ¬(SecondCountableTopology (sp39)) :=
  propLogic65 _ _ _ Shared02.fact100 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact691 : ¬(BaireSpace (sp39)) :=
  propLogic69 _ _ _ Shared03.fact581 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact692 : T0Space (sp39) :=
  propLogic66 _ _ _ Shared02.fact106 Shared03.fact610 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact693 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic55 _ _ _ fact82 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact694 : ¬(T1Space (sp64)) :=
  propLogic55 _ _ _ fact87 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact695 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic55 _ _ _ fact92 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact696 : ¬(T2Space (sp64)) :=
  propLogic55 _ _ _ fact95 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact697 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic55 _ _ _ fact86 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact698 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic55 _ _ _ fact91 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact699 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic55 _ _ _ fact104 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact700 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic55 _ _ _ fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact701 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic55 _ _ _ fact112 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact702 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic55 _ _ _ fact116 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact703 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic55 _ _ _ fact115 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact704 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic71 _ _ _ Shared02.fact157 fact102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact705 : ¬(CompactSpace (sp64)) :=
  propLogic55 _ _ _ fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact706 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic55 _ _ _ fact103 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact707 : ¬(PrespectralSpace (sp64)) :=
  propLogic55 _ _ _ fact128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact708 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic71 _ _ _ Shared02.fact154 fact317 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact709 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic55 _ _ _ fact133 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact710 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic55 _ _ _ fact137 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact711 : ¬(Finite (sp64)) :=
  propLogic55 _ _ _ fact140 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact712 : ¬(Countable (sp64)) :=
  propLogic55 _ _ _ fact108 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact713 : FirstCountableTopology (sp64) :=
  propLogic71 _ _ _ Shared02.fact163 fact637 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact714 : ¬(SecondCountableTopology (sp64)) :=
  propLogic60 _ _ _ Shared02.fact166 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact715 : ¬(BaireSpace (sp64)) :=
  propLogic55 _ _ _ fact147 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact716 : T0Space (sp64) :=
  propLogic71 _ _ _ Shared02.fact168 fact90 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact717 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic35 _ _ fact693 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition718 : Nonempty (sp64) := by
  have h1544 : Nonempty TopologyByExample.LongRay := condition644
  let : Nonempty TopologyByExample.LongRay := h1544
  have h1543 : Nonempty (sp64) := inferInstance
  exact h1543
private theorem fact719 : ¬(T1Space (sp45)) :=
  have _h1545 : Nonempty (sp64) := condition718
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact720 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1548 : Nonempty (sp64) := condition718
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact721 : ¬(T2Space (sp45)) :=
  have _h1551 : Nonempty (sp64) := condition718
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact722 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic35 _ _ fact697 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact723 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic35 _ _ fact698 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact724 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic35 _ _ fact699 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact725 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic35 _ _ fact700 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact726 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic35 _ _ fact701 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact727 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic35 _ _ fact702 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact728 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic35 _ _ fact703 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact729 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic36 _ _ fact704 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact730 : CompactSpace (sp45) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact731 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic35 _ _ fact706 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact732 : ¬(PrespectralSpace (sp45)) :=
  propLogic35 _ _ fact707 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact733 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic36 _ _ fact708 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact734 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic35 _ _ fact709 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact735 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1580 : Nonempty (sp64) := condition718
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact736 : ¬(Finite (sp45)) :=
  propLogic35 _ _ fact711 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact737 : ¬(Countable (sp45)) :=
  propLogic35 _ _ fact712 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact738 : FirstCountableTopology (sp45) :=
  propLogic36 _ _ fact713 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact739 : ¬(SecondCountableTopology (sp45)) :=
  propLogic35 _ _ fact714 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact740 : ¬(BaireSpace (sp45)) :=
  propLogic35 _ _ fact715 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact741 : T0Space (sp45) :=
  propLogic36 _ _ fact716 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact742 : ¬(T1Space (sp46)) :=
  propLogic69 _ _ _ Shared01.fact545 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact743 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic69 _ _ _ Shared01.fact538 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact744 : ¬(T2Space (sp46)) :=
  propLogic69 _ _ _ Shared01.fact546 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact745 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic65 _ _ _ Shared02.fact95 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact746 : ¬(BaireSpace (sp46)) :=
  propLogic69 _ _ _ Shared01.fact527 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact747 : SecondCountableTopology (sp59) :=
  propLogic56 _ _ _ Shared03.fact809 fact107 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact748 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic35 _ _ fact84 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition749 : Nonempty (sp59) := by
  have h1610 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h1610
  have h1611 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1611
  have h1609 : Nonempty (sp59) := inferInstance
  exact h1609
private theorem fact750 : ¬(T1Space (sp41)) :=
  have _h1612 : Nonempty (sp59) := condition749
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact751 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h1615 : Nonempty (sp59) := condition749
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact752 : ¬(T2Space (sp41)) :=
  have _h1618 : Nonempty (sp59) := condition749
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact753 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic35 _ _ fact98 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact754 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic35 _ _ fact100 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact755 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic35 _ _ fact105 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact756 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic35 _ _ fact110 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact757 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic35 _ _ fact113 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact758 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic35 _ _ fact117 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact759 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic35 _ _ fact119 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact760 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic36 _ _ fact121 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact761 : CompactSpace (sp41) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact762 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic35 _ _ fact126 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact763 : ¬(PrespectralSpace (sp41)) :=
  propLogic35 _ _ fact129 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact764 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic35 _ _ fact131 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact765 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic35 _ _ fact134 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact766 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h1647 : Nonempty (sp59) := condition749
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact767 : ¬(Finite (sp41)) :=
  propLogic35 _ _ fact141 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact768 : ¬(Countable (sp41)) :=
  propLogic35 _ _ fact143 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact769 : FirstCountableTopology (sp41) :=
  propLogic36 _ _ fact638 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact770 : SecondCountableTopology (sp41) :=
  propLogic36 _ _ fact747 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact771 : ¬(BaireSpace (sp41)) :=
  propLogic35 _ _ fact148 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact772 : T0Space (sp41) :=
  propLogic36 _ _ fact150 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact773 : TopologyByExample.TDSpace (sp66) :=
  propLogic71 _ _ _ Shared00.fact191 Shared03.fact347 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact774 : T1Space (sp66) :=
  propLogic71 _ _ _ Shared00.fact182 Shared03.fact306 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact775 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic55 _ _ _ Shared03.fact600 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact776 : ¬(T2Space (sp66)) :=
  propLogic55 _ _ _ Shared03.fact613 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact777 : TopologyByExample.DSpace (sp66) :=
  propLogic71 _ _ _ Shared00.fact185 Shared03.fact320 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact778 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic55 _ _ _ Shared03.fact343 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact779 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic55 _ _ _ Shared03.fact344 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact780 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic55 _ _ _ Shared03.fact576 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact781 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic55 _ _ _ Shared03.fact604 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact782 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic55 _ _ _ Shared03.fact579 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact783 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic55 _ _ _ Shared03.fact578 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact784 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic60 _ _ _ Shared00.fact181 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact785 : ¬(CompactSpace (sp66)) :=
  propLogic60 _ _ _ Shared00.fact176 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact786 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic60 _ _ _ Shared00.fact168 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact787 : ¬(PrespectralSpace (sp66)) :=
  propLogic60 _ _ _ Shared00.fact177 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact788 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic71 _ _ _ Shared00.fact173 Shared01.fact172 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact789 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic60 _ _ _ Shared00.fact190 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact790 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic55 _ _ _ Shared03.fact617 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact791 : ¬(Finite (sp66)) :=
  propLogic55 _ _ _ Shared03.fact597 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact792 : ¬(Countable (sp66)) :=
  propLogic60 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact793 : FirstCountableTopology (sp66) :=
  propLogic71 _ _ _ Shared00.fact189 Shared03.fact328 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact794 : SecondCountableTopology (sp66) :=
  propLogic71 _ _ _ Shared00.fact188 Shared03.fact327 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact795 : ¬(BaireSpace (sp66)) :=
  propLogic55 _ _ _ Shared03.fact309 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact796 : T0Space (sp66) :=
  propLogic71 _ _ _ Shared00.fact193 Shared03.fact351 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact797 : TopologyByExample.TDSpace (sp48) :=
  propLogic36 _ _ fact773 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition798 : Nonempty (CofiniteTopology ℕ) := by
  have h1714 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1714
  have h1713 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1714
    exact (inferInstance))
  exact h1713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition799 : Nonempty (sp66) := by
  have h1715 : Nonempty (CofiniteTopology ℕ) := condition798
  let : Nonempty (CofiniteTopology ℕ) := h1715
  have h1712 : Nonempty (sp66) := inferInstance
  exact h1712
private theorem fact800 : ¬(T1Space (sp48)) :=
  have _h1716 : Nonempty (sp66) := condition799
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact801 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h1719 : Nonempty (sp66) := condition799
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact802 : ¬(T2Space (sp48)) :=
  have _h1722 : Nonempty (sp66) := condition799
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact803 : TopologyByExample.DSpace (sp48) :=
  propLogic36 _ _ fact777 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact804 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic35 _ _ fact778 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact805 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic35 _ _ fact779 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact806 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic35 _ _ fact780 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact807 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic35 _ _ fact781 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact808 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic35 _ _ fact782 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact809 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic35 _ _ fact783 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact810 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic35 _ _ fact784 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact811 : CompactSpace (sp48) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact812 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic35 _ _ fact786 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact813 : ¬(PrespectralSpace (sp48)) :=
  propLogic35 _ _ fact787 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact814 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic36 _ _ fact788 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact815 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic35 _ _ fact789 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact816 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h1751 : Nonempty (sp66) := condition799
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact817 : ¬(Finite (sp48)) :=
  propLogic35 _ _ fact791 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact818 : ¬(Countable (sp48)) :=
  propLogic35 _ _ fact792 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact819 : FirstCountableTopology (sp48) :=
  propLogic36 _ _ fact793 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact820 : SecondCountableTopology (sp48) :=
  propLogic36 _ _ fact794 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact821 : ¬(BaireSpace (sp48)) :=
  propLogic35 _ _ fact795 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact822 : T0Space (sp48) :=
  propLogic36 _ _ fact796 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact823 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic35 _ _ fact82 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact824 : ¬(T1Space (sp61)) :=
  have _h1768 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact825 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1771 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact826 : ¬(T2Space (sp61)) :=
  have _h1774 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact827 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic35 _ _ fact86 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact828 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic35 _ _ fact91 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact829 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic35 _ _ fact104 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact830 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic35 _ _ fact109 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact831 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic35 _ _ fact112 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact832 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic35 _ _ fact116 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact833 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic35 _ _ fact115 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact834 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic36 _ _ fact102 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact835 : CompactSpace (sp61) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact836 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic35 _ _ fact103 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact837 : ¬(PrespectralSpace (sp61)) :=
  propLogic35 _ _ fact128 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact838 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic36 _ _ fact317 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact839 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic35 _ _ fact133 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact840 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1803 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact841 : ¬(Finite (sp61)) :=
  propLogic35 _ _ fact140 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact842 : ¬(Countable (sp61)) :=
  propLogic35 _ _ fact108 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact843 : FirstCountableTopology (sp61) :=
  propLogic36 _ _ fact637 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact844 : SecondCountableTopology (sp61) :=
  propLogic36 _ _ fact107 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact845 : ¬(BaireSpace (sp61)) :=
  propLogic35 _ _ fact147 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact846 : T0Space (sp61) :=
  propLogic36 _ _ fact90 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact847 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic35 _ _ fact2 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact848 : ¬(T1Space (sp36)) :=
  have _h1820 : Nonempty (sp60) := condition153
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp60)))
private theorem fact849 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h1823 : Nonempty (sp60) := condition153
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp60)))
private theorem fact850 : ¬(T2Space (sp36)) :=
  have _h1826 : Nonempty (sp60) := condition153
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp60)))
private theorem fact851 : TopologyByExample.DSpace (sp36) :=
  propLogic36 _ _ fact6 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact852 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic35 _ _ fact7 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact853 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic35 _ _ fact8 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact854 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic79 _ _ fact9 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact855 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic99 _ _ _ fact10 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact856 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic35 _ _ fact11 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact857 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic35 _ _ fact12 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact858 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic35 _ _ fact13 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact859 : ¬(CompactSpace (sp36)) :=
  propLogic35 _ _ fact14 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact860 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic35 _ _ fact15 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact861 : ¬(PrespectralSpace (sp36)) :=
  propLogic35 _ _ fact16 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact862 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic35 _ _ fact17 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact863 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic35 _ _ fact18 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact864 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h1855 : Nonempty (sp60) := condition153
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact865 : ¬(Finite (sp36)) :=
  propLogic35 _ _ fact20 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact866 : ¬(Countable (sp36)) :=
  propLogic35 _ _ fact21 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact867 : ¬(FirstCountableTopology (sp36)) :=
  propLogic35 _ _ fact22 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact868 : ¬(SecondCountableTopology (sp36)) :=
  propLogic35 _ _ fact23 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact869 : BaireSpace (sp36) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact870 : T0Space (sp36) :=
  propLogic36 _ _ fact25 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact871 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic35 _ _ fact58 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact872 : ¬(T1Space (sp17)) :=
  have _h1872 : Nonempty (sp43) := condition204
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact873 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h1875 : Nonempty (sp43) := condition204
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact874 : ¬(T2Space (sp17)) :=
  have _h1878 : Nonempty (sp43) := condition204
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact875 : TopologyByExample.DSpace (sp17) :=
  propLogic36 _ _ fact62 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact876 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic35 _ _ fact63 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact877 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic35 _ _ fact64 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact878 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic79 _ _ fact65 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact879 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic118 _ _ _ fact66 fact62 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact880 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic35 _ _ fact67 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact881 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic35 _ _ fact68 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact882 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic35 _ _ fact69 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact883 : ¬(CompactSpace (sp17)) :=
  propLogic35 _ _ fact70 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact884 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic35 _ _ fact71 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact885 : ¬(PrespectralSpace (sp17)) :=
  propLogic35 _ _ fact72 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact886 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic35 _ _ fact73 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact887 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic35 _ _ fact74 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact888 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h1907 : Nonempty (sp43) := condition204
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact889 : ¬(Finite (sp17)) :=
  propLogic35 _ _ fact76 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact890 : ¬(Countable (sp17)) :=
  propLogic35 _ _ fact77 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact891 : ¬(FirstCountableTopology (sp17)) :=
  propLogic35 _ _ fact78 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact892 : ¬(SecondCountableTopology (sp17)) :=
  propLogic35 _ _ fact79 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact893 : BaireSpace (sp17) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact894 : T0Space (sp17) :=
  propLogic36 _ _ fact81 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact895 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic35 _ _ fact85 («conditional_rule.closed-extension-t-d» (X := (sp30)))
private theorem fact896 : ¬(T1Space (sp9)) :=
  have _h1924 : Nonempty (sp30) := condition230
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact897 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h1927 : Nonempty (sp30) := condition230
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact898 : ¬(T2Space (sp9)) :=
  have _h1930 : Nonempty (sp30) := condition230
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact899 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic35 _ _ fact99 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact900 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic35 _ _ fact101 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact901 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic35 _ _ fact106 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact902 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic79 _ _ fact111 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact903 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic99 _ _ _ fact114 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact904 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic35 _ _ fact118 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact905 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic35 _ _ fact120 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact906 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic36 _ _ fact122 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact907 : ¬(CompactSpace (sp9)) :=
  propLogic35 _ _ fact125 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact908 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic35 _ _ fact127 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact909 : ¬(PrespectralSpace (sp9)) :=
  propLogic35 _ _ fact130 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact910 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic35 _ _ fact132 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact911 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic35 _ _ fact135 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact912 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1959 : Nonempty (sp30) := condition230
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact913 : ¬(Finite (sp9)) :=
  propLogic35 _ _ fact142 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact914 : ¬(Countable (sp9)) :=
  propLogic35 _ _ fact144 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact915 : ¬(FirstCountableTopology (sp9)) :=
  propLogic35 _ _ fact145 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact916 : ¬(SecondCountableTopology (sp9)) :=
  propLogic35 _ _ fact146 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact917 : BaireSpace (sp9) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact918 : T0Space (sp9) :=
  propLogic36 _ _ fact151 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact919 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic31 _ _ fact152 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact920 : ¬(T1Space (sp15)) :=
  propLogic3 _ _ fact919 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp15)))
private theorem fact921 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic31 _ _ fact168 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact922 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic3 _ _ fact921 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp15)))
private theorem fact923 : TopologyByExample.PathPreconnectedSpace (sp15) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp42)))
private theorem fact924 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp42)) :=
  have _h1986 : Nonempty (sp60) := condition153
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp60)))
private theorem fact925 : ¬(TopologyByExample.ArcConnectedSpace (sp15)) :=
  propLogic32 _ _ fact924 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp42)))
private theorem fact926 : ¬(T2Space (sp15)) :=
  propLogic19 _ _ _ fact923 fact925 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp15)))
private theorem fact927 : TopologyByExample.DSpace (sp15) :=
  propLogic30 _ _ fact157 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact928 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic31 _ _ fact158 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact929 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic31 _ _ fact159 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact930 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic32 _ _ fact160 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact931 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic100 _ _ _ fact161 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact932 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic31 _ _ fact162 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact933 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic31 _ _ fact163 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact934 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic31 _ _ fact164 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact935 : CompactSpace (sp15) :=
  propLogic30 _ _ fact165 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact936 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic31 _ _ fact166 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact937 : ¬(PrespectralSpace (sp15)) :=
  propLogic31 _ _ fact167 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact938 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic31 _ _ fact169 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact939 : LocallyPathConnectedSpace (sp15) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp42)))
private theorem fact940 : LocallyConnectedSpace (sp15) :=
  propLogic1 _ _ fact939 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp15)))
private theorem fact941 : CountablyCompactSpace (sp42) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (sp60)))
private theorem fact942 : CountablyCompactSpace (sp15) :=
  propLogic30 _ _ fact941 («conditional_rule.closed-extension-countably-compact» (X := (sp42)))
private theorem fact943 : ¬(FirstCountableTopology (sp15)) :=
  propLogic31 _ _ fact173 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact944 : ¬(PerfectlyNormalSpace (sp15)) :=
  propLogic15 _ _ _ fact942 fact943 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp15)))
private theorem fact945 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic15 _ _ _ fact940 fact944 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp15)))
private theorem fact946 : ¬(Finite (sp15)) :=
  propLogic31 _ _ fact171 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact947 : ¬(Countable (sp15)) :=
  propLogic31 _ _ fact172 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact948 : ¬(SecondCountableTopology (sp15)) :=
  propLogic31 _ _ fact174 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact949 : BaireSpace (sp15) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact950 : T0Space (sp15) :=
  propLogic30 _ _ fact176 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact951 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic31 _ _ fact203 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact952 : ¬(T1Space (sp3)) :=
  propLogic3 _ _ fact951 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact953 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic31 _ _ fact219 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact954 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic3 _ _ fact953 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp3)))
private theorem fact955 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp20)))
private theorem fact956 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp20)) :=
  have _h2051 : Nonempty (sp43) := condition204
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp43)))
private theorem fact957 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic32 _ _ fact956 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp20)))
private theorem fact958 : ¬(T2Space (sp3)) :=
  propLogic19 _ _ _ fact955 fact957 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact959 : TopologyByExample.DSpace (sp3) :=
  propLogic30 _ _ fact208 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact960 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic31 _ _ fact209 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact961 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic31 _ _ fact210 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact962 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic32 _ _ fact211 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact963 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic73 _ _ _ fact212 fact208 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact964 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic31 _ _ fact213 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact965 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic31 _ _ fact214 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact966 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic31 _ _ fact215 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact967 : CompactSpace (sp3) :=
  propLogic30 _ _ fact216 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact968 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic31 _ _ fact217 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact969 : ¬(PrespectralSpace (sp3)) :=
  propLogic31 _ _ fact218 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact970 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic31 _ _ fact220 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact971 : LocallyPathConnectedSpace (sp3) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp20)))
private theorem fact972 : LocallyConnectedSpace (sp3) :=
  propLogic1 _ _ fact971 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact973 : CountablyCompactSpace (sp20) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (sp43)))
private theorem fact974 : CountablyCompactSpace (sp3) :=
  propLogic30 _ _ fact973 («conditional_rule.closed-extension-countably-compact» (X := (sp20)))
private theorem fact975 : ¬(FirstCountableTopology (sp3)) :=
  propLogic31 _ _ fact224 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact976 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic15 _ _ _ fact974 fact975 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact977 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic15 _ _ _ fact972 fact976 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact978 : ¬(Finite (sp3)) :=
  propLogic31 _ _ fact222 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact979 : ¬(Countable (sp3)) :=
  propLogic31 _ _ fact223 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact980 : ¬(SecondCountableTopology (sp3)) :=
  propLogic31 _ _ fact225 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact981 : BaireSpace (sp3) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact982 : T0Space (sp3) :=
  propLogic30 _ _ fact227 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact983 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic31 _ _ fact228 («conditional_rule.closed-extension-t-d» (X := (sp13)))
private theorem fact984 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic31 _ _ fact234 («conditional_rule.closed-extension-d-space» (X := (sp13)))
private theorem fact985 : ¬(T1Space (sp1)) :=
  propLogic3 _ _ fact984 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact986 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic31 _ _ fact245 («conditional_rule.closed-extension-coherent» (X := (sp13)))
private theorem fact987 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic3 _ _ fact986 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact988 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp13)))
private theorem fact989 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp13)) :=
  have _h2118 : Nonempty (sp30) := condition230
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp30)))
private theorem fact990 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic32 _ _ fact989 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp13)))
private theorem fact991 : ¬(T2Space (sp1)) :=
  propLogic19 _ _ _ fact988 fact990 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact992 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic31 _ _ fact235 («conditional_rule.closed-extension-well-filtered» (X := (sp13)))
private theorem fact993 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic31 _ _ fact236 («conditional_rule.closed-extension-sober» (X := (sp13)))
private theorem fact994 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic32 _ _ fact237 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp13)))
private theorem fact995 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic100 _ _ _ fact238 («conditional_rule.closed-extension-scott» (X := (sp13)))
private theorem fact996 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic31 _ _ fact239 («conditional_rule.closed-extension-b-space» (X := (sp13)))
private theorem fact997 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic31 _ _ fact240 («conditional_rule.closed-extension-c-space» (X := (sp13)))
private theorem fact998 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic30 _ _ fact241 («conditional_rule.closed-extension-core-compact» (X := (sp13)))
private theorem fact999 : CompactSpace (sp1) :=
  propLogic30 _ _ fact242 («conditional_rule.closed-extension-compact» (X := (sp13)))
private theorem fact1000 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic31 _ _ fact243 («conditional_rule.closed-extension-locally-compact» (X := (sp13)))
private theorem fact1001 : ¬(PrespectralSpace (sp1)) :=
  propLogic31 _ _ fact244 («conditional_rule.closed-extension-compact-open-basis» (X := (sp13)))
private theorem fact1002 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic31 _ _ fact246 («conditional_rule.closed-extension-noetherian» (X := (sp13)))
private theorem fact1003 : LocallyPathConnectedSpace (sp1) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp13)))
private theorem fact1004 : LocallyConnectedSpace (sp1) :=
  propLogic1 _ _ fact1003 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1005 : CountablyCompactSpace (sp13) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (sp30)))
private theorem fact1006 : CountablyCompactSpace (sp1) :=
  propLogic30 _ _ fact1005 («conditional_rule.closed-extension-countably-compact» (X := (sp13)))
private theorem fact1007 : ¬(FirstCountableTopology (sp1)) :=
  propLogic31 _ _ fact250 («conditional_rule.closed-extension-first-countable» (X := (sp13)))
private theorem fact1008 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic15 _ _ _ fact1006 fact1007 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact1009 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic15 _ _ _ fact1004 fact1008 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact1010 : ¬(Finite (sp1)) :=
  propLogic31 _ _ fact248 («conditional_rule.closed-extension-finite» (X := (sp13)))
private theorem fact1011 : ¬(Countable (sp1)) :=
  propLogic31 _ _ fact249 («conditional_rule.closed-extension-countable» (X := (sp13)))
private theorem fact1012 : ¬(SecondCountableTopology (sp1)) :=
  propLogic31 _ _ fact251 («conditional_rule.closed-extension-second-countable» (X := (sp13)))
private theorem fact1013 : BaireSpace (sp1) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp13)))
private theorem fact1014 : T0Space (sp1) :=
  propLogic30 _ _ fact253 («conditional_rule.closed-extension-t0» (X := (sp13)))
private theorem fact1015 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic35 _ _ fact278 («conditional_rule.closed-extension-t-d» (X := (sp34)))
private theorem fact1016 : ¬(T1Space (sp12)) :=
  have _h2171 : Nonempty (sp34) := condition355
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact1017 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2174 : Nonempty (sp34) := condition355
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact1018 : ¬(T2Space (sp12)) :=
  have _h2177 : Nonempty (sp34) := condition355
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact1019 : TopologyByExample.DSpace (sp12) :=
  propLogic36 _ _ fact282 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1020 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic35 _ _ fact283 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1021 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic35 _ _ fact284 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1022 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic79 _ _ fact285 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1023 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic118 _ _ _ fact286 fact282 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1024 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic35 _ _ fact287 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1025 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic35 _ _ fact288 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1026 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic35 _ _ fact289 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1027 : ¬(CompactSpace (sp12)) :=
  propLogic35 _ _ fact290 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1028 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic35 _ _ fact291 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1029 : ¬(PrespectralSpace (sp12)) :=
  propLogic35 _ _ fact292 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1030 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic36 _ _ fact293 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1031 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic35 _ _ fact294 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1032 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2206 : Nonempty (sp34) := condition355
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1033 : ¬(Finite (sp12)) :=
  propLogic35 _ _ fact296 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1034 : ¬(Countable (sp12)) :=
  propLogic35 _ _ fact297 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1035 : ¬(FirstCountableTopology (sp12)) :=
  propLogic35 _ _ fact298 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1036 : ¬(SecondCountableTopology (sp12)) :=
  propLogic35 _ _ fact299 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1037 : BaireSpace (sp12) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1038 : T0Space (sp12) :=
  propLogic36 _ _ fact301 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1039 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic35 _ _ fact302 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1040 : ¬(T1Space (sp28)) :=
  have _h2223 : Nonempty (sp55) := condition380
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact1041 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2226 : Nonempty (sp55) := condition380
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact1042 : ¬(T2Space (sp28)) :=
  have _h2229 : Nonempty (sp55) := condition380
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact1043 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic35 _ _ fact306 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1044 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic35 _ _ fact307 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1045 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic35 _ _ fact308 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1046 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic79 _ _ fact309 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1047 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic99 _ _ _ fact310 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1048 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic35 _ _ fact311 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1049 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic35 _ _ fact312 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1050 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic36 _ _ fact313 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1051 : ¬(CompactSpace (sp28)) :=
  propLogic35 _ _ fact314 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1052 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic35 _ _ fact315 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1053 : ¬(PrespectralSpace (sp28)) :=
  propLogic35 _ _ fact316 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1054 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic36 _ _ fact318 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1055 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic35 _ _ fact319 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1056 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2258 : Nonempty (sp55) := condition380
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1057 : ¬(Finite (sp28)) :=
  propLogic35 _ _ fact321 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1058 : ¬(Countable (sp28)) :=
  propLogic35 _ _ fact322 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1059 : ¬(FirstCountableTopology (sp28)) :=
  propLogic35 _ _ fact323 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1060 : ¬(SecondCountableTopology (sp28)) :=
  propLogic35 _ _ fact324 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1061 : BaireSpace (sp28) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1062 : T0Space (sp28) :=
  propLogic36 _ _ fact326 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1063 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic31 _ _ fact352 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1064 : ¬(T1Space (sp2)) :=
  propLogic3 _ _ fact1063 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1065 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic31 _ _ fact360 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1066 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic0 _ _ fact1065 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1067 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp16)))
private theorem fact1068 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp16)) :=
  have _h2285 : Nonempty (sp34) := condition355
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp34)))
private theorem fact1069 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic32 _ _ fact1068 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp16)))
private theorem fact1070 : ¬(T2Space (sp2)) :=
  propLogic19 _ _ _ fact1067 fact1069 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1071 : TopologyByExample.DSpace (sp2) :=
  propLogic30 _ _ fact359 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1072 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic31 _ _ fact361 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1073 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic32 _ _ fact362 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1074 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic73 _ _ _ fact363 fact359 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1075 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic31 _ _ fact364 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1076 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic31 _ _ fact365 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1077 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic31 _ _ fact366 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1078 : CompactSpace (sp2) :=
  propLogic30 _ _ fact367 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1079 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic31 _ _ fact368 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1080 : ¬(PrespectralSpace (sp2)) :=
  propLogic31 _ _ fact369 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1081 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic30 _ _ fact370 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1082 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic31 _ _ fact371 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1083 : LocallyPathConnectedSpace (sp2) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp16)))
private theorem fact1084 : LocallyConnectedSpace (sp2) :=
  propLogic1 _ _ fact1083 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact1085 : CountablyCompactSpace (sp16) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (sp34)))
private theorem fact1086 : CountablyCompactSpace (sp2) :=
  propLogic30 _ _ fact1085 («conditional_rule.closed-extension-countably-compact» (X := (sp16)))
private theorem fact1087 : ¬(FirstCountableTopology (sp2)) :=
  propLogic31 _ _ fact375 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1088 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic15 _ _ _ fact1086 fact1087 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp2)))
private theorem fact1089 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic15 _ _ _ fact1084 fact1088 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp2)))
private theorem fact1090 : ¬(Finite (sp2)) :=
  propLogic31 _ _ fact373 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1091 : ¬(Countable (sp2)) :=
  propLogic31 _ _ fact374 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1092 : ¬(SecondCountableTopology (sp2)) :=
  propLogic31 _ _ fact376 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1093 : BaireSpace (sp2) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1094 : T0Space (sp2) :=
  propLogic30 _ _ fact378 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1095 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic31 _ _ fact379 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact1096 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic31 _ _ fact384 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1097 : ¬(T1Space (sp11)) :=
  propLogic3 _ _ fact1096 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp11)))
private theorem fact1098 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic31 _ _ fact385 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1099 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic0 _ _ fact1098 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp11)))
private theorem fact1100 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp33)))
private theorem fact1101 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp33)) :=
  have _h2352 : Nonempty (sp55) := condition380
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp55)))
private theorem fact1102 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic32 _ _ fact1101 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp33)))
private theorem fact1103 : ¬(T2Space (sp11)) :=
  propLogic19 _ _ _ fact1100 fact1102 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1104 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic31 _ _ fact386 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1105 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic32 _ _ fact387 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1106 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic100 _ _ _ fact388 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1107 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic31 _ _ fact389 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1108 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic31 _ _ fact390 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1109 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic30 _ _ fact391 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1110 : CompactSpace (sp11) :=
  propLogic30 _ _ fact392 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1111 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic31 _ _ fact393 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1112 : ¬(PrespectralSpace (sp11)) :=
  propLogic31 _ _ fact394 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1113 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic30 _ _ fact395 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1114 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic31 _ _ fact396 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1115 : LocallyPathConnectedSpace (sp11) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp33)))
private theorem fact1116 : LocallyConnectedSpace (sp11) :=
  propLogic1 _ _ fact1115 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1117 : CountablyCompactSpace (sp33) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (sp55)))
private theorem fact1118 : CountablyCompactSpace (sp11) :=
  propLogic30 _ _ fact1117 («conditional_rule.closed-extension-countably-compact» (X := (sp33)))
private theorem fact1119 : ¬(FirstCountableTopology (sp11)) :=
  propLogic31 _ _ fact400 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1120 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic15 _ _ _ fact1118 fact1119 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact1121 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic15 _ _ _ fact1116 fact1120 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact1122 : ¬(Finite (sp11)) :=
  propLogic31 _ _ fact398 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1123 : ¬(Countable (sp11)) :=
  propLogic31 _ _ fact399 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1124 : ¬(SecondCountableTopology (sp11)) :=
  propLogic31 _ _ fact401 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1125 : BaireSpace (sp11) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1126 : T0Space (sp11) :=
  propLogic30 _ _ fact403 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1127 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic55 _ _ _ Shared01.fact119 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1128 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic69 _ _ _ fact1127 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1129 : ¬(T1Space (sp5)) :=
  propLogic65 _ _ _ Shared03.fact733 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1130 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic65 _ _ _ Shared03.fact719 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1131 : ¬(T2Space (sp5)) :=
  propLogic65 _ _ _ Shared03.fact735 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1132 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic60 _ _ _ Shared03.fact279 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1133 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic69 _ _ _ fact1132 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1134 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic55 _ _ _ Shared01.fact124 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1135 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic69 _ _ _ fact1134 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1136 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic55 _ _ _ Shared01.fact117 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1137 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic69 _ _ _ fact1136 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1138 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic55 _ _ _ Shared01.fact86 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1139 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic69 _ _ _ fact1138 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1140 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic71 _ _ _ Shared03.fact283 Shared01.fact113 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1141 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic66 _ _ _ Shared02.fact303 fact1140 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1142 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic55 _ _ _ Shared01.fact91 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1143 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic69 _ _ _ fact1142 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1144 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic55 _ _ _ Shared01.fact93 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1145 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic69 _ _ _ fact1144 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1146 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic55 _ _ _ Shared01.fact102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1147 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic69 _ _ _ fact1146 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1148 : ¬(CompactSpace (sp23)) :=
  propLogic55 _ _ _ Shared01.fact97 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1149 : ¬(CompactSpace (sp5)) :=
  propLogic69 _ _ _ fact1148 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1150 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic55 _ _ _ Shared01.fact108 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1151 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic69 _ _ _ fact1150 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1152 : ¬(PrespectralSpace (sp23)) :=
  propLogic55 _ _ _ Shared01.fact101 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1153 : ¬(PrespectralSpace (sp5)) :=
  propLogic69 _ _ _ fact1152 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1154 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic65 _ _ _ Shared03.fact705 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1155 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic65 _ _ _ Shared03.fact758 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1156 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic65 _ _ _ Shared03.fact740 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1157 : ¬(Finite (sp5)) :=
  propLogic65 _ _ _ Shared03.fact753 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1158 : Countable (sp57) :=
  propLogic30 _ _ Shared02.fact110 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1159 : Countable (sp23) :=
  propLogic71 _ _ _ Shared03.fact278 fact1158 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1160 : Countable (sp5) :=
  propLogic66 _ _ _ Shared03.fact729 fact1159 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1161 : ¬(FirstCountableTopology (sp23)) :=
  propLogic55 _ _ _ Shared01.fact105 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1162 : ¬(FirstCountableTopology (sp5)) :=
  propLogic69 _ _ _ fact1161 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1163 : ¬(SecondCountableTopology (sp23)) :=
  propLogic55 _ _ _ Shared01.fact114 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1164 : ¬(SecondCountableTopology (sp5)) :=
  propLogic69 _ _ _ fact1163 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1165 : BaireSpace (sp23) :=
  propLogic71 _ _ _ Shared03.fact270 Shared01.fact92 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1166 : BaireSpace (sp5) :=
  propLogic66 _ _ _ Shared03.fact699 fact1165 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1167 : T0Space (sp23) :=
  propLogic71 _ _ _ Shared03.fact285 Shared01.fact121 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1168 : T0Space (sp5) :=
  propLogic66 _ _ _ Shared03.fact727 fact1167 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp23)))
private theorem fact1169 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic35 _ _ fact428 («conditional_rule.closed-extension-t-d» (X := (sp54)))
private theorem fact1170 : ¬(T1Space (sp27)) :=
  have _h2489 : Nonempty (sp54) := condition470
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1171 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h2492 : Nonempty (sp54) := condition470
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1172 : ¬(T2Space (sp27)) :=
  have _h2495 : Nonempty (sp54) := condition470
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1173 : TopologyByExample.DSpace (sp27) :=
  propLogic36 _ _ fact432 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1174 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic35 _ _ fact433 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1175 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic35 _ _ fact434 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1176 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic79 _ _ fact435 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1177 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic118 _ _ _ fact34 fact432 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1178 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic35 _ _ fact436 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1179 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic35 _ _ fact37 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1180 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic35 _ _ fact39 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1181 : ¬(CompactSpace (sp27)) :=
  propLogic35 _ _ fact437 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1182 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic35 _ _ fact42 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1183 : ¬(PrespectralSpace (sp27)) :=
  propLogic35 _ _ fact438 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1184 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic35 _ _ fact45 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1185 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic35 _ _ fact439 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1186 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h2524 : Nonempty (sp54) := condition470
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1187 : ¬(Finite (sp27)) :=
  propLogic35 _ _ fact441 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1188 : Countable (sp27) :=
  propLogic36 _ _ fact442 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1189 : ¬(FirstCountableTopology (sp27)) :=
  propLogic35 _ _ fact51 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1190 : ¬(SecondCountableTopology (sp27)) :=
  propLogic35 _ _ fact53 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1191 : BaireSpace (sp27) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1192 : T0Space (sp27) :=
  propLogic36 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1193 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic35 _ _ fact1128 («conditional_rule.open-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1194 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2542 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1195 : Nonempty (sp5) := by
  have h2543 : Nonempty TopologyByExample.PosetTwoZeros := condition1194
  let : Nonempty TopologyByExample.PosetTwoZeros := h2543
  have h2541 : Nonempty (sp5) := inferInstance
  exact h2541
private theorem fact1196 : ¬(T1Space (sp0)) :=
  have _h2544 : Nonempty (sp5) := condition1195
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp5)))
private theorem fact1197 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2547 : Nonempty (sp5) := condition1195
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp5)))
private theorem fact1198 : ¬(T2Space (sp0)) :=
  have _h2550 : Nonempty (sp5) := condition1195
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp5)))
private theorem fact1199 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic35 _ _ fact1133 («conditional_rule.open-extension-d-space» (X := (sp5)))
private theorem fact1200 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic35 _ _ fact1135 («conditional_rule.open-extension-well-filtered» (X := (sp5)))
private theorem fact1201 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic35 _ _ fact1137 («conditional_rule.open-extension-sober» (X := (sp5)))
private theorem fact1202 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic35 _ _ fact1139 («conditional_rule.open-extension-alexandrov» (X := (sp5)))
private theorem fact1203 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic36 _ _ fact1141 («conditional_rule.open-extension-scott» (X := (sp5)))
private theorem fact1204 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic35 _ _ fact1143 («conditional_rule.open-extension-b-space» (X := (sp5)))
private theorem fact1205 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic35 _ _ fact1145 («conditional_rule.open-extension-c-space» (X := (sp5)))
private theorem fact1206 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic35 _ _ fact1147 («conditional_rule.open-extension-core-compact» (X := (sp5)))
private theorem fact1207 : CompactSpace (sp0) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp5)))
private theorem fact1208 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic35 _ _ fact1151 («conditional_rule.open-extension-locally-compact» (X := (sp5)))
private theorem fact1209 : ¬(PrespectralSpace (sp0)) :=
  propLogic35 _ _ fact1153 («conditional_rule.open-extension-compact-open-basis» (X := (sp5)))
private theorem fact1210 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic35 _ _ fact1154 («conditional_rule.open-extension-coherent» (X := (sp5)))
private theorem fact1211 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic35 _ _ fact1155 («conditional_rule.open-extension-noetherian» (X := (sp5)))
private theorem fact1212 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2579 : Nonempty (sp5) := condition1195
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact1213 : ¬(Finite (sp0)) :=
  propLogic35 _ _ fact1157 («conditional_rule.open-extension-finite» (X := (sp5)))
private theorem fact1214 : Countable (sp0) :=
  propLogic36 _ _ fact1160 («conditional_rule.open-extension-countable» (X := (sp5)))
private theorem fact1215 : ¬(FirstCountableTopology (sp0)) :=
  propLogic35 _ _ fact1162 («conditional_rule.open-extension-first-countable» (X := (sp5)))
private theorem fact1216 : ¬(SecondCountableTopology (sp0)) :=
  propLogic35 _ _ fact1164 («conditional_rule.open-extension-second-countable» (X := (sp5)))
private theorem fact1217 : BaireSpace (sp0) :=
  propLogic36 _ _ fact1166 («conditional_rule.open-extension-baire» (X := (sp5)))
private theorem fact1218 : T0Space (sp0) :=
  propLogic36 _ _ fact1168 («conditional_rule.open-extension-t0» (X := (sp5)))
private theorem fact1219 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic31 _ _ fact469 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact1220 : ¬(T1Space (sp10)) :=
  propLogic3 _ _ fact1219 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp10)))
private theorem fact1221 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic31 _ _ fact485 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1222 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic3 _ _ fact1221 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp10)))
private theorem fact1223 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp32)))
private theorem fact1224 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp32)) :=
  have _h2606 : Nonempty (sp54) := condition470
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp54)))
private theorem fact1225 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  propLogic32 _ _ fact1224 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp32)))
private theorem fact1226 : ¬(T2Space (sp10)) :=
  propLogic19 _ _ _ fact1223 fact1225 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact1227 : TopologyByExample.DSpace (sp10) :=
  propLogic30 _ _ fact474 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1228 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic31 _ _ fact475 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1229 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic31 _ _ fact476 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1230 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic32 _ _ fact477 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1231 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic73 _ _ _ fact478 fact474 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1232 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic31 _ _ fact479 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1233 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic31 _ _ fact480 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1234 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic31 _ _ fact481 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1235 : CompactSpace (sp10) :=
  propLogic30 _ _ fact482 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1236 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic31 _ _ fact483 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1237 : ¬(PrespectralSpace (sp10)) :=
  propLogic31 _ _ fact484 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1238 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic31 _ _ fact486 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1239 : LocallyPathConnectedSpace (sp10) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp32)))
private theorem fact1240 : LocallyConnectedSpace (sp10) :=
  propLogic1 _ _ fact1239 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp10)))
private theorem fact1241 : CountablyCompactSpace (sp32) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (sp54)))
private theorem fact1242 : CountablyCompactSpace (sp10) :=
  propLogic30 _ _ fact1241 («conditional_rule.closed-extension-countably-compact» (X := (sp32)))
private theorem fact1243 : ¬(FirstCountableTopology (sp10)) :=
  propLogic31 _ _ fact490 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1244 : ¬(PerfectlyNormalSpace (sp10)) :=
  propLogic15 _ _ _ fact1242 fact1243 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp10)))
private theorem fact1245 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic15 _ _ _ fact1240 fact1244 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp10)))
private theorem fact1246 : ¬(Finite (sp10)) :=
  propLogic31 _ _ fact488 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1247 : Countable (sp10) :=
  propLogic30 _ _ fact489 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1248 : ¬(SecondCountableTopology (sp10)) :=
  propLogic31 _ _ fact491 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1249 : BaireSpace (sp10) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1250 : T0Space (sp10) :=
  propLogic30 _ _ fact493 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1251 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic35 _ _ fact494 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact1252 : ¬(T1Space (sp50)) :=
  have _h2661 : Nonempty (sp67) := condition544
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1253 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h2664 : Nonempty (sp67) := condition544
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1254 : ¬(T2Space (sp50)) :=
  have _h2667 : Nonempty (sp67) := condition544
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1255 : TopologyByExample.DSpace (sp50) :=
  propLogic36 _ _ fact498 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1256 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic35 _ _ fact499 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1257 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic35 _ _ fact500 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1258 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic79 _ _ fact501 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1259 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic99 _ _ _ fact502 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1260 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic35 _ _ fact503 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1261 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic35 _ _ fact504 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1262 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic35 _ _ fact505 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1263 : ¬(CompactSpace (sp50)) :=
  propLogic35 _ _ fact506 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1264 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic35 _ _ fact507 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1265 : ¬(PrespectralSpace (sp50)) :=
  propLogic35 _ _ fact508 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1266 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic36 _ _ fact509 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1267 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic35 _ _ fact510 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1268 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h2696 : Nonempty (sp67) := condition544
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1269 : ¬(Finite (sp50)) :=
  propLogic35 _ _ fact512 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1270 : Countable (sp50) :=
  propLogic36 _ _ fact513 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1271 : ¬(FirstCountableTopology (sp50)) :=
  propLogic35 _ _ fact514 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1272 : ¬(SecondCountableTopology (sp50)) :=
  propLogic35 _ _ fact515 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1273 : BaireSpace (sp50) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1274 : T0Space (sp50) :=
  propLogic36 _ _ fact517 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1275 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
private theorem fact1276 : T2Space TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1275 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1277 : T1Space TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1276 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1278 : TopologyByExample.TDSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1277 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1279 : TopologyByExample.TDSpace (sp63) :=
  propLogic70 _ _ _ Shared00.fact53 fact1278 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1280 : T1Space (sp63) :=
  propLogic70 _ _ _ Shared00.fact49 fact1277 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1281 : TopologyByExample.KCSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1276 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1282 : TopologyByExample.KCSpace (sp63) :=
  propLogic70 _ _ _ Shared00.fact39 fact1281 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1283 : T2Space (sp63) :=
  propLogic70 _ _ _ Shared00.fact38 fact1276 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1284 : TopologyByExample.DSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1277 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1285 : TopologyByExample.DSpace (sp63) :=
  propLogic70 _ _ _ Shared00.fact50 fact1284 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1286 : TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact1281 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1287 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic70 _ _ _ Shared00.fact55 fact1286 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1288 : TopologyByExample.SoberSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1276 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1289 : TopologyByExample.SoberSpace (sp63) :=
  propLogic70 _ _ _ Shared00.fact47 fact1288 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1290 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic44 _ _ _ Shared00.fact28 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1291 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic44 _ _ _ Shared00.fact54 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1292 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic44 _ _ _ Shared00.fact32 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1293 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic44 _ _ _ Shared00.fact31 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1294 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic44 _ _ _ Shared00.fact48 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1295 : ¬(CompactSpace (sp63)) :=
  propLogic44 _ _ _ Shared00.fact44 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1296 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic44 _ _ _ Shared00.fact45 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1297 : ¬(PrespectralSpace (sp63)) :=
  propLogic44 _ _ _ Shared00.fact46 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1298 : TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1281 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1299 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic70 _ _ _ Shared00.fact40 fact1298 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1300 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic44 _ _ _ Shared00.fact52 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1301 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
private theorem fact1302 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1301 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1303 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1302 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1304 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1303 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1305 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic47 _ _ _ fact1304 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1306 : ¬(Finite (sp63)) :=
  propLogic44 _ _ _ Shared00.fact51 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1307 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
private theorem fact1308 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
private theorem fact1309 : Countable TopologyByExample.IrregularLattice :=
  propLogic56 _ _ _ fact1307 fact1308 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1310 : Countable (sp63) :=
  propLogic70 _ _ _ Shared00.fact29 fact1309 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1311 : ¬(FirstCountableTopology (sp63)) :=
  propLogic44 _ _ _ Shared00.fact27 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1312 : ¬(SecondCountableTopology (sp63)) :=
  propLogic44 _ _ _ Shared00.fact30 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1313 : BaireSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1308 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1314 : BaireSpace (sp63) :=
  propLogic70 _ _ _ Shared00.fact34 fact1313 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1315 : T0Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact1308 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1316 : T0Space (sp63) :=
  propLogic70 _ _ _ Shared00.fact36 fact1315 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1317 : ¬(T1Space (sp23)) :=
  propLogic55 _ _ _ Shared01.fact122 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1318 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic55 _ _ _ Shared01.fact107 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1319 : ¬(T2Space (sp23)) :=
  propLogic55 _ _ _ Shared01.fact123 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1320 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic71 _ _ _ Shared03.fact273 Shared01.fact95 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1321 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic55 _ _ _ Shared01.fact110 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1322 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic55 _ _ _ Shared01.fact125 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1323 : ¬(Finite (sp23)) :=
  propLogic55 _ _ _ Shared01.fact104 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp57)))
private theorem fact1324 : TopologyByExample.DSpace (sp57) :=
  propLogic30 _ _ Shared02.fact120 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1325 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic31 _ _ fact542 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact1326 : ¬(T1Space (sp24)) :=
  propLogic3 _ _ fact1325 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp24)))
private theorem fact1327 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic31 _ _ fact549 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1328 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic0 _ _ fact1327 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp24)))
private theorem fact1329 : TopologyByExample.PathPreconnectedSpace (sp24) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp51)))
private theorem fact1330 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp51)) :=
  have _h2815 : Nonempty (sp67) := condition544
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp67)))
private theorem fact1331 : ¬(TopologyByExample.ArcConnectedSpace (sp24)) :=
  propLogic32 _ _ fact1330 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp51)))
private theorem fact1332 : ¬(T2Space (sp24)) :=
  propLogic19 _ _ _ fact1329 fact1331 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp24)))
private theorem fact1333 : TopologyByExample.DSpace (sp24) :=
  propLogic30 _ _ fact548 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1334 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic31 _ _ fact550 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1335 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic32 _ _ fact551 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1336 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic100 _ _ _ fact552 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1337 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic31 _ _ fact553 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1338 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic31 _ _ fact554 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1339 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic31 _ _ fact555 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1340 : CompactSpace (sp24) :=
  propLogic30 _ _ fact556 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1341 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic31 _ _ fact557 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1342 : ¬(PrespectralSpace (sp24)) :=
  propLogic31 _ _ fact558 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1343 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic30 _ _ fact559 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1344 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic31 _ _ fact560 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1345 : LocallyPathConnectedSpace (sp24) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp51)))
private theorem fact1346 : LocallyConnectedSpace (sp24) :=
  propLogic1 _ _ fact1345 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp24)))
private theorem fact1347 : CountablyCompactSpace (sp51) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (sp67)))
private theorem fact1348 : CountablyCompactSpace (sp24) :=
  propLogic30 _ _ fact1347 («conditional_rule.closed-extension-countably-compact» (X := (sp51)))
private theorem fact1349 : ¬(FirstCountableTopology (sp24)) :=
  propLogic31 _ _ fact564 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1350 : ¬(PerfectlyNormalSpace (sp24)) :=
  propLogic15 _ _ _ fact1348 fact1349 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp24)))
private theorem fact1351 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic15 _ _ _ fact1346 fact1350 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp24)))
private theorem fact1352 : ¬(Finite (sp24)) :=
  propLogic31 _ _ fact562 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1353 : Countable (sp24) :=
  propLogic30 _ _ fact563 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1354 : ¬(SecondCountableTopology (sp24)) :=
  propLogic31 _ _ fact565 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1355 : BaireSpace (sp24) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1356 : T0Space (sp24) :=
  propLogic30 _ _ fact567 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1357 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic35 _ _ fact1127 («conditional_rule.open-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1358 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2871 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2871
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1359 : Nonempty (sp23) := by
  have h2872 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1358
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2872
  have h2870 : Nonempty (sp23) := inferInstance
  exact h2870
private theorem fact1360 : ¬(T1Space (sp6)) :=
  have _h2873 : Nonempty (sp23) := condition1359
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp23)))
private theorem fact1361 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2876 : Nonempty (sp23) := condition1359
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp23)))
private theorem fact1362 : ¬(T2Space (sp6)) :=
  have _h2879 : Nonempty (sp23) := condition1359
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp23)))
private theorem fact1363 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic35 _ _ fact1132 («conditional_rule.open-extension-d-space» (X := (sp23)))
private theorem fact1364 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic35 _ _ fact1134 («conditional_rule.open-extension-well-filtered» (X := (sp23)))
private theorem fact1365 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic35 _ _ fact1136 («conditional_rule.open-extension-sober» (X := (sp23)))
private theorem fact1366 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic35 _ _ fact1138 («conditional_rule.open-extension-alexandrov» (X := (sp23)))
private theorem fact1367 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic36 _ _ fact1140 («conditional_rule.open-extension-scott» (X := (sp23)))
private theorem fact1368 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic35 _ _ fact1142 («conditional_rule.open-extension-b-space» (X := (sp23)))
private theorem fact1369 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic35 _ _ fact1144 («conditional_rule.open-extension-c-space» (X := (sp23)))
private theorem fact1370 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic35 _ _ fact1146 («conditional_rule.open-extension-core-compact» (X := (sp23)))
private theorem fact1371 : CompactSpace (sp6) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp23)))
private theorem fact1372 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic35 _ _ fact1150 («conditional_rule.open-extension-locally-compact» (X := (sp23)))
private theorem fact1373 : ¬(PrespectralSpace (sp6)) :=
  propLogic35 _ _ fact1152 («conditional_rule.open-extension-compact-open-basis» (X := (sp23)))
private theorem fact1374 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic36 _ _ fact1320 («conditional_rule.open-extension-coherent» (X := (sp23)))
private theorem fact1375 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic35 _ _ fact1321 («conditional_rule.open-extension-noetherian» (X := (sp23)))
private theorem fact1376 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2908 : Nonempty (sp23) := condition1359
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact1377 : ¬(Finite (sp6)) :=
  propLogic35 _ _ fact1323 («conditional_rule.open-extension-finite» (X := (sp23)))
private theorem fact1378 : Countable (sp6) :=
  propLogic36 _ _ fact1159 («conditional_rule.open-extension-countable» (X := (sp23)))
private theorem fact1379 : ¬(FirstCountableTopology (sp6)) :=
  propLogic35 _ _ fact1161 («conditional_rule.open-extension-first-countable» (X := (sp23)))
private theorem fact1380 : ¬(SecondCountableTopology (sp6)) :=
  propLogic35 _ _ fact1163 («conditional_rule.open-extension-second-countable» (X := (sp23)))
private theorem fact1381 : BaireSpace (sp6) :=
  propLogic36 _ _ fact1165 («conditional_rule.open-extension-baire» (X := (sp23)))
private theorem fact1382 : T0Space (sp6) :=
  propLogic36 _ _ fact1167 («conditional_rule.open-extension-t0» (X := (sp23)))
private theorem fact1383 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic31 _ _ fact593 («conditional_rule.closed-extension-t-d» (X := (sp62)))
private theorem fact1384 : ¬(T1Space (sp38)) :=
  propLogic3 _ _ fact1383 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp38)))
private theorem fact1385 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic31 _ _ fact598 («conditional_rule.closed-extension-well-filtered» (X := (sp62)))
private theorem fact1386 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic0 _ _ fact1385 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp38)))
private theorem fact1387 : TopologyByExample.PathPreconnectedSpace (sp38) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp62)))
private theorem fact1388 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp62)) :=
  have _h2935 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1389 : ¬(TopologyByExample.ArcConnectedSpace (sp38)) :=
  propLogic32 _ _ fact1388 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp62)))
private theorem fact1390 : ¬(T2Space (sp38)) :=
  propLogic19 _ _ _ fact1387 fact1389 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp38)))
private theorem fact1391 : TopologyByExample.DSpace (sp38) :=
  propLogic30 _ _ fact597 («conditional_rule.closed-extension-d-space» (X := (sp62)))
private theorem fact1392 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic31 _ _ fact599 («conditional_rule.closed-extension-sober» (X := (sp62)))
private theorem fact1393 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic32 _ _ fact600 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp62)))
private theorem fact1394 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic73 _ _ _ fact601 fact597 («conditional_rule.closed-extension-scott» (X := (sp62)))
private theorem fact1395 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic31 _ _ fact602 («conditional_rule.closed-extension-b-space» (X := (sp62)))
private theorem fact1396 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic31 _ _ fact603 («conditional_rule.closed-extension-c-space» (X := (sp62)))
private theorem fact1397 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic31 _ _ fact604 («conditional_rule.closed-extension-core-compact» (X := (sp62)))
private theorem fact1398 : CompactSpace (sp38) :=
  propLogic30 _ _ fact605 («conditional_rule.closed-extension-compact» (X := (sp62)))
private theorem fact1399 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic31 _ _ fact606 («conditional_rule.closed-extension-locally-compact» (X := (sp62)))
private theorem fact1400 : ¬(PrespectralSpace (sp38)) :=
  propLogic31 _ _ fact607 («conditional_rule.closed-extension-compact-open-basis» (X := (sp62)))
private theorem fact1401 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic30 _ _ fact608 («conditional_rule.closed-extension-coherent» (X := (sp62)))
private theorem fact1402 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic31 _ _ fact609 («conditional_rule.closed-extension-noetherian» (X := (sp62)))
private theorem fact1403 : LocallyPathConnectedSpace (sp38) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp62)))
private theorem fact1404 : LocallyConnectedSpace (sp38) :=
  propLogic1 _ _ fact1403 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp38)))
private theorem fact1405 : CountablyCompactSpace (sp62) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1406 : CountablyCompactSpace (sp38) :=
  propLogic30 _ _ fact1405 («conditional_rule.closed-extension-countably-compact» (X := (sp62)))
private theorem fact1407 : ¬(FirstCountableTopology (sp38)) :=
  propLogic31 _ _ fact613 («conditional_rule.closed-extension-first-countable» (X := (sp62)))
private theorem fact1408 : ¬(PerfectlyNormalSpace (sp38)) :=
  propLogic15 _ _ _ fact1406 fact1407 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp38)))
private theorem fact1409 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic15 _ _ _ fact1404 fact1408 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp38)))
private theorem fact1410 : ¬(Finite (sp38)) :=
  propLogic31 _ _ fact611 («conditional_rule.closed-extension-finite» (X := (sp62)))
private theorem fact1411 : Countable (sp38) :=
  propLogic30 _ _ fact612 («conditional_rule.closed-extension-countable» (X := (sp62)))
private theorem fact1412 : ¬(SecondCountableTopology (sp38)) :=
  propLogic31 _ _ fact614 («conditional_rule.closed-extension-second-countable» (X := (sp62)))
private theorem fact1413 : BaireSpace (sp38) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp62)))
private theorem fact1414 : T0Space (sp38) :=
  propLogic30 _ _ fact616 («conditional_rule.closed-extension-t0» (X := (sp62)))
private theorem fact1415 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic35 _ _ fact617 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1416 : ¬(T1Space (sp18)) :=
  have _h2990 : Nonempty (sp44) := condition645
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1417 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2993 : Nonempty (sp44) := condition645
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1418 : ¬(T2Space (sp18)) :=
  have _h2996 : Nonempty (sp44) := condition645
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1419 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic35 _ _ fact621 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1420 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic35 _ _ fact622 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1421 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic35 _ _ fact623 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1422 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic79 _ _ fact624 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1423 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic99 _ _ _ fact625 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1424 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic35 _ _ fact626 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1425 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic35 _ _ fact627 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1426 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic36 _ _ fact628 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1427 : ¬(CompactSpace (sp18)) :=
  propLogic35 _ _ fact629 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1428 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic35 _ _ fact630 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1429 : ¬(PrespectralSpace (sp18)) :=
  propLogic35 _ _ fact631 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1430 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic35 _ _ fact632 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1431 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic35 _ _ fact633 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1432 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h3025 : Nonempty (sp44) := condition645
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1433 : ¬(Finite (sp18)) :=
  propLogic35 _ _ fact635 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1434 : ¬(Countable (sp18)) :=
  propLogic35 _ _ fact636 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1435 : FirstCountableTopology (sp18) :=
  propLogic36 _ _ fact639 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1436 : ¬(SecondCountableTopology (sp18)) :=
  propLogic35 _ _ fact640 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1437 : BaireSpace (sp18) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1438 : T0Space (sp18) :=
  propLogic36 _ _ fact642 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1439 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic31 _ _ fact643 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact1440 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic31 _ _ fact649 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1441 : ¬(T1Space (sp4)) :=
  propLogic3 _ _ fact1440 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp4)))
private theorem fact1442 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic31 _ _ fact660 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1443 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic3 _ _ fact1442 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact1444 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact1445 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h3054 : Nonempty (sp44) := condition645
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp44)))
private theorem fact1446 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic32 _ _ fact1445 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact1447 : ¬(T2Space (sp4)) :=
  propLogic19 _ _ _ fact1444 fact1446 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1448 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic31 _ _ fact650 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1449 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic31 _ _ fact651 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1450 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic32 _ _ fact652 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1451 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic100 _ _ _ fact653 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1452 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic31 _ _ fact654 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1453 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic31 _ _ fact655 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1454 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic30 _ _ fact656 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1455 : CompactSpace (sp4) :=
  propLogic30 _ _ fact657 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1456 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic31 _ _ fact658 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1457 : ¬(PrespectralSpace (sp4)) :=
  propLogic31 _ _ fact659 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1458 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic31 _ _ fact661 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1459 : PreconnectedSpace (sp4) :=
  propLogic1 _ _ fact1444 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1460 : ¬(SecondCountableTopology (sp4)) :=
  propLogic31 _ _ fact666 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1461 : ¬(IndiscreteTopology (sp4)) :=
  propLogic0 _ _ fact1460 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp4)))
private theorem fact1462 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic15 _ _ _ fact1459 fact1461 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1463 : ¬(Finite (sp4)) :=
  propLogic31 _ _ fact663 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1464 : ¬(Countable (sp4)) :=
  propLogic31 _ _ fact664 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1465 : FirstCountableTopology (sp4) :=
  propLogic30 _ _ fact665 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1466 : BaireSpace (sp4) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1467 : T0Space (sp4) :=
  propLogic30 _ _ fact668 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1468 : TopologyByExample.TDSpace (sp49) :=
  propLogic46 _ _ _ Shared02.fact80 Shared03.fact558 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1469 : Nonempty TopologyByExample.Helly.Space := by
  have h3101 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h3101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1470 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h3103 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h3103
private theorem fact1471 : ¬(T1Space (sp49)) :=
  have _h3102 : Nonempty TopologyByExample.Helly.Space := condition1469
  have _h3104 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1470
  propLogic47 _ _ _ Shared03.fact611 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1472 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h3107 : Nonempty TopologyByExample.Helly.Space := condition1469
  have _h3108 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1470
  propLogic53 _ _ _ Shared02.fact207 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1473 : ¬(T2Space (sp49)) :=
  have _h3111 : Nonempty TopologyByExample.Helly.Space := condition1469
  have _h3112 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1470
  propLogic47 _ _ _ Shared02.fact214 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1474 : TopologyByExample.DSpace (sp49) :=
  propLogic46 _ _ _ Shared02.fact99 Shared03.fact512 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1475 : TopologyByExample.SoberSpace (sp49) :=
  propLogic46 _ _ _ Shared02.fact103 Shared03.fact513 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1476 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic2 _ _ fact1475 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact1477 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h3121 : Nonempty TopologyByExample.Helly.Space := condition1469
  have _h3122 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1470
  propLogic44 _ _ _ Shared02.fact79 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1478 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h3125 : Nonempty TopologyByExample.Helly.Space := condition1469
  have _h3126 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1470
  propLogic51 _ _ _ _ _ Shared02.fact105 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1479 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h3129 : Nonempty TopologyByExample.Helly.Space := condition1469
  have _h3130 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1470
  propLogic44 _ _ _ Shared02.fact82 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1480 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h3133 : Nonempty TopologyByExample.Helly.Space := condition1469
  have _h3134 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1470
  propLogic44 _ _ _ Shared02.fact81 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1481 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic46 _ _ _ Shared02.fact98 Shared03.fact531 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1482 : CompactSpace (sp49) :=
  propLogic46 _ _ _ Shared02.fact83 Shared03.fact523 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1483 : LocallyCompactSpace (sp49) :=
  propLogic46 _ _ _ Shared02.fact97 Shared03.fact510 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1484 : ¬(PrespectralSpace (sp49)) :=
  have _h3143 : Nonempty TopologyByExample.Helly.Space := condition1469
  have _h3144 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1470
  propLogic44 _ _ _ Shared02.fact96 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1485 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h3147 : Nonempty TopologyByExample.Helly.Space := condition1469
  have _h3148 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1470
  propLogic52 _ _ _ _ _ Shared03.fact520 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1486 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h3151 : Nonempty TopologyByExample.Helly.Space := condition1469
  have _h3152 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1470
  propLogic44 _ _ _ Shared02.fact104 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1487 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3155 : Nonempty TopologyByExample.Helly.Space := condition1469
  have _h3156 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1470
  propLogic44 _ _ _ Shared02.fact95 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1488 : ¬(Finite (sp49)) :=
  have _h3159 : Nonempty TopologyByExample.Helly.Space := condition1469
  have _h3160 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1470
  propLogic44 _ _ _ Shared02.fact101 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1489 : ¬(Countable (sp49)) :=
  have _h3163 : Nonempty TopologyByExample.Helly.Space := condition1469
  have _h3164 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1470
  propLogic44 _ _ _ Shared02.fact77 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1490 : FirstCountableTopology (sp49) :=
  propLogic46 _ _ _ Shared02.fact102 Shared03.fact542 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1491 : ¬(SecondCountableTopology (sp49)) :=
  have _h3169 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1470
  propLogic32 _ _ Shared02.fact100 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1492 : BaireSpace (sp49) :=
  have _h3172 : Nonempty TopologyByExample.Helly.Space := condition1469
  have _h3173 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1470
  propLogic48 _ _ _ _ _ _ _ Shared02.fact87 Shared03.fact510 Shared03.fact514 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1493 : T0Space (sp49) :=
  propLogic46 _ _ _ Shared02.fact106 Shared03.fact557 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1494 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic35 _ _ fact693 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1495 : ¬(T1Space (sp40)) :=
  have _h3180 : Nonempty (sp64) := condition718
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1496 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h3183 : Nonempty (sp64) := condition718
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1497 : ¬(T2Space (sp40)) :=
  have _h3186 : Nonempty (sp64) := condition718
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1498 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic35 _ _ fact697 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1499 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic35 _ _ fact698 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1500 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic35 _ _ fact699 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1501 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic79 _ _ fact700 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1502 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic99 _ _ _ fact701 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1503 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic35 _ _ fact702 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1504 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic35 _ _ fact703 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1505 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic36 _ _ fact704 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1506 : ¬(CompactSpace (sp40)) :=
  propLogic35 _ _ fact705 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1507 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic35 _ _ fact706 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1508 : ¬(PrespectralSpace (sp40)) :=
  propLogic35 _ _ fact707 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1509 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic36 _ _ fact708 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1510 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic35 _ _ fact709 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1511 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h3215 : Nonempty (sp64) := condition718
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1512 : ¬(Finite (sp40)) :=
  propLogic35 _ _ fact711 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1513 : ¬(Countable (sp40)) :=
  propLogic35 _ _ fact712 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1514 : FirstCountableTopology (sp40) :=
  propLogic36 _ _ fact713 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1515 : ¬(SecondCountableTopology (sp40)) :=
  propLogic35 _ _ fact714 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1516 : BaireSpace (sp40) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1517 : T0Space (sp40) :=
  propLogic36 _ _ fact716 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1518 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic31 _ _ fact717 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1519 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic31 _ _ fact722 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1520 : ¬(T1Space (sp19)) :=
  propLogic3 _ _ fact1519 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp19)))
private theorem fact1521 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic31 _ _ fact723 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1522 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic0 _ _ fact1521 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp19)))
private theorem fact1523 : TopologyByExample.PathPreconnectedSpace (sp19) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp45)))
private theorem fact1524 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp45)) :=
  have _h3244 : Nonempty (sp64) := condition718
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp64)))
private theorem fact1525 : ¬(TopologyByExample.ArcConnectedSpace (sp19)) :=
  propLogic32 _ _ fact1524 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp45)))
private theorem fact1526 : ¬(T2Space (sp19)) :=
  propLogic19 _ _ _ fact1523 fact1525 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp19)))
private theorem fact1527 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic31 _ _ fact724 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1528 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic32 _ _ fact725 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1529 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic100 _ _ _ fact726 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1530 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic31 _ _ fact727 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1531 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic31 _ _ fact728 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1532 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic30 _ _ fact729 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1533 : CompactSpace (sp19) :=
  propLogic30 _ _ fact730 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1534 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic31 _ _ fact731 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1535 : ¬(PrespectralSpace (sp19)) :=
  propLogic31 _ _ fact732 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1536 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic30 _ _ fact733 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1537 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic31 _ _ fact734 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1538 : PreconnectedSpace (sp19) :=
  propLogic1 _ _ fact1523 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp19)))
private theorem fact1539 : ¬(SecondCountableTopology (sp19)) :=
  propLogic31 _ _ fact739 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1540 : ¬(IndiscreteTopology (sp19)) :=
  propLogic0 _ _ fact1539 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp19)))
private theorem fact1541 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic15 _ _ _ fact1538 fact1540 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp19)))
private theorem fact1542 : ¬(Finite (sp19)) :=
  propLogic31 _ _ fact736 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1543 : ¬(Countable (sp19)) :=
  propLogic31 _ _ fact737 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1544 : FirstCountableTopology (sp19) :=
  propLogic30 _ _ fact738 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1545 : BaireSpace (sp19) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1546 : T0Space (sp19) :=
  propLogic30 _ _ fact741 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1547 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic47 _ _ _ Shared03.fact455 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1548 : ¬(T1Space (sp58)) :=
  propLogic47 _ _ _ Shared03.fact824 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1549 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic47 _ _ _ Shared03.fact813 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1550 : ¬(T2Space (sp58)) :=
  propLogic47 _ _ _ Shared03.fact826 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1551 : TopologyByExample.DSpace (sp58) :=
  propLogic70 _ _ _ Shared02.fact99 Shared03.fact433 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1552 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic70 _ _ _ Shared02.fact107 Shared03.fact435 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1553 : TopologyByExample.SoberSpace (sp58) :=
  propLogic70 _ _ _ Shared02.fact103 Shared03.fact434 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1554 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic44 _ _ _ Shared02.fact79 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1555 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact105 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1556 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact82 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1557 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact81 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1558 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic70 _ _ _ Shared02.fact98 Shared03.fact445 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1559 : CompactSpace (sp58) :=
  propLogic70 _ _ _ Shared02.fact83 Shared03.fact441 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1560 : LocallyCompactSpace (sp58) :=
  propLogic70 _ _ _ Shared02.fact97 Shared03.fact432 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1561 : ¬(PrespectralSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact96 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1562 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic70 _ _ _ Shared02.fact89 Shared03.fact932 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1563 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact104 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1564 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact95 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1565 : ¬(Finite (sp58)) :=
  propLogic44 _ _ _ Shared02.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1566 : ¬(Countable (sp58)) :=
  propLogic44 _ _ _ Shared02.fact77 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1567 : FirstCountableTopology (sp58) :=
  propLogic70 _ _ _ Shared02.fact102 Shared03.fact450 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1568 : ¬(SecondCountableTopology (sp58)) :=
  propLogic44 _ _ _ Shared02.fact100 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1569 : BaireSpace (sp58) :=
  propLogic70 _ _ _ Shared02.fact87 Shared02.fact838 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1570 : T0Space (sp58) :=
  propLogic70 _ _ _ Shared02.fact106 Shared03.fact457 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1571 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic35 _ _ fact84 («conditional_rule.closed-extension-t-d» (X := (sp59)))
private theorem fact1572 : ¬(T1Space (sp35)) :=
  have _h3339 : Nonempty (sp59) := condition749
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact1573 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h3342 : Nonempty (sp59) := condition749
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact1574 : ¬(T2Space (sp35)) :=
  have _h3345 : Nonempty (sp59) := condition749
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact1575 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic35 _ _ fact98 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact1576 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic35 _ _ fact100 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact1577 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic35 _ _ fact105 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact1578 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic79 _ _ fact110 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact1579 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic99 _ _ _ fact113 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact1580 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic35 _ _ fact117 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact1581 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic35 _ _ fact119 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact1582 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic36 _ _ fact121 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact1583 : ¬(CompactSpace (sp35)) :=
  propLogic35 _ _ fact124 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact1584 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic35 _ _ fact126 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact1585 : ¬(PrespectralSpace (sp35)) :=
  propLogic35 _ _ fact129 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact1586 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic35 _ _ fact131 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact1587 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic35 _ _ fact134 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact1588 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h3374 : Nonempty (sp59) := condition749
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1589 : ¬(Finite (sp35)) :=
  propLogic35 _ _ fact141 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact1590 : ¬(Countable (sp35)) :=
  propLogic35 _ _ fact143 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact1591 : FirstCountableTopology (sp35) :=
  propLogic36 _ _ fact638 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact1592 : SecondCountableTopology (sp35) :=
  propLogic36 _ _ fact747 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact1593 : BaireSpace (sp35) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact1594 : T0Space (sp35) :=
  propLogic36 _ _ fact150 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact1595 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic31 _ _ fact748 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1596 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic31 _ _ fact753 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1597 : ¬(T1Space (sp14)) :=
  propLogic3 _ _ fact1596 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp14)))
private theorem fact1598 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic31 _ _ fact764 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1599 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic3 _ _ fact1598 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp14)))
private theorem fact1600 : TopologyByExample.PathPreconnectedSpace (sp14) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp41)))
private theorem fact1601 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp41)) :=
  have _h3403 : Nonempty (sp59) := condition749
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp59)))
private theorem fact1602 : ¬(TopologyByExample.ArcConnectedSpace (sp14)) :=
  propLogic32 _ _ fact1601 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp41)))
private theorem fact1603 : ¬(T2Space (sp14)) :=
  propLogic19 _ _ _ fact1600 fact1602 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp14)))
private theorem fact1604 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic31 _ _ fact754 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1605 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic31 _ _ fact755 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1606 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic32 _ _ fact756 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1607 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic100 _ _ _ fact757 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1608 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic31 _ _ fact758 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1609 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic31 _ _ fact759 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1610 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic30 _ _ fact760 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1611 : CompactSpace (sp14) :=
  propLogic30 _ _ fact761 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1612 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic31 _ _ fact762 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1613 : ¬(PrespectralSpace (sp14)) :=
  propLogic31 _ _ fact763 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1614 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic31 _ _ fact765 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1615 : PreconnectedSpace (sp14) :=
  propLogic1 _ _ fact1600 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp14)))
private theorem fact1616 : ¬(IndiscreteTopology (sp14)) :=
  propLogic0 _ _ fact1614 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp14)))
private theorem fact1617 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic15 _ _ _ fact1615 fact1616 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp14)))
private theorem fact1618 : ¬(Finite (sp14)) :=
  propLogic31 _ _ fact767 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1619 : ¬(Countable (sp14)) :=
  propLogic31 _ _ fact768 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1620 : FirstCountableTopology (sp14) :=
  propLogic30 _ _ fact769 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1621 : SecondCountableTopology (sp14) :=
  propLogic30 _ _ fact770 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1622 : BaireSpace (sp14) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1623 : T0Space (sp14) :=
  propLogic30 _ _ fact772 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1624 : TopologyByExample.TDSpace (sp47) :=
  propLogic36 _ _ fact773 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1625 : ¬(T1Space (sp47)) :=
  have _h3450 : Nonempty (sp66) := condition799
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1626 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h3453 : Nonempty (sp66) := condition799
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1627 : ¬(T2Space (sp47)) :=
  have _h3456 : Nonempty (sp66) := condition799
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1628 : TopologyByExample.DSpace (sp47) :=
  propLogic36 _ _ fact777 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1629 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic35 _ _ fact778 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1630 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic35 _ _ fact779 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1631 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic79 _ _ fact780 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1632 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic99 _ _ _ fact781 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1633 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic35 _ _ fact782 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1634 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic35 _ _ fact783 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1635 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic35 _ _ fact784 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1636 : ¬(CompactSpace (sp47)) :=
  propLogic35 _ _ fact785 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1637 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic35 _ _ fact786 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1638 : ¬(PrespectralSpace (sp47)) :=
  propLogic35 _ _ fact787 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1639 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic36 _ _ fact788 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1640 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic35 _ _ fact789 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1641 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h3485 : Nonempty (sp66) := condition799
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1642 : ¬(Finite (sp47)) :=
  propLogic35 _ _ fact791 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1643 : ¬(Countable (sp47)) :=
  propLogic35 _ _ fact792 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1644 : FirstCountableTopology (sp47) :=
  propLogic36 _ _ fact793 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1645 : SecondCountableTopology (sp47) :=
  propLogic36 _ _ fact794 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1646 : BaireSpace (sp47) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1647 : T0Space (sp47) :=
  propLogic36 _ _ fact796 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1648 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic31 _ _ fact82 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1649 : ¬(T1Space (sp56)) :=
  have _h3502 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1650 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h3505 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1651 : ¬(T2Space (sp56)) :=
  have _h3508 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1652 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic31 _ _ fact86 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1653 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic31 _ _ fact91 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1654 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic31 _ _ fact104 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1655 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic32 _ _ fact109 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1656 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic100 _ _ _ fact112 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1657 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic31 _ _ fact116 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1658 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic31 _ _ fact115 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1659 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic30 _ _ fact102 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1660 : ¬(CompactSpace (sp56)) :=
  propLogic31 _ _ fact123 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1661 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic31 _ _ fact103 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1662 : ¬(PrespectralSpace (sp56)) :=
  propLogic31 _ _ fact128 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1663 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic30 _ _ fact317 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1664 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic31 _ _ fact133 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1665 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h3537 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1666 : ¬(Finite (sp56)) :=
  propLogic31 _ _ fact140 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1667 : ¬(Countable (sp56)) :=
  propLogic31 _ _ fact108 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1668 : FirstCountableTopology (sp56) :=
  propLogic30 _ _ fact637 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1669 : SecondCountableTopology (sp56) :=
  propLogic30 _ _ fact107 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1670 : BaireSpace (sp56) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1671 : T0Space (sp56) :=
  propLogic30 _ _ fact90 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1672 : TopologyByExample.TDSpace (sp22) :=
  propLogic30 _ _ fact797 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact1673 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp48)))
private theorem fact1674 : PreconnectedSpace (sp22) :=
  propLogic1 _ _ fact1673 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1675 : TopologyByExample.HasIsolatedPoint (sp22) :=
  propLogic26 _ («conditional_rule.closed-extension-isolated-point» (X := (sp48)))
private theorem fact1676 : PreconnectedSpace (sp48) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (sp66)))
private theorem fact1677 : ¬(TotallyDisconnectedSpace (sp66)) :=
  propLogic55 _ _ _ Shared01.fact194 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1678 : ¬(TopologyByExample.HasDispersionPoint (sp48)) :=
  propLogic114 _ _ fact1677 («conditional_rule.open-extension-dispersion-point» (X := (sp66)))
private theorem fact1679 : ¬(CompletelyNormalSpace (sp66)) :=
  propLogic55 _ _ _ Shared01.fact179 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1680 : ¬(CompletelyNormalSpace (sp48)) :=
  propLogic35 _ _ fact1679 («conditional_rule.open-extension-completely-normal» (X := (sp66)))
private theorem fact1681 : ¬(TopologyByExample.BiconnectedSpace (sp48)) :=
  propLogic116 _ _ _ _ fact800 fact1678 fact1680 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp48)) (h1 := h1) (h3 := h3))
private theorem fact1682 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic117 _ _ _ fact1676 fact1681 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp48)))
private theorem fact1683 : ¬(Subsingleton (sp22)) :=
  propLogic3 _ _ fact1682 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp22)))
private theorem fact1684 : ¬(T1Space (sp22)) :=
  propLogic4 _ _ _ _ fact1674 fact1675 fact1683 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp22)))
private theorem fact1685 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic31 _ _ fact804 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1686 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic0 _ _ fact1685 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1687 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp48)) :=
  have _h3584 : Nonempty (sp66) := condition799
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp66)))
private theorem fact1688 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic32 _ _ fact1687 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp48)))
private theorem fact1689 : ¬(T2Space (sp22)) :=
  propLogic19 _ _ _ fact1673 fact1688 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1690 : TopologyByExample.DSpace (sp22) :=
  propLogic30 _ _ fact803 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1691 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic31 _ _ fact805 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1692 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic32 _ _ fact806 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1693 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic100 _ _ _ fact807 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1694 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic31 _ _ fact808 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1695 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic31 _ _ fact809 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1696 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic31 _ _ fact810 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1697 : CompactSpace (sp22) :=
  propLogic30 _ _ fact811 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1698 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic31 _ _ fact812 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1699 : ¬(PrespectralSpace (sp22)) :=
  propLogic31 _ _ fact813 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1700 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic30 _ _ fact814 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1701 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic31 _ _ fact815 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1702 : ¬(IndiscreteTopology (sp22)) :=
  propLogic0 _ _ fact1701 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1703 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic15 _ _ _ fact1674 fact1702 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1704 : ¬(Finite (sp22)) :=
  propLogic31 _ _ fact817 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1705 : ¬(Countable (sp22)) :=
  propLogic31 _ _ fact818 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1706 : FirstCountableTopology (sp22) :=
  propLogic30 _ _ fact819 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1707 : SecondCountableTopology (sp22) :=
  propLogic30 _ _ fact820 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1708 : BaireSpace (sp22) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1709 : T0Space (sp22) :=
  propLogic30 _ _ fact822 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1710 : TopologyByExample.TDSpace (sp65) :=
  propLogic36 _ _ Shared00.fact191 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact1711 : TopologyByExample.UltraconnectedSpace (sp65) :=
  propLogic26 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.KTopology)))
private theorem fact1712 : ¬(LocallyPathConnectedSpace (sp65)) :=
  propLogic35 _ _ Shared00.fact163 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1713 : ¬(IndiscreteTopology (sp65)) :=
  propLogic0 _ _ fact1712 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp65)))
private theorem fact1714 : ¬(R0Space (sp65)) :=
  propLogic11 _ _ _ fact1711 fact1713 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (sp65)))
private theorem fact1715 : ¬(T1Space (sp65)) :=
  propLogic3 _ _ fact1714 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp65)))
private theorem fact1716 : FirstCountableTopology (sp65) :=
  propLogic36 _ _ Shared00.fact189 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1717 : WeaklyLocallyCompactSpace (sp65) :=
  propLogic26 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1718 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact1719 : ¬(TopologyByExample.SemiregularSpace (sp65)) :=
  propLogic79 _ _ fact1718 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact1720 : ¬(RegularSpace (sp65)) :=
  propLogic0 _ _ fact1719 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp65)))
private theorem fact1721 : ¬(T2Space (sp65)) :=
  propLogic97 _ _ _ fact1717 fact1720 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp65)))
private theorem fact1722 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp65)) :=
  propLogic15 _ _ _ fact1716 fact1721 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp65)))
private theorem fact1723 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic0 _ _ fact1722 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp65)))
private theorem fact1724 : TopologyByExample.DSpace (sp65) :=
  propLogic36 _ _ Shared00.fact185 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact1725 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic36 _ _ Shared00.fact194 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1726 : TopologyByExample.SoberSpace (sp65) :=
  propLogic36 _ _ Shared00.fact180 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact1727 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic35 _ _ Shared00.fact164 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact1728 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic35 _ _ Shared00.fact192 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact1729 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic35 _ _ Shared00.fact170 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact1730 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic35 _ _ Shared00.fact169 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact1731 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic35 _ _ Shared00.fact181 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1732 : CompactSpace (sp65) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1733 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic35 _ _ Shared00.fact168 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1734 : ¬(PrespectralSpace (sp65)) :=
  propLogic35 _ _ Shared00.fact177 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact1735 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic36 _ _ Shared00.fact173 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact1736 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic35 _ _ Shared00.fact190 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact1737 : PreconnectedSpace (sp65) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1738 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic15 _ _ _ fact1737 fact1713 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp65)))
private theorem fact1739 : ¬(Finite (sp65)) :=
  propLogic35 _ _ Shared00.fact187 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact1740 : ¬(Countable (sp65)) :=
  propLogic35 _ _ Shared00.fact184 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1741 : SecondCountableTopology (sp65) :=
  propLogic36 _ _ Shared00.fact188 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1742 : BaireSpace (sp65) :=
  propLogic36 _ _ Shared00.fact171 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact1743 : T0Space (sp65) :=
  propLogic36 _ _ Shared00.fact193 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact1744 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic31 _ _ fact823 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1745 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic31 _ _ fact827 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1746 : ¬(T1Space (sp37)) :=
  propLogic3 _ _ fact1745 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp37)))
private theorem fact1747 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic31 _ _ fact828 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1748 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic0 _ _ fact1747 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp37)))
private theorem fact1749 : TopologyByExample.PathPreconnectedSpace (sp37) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp61)))
private theorem fact1750 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp61)) :=
  have _h3709 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1751 : ¬(TopologyByExample.ArcConnectedSpace (sp37)) :=
  propLogic32 _ _ fact1750 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp61)))
private theorem fact1752 : ¬(T2Space (sp37)) :=
  propLogic19 _ _ _ fact1749 fact1751 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp37)))
private theorem fact1753 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic31 _ _ fact829 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1754 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic32 _ _ fact830 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1755 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic100 _ _ _ fact831 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1756 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic31 _ _ fact832 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1757 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic31 _ _ fact833 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1758 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic30 _ _ fact834 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1759 : CompactSpace (sp37) :=
  propLogic30 _ _ fact835 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1760 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic31 _ _ fact836 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1761 : ¬(PrespectralSpace (sp37)) :=
  propLogic31 _ _ fact837 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1762 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic30 _ _ fact838 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1763 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic31 _ _ fact839 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1764 : PreconnectedSpace (sp37) :=
  propLogic1 _ _ fact1749 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp37)))
private theorem fact1765 : ¬(IndiscreteTopology (sp37)) :=
  propLogic0 _ _ fact1763 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp37)))
private theorem fact1766 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic15 _ _ _ fact1764 fact1765 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp37)))
private theorem fact1767 : ¬(Finite (sp37)) :=
  propLogic31 _ _ fact841 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1768 : ¬(Countable (sp37)) :=
  propLogic31 _ _ fact842 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1769 : FirstCountableTopology (sp37) :=
  propLogic30 _ _ fact843 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1770 : SecondCountableTopology (sp37) :=
  propLogic30 _ _ fact844 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1771 : BaireSpace (sp37) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1772 : T0Space (sp37) :=
  propLogic30 _ _ fact846 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1773 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1307 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1774 : ¬(TopologyByExample.PSpace TopologyByExample.IrregularLattice) :=
  propLogic119 _ _ _ _ fact1276 fact1773 fact1302 (fun _ _ _ ↦ «conditional_rule.p-space-lindelof-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1775 : ¬(AlexandrovDiscrete TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1774 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1776 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice) :=
  propLogic11 _ _ _ fact1278 fact1775 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1777 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic21 _ _ _ fact1276 fact1302 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1778 : ¬(LocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1777 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1779 : ¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1778 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1780 : ¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1779 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1781 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic10 _ _ _ fact1288 fact1778 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1782 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
private theorem fact1783 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1782 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1784 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1783 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1785 : ¬(PrespectralSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact1778 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1786 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1784 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1787 : ¬(Finite TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1784 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1788 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1307 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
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
theorem witness181 : (¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T1Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T2Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(Finite TopologyByExample.JohnstoneDcpoSpace)) ∧ (Countable TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace)) := ⟨Shared02.fact127, Shared02.fact129, Shared02.fact123, Shared02.fact130, Shared02.fact120, Shared02.fact122, Shared02.fact126, Shared02.fact109, Shared02.fact125, Shared02.fact113, Shared02.fact112, Shared02.fact117, Shared02.fact116, Shared02.fact118, Shared02.fact119, Shared02.fact115, Shared02.fact124, Shared02.fact132, Shared02.fact121, Shared02.fact110, Shared02.fact108, Shared02.fact111, Shared02.fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow (TopologyByExample.JohnstoneDcpoSpace) = (fun i ↦ (557328 : Nat).testBit i.val) :=
  Core.mk_realises 557328 (dec_false Shared02.fact127) (dec_false Shared02.fact129) (dec_false Shared02.fact123) (dec_false Shared02.fact130) (dec_true Shared02.fact120) (dec_false Shared02.fact122) (dec_false Shared02.fact126) (dec_false Shared02.fact109) (dec_true Shared02.fact125) (dec_false Shared02.fact113) (dec_false Shared02.fact112) (dec_false Shared02.fact117) (dec_false Shared02.fact116) (dec_false Shared02.fact118) (dec_false Shared02.fact119) (dec_true Shared02.fact115) (dec_false Shared02.fact124) (dec_false Shared02.fact132) (dec_false Shared02.fact121) (dec_true Shared02.fact110) (dec_false Shared02.fact108) (dec_false Shared02.fact111) (dec_false Shared02.fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JohnstoneDcpoSpace), inferInstance, Shared02.fact128, realises181⟩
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
theorem witness289 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared02.fact811, fact742, fact743, fact744, Shared02.fact794, Shared02.fact816, Shared02.fact808, Shared02.fact774, Shared02.fact804, Shared02.fact775, Shared02.fact776, Shared02.fact790, Shared02.fact783, Shared02.fact802, Shared02.fact784, Shared02.fact780, Shared02.fact803, fact745, Shared02.fact795, Shared02.fact791, Shared02.fact800, Shared02.fact805, fact746⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises289 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  Core.mk_realises 1095696 (dec_false Shared02.fact811) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_true Shared02.fact794) (dec_false Shared02.fact816) (dec_false Shared02.fact808) (dec_false Shared02.fact774) (dec_false Shared02.fact804) (dec_false Shared02.fact775) (dec_false Shared02.fact776) (dec_true Shared02.fact790) (dec_true Shared02.fact783) (dec_true Shared02.fact802) (dec_false Shared02.fact784) (dec_true Shared02.fact780) (dec_false Shared02.fact803) (dec_false fact745) (dec_false Shared02.fact795) (dec_false Shared02.fact791) (dec_true Shared02.fact800) (dec_false Shared02.fact805) (dec_false fact746)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared02.fact814, realises289⟩
-- 00000000000100000000110: product(telophase, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness331 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact84, fact88, fact93, fact96, fact98, fact100, fact105, fact110, fact113, fact117, fact119, fact121, fact124, fact126, fact129, fact131, fact134, fact138, fact141, fact143, fact638, fact747, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises331 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  Core.mk_realises 3147776 (dec_false fact84) (dec_false fact88) (dec_false fact93) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_false fact105) (dec_false fact110) (dec_false fact113) (dec_false fact117) (dec_false fact119) (dec_true fact121) (dec_false fact124) (dec_false fact126) (dec_false fact129) (dec_false fact131) (dec_false fact134) (dec_false fact138) (dec_false fact141) (dec_false fact143) (dec_true fact638) (dec_true fact747) (dec_false fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow331 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact150, realises331⟩
-- 00000000000110000000110: open-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness338 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact748, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises338 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  Core.mk_realises 3151872 (dec_false fact748) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_true fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_true fact769) (dec_true fact770) (dec_false fact771)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow338 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact772, realises338⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true fact773) (dec_true fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_true fact793) (dec_true fact794) (dec_false fact795)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, fact796, realises375⟩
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
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact797, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact797) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_true fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_true fact811) (dec_false fact812) (dec_false fact813) (dec_true fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_true fact819) (dec_true fact820) (dec_false fact821)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact822, realises383⟩
-- 00000000000110010000110: open-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness386 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises386 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  Core.mk_realises 3184640 (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834) (dec_true fact835) (dec_false fact836) (dec_false fact837) (dec_true fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_true fact843) (dec_true fact844) (dec_false fact845)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow386 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact846, realises386⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_true fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_true fact869)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact870, realises501⟩
-- 00001000100000000000001: closed-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness511 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises511 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  Core.mk_realises 4194576 (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_true fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_true fact893)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow511 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact894, realises511⟩
-- 00000000000100000000001: closed-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness512 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises512 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  Core.mk_realises 4196352 (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow512 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact918, realises512⟩
-- 00001000000010000000001: closed-extension(open-extension(product(telophase, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness515 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact919, fact920, fact922, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact921, fact938, fact945, fact946, fact947, fact943, fact948, fact949⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises515 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  Core.mk_realises 4198416 (dec_false fact919) (dec_false fact920) (dec_false fact922) (dec_false fact926) (dec_true fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_true fact935) (dec_false fact936) (dec_false fact937) (dec_false fact921) (dec_false fact938) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact943) (dec_false fact948) (dec_true fact949)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow515 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact950, realises515⟩
-- 00001000100010000000001: closed-extension(open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness524 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact951, fact952, fact954, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact953, fact970, fact977, fact978, fact979, fact975, fact980, fact981⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises524 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  Core.mk_realises 4198672 (dec_false fact951) (dec_false fact952) (dec_false fact954) (dec_false fact958) (dec_true fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_true fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_false fact953) (dec_false fact970) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact975) (dec_false fact980) (dec_true fact981)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow524 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact982, realises524⟩
-- 00000000000110000000001: closed-extension(open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness525 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact983, fact985, fact987, fact991, fact984, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact986, fact1002, fact1009, fact1010, fact1011, fact1007, fact1012, fact1013⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises525 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  Core.mk_realises 4200448 (dec_false fact983) (dec_false fact985) (dec_false fact987) (dec_false fact991) (dec_false fact984) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_true fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact986) (dec_false fact1002) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1007) (dec_false fact1012) (dec_true fact1013)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow525 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1014, realises525⟩
-- 00001000100000010000001: closed-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness593 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises593 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  Core.mk_realises 4227344 (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_true fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_true fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow593 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1038, realises593⟩
-- 00000000000100010000001: closed-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness594 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises594 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  Core.mk_realises 4229120 (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_true fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_true fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_true fact1061)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow594 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1062, realises594⟩
-- 00001000100010010000001: closed-extension(open-extension(sum(either-or, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness607 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1063, fact1064, fact1066, fact1070, fact1071, fact1065, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1089, fact1090, fact1091, fact1087, fact1092, fact1093⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises607 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  Core.mk_realises 4231440 (dec_false fact1063) (dec_false fact1064) (dec_false fact1066) (dec_false fact1070) (dec_true fact1071) (dec_false fact1065) (dec_false fact1072) (dec_false fact1073) (dec_true fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1078) (dec_false fact1079) (dec_false fact1080) (dec_true fact1081) (dec_false fact1082) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1087) (dec_false fact1092) (dec_true fact1093)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow607 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1094, realises607⟩
-- 00000000000110010000001: closed-extension(open-extension(sum(spec-reals, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness608 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1095, fact1097, fact1099, fact1103, fact1096, fact1098, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1121, fact1122, fact1123, fact1119, fact1124, fact1125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises608 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  Core.mk_realises 4233216 (dec_false fact1095) (dec_false fact1097) (dec_false fact1099) (dec_false fact1103) (dec_false fact1096) (dec_false fact1098) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_true fact1109) (dec_true fact1110) (dec_false fact1111) (dec_false fact1112) (dec_true fact1113) (dec_false fact1114) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1119) (dec_false fact1124) (dec_true fact1125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow608 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1126, realises608⟩
-- 00000000100000000001001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness682 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1128, fact1129, fact1130, fact1131, fact1133, fact1135, fact1137, fact1139, fact1141, fact1143, fact1145, fact1147, fact1149, fact1151, fact1153, fact1154, fact1155, fact1156, fact1157, fact1160, fact1162, fact1164, fact1166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises682 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  Core.mk_realises 4718848 (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1133) (dec_false fact1135) (dec_false fact1137) (dec_false fact1139) (dec_true fact1141) (dec_false fact1143) (dec_false fact1145) (dec_false fact1147) (dec_false fact1149) (dec_false fact1151) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_true fact1160) (dec_false fact1162) (dec_false fact1164) (dec_true fact1166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow682 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1168, realises682⟩
-- 00001000100000000001001: closed-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness683 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises683 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  Core.mk_realises 4718864 (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_true fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_true fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow683 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact1192, realises683⟩
-- 00000000100010000001001: open-extension(sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness693 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact1193, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises693 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  Core.mk_realises 4722944 (dec_false fact1193) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_true fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_true fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_true fact1214) (dec_false fact1215) (dec_false fact1216) (dec_true fact1217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow693 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact1218, realises693⟩
-- 00001000100010000001001: closed-extension(open-extension(sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness694 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact1219, fact1220, fact1222, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1221, fact1238, fact1245, fact1246, fact1247, fact1243, fact1248, fact1249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises694 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  Core.mk_realises 4722960 (dec_false fact1219) (dec_false fact1220) (dec_false fact1222) (dec_false fact1226) (dec_true fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_true fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1221) (dec_false fact1238) (dec_false fact1245) (dec_false fact1246) (dec_true fact1247) (dec_false fact1243) (dec_false fact1248) (dec_true fact1249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow694 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact1250, realises694⟩
-- 00001000000000010001001: closed-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness705 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises705 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  Core.mk_realises 4751376 (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_true fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow705 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1274, realises705⟩
-- 11111110000000010001001: sum(arens-space, irregular-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness713 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) := ⟨fact1279, fact1280, fact1282, fact1283, fact1285, fact1287, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1299, fact1300, fact1305, fact1306, fact1310, fact1311, fact1312, fact1314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises713 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)) = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  Core.mk_realises 4751487 (dec_true fact1279) (dec_true fact1280) (dec_true fact1282) (dec_true fact1283) (dec_true fact1285) (dec_true fact1287) (dec_true fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_true fact1299) (dec_false fact1300) (dec_false fact1305) (dec_false fact1306) (dec_true fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow713 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)), inferInstance, fact1316, realises713⟩
-- 00000000100000010001001: sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness714 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1127, fact1317, fact1318, fact1319, fact1132, fact1134, fact1136, fact1138, fact1140, fact1142, fact1144, fact1146, fact1148, fact1150, fact1152, fact1320, fact1321, fact1322, fact1323, fact1159, fact1161, fact1163, fact1165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises714 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  Core.mk_realises 4751616 (dec_false fact1127) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1132) (dec_false fact1134) (dec_false fact1136) (dec_false fact1138) (dec_true fact1140) (dec_false fact1142) (dec_false fact1144) (dec_false fact1146) (dec_false fact1148) (dec_false fact1150) (dec_false fact1152) (dec_true fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_true fact1159) (dec_false fact1161) (dec_false fact1163) (dec_true fact1165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow714 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1167, realises714⟩
-- 00001000100000010001001: closed-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness715 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) := ⟨Shared01.fact119, Shared01.fact122, Shared01.fact107, Shared01.fact123, fact1324, Shared01.fact124, Shared01.fact117, Shared01.fact86, Shared01.fact113, Shared01.fact91, Shared01.fact93, Shared01.fact102, Shared01.fact97, Shared01.fact108, Shared01.fact101, Shared01.fact95, Shared01.fact110, Shared01.fact125, Shared01.fact104, fact1158, Shared01.fact105, Shared01.fact114, Shared01.fact92⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises715 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  Core.mk_realises 4751632 (dec_false Shared01.fact119) (dec_false Shared01.fact122) (dec_false Shared01.fact107) (dec_false Shared01.fact123) (dec_true fact1324) (dec_false Shared01.fact124) (dec_false Shared01.fact117) (dec_false Shared01.fact86) (dec_true Shared01.fact113) (dec_false Shared01.fact91) (dec_false Shared01.fact93) (dec_false Shared01.fact102) (dec_false Shared01.fact97) (dec_false Shared01.fact108) (dec_false Shared01.fact101) (dec_true Shared01.fact95) (dec_false Shared01.fact110) (dec_false Shared01.fact125) (dec_false Shared01.fact104) (dec_true fact1158) (dec_false Shared01.fact105) (dec_false Shared01.fact114) (dec_true Shared01.fact92)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow715 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared01.fact121, realises715⟩
-- 00001000000010010001001: closed-extension(open-extension(sum(rationals, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness718 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1325, fact1326, fact1328, fact1332, fact1333, fact1327, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1351, fact1352, fact1353, fact1349, fact1354, fact1355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises718 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  Core.mk_realises 4755472 (dec_false fact1325) (dec_false fact1326) (dec_false fact1328) (dec_false fact1332) (dec_true fact1333) (dec_false fact1327) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact1343) (dec_false fact1344) (dec_false fact1351) (dec_false fact1352) (dec_true fact1353) (dec_false fact1349) (dec_false fact1354) (dec_true fact1355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow718 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1356, realises718⟩
-- 00000000100010010001001: open-extension(sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness726 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1357, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises726 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  Core.mk_realises 4755712 (dec_false fact1357) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_true fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_true fact1371) (dec_false fact1372) (dec_false fact1373) (dec_true fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_true fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow726 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1382, realises726⟩
-- 00001000100010010001001: closed-extension(open-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness727 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1383, fact1384, fact1386, fact1390, fact1391, fact1385, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1409, fact1410, fact1411, fact1407, fact1412, fact1413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises727 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  Core.mk_realises 4755728 (dec_false fact1383) (dec_false fact1384) (dec_false fact1386) (dec_false fact1390) (dec_true fact1391) (dec_false fact1385) (dec_false fact1392) (dec_false fact1393) (dec_true fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_true fact1398) (dec_false fact1399) (dec_false fact1400) (dec_true fact1401) (dec_false fact1402) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_false fact1407) (dec_false fact1412) (dec_true fact1413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow727 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1414, realises727⟩
-- 00000000000100000000101: closed-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness748 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises748 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  Core.mk_realises 5244928 (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_true fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_true fact1435) (dec_false fact1436) (dec_true fact1437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow748 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1438, realises748⟩
-- 00000000000110000000101: closed-extension(open-extension(sum(long-ray, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness755 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1439, fact1441, fact1443, fact1447, fact1440, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1442, fact1458, fact1462, fact1463, fact1464, fact1465, fact1460, fact1466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises755 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  Core.mk_realises 5249024 (dec_false fact1439) (dec_false fact1441) (dec_false fact1443) (dec_false fact1447) (dec_false fact1440) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_true fact1454) (dec_true fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1442) (dec_false fact1458) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_false fact1460) (dec_true fact1466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow755 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1467, realises755⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1468, fact1471, fact1472, fact1473, fact1474, fact1476, fact1475, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1468) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_true fact1474) (dec_true fact1476) (dec_true fact1475) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_true fact1482) (dec_true fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_true fact1490) (dec_false fact1491) (dec_true fact1492)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1493, realises773⟩
-- 00000000000100010000101: closed-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness817 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises817 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  Core.mk_realises 5277696 (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_true fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_true fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_true fact1514) (dec_false fact1515) (dec_true fact1516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow817 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1517, realises817⟩
-- 00000000000110010000101: closed-extension(open-extension(sum(long-ray, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness824 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1518, fact1520, fact1522, fact1526, fact1519, fact1521, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1541, fact1542, fact1543, fact1544, fact1539, fact1545⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises824 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  Core.mk_realises 5281792 (dec_false fact1518) (dec_false fact1520) (dec_false fact1522) (dec_false fact1526) (dec_false fact1519) (dec_false fact1521) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_true fact1532) (dec_true fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_false fact1537) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_true fact1544) (dec_false fact1539) (dec_true fact1545)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow824 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1546, realises824⟩
-- 00001110000111010000101: sum(helly-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness841 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises841 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  Core.mk_realises 5290096 (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_true fact1551) (dec_true fact1552) (dec_true fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_true fact1558) (dec_true fact1559) (dec_true fact1560) (dec_false fact1561) (dec_true fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_true fact1567) (dec_false fact1568) (dec_true fact1569)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow841 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1570, realises841⟩
-- 00000000000100000000111: closed-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness895 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises895 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  Core.mk_realises 7342080 (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_true fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_true fact1591) (dec_true fact1592) (dec_true fact1593)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow895 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1594, realises895⟩
-- 00000000000110000000111: closed-extension(open-extension(product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness902 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1595, fact1597, fact1599, fact1603, fact1596, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1598, fact1614, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises902 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  Core.mk_realises 7346176 (dec_false fact1595) (dec_false fact1597) (dec_false fact1599) (dec_false fact1603) (dec_false fact1596) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_true fact1610) (dec_true fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1598) (dec_false fact1614) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_true fact1620) (dec_true fact1621) (dec_true fact1622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow902 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1623, realises902⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_true fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_true fact1644) (dec_true fact1645) (dec_true fact1646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1647, realises954⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨Shared00.fact191, Shared00.fact182, Shared00.fact172, Shared00.fact165, Shared00.fact185, Shared00.fact194, Shared00.fact180, Shared00.fact164, Shared00.fact192, Shared00.fact170, Shared00.fact169, Shared00.fact181, Shared00.fact176, Shared00.fact168, Shared00.fact177, Shared00.fact173, Shared00.fact190, Shared00.fact195, Shared00.fact187, Shared00.fact184, Shared00.fact189, Shared00.fact188, Shared00.fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true Shared00.fact191) (dec_true Shared00.fact182) (dec_true Shared00.fact172) (dec_true Shared00.fact165) (dec_true Shared00.fact185) (dec_true Shared00.fact194) (dec_true Shared00.fact180) (dec_false Shared00.fact164) (dec_false Shared00.fact192) (dec_false Shared00.fact170) (dec_false Shared00.fact169) (dec_false Shared00.fact181) (dec_false Shared00.fact176) (dec_false Shared00.fact168) (dec_false Shared00.fact177) (dec_true Shared00.fact173) (dec_false Shared00.fact190) (dec_false Shared00.fact195) (dec_false Shared00.fact187) (dec_false Shared00.fact184) (dec_true Shared00.fact189) (dec_true Shared00.fact188) (dec_true Shared00.fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, Shared00.fact193, realises957⟩
-- 00000000000100010000111: closed-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness958 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) := ⟨fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises958 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  Core.mk_realises 7374848 (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_true fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_true fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_true fact1668) (dec_true fact1669) (dec_true fact1670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow958 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact1671, realises958⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1672, fact1684, fact1686, fact1689, fact1690, fact1685, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1672) (dec_false fact1684) (dec_false fact1686) (dec_false fact1689) (dec_true fact1690) (dec_false fact1685) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_true fact1697) (dec_false fact1698) (dec_false fact1699) (dec_true fact1700) (dec_false fact1701) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_true fact1706) (dec_true fact1707) (dec_true fact1708)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1709, realises962⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact1710, fact1715, fact1723, fact1721, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1738, fact1739, fact1740, fact1716, fact1741, fact1742⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact1710) (dec_false fact1715) (dec_false fact1723) (dec_false fact1721) (dec_true fact1724) (dec_true fact1725) (dec_true fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_true fact1732) (dec_false fact1733) (dec_false fact1734) (dec_true fact1735) (dec_false fact1736) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_true fact1716) (dec_true fact1741) (dec_true fact1742)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact1743, realises964⟩
-- 00000000000110010000111: closed-extension(open-extension(hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness965 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1744, fact1746, fact1748, fact1752, fact1745, fact1747, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises965 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  Core.mk_realises 7378944 (dec_false fact1744) (dec_false fact1746) (dec_false fact1748) (dec_false fact1752) (dec_false fact1745) (dec_false fact1747) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_true fact1758) (dec_true fact1759) (dec_false fact1760) (dec_false fact1761) (dec_true fact1762) (dec_false fact1763) (dec_false fact1766) (dec_false fact1767) (dec_false fact1768) (dec_true fact1769) (dec_true fact1770) (dec_true fact1771)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow965 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1772, realises965⟩
-- 11111110000000010001111: irregular-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1064 : (TopologyByExample.TDSpace TopologyByExample.IrregularLattice) ∧ (T1Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.KCSpace TopologyByExample.IrregularLattice) ∧ (T2Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.DSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.SoberSpace TopologyByExample.IrregularLattice) ∧ (¬(AlexandrovDiscrete TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(CompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(LocallyCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(PrespectralSpace TopologyByExample.IrregularLattice)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice)) ∧ (¬(Finite TopologyByExample.IrregularLattice)) ∧ (Countable TopologyByExample.IrregularLattice) ∧ (FirstCountableTopology TopologyByExample.IrregularLattice) ∧ (SecondCountableTopology TopologyByExample.IrregularLattice) ∧ (BaireSpace TopologyByExample.IrregularLattice) := ⟨fact1278, fact1277, fact1281, fact1276, fact1284, fact1286, fact1288, fact1775, fact1776, fact1780, fact1779, fact1781, fact1784, fact1778, fact1785, fact1298, fact1786, fact1304, fact1787, fact1309, fact1788, fact1307, fact1313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1064 : Core.studyRow (TopologyByExample.IrregularLattice) = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  Core.mk_realises 7897215 (dec_true fact1278) (dec_true fact1277) (dec_true fact1281) (dec_true fact1276) (dec_true fact1284) (dec_true fact1286) (dec_true fact1288) (dec_false fact1775) (dec_false fact1776) (dec_false fact1780) (dec_false fact1779) (dec_false fact1781) (dec_false fact1784) (dec_false fact1778) (dec_false fact1785) (dec_true fact1298) (dec_false fact1786) (dec_false fact1304) (dec_false fact1787) (dec_true fact1309) (dec_true fact1788) (dec_true fact1307) (dec_true fact1313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1064 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IrregularLattice), inferInstance, fact1315, realises1064⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
