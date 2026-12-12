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
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp6 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp17 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp24 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp26 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp28 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp29 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp31 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp33 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp37 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp38 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp39 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp40 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp41 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp42 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp45 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp46 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp49 := (TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp50 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp51 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp52 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp53 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp55 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp56 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp57 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp58 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp59 := TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp60 := (TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp61 := (TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp63 := TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp64 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)
private noncomputable abbrev sp65 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp66 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp67 := TopologyByExample.OpenExtension (TopologyByExample.KTopology)
private noncomputable abbrev sp68 := (TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp69 := (ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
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
private theorem fact2 : ¬(TopologyByExample.TDSpace (sp61)) :=
  have _h3 : Nonempty TopologyByExample.Telophase := condition0
  have _h5 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic15 _ _ _ Shared03.fact104 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(T1Space (sp61)) :=
  have _h8 : Nonempty TopologyByExample.Telophase := condition0
  have _h9 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic15 _ _ _ Shared00.fact287 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h12 : Nonempty TopologyByExample.Telophase := condition0
  have _h13 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic65 _ _ _ Shared00.fact281 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(T2Space (sp61)) :=
  have _h16 : Nonempty TopologyByExample.Telophase := condition0
  have _h17 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic15 _ _ _ Shared00.fact288 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : TopologyByExample.DSpace (sp61) :=
  propLogic32 _ _ _ Shared03.fact996 Shared03.fact98 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  have _h22 : Nonempty TopologyByExample.Telophase := condition0
  have _h23 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic66 _ _ _ _ _ Shared03.fact101 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  have _h26 : Nonempty TopologyByExample.Telophase := condition0
  have _h27 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic15 _ _ _ Shared03.fact102 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h30 : Nonempty TopologyByExample.Telophase := condition0
  have _h31 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic15 _ _ _ Shared03.fact71 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h34 : Nonempty TopologyByExample.Telophase := condition0
  have _h35 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic52 _ _ _ _ _ Shared03.fact966 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h38 : Nonempty TopologyByExample.Telophase := condition0
  have _h39 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic15 _ _ _ Shared03.fact76 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h42 : Nonempty TopologyByExample.Telophase := condition0
  have _h43 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic15 _ _ _ Shared03.fact75 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h46 : Nonempty TopologyByExample.Telophase := condition0
  have _h47 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic15 _ _ _ Shared03.fact84 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact14 : ¬(CompactSpace (sp61)) :=
  have _h50 : Nonempty TopologyByExample.Telophase := condition0
  have _h51 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic15 _ _ _ Shared03.fact82 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact15 : ¬(LocallyCompactSpace (sp61)) :=
  have _h54 : Nonempty TopologyByExample.Telophase := condition0
  have _h55 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic65 _ _ _ Shared03.fact85 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact16 : ¬(PrespectralSpace (sp61)) :=
  have _h58 : Nonempty TopologyByExample.Telophase := condition0
  have _h59 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic15 _ _ _ Shared03.fact86 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h62 : Nonempty TopologyByExample.Telophase := condition0
  have _h63 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic64 _ _ _ _ _ Shared03.fact942 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact18 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h66 : Nonempty TopologyByExample.Telophase := condition0
  have _h67 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic15 _ _ _ Shared03.fact95 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h70 : Nonempty TopologyByExample.Telophase := condition0
  have _h71 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic15 _ _ _ Shared00.fact290 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact20 : ¬(Finite (sp61)) :=
  have _h74 : Nonempty TopologyByExample.Telophase := condition0
  have _h75 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic15 _ _ _ Shared03.fact89 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact21 : ¬(Countable (sp61)) :=
  have _h78 : Nonempty TopologyByExample.Telophase := condition0
  have _h79 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic20 _ _ _ Shared03.fact953 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact22 : ¬(FirstCountableTopology (sp61)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition0
  propLogic26 _ _ Shared03.fact70 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : ¬(SecondCountableTopology (sp61)) :=
  have _h85 : Nonempty TopologyByExample.Telophase := condition0
  propLogic26 _ _ Shared03.fact74 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(BaireSpace (sp61)) :=
  have _h88 : Nonempty TopologyByExample.Telophase := condition0
  have _h89 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic63 _ _ _ _ _ _ _ Shared00.fact272 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact25 : T0Space (sp61) :=
  propLogic32 _ _ _ Shared03.fact974 Shared03.fact106 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact26 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic12 _ _ _ Shared03.fact1243 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact27 : ¬(T1Space (sp28)) :=
  propLogic12 _ _ _ Shared02.fact958 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic12 _ _ _ Shared01.fact989 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact29 : ¬(T2Space (sp28)) :=
  propLogic12 _ _ _ Shared01.fact993 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact30 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic12 _ _ _ Shared03.fact1123 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic12 _ _ _ Shared03.fact1139 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic12 _ _ _ Shared03.fact1140 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact33 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic12 _ _ _ Shared01.fact980 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact34 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic70 _ _ _ Shared03.fact97 Shared03.fact1302 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact35 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact1133 fact34 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact36 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic12 _ _ _ Shared01.fact982 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact37 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic14 _ _ _ Shared03.fact75 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact38 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic16 _ _ _ fact37 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact39 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic14 _ _ _ Shared03.fact84 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact40 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic16 _ _ _ fact39 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact41 : ¬(CompactSpace (sp28)) :=
  propLogic12 _ _ _ Shared01.fact985 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact42 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic14 _ _ _ Shared03.fact85 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact43 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic16 _ _ _ fact42 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact44 : ¬(PrespectralSpace (sp28)) :=
  propLogic12 _ _ _ Shared01.fact981 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact45 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic25 _ _ _ Shared03.fact530 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact46 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic16 _ _ _ fact45 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact47 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic12 _ _ _ Shared01.fact990 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact48 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic12 _ _ _ Shared01.fact994 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact49 : ¬(Finite (sp28)) :=
  propLogic12 _ _ _ Shared01.fact988 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact50 : ¬(Countable (sp28)) :=
  propLogic12 _ _ _ Shared01.fact979 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact51 : ¬(FirstCountableTopology (sp57)) :=
  propLogic14 _ _ _ Shared03.fact70 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact52 : ¬(FirstCountableTopology (sp28)) :=
  propLogic16 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact53 : ¬(SecondCountableTopology (sp57)) :=
  propLogic14 _ _ _ Shared03.fact74 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact54 : ¬(SecondCountableTopology (sp28)) :=
  propLogic16 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact55 : ¬(BaireSpace (sp28)) :=
  propLogic12 _ _ _ Shared02.fact942 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact56 : T0Space (sp57) :=
  propLogic70 _ _ _ Shared03.fact106 Shared03.fact567 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact57 : T0Space (sp28) :=
  propLogic23 _ _ _ Shared03.fact1138 fact56 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact58 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact104 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact59 : ¬(T1Space (sp45)) :=
  propLogic20 _ _ _ Shared00.fact287 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact60 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic20 _ _ _ Shared00.fact281 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact61 : ¬(T2Space (sp45)) :=
  propLogic20 _ _ _ Shared00.fact288 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact62 : TopologyByExample.DSpace (sp45) :=
  propLogic22 _ _ _ Shared03.fact98 Shared03.fact864 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact101 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact64 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact102 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact65 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic20 _ _ _ Shared03.fact71 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact66 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic22 _ _ _ Shared03.fact97 Shared03.fact874 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact76 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact68 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact75 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact69 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact84 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact70 : ¬(CompactSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact71 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact85 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact72 : ¬(PrespectralSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact86 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact73 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic15 _ _ _ Shared03.fact849 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact95 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic20 _ _ _ Shared00.fact290 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact76 : ¬(Finite (sp45)) :=
  propLogic20 _ _ _ Shared03.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact77 : ¬(Countable (sp45)) :=
  propLogic15 _ _ _ Shared03.fact861 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact78 : ¬(FirstCountableTopology (sp45)) :=
  propLogic20 _ _ _ Shared03.fact70 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact79 : ¬(SecondCountableTopology (sp45)) :=
  propLogic20 _ _ _ Shared03.fact74 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact80 : ¬(BaireSpace (sp45)) :=
  propLogic20 _ _ _ Shared00.fact272 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact81 : T0Space (sp45) :=
  propLogic22 _ _ _ Shared03.fact106 Shared03.fact881 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition82 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h208 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h208
private theorem fact83 : ¬(TopologyByExample.TDSpace (sp60)) :=
  have _h207 : Nonempty TopologyByExample.Telophase := condition0
  have _h209 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic15 _ _ _ Shared01.fact480 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact84 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic15 _ _ _ fact83 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact85 : ¬(T1Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ Shared01.fact465 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact86 : ¬(T1Space (sp60)) :=
  have _h216 : Nonempty TopologyByExample.Telophase := condition0
  have _h217 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic15 _ _ _ fact85 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact87 : ¬(T1Space (sp33)) :=
  propLogic15 _ _ _ fact86 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact88 : ¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ Shared01.fact483 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact89 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h224 : Nonempty TopologyByExample.Telophase := condition0
  have _h225 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic65 _ _ _ fact88 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact90 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic15 _ _ _ fact89 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact91 : ¬(T2Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact92 : ¬(T2Space (sp60)) :=
  have _h232 : Nonempty TopologyByExample.Telophase := condition0
  have _h233 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic15 _ _ _ fact91 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact93 : ¬(T2Space (sp33)) :=
  propLogic15 _ _ _ fact92 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact94 : ¬(TopologyByExample.DSpace (sp60)) :=
  have _h238 : Nonempty TopologyByExample.Telophase := condition0
  have _h239 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic15 _ _ _ Shared01.fact465 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact95 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic15 _ _ _ fact94 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact96 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  have _h244 : Nonempty TopologyByExample.Telophase := condition0
  have _h245 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic66 _ _ _ _ _ Shared01.fact483 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact97 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic15 _ _ _ fact96 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact98 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  have _h250 : Nonempty TopologyByExample.Telophase := condition0
  have _h251 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic15 _ _ _ Shared01.fact478 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact99 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic15 _ _ _ fact98 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact100 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h256 : Nonempty TopologyByExample.Telophase := condition0
  have _h257 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic15 _ _ _ Shared01.fact450 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact101 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic15 _ _ _ fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact102 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h262 : Nonempty TopologyByExample.Telophase := condition0
  have _h263 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic66 _ _ _ _ _ Shared01.fact475 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact103 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic15 _ _ _ fact102 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact104 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h268 : Nonempty TopologyByExample.Telophase := condition0
  have _h269 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic15 _ _ _ Shared01.fact454 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact105 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic15 _ _ _ fact104 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact106 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h274 : Nonempty TopologyByExample.Telophase := condition0
  have _h275 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic15 _ _ _ Shared01.fact453 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact107 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic15 _ _ _ fact106 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact108 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic32 _ _ _ Shared03.fact948 Shared01.fact462 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact109 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic22 _ _ _ Shared03.fact798 fact108 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact110 : ¬(CompactSpace (sp60)) :=
  have _h284 : Nonempty TopologyByExample.Telophase := condition0
  have _h285 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic15 _ _ _ Shared01.fact467 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact111 : ¬(CompactSpace (sp33)) :=
  propLogic15 _ _ _ fact110 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact112 : ¬(LocallyCompactSpace (sp60)) :=
  have _h290 : Nonempty TopologyByExample.Telophase := condition0
  have _h291 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic65 _ _ _ Shared01.fact452 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact113 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic15 _ _ _ fact112 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact114 : ¬(PrespectralSpace (sp60)) :=
  have _h296 : Nonempty TopologyByExample.Telophase := condition0
  have _h297 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic15 _ _ _ Shared01.fact460 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact115 : ¬(PrespectralSpace (sp33)) :=
  propLogic15 _ _ _ fact114 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact116 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h302 : Nonempty TopologyByExample.Telophase := condition0
  have _h303 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic64 _ _ _ _ _ Shared03.fact942 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact117 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic15 _ _ _ fact116 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact118 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h308 : Nonempty TopologyByExample.Telophase := condition0
  have _h309 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic15 _ _ _ Shared01.fact473 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact119 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic15 _ _ _ fact118 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact120 : ¬(TotallySeparatedSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact121 : ¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic7 _ _ _ Shared01.fact447 fact120 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact122 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h318 : Nonempty TopologyByExample.Telophase := condition0
  have _h319 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic15 _ _ _ fact121 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic15 _ _ _ fact122 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact124 : ¬(Finite (sp60)) :=
  have _h324 : Nonempty TopologyByExample.Telophase := condition0
  have _h325 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic15 _ _ _ Shared01.fact468 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact125 : ¬(Finite (sp33)) :=
  propLogic15 _ _ _ fact124 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact126 : ¬(Countable (sp60)) :=
  have _h330 : Nonempty TopologyByExample.Telophase := condition0
  have _h331 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic15 _ _ _ Shared01.fact449 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact127 : ¬(Countable (sp33)) :=
  propLogic15 _ _ _ fact126 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact128 : ¬(FirstCountableTopology (sp33)) :=
  propLogic20 _ _ _ Shared03.fact1045 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact129 : ¬(SecondCountableTopology (sp33)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact130 : ¬(BaireSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_baireSpace
private theorem fact131 : ¬(BaireSpace (sp60)) :=
  have _h340 : Nonempty TopologyByExample.Telophase := condition0
  have _h341 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic63 _ _ _ _ _ _ _ fact130 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact132 : ¬(BaireSpace (sp33)) :=
  propLogic15 _ _ _ fact131 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact133 : T0Space (sp60) :=
  propLogic32 _ _ _ Shared03.fact974 Shared01.fact447 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact134 : T0Space (sp33) :=
  propLogic22 _ _ _ Shared03.fact804 fact133 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact135 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic17 _ _ fact2 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition136 : Nonempty (sp61) := by
  have h352 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h352
  have h353 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h353
  have h351 : Nonempty (sp61) := inferInstance
  exact h351
private theorem fact137 : ¬(T1Space (sp44)) :=
  have _h354 : Nonempty (sp61) := condition136
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact138 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h357 : Nonempty (sp61) := condition136
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact139 : ¬(T2Space (sp44)) :=
  have _h360 : Nonempty (sp61) := condition136
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact140 : TopologyByExample.DSpace (sp44) :=
  propLogic24 _ _ fact6 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact141 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic17 _ _ fact7 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact142 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic17 _ _ fact8 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact143 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic17 _ _ fact9 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact144 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic17 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact145 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic17 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact146 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic17 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact147 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic17 _ _ fact13 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact148 : CompactSpace (sp44) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact149 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic17 _ _ fact15 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact150 : ¬(PrespectralSpace (sp44)) :=
  propLogic17 _ _ fact16 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact151 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic17 _ _ fact17 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact152 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic17 _ _ fact18 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact153 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h389 : Nonempty (sp61) := condition136
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact154 : ¬(Finite (sp44)) :=
  propLogic17 _ _ fact20 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact155 : ¬(Countable (sp44)) :=
  propLogic17 _ _ fact21 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact156 : ¬(FirstCountableTopology (sp44)) :=
  propLogic17 _ _ fact22 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact157 : ¬(SecondCountableTopology (sp44)) :=
  propLogic17 _ _ fact23 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact158 : ¬(BaireSpace (sp44)) :=
  propLogic17 _ _ fact24 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact159 : T0Space (sp44) :=
  propLogic24 _ _ fact25 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact160 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic17 _ _ fact26 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition161 : Nonempty TopologyByExample.RealScottSpace := by
  have h407 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition162 : Nonempty (sp28) := by
  have h408 : Nonempty TopologyByExample.RealScottSpace := condition161
  let : Nonempty TopologyByExample.RealScottSpace := h408
  have h406 : Nonempty (sp28) := inferInstance
  exact h406
private theorem fact163 : ¬(T1Space (sp8)) :=
  have _h409 : Nonempty (sp28) := condition162
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact164 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h412 : Nonempty (sp28) := condition162
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact165 : ¬(T2Space (sp8)) :=
  have _h415 : Nonempty (sp28) := condition162
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact166 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic17 _ _ fact30 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact167 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic17 _ _ fact31 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact168 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic17 _ _ fact32 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact169 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic17 _ _ fact33 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact170 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic24 _ _ fact35 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact171 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic17 _ _ fact36 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact172 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic17 _ _ fact38 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact173 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic17 _ _ fact40 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact174 : CompactSpace (sp8) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact175 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic17 _ _ fact43 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact176 : ¬(PrespectralSpace (sp8)) :=
  propLogic17 _ _ fact44 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact177 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic17 _ _ fact46 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact178 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic17 _ _ fact47 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact179 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h444 : Nonempty (sp28) := condition162
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact180 : ¬(Finite (sp8)) :=
  propLogic17 _ _ fact49 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact181 : ¬(Countable (sp8)) :=
  propLogic17 _ _ fact50 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact182 : ¬(FirstCountableTopology (sp8)) :=
  propLogic17 _ _ fact52 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact183 : ¬(SecondCountableTopology (sp8)) :=
  propLogic17 _ _ fact54 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact184 : ¬(BaireSpace (sp8)) :=
  propLogic17 _ _ fact55 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact185 : T0Space (sp8) :=
  propLogic24 _ _ fact57 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact186 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic17 _ _ fact58 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition187 : Nonempty (sp45) := by
  have h462 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h462
  have h461 : Nonempty (sp45) := inferInstance
  exact h461
private theorem fact188 : ¬(T1Space (sp21)) :=
  have _h463 : Nonempty (sp45) := condition187
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact189 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h466 : Nonempty (sp45) := condition187
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact190 : ¬(T2Space (sp21)) :=
  have _h469 : Nonempty (sp45) := condition187
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact191 : TopologyByExample.DSpace (sp21) :=
  propLogic24 _ _ fact62 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact192 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic17 _ _ fact63 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact193 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic17 _ _ fact64 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact194 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic17 _ _ fact65 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact195 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic24 _ _ fact66 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact196 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic17 _ _ fact67 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact197 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic17 _ _ fact68 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact198 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic17 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact199 : CompactSpace (sp21) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact200 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic17 _ _ fact71 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact201 : ¬(PrespectralSpace (sp21)) :=
  propLogic17 _ _ fact72 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact202 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic17 _ _ fact73 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact203 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic17 _ _ fact74 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact204 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h498 : Nonempty (sp45) := condition187
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact205 : ¬(Finite (sp21)) :=
  propLogic17 _ _ fact76 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact206 : ¬(Countable (sp21)) :=
  propLogic17 _ _ fact77 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact207 : ¬(FirstCountableTopology (sp21)) :=
  propLogic17 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact208 : ¬(SecondCountableTopology (sp21)) :=
  propLogic17 _ _ fact79 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact209 : ¬(BaireSpace (sp21)) :=
  propLogic17 _ _ fact80 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact210 : T0Space (sp21) :=
  propLogic24 _ _ fact81 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact211 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic17 _ _ fact84 («conditional_rule.open-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition212 : Nonempty TopologyByExample.SpecRealSpace := by
  have h516 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition213 : Nonempty (sp33) := by
  have h517 : Nonempty TopologyByExample.SpecRealSpace := condition212
  let : Nonempty TopologyByExample.SpecRealSpace := h517
  have h515 : Nonempty (sp33) := inferInstance
  exact h515
private theorem fact214 : ¬(T1Space (sp14)) :=
  have _h518 : Nonempty (sp33) := condition213
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact215 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h521 : Nonempty (sp33) := condition213
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact216 : ¬(T2Space (sp14)) :=
  have _h524 : Nonempty (sp33) := condition213
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact217 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic17 _ _ fact95 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact218 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic17 _ _ fact97 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact219 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic17 _ _ fact99 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact220 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic17 _ _ fact101 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact221 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic17 _ _ fact103 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact222 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic17 _ _ fact105 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact223 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic17 _ _ fact107 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact224 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic24 _ _ fact109 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact225 : CompactSpace (sp14) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact226 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic17 _ _ fact113 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact227 : ¬(PrespectralSpace (sp14)) :=
  propLogic17 _ _ fact115 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact228 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic17 _ _ fact117 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact229 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic17 _ _ fact119 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact230 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h553 : Nonempty (sp33) := condition213
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact231 : ¬(Finite (sp14)) :=
  propLogic17 _ _ fact125 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact232 : ¬(Countable (sp14)) :=
  propLogic17 _ _ fact127 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact233 : ¬(FirstCountableTopology (sp14)) :=
  propLogic17 _ _ fact128 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact234 : ¬(SecondCountableTopology (sp14)) :=
  propLogic17 _ _ fact129 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact235 : ¬(BaireSpace (sp14)) :=
  propLogic17 _ _ fact132 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact236 : T0Space (sp14) :=
  propLogic24 _ _ fact134 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact237 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic15 _ _ _ Shared03.fact104 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact238 : ¬(T1Space (sp55)) :=
  propLogic15 _ _ _ Shared00.fact287 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact239 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic15 _ _ _ Shared00.fact281 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact240 : ¬(T2Space (sp55)) :=
  propLogic15 _ _ _ Shared00.fact288 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact241 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic20 _ _ _ Shared03.fact1123 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact242 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic15 _ _ _ Shared03.fact101 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact243 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic15 _ _ _ Shared03.fact102 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact244 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic15 _ _ _ Shared03.fact71 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact245 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic22 _ _ _ Shared03.fact1133 Shared03.fact97 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact246 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic15 _ _ _ Shared03.fact76 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact247 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic15 _ _ _ Shared03.fact75 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact248 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic15 _ _ _ Shared03.fact84 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact249 : ¬(CompactSpace (sp55)) :=
  propLogic15 _ _ _ Shared03.fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact250 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic15 _ _ _ Shared03.fact85 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact251 : ¬(PrespectralSpace (sp55)) :=
  propLogic15 _ _ _ Shared03.fact86 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact252 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic22 _ _ _ Shared03.fact1119 Shared03.fact80 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact253 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic15 _ _ _ Shared03.fact95 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact254 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic15 _ _ _ Shared00.fact290 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact255 : ¬(Finite (sp55)) :=
  propLogic15 _ _ _ Shared03.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact256 : ¬(Countable (sp55)) :=
  propLogic20 _ _ _ Shared01.fact979 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact257 : ¬(FirstCountableTopology (sp55)) :=
  propLogic15 _ _ _ Shared03.fact70 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact258 : ¬(SecondCountableTopology (sp55)) :=
  propLogic15 _ _ _ Shared03.fact74 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact259 : ¬(BaireSpace (sp55)) :=
  propLogic15 _ _ _ Shared00.fact272 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact260 : T0Space (sp55) :=
  propLogic22 _ _ _ Shared03.fact1138 Shared03.fact106 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact261 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic15 _ _ _ Shared03.fact104 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact262 : ¬(T1Space (sp37)) :=
  propLogic20 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact263 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic20 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact264 : ¬(T2Space (sp37)) :=
  propLogic20 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact265 : TopologyByExample.DSpace (sp37) :=
  propLogic22 _ _ _ Shared02.fact229 Shared03.fact98 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact266 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic15 _ _ _ Shared03.fact101 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact267 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic15 _ _ _ Shared03.fact102 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact268 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic15 _ _ _ Shared03.fact71 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact269 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic22 _ _ _ Shared03.fact1132 Shared03.fact97 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact270 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic15 _ _ _ Shared03.fact76 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact271 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic15 _ _ _ Shared03.fact75 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact272 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic15 _ _ _ Shared03.fact84 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact273 : ¬(CompactSpace (sp37)) :=
  propLogic15 _ _ _ Shared03.fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact274 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic15 _ _ _ Shared03.fact85 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact275 : ¬(PrespectralSpace (sp37)) :=
  propLogic15 _ _ _ Shared03.fact86 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact276 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic22 _ _ _ Shared03.fact1118 Shared03.fact80 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact277 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic20 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact278 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic20 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact279 : ¬(Finite (sp37)) :=
  propLogic20 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact280 : ¬(Countable (sp37)) :=
  propLogic20 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact281 : ¬(FirstCountableTopology (sp37)) :=
  propLogic15 _ _ _ Shared03.fact70 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact282 : ¬(SecondCountableTopology (sp37)) :=
  propLogic20 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact283 : ¬(BaireSpace (sp37)) :=
  propLogic15 _ _ _ Shared00.fact272 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact284 : T0Space (sp37) :=
  propLogic22 _ _ _ Shared03.fact1143 Shared03.fact106 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact285 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact480 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact286 : ¬(T1Space (sp58)) :=
  propLogic15 _ _ _ fact85 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact287 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic15 _ _ _ fact88 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact288 : ¬(T2Space (sp58)) :=
  propLogic15 _ _ _ fact91 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact289 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact465 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact290 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact483 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact291 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact478 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact292 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic15 _ _ _ Shared01.fact450 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact293 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact475 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact294 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact454 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact295 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact453 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact296 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic22 _ _ _ Shared03.fact798 Shared01.fact462 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact297 : ¬(CompactSpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact467 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact298 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact452 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact299 : ¬(PrespectralSpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact460 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact300 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic22 _ _ _ Shared03.fact1050 Shared01.fact457 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact301 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact473 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact302 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic15 _ _ _ fact121 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact303 : ¬(Finite (sp58)) :=
  propLogic15 _ _ _ Shared01.fact468 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact304 : ¬(Countable (sp58)) :=
  propLogic15 _ _ _ Shared01.fact449 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact305 : ¬(FirstCountableTopology (sp58)) :=
  propLogic20 _ _ _ Shared03.fact1045 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact306 : ¬(SecondCountableTopology (sp58)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact307 : ¬(BaireSpace (sp58)) :=
  propLogic15 _ _ _ fact130 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact308 : T0Space (sp58) :=
  propLogic22 _ _ _ Shared03.fact804 Shared01.fact447 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact309 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic17 _ _ fact237 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition310 : Nonempty (sp55) := by
  have h715 : Nonempty TopologyByExample.RealScottSpace := condition161
  let : Nonempty TopologyByExample.RealScottSpace := h715
  have h714 : Nonempty (sp55) := inferInstance
  exact h714
private theorem fact311 : ¬(T1Space (sp32)) :=
  have _h716 : Nonempty (sp55) := condition310
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact312 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h719 : Nonempty (sp55) := condition310
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact313 : ¬(T2Space (sp32)) :=
  have _h722 : Nonempty (sp55) := condition310
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact314 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic17 _ _ fact241 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact315 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic17 _ _ fact242 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact316 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic17 _ _ fact243 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact317 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic17 _ _ fact244 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact318 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic24 _ _ fact245 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact319 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic17 _ _ fact246 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact320 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic17 _ _ fact247 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact321 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic17 _ _ fact248 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact322 : CompactSpace (sp32) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact323 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic17 _ _ fact250 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact324 : ¬(PrespectralSpace (sp32)) :=
  propLogic17 _ _ fact251 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact325 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic24 _ _ fact252 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact326 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic17 _ _ fact253 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact327 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h751 : Nonempty (sp55) := condition310
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact328 : ¬(Finite (sp32)) :=
  propLogic17 _ _ fact255 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact329 : ¬(Countable (sp32)) :=
  propLogic17 _ _ fact256 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact330 : ¬(FirstCountableTopology (sp32)) :=
  propLogic17 _ _ fact257 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact331 : ¬(SecondCountableTopology (sp32)) :=
  propLogic17 _ _ fact258 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact332 : ¬(BaireSpace (sp32)) :=
  propLogic17 _ _ fact259 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact333 : T0Space (sp32) :=
  propLogic24 _ _ fact260 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact334 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic17 _ _ fact261 («conditional_rule.open-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition335 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h770 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h770
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition336 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h771 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition335
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h771
  have h769 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h769
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition337 : Nonempty (sp37) := by
  have h772 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition336
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h772
  have h768 : Nonempty (sp37) := inferInstance
  exact h768
private theorem fact338 : ¬(T1Space (sp17)) :=
  have _h773 : Nonempty (sp37) := condition337
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact339 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h776 : Nonempty (sp37) := condition337
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact340 : ¬(T2Space (sp17)) :=
  have _h779 : Nonempty (sp37) := condition337
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact341 : TopologyByExample.DSpace (sp17) :=
  propLogic24 _ _ fact265 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact342 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic17 _ _ fact266 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact343 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic17 _ _ fact267 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact344 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic17 _ _ fact268 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact345 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic24 _ _ fact269 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact346 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic17 _ _ fact270 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact347 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic17 _ _ fact271 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact348 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic17 _ _ fact272 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact349 : CompactSpace (sp17) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact350 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic17 _ _ fact274 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact351 : ¬(PrespectralSpace (sp17)) :=
  propLogic17 _ _ fact275 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact352 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic24 _ _ fact276 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact353 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic17 _ _ fact277 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact354 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h808 : Nonempty (sp37) := condition337
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact355 : ¬(Finite (sp17)) :=
  propLogic17 _ _ fact279 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact356 : ¬(Countable (sp17)) :=
  propLogic17 _ _ fact280 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact357 : ¬(FirstCountableTopology (sp17)) :=
  propLogic17 _ _ fact281 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact358 : ¬(SecondCountableTopology (sp17)) :=
  propLogic17 _ _ fact282 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact359 : ¬(BaireSpace (sp17)) :=
  propLogic17 _ _ fact283 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact360 : T0Space (sp17) :=
  propLogic24 _ _ fact284 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact361 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic17 _ _ fact285 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition362 : Nonempty (sp58) := by
  have h826 : Nonempty TopologyByExample.SpecRealSpace := condition212
  let : Nonempty TopologyByExample.SpecRealSpace := h826
  have h825 : Nonempty (sp58) := inferInstance
  exact h825
private theorem fact363 : ¬(T1Space (sp36)) :=
  have _h827 : Nonempty (sp58) := condition362
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact364 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h830 : Nonempty (sp58) := condition362
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact365 : ¬(T2Space (sp36)) :=
  have _h833 : Nonempty (sp58) := condition362
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact366 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic17 _ _ fact289 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact367 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic17 _ _ fact290 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact368 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic17 _ _ fact291 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact369 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic17 _ _ fact292 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact370 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic17 _ _ fact293 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact371 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic17 _ _ fact294 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact372 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic17 _ _ fact295 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact373 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic24 _ _ fact296 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact374 : CompactSpace (sp36) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact375 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic17 _ _ fact298 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact376 : ¬(PrespectralSpace (sp36)) :=
  propLogic17 _ _ fact299 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact377 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic24 _ _ fact300 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact378 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic17 _ _ fact301 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact379 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h862 : Nonempty (sp58) := condition362
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact380 : ¬(Finite (sp36)) :=
  propLogic17 _ _ fact303 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact381 : ¬(Countable (sp36)) :=
  propLogic17 _ _ fact304 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact382 : ¬(FirstCountableTopology (sp36)) :=
  propLogic17 _ _ fact305 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact383 : ¬(SecondCountableTopology (sp36)) :=
  propLogic17 _ _ fact306 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact384 : ¬(BaireSpace (sp36)) :=
  propLogic17 _ _ fact307 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact385 : T0Space (sp36) :=
  propLogic24 _ _ fact308 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact386 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic20 _ _ _ Shared03.fact104 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact387 : ¬(T1Space (sp29)) :=
  propLogic20 _ _ _ Shared00.fact287 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact388 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic20 _ _ _ Shared00.fact281 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact389 : ¬(T2Space (sp29)) :=
  propLogic20 _ _ _ Shared00.fact288 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact390 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic15 _ _ _ Shared02.fact1270 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact391 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic20 _ _ _ Shared03.fact101 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact392 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic20 _ _ _ Shared03.fact102 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact393 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic20 _ _ _ Shared03.fact71 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact394 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic22 _ _ _ Shared03.fact97 Shared02.fact1271 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact395 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic20 _ _ _ Shared03.fact76 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact396 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic20 _ _ _ Shared03.fact75 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact397 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic20 _ _ _ Shared03.fact84 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact398 : ¬(CompactSpace (sp29)) :=
  propLogic20 _ _ _ Shared03.fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact399 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic20 _ _ _ Shared03.fact85 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact400 : ¬(PrespectralSpace (sp29)) :=
  propLogic20 _ _ _ Shared03.fact86 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact401 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic15 _ _ _ Shared02.fact1268 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact402 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic20 _ _ _ Shared03.fact95 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact403 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic20 _ _ _ Shared00.fact290 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact404 : ¬(Finite (sp29)) :=
  propLogic20 _ _ _ Shared03.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact405 : Countable (sp29) :=
  propLogic22 _ _ _ Shared03.fact73 Shared02.fact1269 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact406 : ¬(FirstCountableTopology (sp29)) :=
  propLogic20 _ _ _ Shared03.fact70 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact407 : ¬(SecondCountableTopology (sp29)) :=
  propLogic20 _ _ _ Shared03.fact74 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact408 : ¬(BaireSpace (sp29)) :=
  propLogic20 _ _ _ Shared00.fact272 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact409 : T0Space (sp29) :=
  propLogic22 _ _ _ Shared03.fact106 Shared02.fact1272 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact410 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic14 _ _ _ Shared03.fact104 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact411 : ¬(T1Space (sp57)) :=
  propLogic14 _ _ _ Shared00.fact287 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact412 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic14 _ _ _ Shared00.fact281 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact413 : ¬(T2Space (sp57)) :=
  propLogic14 _ _ _ Shared00.fact288 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact414 : TopologyByExample.DSpace (sp57) :=
  propLogic70 _ _ _ Shared03.fact98 Shared03.fact544 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact415 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic14 _ _ _ Shared03.fact101 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact416 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic14 _ _ _ Shared03.fact102 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact417 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic14 _ _ _ Shared03.fact71 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact418 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic14 _ _ _ Shared03.fact76 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact419 : ¬(CompactSpace (sp57)) :=
  propLogic14 _ _ _ Shared03.fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact420 : ¬(PrespectralSpace (sp57)) :=
  propLogic14 _ _ _ Shared03.fact86 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact421 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic14 _ _ _ Shared03.fact95 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact422 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic14 _ _ _ Shared00.fact290 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact423 : ¬(Finite (sp57)) :=
  propLogic14 _ _ _ Shared03.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact424 : Countable (sp57) :=
  propLogic70 _ _ _ Shared03.fact73 Shared03.fact540 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact425 : ¬(BaireSpace (sp57)) :=
  propLogic14 _ _ _ Shared00.fact272 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact426 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic17 _ _ fact386 («conditional_rule.open-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition427 : Nonempty (sp29) := by
  have h960 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h960
  have h959 : Nonempty (sp29) := inferInstance
  exact h959
private theorem fact428 : ¬(T1Space (sp9)) :=
  have _h961 : Nonempty (sp29) := condition427
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact429 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h964 : Nonempty (sp29) := condition427
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact430 : ¬(T2Space (sp9)) :=
  have _h967 : Nonempty (sp29) := condition427
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact431 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic17 _ _ fact390 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact432 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic17 _ _ fact391 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact433 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic17 _ _ fact392 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact434 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic17 _ _ fact393 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact435 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic24 _ _ fact394 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact436 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic17 _ _ fact395 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact437 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic17 _ _ fact396 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact438 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic17 _ _ fact397 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact439 : CompactSpace (sp9) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact440 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic17 _ _ fact399 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact441 : ¬(PrespectralSpace (sp9)) :=
  propLogic17 _ _ fact400 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact442 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic17 _ _ fact401 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact443 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic17 _ _ fact402 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact444 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h996 : Nonempty (sp29) := condition427
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact445 : ¬(Finite (sp9)) :=
  propLogic17 _ _ fact404 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact446 : Countable (sp9) :=
  propLogic24 _ _ fact405 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact447 : ¬(FirstCountableTopology (sp9)) :=
  propLogic17 _ _ fact406 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact448 : ¬(SecondCountableTopology (sp9)) :=
  propLogic17 _ _ fact407 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact449 : ¬(BaireSpace (sp9)) :=
  propLogic17 _ _ fact408 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact450 : T0Space (sp9) :=
  propLogic24 _ _ fact409 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact451 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic17 _ _ fact410 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition452 : Nonempty (sp57) := by
  have h1014 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1014
  have h1013 : Nonempty (sp57) := inferInstance
  exact h1013
private theorem fact453 : ¬(T1Space (sp35)) :=
  have _h1015 : Nonempty (sp57) := condition452
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact454 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1018 : Nonempty (sp57) := condition452
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact455 : ¬(T2Space (sp35)) :=
  have _h1021 : Nonempty (sp57) := condition452
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact456 : TopologyByExample.DSpace (sp35) :=
  propLogic24 _ _ fact414 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact457 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic17 _ _ fact415 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact458 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic17 _ _ fact416 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact459 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic17 _ _ fact417 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact460 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic24 _ _ fact34 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact461 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic17 _ _ fact418 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact462 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic17 _ _ fact37 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact463 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic17 _ _ fact39 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact464 : CompactSpace (sp35) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact465 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic17 _ _ fact42 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact466 : ¬(PrespectralSpace (sp35)) :=
  propLogic17 _ _ fact420 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact467 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic17 _ _ fact45 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact468 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic17 _ _ fact421 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact469 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1050 : Nonempty (sp57) := condition452
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact470 : ¬(Finite (sp35)) :=
  propLogic17 _ _ fact423 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact471 : Countable (sp35) :=
  propLogic24 _ _ fact424 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact472 : ¬(FirstCountableTopology (sp35)) :=
  propLogic17 _ _ fact51 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact473 : ¬(SecondCountableTopology (sp35)) :=
  propLogic17 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact474 : ¬(BaireSpace (sp35)) :=
  propLogic17 _ _ fact425 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact475 : T0Space (sp35) :=
  propLogic24 _ _ fact56 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact476 : ¬(TopologyByExample.TDSpace (sp69)) :=
  propLogic15 _ _ _ Shared03.fact104 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact477 : ¬(T1Space (sp69)) :=
  propLogic15 _ _ _ Shared00.fact287 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact478 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic15 _ _ _ Shared00.fact281 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact479 : ¬(T2Space (sp69)) :=
  propLogic15 _ _ _ Shared00.fact288 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact480 : TopologyByExample.DSpace (sp69) :=
  propLogic22 _ _ _ Shared03.fact998 Shared03.fact98 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact481 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic15 _ _ _ Shared03.fact101 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact482 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic15 _ _ _ Shared03.fact102 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact483 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic15 _ _ _ Shared03.fact71 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact484 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic20 _ _ _ Shared03.fact1042 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact485 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic15 _ _ _ Shared03.fact76 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact486 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic15 _ _ _ Shared03.fact75 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact487 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic15 _ _ _ Shared03.fact84 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact488 : ¬(CompactSpace (sp69)) :=
  propLogic15 _ _ _ Shared03.fact82 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact489 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic15 _ _ _ Shared03.fact85 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact490 : ¬(PrespectralSpace (sp69)) :=
  propLogic15 _ _ _ Shared03.fact86 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact491 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic22 _ _ _ Shared03.fact1035 Shared03.fact80 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact492 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic15 _ _ _ Shared03.fact95 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact493 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic15 _ _ _ Shared00.fact290 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact494 : ¬(Finite (sp69)) :=
  propLogic15 _ _ _ Shared03.fact89 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact495 : Countable (sp69) :=
  propLogic22 _ _ _ Shared03.fact113 Shared03.fact73 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact496 : ¬(FirstCountableTopology (sp69)) :=
  propLogic15 _ _ _ Shared03.fact70 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact497 : ¬(SecondCountableTopology (sp69)) :=
  propLogic15 _ _ _ Shared03.fact74 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact498 : ¬(BaireSpace (sp69)) :=
  propLogic15 _ _ _ Shared00.fact272 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact499 : T0Space (sp69) :=
  propLogic22 _ _ _ Shared03.fact1007 Shared03.fact106 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact500 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact104 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact501 : ¬(T1Space (sp56)) :=
  propLogic14 _ _ _ Shared00.fact287 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact502 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic14 _ _ _ Shared00.fact281 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact503 : ¬(T2Space (sp56)) :=
  propLogic14 _ _ _ Shared00.fact288 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact504 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic25 _ _ _ Shared03.fact216 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact505 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact101 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact506 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact102 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact507 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic14 _ _ _ Shared03.fact71 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact508 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic70 _ _ _ Shared03.fact97 Shared03.fact1170 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact509 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact76 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact510 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact75 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact511 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact84 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact512 : ¬(CompactSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact513 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact85 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact514 : ¬(PrespectralSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact86 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact515 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic70 _ _ _ Shared03.fact80 Shared03.fact1255 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact516 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact95 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact517 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic14 _ _ _ Shared00.fact290 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact518 : ¬(Finite (sp56)) :=
  propLogic14 _ _ _ Shared03.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact519 : Countable (sp56) :=
  propLogic70 _ _ _ Shared03.fact73 Shared03.fact211 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact520 : ¬(FirstCountableTopology (sp56)) :=
  propLogic14 _ _ _ Shared03.fact70 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact521 : ¬(SecondCountableTopology (sp56)) :=
  propLogic14 _ _ _ Shared03.fact74 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact522 : ¬(BaireSpace (sp56)) :=
  propLogic14 _ _ _ Shared00.fact272 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact523 : T0Space (sp56) :=
  propLogic70 _ _ _ Shared03.fact106 Shared03.fact262 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact524 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic17 _ _ fact476 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition525 : Nonempty ℚ := by
  have h1164 : Nonempty ℚ := inferInstance
  exact h1164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition526 : Nonempty (sp69) := by
  have h1165 : Nonempty ℚ := condition525
  let : Nonempty ℚ := h1165
  have h1163 : Nonempty (sp69) := inferInstance
  exact h1163
private theorem fact527 : ¬(T1Space (sp54)) :=
  have _h1166 : Nonempty (sp69) := condition526
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact528 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1169 : Nonempty (sp69) := condition526
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact529 : ¬(T2Space (sp54)) :=
  have _h1172 : Nonempty (sp69) := condition526
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact530 : TopologyByExample.DSpace (sp54) :=
  propLogic24 _ _ fact480 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact531 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic17 _ _ fact481 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact532 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic17 _ _ fact482 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact533 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic17 _ _ fact483 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact534 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic17 _ _ fact484 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact535 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic17 _ _ fact485 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact536 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic17 _ _ fact486 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact537 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic17 _ _ fact487 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact538 : CompactSpace (sp54) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact539 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic17 _ _ fact489 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact540 : ¬(PrespectralSpace (sp54)) :=
  propLogic17 _ _ fact490 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact541 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic24 _ _ fact491 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact542 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic17 _ _ fact492 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact543 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1201 : Nonempty (sp69) := condition526
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact544 : ¬(Finite (sp54)) :=
  propLogic17 _ _ fact494 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact545 : Countable (sp54) :=
  propLogic24 _ _ fact495 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact546 : ¬(FirstCountableTopology (sp54)) :=
  propLogic17 _ _ fact496 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact547 : ¬(SecondCountableTopology (sp54)) :=
  propLogic17 _ _ fact497 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact548 : ¬(BaireSpace (sp54)) :=
  propLogic17 _ _ fact498 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact549 : T0Space (sp54) :=
  propLogic24 _ _ fact499 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact550 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic17 _ _ fact500 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition551 : Nonempty (sp56) := by
  have h1219 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1219
  have h1218 : Nonempty (sp56) := inferInstance
  exact h1218
private theorem fact552 : ¬(T1Space (sp34)) :=
  have _h1220 : Nonempty (sp56) := condition551
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact553 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h1223 : Nonempty (sp56) := condition551
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact554 : ¬(T2Space (sp34)) :=
  have _h1226 : Nonempty (sp56) := condition551
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact555 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic17 _ _ fact504 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact556 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic17 _ _ fact505 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact557 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic17 _ _ fact506 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact558 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic17 _ _ fact507 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact559 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic24 _ _ fact508 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact560 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic17 _ _ fact509 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact561 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic17 _ _ fact510 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact562 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic17 _ _ fact511 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact563 : CompactSpace (sp34) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact564 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic17 _ _ fact513 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact565 : ¬(PrespectralSpace (sp34)) :=
  propLogic17 _ _ fact514 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact566 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic24 _ _ fact515 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact567 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic17 _ _ fact516 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact568 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h1255 : Nonempty (sp56) := condition551
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact569 : ¬(Finite (sp34)) :=
  propLogic17 _ _ fact518 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact570 : Countable (sp34) :=
  propLogic24 _ _ fact519 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact571 : ¬(FirstCountableTopology (sp34)) :=
  propLogic17 _ _ fact520 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact572 : ¬(SecondCountableTopology (sp34)) :=
  propLogic17 _ _ fact521 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact573 : ¬(BaireSpace (sp34)) :=
  propLogic17 _ _ fact522 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact574 : T0Space (sp34) :=
  propLogic24 _ _ fact523 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact575 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic17 _ _ Shared03.fact104 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact576 : ¬(T1Space (sp63)) :=
  have _h1272 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact577 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1275 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact578 : ¬(T2Space (sp63)) :=
  have _h1278 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact579 : TopologyByExample.DSpace (sp63) :=
  propLogic24 _ _ Shared03.fact98 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact580 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic17 _ _ Shared03.fact101 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact581 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic17 _ _ Shared03.fact102 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact582 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic17 _ _ Shared03.fact71 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact583 : TopologyByExample.ScottTopologySpace (sp63) :=
  propLogic24 _ _ Shared03.fact97 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact584 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic17 _ _ Shared03.fact76 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact585 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic17 _ _ Shared03.fact75 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact586 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic17 _ _ Shared03.fact84 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact587 : CompactSpace (sp63) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact588 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic17 _ _ Shared03.fact85 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact589 : ¬(PrespectralSpace (sp63)) :=
  propLogic17 _ _ Shared03.fact86 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact590 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic24 _ _ Shared03.fact80 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact591 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic17 _ _ Shared03.fact95 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact592 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1307 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact593 : ¬(Finite (sp63)) :=
  propLogic17 _ _ Shared03.fact89 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact594 : Countable (sp63) :=
  propLogic24 _ _ Shared03.fact73 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact595 : ¬(FirstCountableTopology (sp63)) :=
  propLogic17 _ _ Shared03.fact70 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact596 : ¬(SecondCountableTopology (sp63)) :=
  propLogic17 _ _ Shared03.fact74 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact597 : ¬(BaireSpace (sp63)) :=
  propLogic17 _ _ Shared00.fact272 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact598 : T0Space (sp63) :=
  propLogic24 _ _ Shared03.fact106 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact599 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic15 _ _ _ fact83 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact600 : ¬(T1Space (sp46)) :=
  propLogic15 _ _ _ fact86 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact601 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic15 _ _ _ fact89 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact602 : ¬(T2Space (sp46)) :=
  propLogic15 _ _ _ fact92 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact603 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic15 _ _ _ fact94 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact604 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic15 _ _ _ fact96 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact605 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic15 _ _ _ fact98 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact606 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1194 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact607 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1237 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact608 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1202 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact609 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1205 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact610 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic22 _ _ _ Shared03.fact1216 fact108 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact611 : ¬(CompactSpace (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1210 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact612 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic15 _ _ _ fact112 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact613 : ¬(PrespectralSpace (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1201 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact614 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic15 _ _ _ fact116 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact615 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1235 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact616 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1200 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact617 : ¬(Finite (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1228 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact618 : ¬(Countable (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1224 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact619 : FirstCountableTopology (sp60) :=
  propLogic32 _ _ _ Shared03.fact959 Shared01.fact470 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact620 : FirstCountableTopology (sp46) :=
  propLogic22 _ _ _ Shared03.fact1230 fact619 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact621 : ¬(SecondCountableTopology (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1239 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact622 : ¬(BaireSpace (sp46)) :=
  propLogic15 _ _ _ fact131 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact623 : T0Space (sp46) :=
  propLogic22 _ _ _ Shared03.fact1246 fact133 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact624 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic17 _ _ fact599 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition625 : Nonempty TopologyByExample.LongRay := by
  have h1375 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition626 : Nonempty (sp46) := by
  have h1376 : Nonempty TopologyByExample.LongRay := condition625
  let : Nonempty TopologyByExample.LongRay := h1376
  have h1374 : Nonempty (sp46) := inferInstance
  exact h1374
private theorem fact627 : ¬(T1Space (sp22)) :=
  have _h1377 : Nonempty (sp46) := condition626
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact628 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h1380 : Nonempty (sp46) := condition626
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact629 : ¬(T2Space (sp22)) :=
  have _h1383 : Nonempty (sp46) := condition626
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact630 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic17 _ _ fact603 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact631 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic17 _ _ fact604 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact632 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic17 _ _ fact605 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact633 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic17 _ _ fact606 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact634 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic17 _ _ fact607 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact635 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic17 _ _ fact608 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact636 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic17 _ _ fact609 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact637 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic24 _ _ fact610 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact638 : CompactSpace (sp22) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact639 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic17 _ _ fact612 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact640 : ¬(PrespectralSpace (sp22)) :=
  propLogic17 _ _ fact613 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact641 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic17 _ _ fact614 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact642 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic17 _ _ fact615 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact643 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h1412 : Nonempty (sp46) := condition626
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact644 : ¬(Finite (sp22)) :=
  propLogic17 _ _ fact617 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact645 : ¬(Countable (sp22)) :=
  propLogic17 _ _ fact618 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact646 : FirstCountableTopology (sp22) :=
  propLogic24 _ _ fact620 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact647 : ¬(SecondCountableTopology (sp22)) :=
  propLogic17 _ _ fact621 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact648 : ¬(BaireSpace (sp22)) :=
  propLogic17 _ _ fact622 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact649 : T0Space (sp22) :=
  propLogic24 _ _ fact623 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact650 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic15 _ _ _ Shared01.fact480 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact651 : ¬(T1Space (sp66)) :=
  propLogic15 _ _ _ fact85 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact652 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic15 _ _ _ fact88 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact653 : ¬(T2Space (sp66)) :=
  propLogic15 _ _ _ fact91 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact654 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic15 _ _ _ Shared01.fact465 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact655 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic15 _ _ _ Shared01.fact483 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact656 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic15 _ _ _ Shared01.fact478 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact657 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic15 _ _ _ Shared01.fact450 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact658 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic15 _ _ _ Shared01.fact475 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact659 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic15 _ _ _ Shared01.fact454 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact660 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic15 _ _ _ Shared01.fact453 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact661 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic22 _ _ _ Shared03.fact1216 Shared01.fact462 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact662 : ¬(CompactSpace (sp66)) :=
  propLogic15 _ _ _ Shared01.fact467 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact663 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic15 _ _ _ Shared01.fact452 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact664 : ¬(PrespectralSpace (sp66)) :=
  propLogic15 _ _ _ Shared01.fact460 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact665 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic22 _ _ _ Shared02.fact363 Shared01.fact457 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact666 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic15 _ _ _ Shared01.fact473 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact667 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic15 _ _ _ fact121 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact668 : ¬(Finite (sp66)) :=
  propLogic15 _ _ _ Shared01.fact468 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact669 : ¬(Countable (sp66)) :=
  propLogic15 _ _ _ Shared01.fact449 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact670 : FirstCountableTopology (sp66) :=
  propLogic22 _ _ _ Shared03.fact1230 Shared01.fact470 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact671 : ¬(SecondCountableTopology (sp66)) :=
  propLogic20 _ _ _ Shared03.fact1239 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact672 : ¬(BaireSpace (sp66)) :=
  propLogic15 _ _ _ fact130 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact673 : T0Space (sp66) :=
  propLogic22 _ _ _ Shared03.fact1246 Shared01.fact447 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact674 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic17 _ _ fact650 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition675 : Nonempty (sp66) := by
  have h1478 : Nonempty TopologyByExample.LongRay := condition625
  let : Nonempty TopologyByExample.LongRay := h1478
  have h1477 : Nonempty (sp66) := inferInstance
  exact h1477
private theorem fact676 : ¬(T1Space (sp48)) :=
  have _h1479 : Nonempty (sp66) := condition675
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact677 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h1482 : Nonempty (sp66) := condition675
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact678 : ¬(T2Space (sp48)) :=
  have _h1485 : Nonempty (sp66) := condition675
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact679 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic17 _ _ fact654 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact680 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic17 _ _ fact655 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact681 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic17 _ _ fact656 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact682 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic17 _ _ fact657 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact683 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic17 _ _ fact658 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact684 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic17 _ _ fact659 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact685 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic17 _ _ fact660 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact686 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic24 _ _ fact661 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact687 : CompactSpace (sp48) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact688 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic17 _ _ fact663 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact689 : ¬(PrespectralSpace (sp48)) :=
  propLogic17 _ _ fact664 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact690 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic24 _ _ fact665 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact691 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic17 _ _ fact666 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact692 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h1514 : Nonempty (sp66) := condition675
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact693 : ¬(Finite (sp48)) :=
  propLogic17 _ _ fact668 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact694 : ¬(Countable (sp48)) :=
  propLogic17 _ _ fact669 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact695 : FirstCountableTopology (sp48) :=
  propLogic24 _ _ fact670 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact696 : ¬(SecondCountableTopology (sp48)) :=
  propLogic17 _ _ fact671 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact697 : ¬(BaireSpace (sp48)) :=
  propLogic17 _ _ fact672 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact698 : T0Space (sp48) :=
  propLogic24 _ _ fact673 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact699 : SecondCountableTopology (sp60) :=
  propLogic32 _ _ _ Shared03.fact958 Shared01.fact448 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact700 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic17 _ _ fact83 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition701 : Nonempty (sp60) := by
  have h1534 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h1534
  have h1535 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1535
  have h1533 : Nonempty (sp60) := inferInstance
  exact h1533
private theorem fact702 : ¬(T1Space (sp43)) :=
  have _h1536 : Nonempty (sp60) := condition701
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact703 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h1539 : Nonempty (sp60) := condition701
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact704 : ¬(T2Space (sp43)) :=
  have _h1542 : Nonempty (sp60) := condition701
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact705 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic17 _ _ fact94 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact706 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic17 _ _ fact96 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact707 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic17 _ _ fact98 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact708 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic17 _ _ fact100 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact709 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic17 _ _ fact102 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact710 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic17 _ _ fact104 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact711 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic17 _ _ fact106 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact712 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic24 _ _ fact108 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact713 : CompactSpace (sp43) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact714 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic17 _ _ fact112 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact715 : ¬(PrespectralSpace (sp43)) :=
  propLogic17 _ _ fact114 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact716 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic17 _ _ fact116 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact717 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic17 _ _ fact118 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact718 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h1571 : Nonempty (sp60) := condition701
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact719 : ¬(Finite (sp43)) :=
  propLogic17 _ _ fact124 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact720 : ¬(Countable (sp43)) :=
  propLogic17 _ _ fact126 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact721 : FirstCountableTopology (sp43) :=
  propLogic24 _ _ fact619 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact722 : SecondCountableTopology (sp43) :=
  propLogic24 _ _ fact699 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact723 : ¬(BaireSpace (sp43)) :=
  propLogic17 _ _ fact131 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact724 : T0Space (sp43) :=
  propLogic24 _ _ fact133 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact725 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic16 _ _ _ Shared03.fact757 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact726 : ¬(T1Space (sp49)) :=
  propLogic16 _ _ _ Shared03.fact761 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact727 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic16 _ _ _ Shared03.fact750 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact728 : ¬(T2Space (sp49)) :=
  propLogic16 _ _ _ Shared03.fact763 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact729 : TopologyByExample.DSpace (sp49) :=
  propLogic23 _ _ _ Shared01.fact374 Shared03.fact741 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact730 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic16 _ _ _ Shared03.fact764 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact731 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic16 _ _ _ Shared03.fact756 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact732 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic12 _ _ _ Shared01.fact353 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact733 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic12 _ _ _ Shared01.fact381 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact734 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic12 _ _ _ Shared01.fact359 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact735 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic12 _ _ _ Shared01.fact358 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact736 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic12 _ _ _ Shared01.fact370 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact737 : ¬(CompactSpace (sp49)) :=
  propLogic12 _ _ _ Shared01.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact738 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic12 _ _ _ Shared01.fact357 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact739 : ¬(PrespectralSpace (sp49)) :=
  propLogic12 _ _ _ Shared01.fact366 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact740 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic23 _ _ _ Shared01.fact362 Shared03.fact732 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact741 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic12 _ _ _ Shared01.fact379 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact742 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic12 _ _ _ Shared01.fact384 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact743 : ¬(Finite (sp49)) :=
  propLogic12 _ _ _ Shared01.fact376 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact744 : ¬(Countable (sp49)) :=
  propLogic12 _ _ _ Shared01.fact373 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact745 : FirstCountableTopology (sp49) :=
  propLogic23 _ _ _ Shared01.fact378 Shared03.fact748 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact746 : SecondCountableTopology (sp49) :=
  propLogic23 _ _ _ Shared01.fact377 Shared03.fact755 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact747 : ¬(BaireSpace (sp49)) :=
  propLogic16 _ _ _ Shared03.fact728 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact748 : T0Space (sp49) :=
  propLogic23 _ _ _ Shared01.fact382 Shared03.fact759 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact749 : TopologyByExample.TDSpace (sp51) :=
  propLogic70 _ _ _ Shared01.fact380 Shared01.fact441 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact750 : ¬(T1Space (sp51)) :=
  propLogic25 _ _ _ Shared01.fact443 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact751 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic25 _ _ _ Shared01.fact436 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact752 : ¬(T2Space (sp51)) :=
  propLogic25 _ _ _ Shared01.fact444 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact753 : TopologyByExample.DSpace (sp51) :=
  propLogic70 _ _ _ Shared01.fact374 Shared01.fact433 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact754 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic25 _ _ _ Shared01.fact445 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact755 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic25 _ _ _ Shared01.fact440 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact756 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic14 _ _ _ Shared01.fact353 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact757 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact381 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact758 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact359 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact759 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact358 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact760 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact370 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact761 : ¬(CompactSpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact762 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact357 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact763 : ¬(PrespectralSpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact366 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact764 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic70 _ _ _ Shared01.fact362 Shared01.fact429 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact765 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact379 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact766 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic14 _ _ _ Shared01.fact384 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact767 : ¬(Finite (sp51)) :=
  propLogic14 _ _ _ Shared01.fact376 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact768 : ¬(Countable (sp51)) :=
  propLogic14 _ _ _ Shared01.fact373 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact769 : FirstCountableTopology (sp51) :=
  propLogic70 _ _ _ Shared01.fact378 Shared01.fact435 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact770 : SecondCountableTopology (sp51) :=
  propLogic70 _ _ _ Shared01.fact377 Shared01.fact439 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact771 : ¬(BaireSpace (sp51)) :=
  propLogic25 _ _ _ Shared01.fact427 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact772 : T0Space (sp51) :=
  propLogic70 _ _ _ Shared01.fact382 Shared01.fact442 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact773 : TopologyByExample.TDSpace (sp68) :=
  propLogic22 _ _ _ Shared01.fact380 Shared03.fact752 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact774 : T1Space (sp68) :=
  propLogic22 _ _ _ Shared01.fact371 Shared03.fact717 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact775 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact749 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact776 : ¬(T2Space (sp68)) :=
  propLogic15 _ _ _ Shared03.fact762 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact777 : TopologyByExample.DSpace (sp68) :=
  propLogic22 _ _ _ Shared01.fact374 Shared03.fact718 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact778 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact719 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact779 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact720 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact780 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic15 _ _ _ Shared03.fact714 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact781 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact753 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact782 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact722 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact783 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact721 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact784 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic20 _ _ _ Shared01.fact370 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact785 : ¬(CompactSpace (sp68)) :=
  propLogic20 _ _ _ Shared01.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact786 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic20 _ _ _ Shared01.fact357 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact787 : ¬(PrespectralSpace (sp68)) :=
  propLogic20 _ _ _ Shared01.fact366 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact788 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic22 _ _ _ Shared01.fact362 Shared01.fact270 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact789 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic20 _ _ _ Shared01.fact379 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact790 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact766 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact791 : ¬(Finite (sp68)) :=
  propLogic15 _ _ _ Shared03.fact744 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact792 : ¬(Countable (sp68)) :=
  propLogic20 _ _ _ Shared01.fact373 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact793 : FirstCountableTopology (sp68) :=
  propLogic22 _ _ _ Shared01.fact378 Shared03.fact747 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact794 : SecondCountableTopology (sp68) :=
  propLogic22 _ _ _ Shared01.fact377 Shared03.fact746 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact795 : ¬(BaireSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact727 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact796 : T0Space (sp68) :=
  propLogic22 _ _ _ Shared01.fact382 Shared03.fact758 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact797 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic17 _ _ fact725 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition798 : Nonempty (CofiniteTopology ℕ) := by
  have h1735 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1735
  have h1734 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1735
    exact (inferInstance))
  exact h1734
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition799 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1737 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition800 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h1736 : Nonempty (CofiniteTopology ℕ) := condition798
  let : Nonempty (CofiniteTopology ℕ) := h1736
  have h1738 : Nonempty TopologyByExample.NatTopScottSpace := condition799
  let : Nonempty TopologyByExample.NatTopScottSpace := h1738
  have h1733 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h1733
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition801 : Nonempty (sp49) := by
  have h1739 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition800
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1739
  have h1732 : Nonempty (sp49) := inferInstance
  exact h1732
private theorem fact802 : ¬(T1Space (sp24)) :=
  have _h1740 : Nonempty (sp49) := condition801
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact803 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h1743 : Nonempty (sp49) := condition801
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact804 : ¬(T2Space (sp24)) :=
  have _h1746 : Nonempty (sp49) := condition801
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact805 : TopologyByExample.DSpace (sp24) :=
  propLogic24 _ _ fact729 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact806 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic17 _ _ fact730 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact807 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic17 _ _ fact731 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact808 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic17 _ _ fact732 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact809 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic17 _ _ fact733 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact810 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic17 _ _ fact734 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact811 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic17 _ _ fact735 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact812 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic17 _ _ fact736 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact813 : CompactSpace (sp24) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact814 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic17 _ _ fact738 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact815 : ¬(PrespectralSpace (sp24)) :=
  propLogic17 _ _ fact739 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact816 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic24 _ _ fact740 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact817 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic17 _ _ fact741 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact818 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h1775 : Nonempty (sp49) := condition801
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact819 : ¬(Finite (sp24)) :=
  propLogic17 _ _ fact743 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact820 : ¬(Countable (sp24)) :=
  propLogic17 _ _ fact744 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact821 : FirstCountableTopology (sp24) :=
  propLogic24 _ _ fact745 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact822 : SecondCountableTopology (sp24) :=
  propLogic24 _ _ fact746 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact823 : ¬(BaireSpace (sp24)) :=
  propLogic17 _ _ fact747 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact824 : T0Space (sp24) :=
  propLogic24 _ _ fact748 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact825 : TopologyByExample.TDSpace (sp52) :=
  propLogic24 _ _ fact773 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition826 : Nonempty (sp68) := by
  have h1793 : Nonempty (CofiniteTopology ℕ) := condition798
  let : Nonempty (CofiniteTopology ℕ) := h1793
  have h1792 : Nonempty (sp68) := inferInstance
  exact h1792
private theorem fact827 : ¬(T1Space (sp52)) :=
  have _h1794 : Nonempty (sp68) := condition826
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact828 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1797 : Nonempty (sp68) := condition826
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact829 : ¬(T2Space (sp52)) :=
  have _h1800 : Nonempty (sp68) := condition826
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact830 : TopologyByExample.DSpace (sp52) :=
  propLogic24 _ _ fact777 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact831 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic17 _ _ fact778 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact832 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic17 _ _ fact779 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact833 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic17 _ _ fact780 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact834 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic17 _ _ fact781 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact835 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic17 _ _ fact782 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact836 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic17 _ _ fact783 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact837 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic17 _ _ fact784 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact838 : CompactSpace (sp52) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact839 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic17 _ _ fact786 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact840 : ¬(PrespectralSpace (sp52)) :=
  propLogic17 _ _ fact787 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact841 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic24 _ _ fact788 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact842 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic17 _ _ fact789 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact843 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1829 : Nonempty (sp68) := condition826
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact844 : ¬(Finite (sp52)) :=
  propLogic17 _ _ fact791 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact845 : ¬(Countable (sp52)) :=
  propLogic17 _ _ fact792 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact846 : FirstCountableTopology (sp52) :=
  propLogic24 _ _ fact793 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact847 : SecondCountableTopology (sp52) :=
  propLogic24 _ _ fact794 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact848 : ¬(BaireSpace (sp52)) :=
  propLogic17 _ _ fact795 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact849 : T0Space (sp52) :=
  propLogic24 _ _ fact796 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact850 : ¬(T1Space (sp62)) :=
  have _h1844 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact851 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1847 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact852 : ¬(T2Space (sp62)) :=
  have _h1850 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact853 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h1853 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact854 : ¬(BaireSpace (sp62)) :=
  propLogic17 _ _ fact130 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact855 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic17 _ _ fact2 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact856 : ¬(T1Space (sp39)) :=
  have _h1860 : Nonempty (sp61) := condition136
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact857 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h1863 : Nonempty (sp61) := condition136
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact858 : ¬(T2Space (sp39)) :=
  have _h1866 : Nonempty (sp61) := condition136
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact859 : TopologyByExample.DSpace (sp39) :=
  propLogic24 _ _ fact6 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact860 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic17 _ _ fact7 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact861 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic17 _ _ fact8 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact862 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic13 _ _ fact9 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact863 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic29 _ _ _ fact10 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact864 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic17 _ _ fact11 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact865 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic17 _ _ fact12 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact866 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic17 _ _ fact13 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact867 : ¬(CompactSpace (sp39)) :=
  propLogic17 _ _ fact14 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact868 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic17 _ _ fact15 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact869 : ¬(PrespectralSpace (sp39)) :=
  propLogic17 _ _ fact16 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact870 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic17 _ _ fact17 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact871 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic17 _ _ fact18 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact872 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h1895 : Nonempty (sp61) := condition136
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact873 : ¬(Finite (sp39)) :=
  propLogic17 _ _ fact20 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact874 : ¬(Countable (sp39)) :=
  propLogic17 _ _ fact21 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact875 : ¬(FirstCountableTopology (sp39)) :=
  propLogic17 _ _ fact22 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact876 : ¬(SecondCountableTopology (sp39)) :=
  propLogic17 _ _ fact23 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact877 : BaireSpace (sp39) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact878 : T0Space (sp39) :=
  propLogic24 _ _ fact25 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact879 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic17 _ _ fact58 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact880 : ¬(T1Space (sp18)) :=
  have _h1912 : Nonempty (sp45) := condition187
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact881 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1915 : Nonempty (sp45) := condition187
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact882 : ¬(T2Space (sp18)) :=
  have _h1918 : Nonempty (sp45) := condition187
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact883 : TopologyByExample.DSpace (sp18) :=
  propLogic24 _ _ fact62 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact884 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic17 _ _ fact63 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact885 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic17 _ _ fact64 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact886 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic13 _ _ fact65 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact887 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic118 _ _ _ fact66 fact62 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact888 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic17 _ _ fact67 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact889 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic17 _ _ fact68 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact890 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic17 _ _ fact69 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact891 : ¬(CompactSpace (sp18)) :=
  propLogic17 _ _ fact70 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact892 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic17 _ _ fact71 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact893 : ¬(PrespectralSpace (sp18)) :=
  propLogic17 _ _ fact72 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact894 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic17 _ _ fact73 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact895 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic17 _ _ fact74 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact896 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1947 : Nonempty (sp45) := condition187
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact897 : ¬(Finite (sp18)) :=
  propLogic17 _ _ fact76 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact898 : ¬(Countable (sp18)) :=
  propLogic17 _ _ fact77 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact899 : ¬(FirstCountableTopology (sp18)) :=
  propLogic17 _ _ fact78 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact900 : ¬(SecondCountableTopology (sp18)) :=
  propLogic17 _ _ fact79 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact901 : BaireSpace (sp18) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact902 : T0Space (sp18) :=
  propLogic24 _ _ fact81 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact903 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic17 _ _ fact84 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact904 : ¬(T1Space (sp10)) :=
  have _h1964 : Nonempty (sp33) := condition213
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact905 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1967 : Nonempty (sp33) := condition213
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact906 : ¬(T2Space (sp10)) :=
  have _h1970 : Nonempty (sp33) := condition213
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact907 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic17 _ _ fact95 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact908 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic17 _ _ fact97 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact909 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic17 _ _ fact99 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact910 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic13 _ _ fact101 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact911 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic29 _ _ _ fact103 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact912 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic17 _ _ fact105 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact913 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic17 _ _ fact107 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact914 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic24 _ _ fact109 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact915 : ¬(CompactSpace (sp10)) :=
  propLogic17 _ _ fact111 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact916 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic17 _ _ fact113 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact917 : ¬(PrespectralSpace (sp10)) :=
  propLogic17 _ _ fact115 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact918 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic17 _ _ fact117 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact919 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic17 _ _ fact119 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact920 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1999 : Nonempty (sp33) := condition213
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact921 : ¬(Finite (sp10)) :=
  propLogic17 _ _ fact125 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact922 : ¬(Countable (sp10)) :=
  propLogic17 _ _ fact127 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact923 : ¬(FirstCountableTopology (sp10)) :=
  propLogic17 _ _ fact128 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact924 : ¬(SecondCountableTopology (sp10)) :=
  propLogic17 _ _ fact129 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact925 : BaireSpace (sp10) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact926 : T0Space (sp10) :=
  propLogic24 _ _ fact134 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact927 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic73 _ _ fact135 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact928 : ¬(T1Space (sp16)) :=
  propLogic2 _ _ fact927 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp16)))
private theorem fact929 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic73 _ _ fact151 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact930 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic2 _ _ fact929 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp16)))
private theorem fact931 : TopologyByExample.PathPreconnectedSpace (sp16) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact932 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h2026 : Nonempty (sp61) := condition136
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp61)))
private theorem fact933 : ¬(TopologyByExample.ArcConnectedSpace (sp16)) :=
  propLogic26 _ _ fact932 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact934 : ¬(T2Space (sp16)) :=
  propLogic37 _ _ _ fact931 fact933 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp16)))
private theorem fact935 : TopologyByExample.DSpace (sp16) :=
  propLogic47 _ _ fact140 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact936 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic73 _ _ fact141 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact937 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic73 _ _ fact142 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact938 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic26 _ _ fact143 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact939 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic98 _ _ _ fact144 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact940 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic73 _ _ fact145 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact941 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic73 _ _ fact146 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact942 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic73 _ _ fact147 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact943 : CompactSpace (sp16) :=
  propLogic47 _ _ fact148 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact944 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic73 _ _ fact149 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact945 : ¬(PrespectralSpace (sp16)) :=
  propLogic73 _ _ fact150 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact946 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic73 _ _ fact152 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact947 : LocallyPathConnectedSpace (sp16) :=
  propLogic18 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp44)))
private theorem fact948 : LocallyConnectedSpace (sp16) :=
  propLogic0 _ _ fact947 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp16)))
private theorem fact949 : CountablyCompactSpace (sp44) :=
  propLogic18 _ («conditional_rule.open-extension-countably-compact» (X := (sp61)))
private theorem fact950 : CountablyCompactSpace (sp16) :=
  propLogic47 _ _ fact949 («conditional_rule.closed-extension-countably-compact» (X := (sp44)))
private theorem fact951 : ¬(FirstCountableTopology (sp16)) :=
  propLogic73 _ _ fact156 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact952 : ¬(PerfectlyNormalSpace (sp16)) :=
  propLogic40 _ _ _ fact950 fact951 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp16)))
private theorem fact953 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic40 _ _ _ fact948 fact952 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp16)))
private theorem fact954 : ¬(Finite (sp16)) :=
  propLogic73 _ _ fact154 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact955 : ¬(Countable (sp16)) :=
  propLogic73 _ _ fact155 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact956 : ¬(SecondCountableTopology (sp16)) :=
  propLogic73 _ _ fact157 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact957 : BaireSpace (sp16) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact958 : T0Space (sp16) :=
  propLogic47 _ _ fact159 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact959 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic73 _ _ fact186 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact960 : ¬(T1Space (sp3)) :=
  propLogic2 _ _ fact959 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact961 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic73 _ _ fact202 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact962 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic2 _ _ fact961 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp3)))
private theorem fact963 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact964 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h2091 : Nonempty (sp45) := condition187
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp45)))
private theorem fact965 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic26 _ _ fact964 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact966 : ¬(T2Space (sp3)) :=
  propLogic37 _ _ _ fact963 fact965 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact967 : TopologyByExample.DSpace (sp3) :=
  propLogic47 _ _ fact191 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact968 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic73 _ _ fact192 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact969 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic73 _ _ fact193 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact970 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic26 _ _ fact194 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact971 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic76 _ _ _ fact195 fact191 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact972 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic73 _ _ fact196 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact973 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic73 _ _ fact197 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact974 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic73 _ _ fact198 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact975 : CompactSpace (sp3) :=
  propLogic47 _ _ fact199 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact976 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic73 _ _ fact200 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact977 : ¬(PrespectralSpace (sp3)) :=
  propLogic73 _ _ fact201 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact978 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic73 _ _ fact203 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact979 : LocallyPathConnectedSpace (sp3) :=
  propLogic18 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp21)))
private theorem fact980 : LocallyConnectedSpace (sp3) :=
  propLogic0 _ _ fact979 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact981 : CountablyCompactSpace (sp21) :=
  propLogic18 _ («conditional_rule.open-extension-countably-compact» (X := (sp45)))
private theorem fact982 : CountablyCompactSpace (sp3) :=
  propLogic47 _ _ fact981 («conditional_rule.closed-extension-countably-compact» (X := (sp21)))
private theorem fact983 : ¬(FirstCountableTopology (sp3)) :=
  propLogic73 _ _ fact207 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact984 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic40 _ _ _ fact982 fact983 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact985 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic40 _ _ _ fact980 fact984 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact986 : ¬(Finite (sp3)) :=
  propLogic73 _ _ fact205 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact987 : ¬(Countable (sp3)) :=
  propLogic73 _ _ fact206 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact988 : ¬(SecondCountableTopology (sp3)) :=
  propLogic73 _ _ fact208 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact989 : BaireSpace (sp3) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact990 : T0Space (sp3) :=
  propLogic47 _ _ fact210 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact991 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic73 _ _ fact211 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact992 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic73 _ _ fact217 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact993 : ¬(T1Space (sp1)) :=
  propLogic2 _ _ fact992 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact994 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic73 _ _ fact228 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact995 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic2 _ _ fact994 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact996 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact997 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2158 : Nonempty (sp33) := condition213
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp33)))
private theorem fact998 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic26 _ _ fact997 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact999 : ¬(T2Space (sp1)) :=
  propLogic37 _ _ _ fact996 fact998 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1000 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic73 _ _ fact218 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1001 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic73 _ _ fact219 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1002 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic26 _ _ fact220 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1003 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic98 _ _ _ fact221 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1004 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic73 _ _ fact222 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1005 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic73 _ _ fact223 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1006 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic47 _ _ fact224 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1007 : CompactSpace (sp1) :=
  propLogic47 _ _ fact225 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1008 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic73 _ _ fact226 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1009 : ¬(PrespectralSpace (sp1)) :=
  propLogic73 _ _ fact227 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1010 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic73 _ _ fact229 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1011 : LocallyPathConnectedSpace (sp1) :=
  propLogic18 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp14)))
private theorem fact1012 : LocallyConnectedSpace (sp1) :=
  propLogic0 _ _ fact1011 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1013 : CountablyCompactSpace (sp14) :=
  propLogic18 _ («conditional_rule.open-extension-countably-compact» (X := (sp33)))
private theorem fact1014 : CountablyCompactSpace (sp1) :=
  propLogic47 _ _ fact1013 («conditional_rule.closed-extension-countably-compact» (X := (sp14)))
private theorem fact1015 : ¬(FirstCountableTopology (sp1)) :=
  propLogic73 _ _ fact233 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1016 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic40 _ _ _ fact1014 fact1015 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact1017 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic40 _ _ _ fact1012 fact1016 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact1018 : ¬(Finite (sp1)) :=
  propLogic73 _ _ fact231 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1019 : ¬(Countable (sp1)) :=
  propLogic73 _ _ fact232 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1020 : ¬(SecondCountableTopology (sp1)) :=
  propLogic73 _ _ fact234 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1021 : BaireSpace (sp1) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1022 : T0Space (sp1) :=
  propLogic47 _ _ fact236 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1023 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic17 _ _ fact261 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact1024 : ¬(T1Space (sp13)) :=
  have _h2211 : Nonempty (sp37) := condition337
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1025 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2214 : Nonempty (sp37) := condition337
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1026 : ¬(T2Space (sp13)) :=
  have _h2217 : Nonempty (sp37) := condition337
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1027 : TopologyByExample.DSpace (sp13) :=
  propLogic24 _ _ fact265 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1028 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic17 _ _ fact266 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1029 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic17 _ _ fact267 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1030 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic13 _ _ fact268 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1031 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic118 _ _ _ fact269 fact265 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1032 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic17 _ _ fact270 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1033 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic17 _ _ fact271 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1034 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic17 _ _ fact272 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1035 : ¬(CompactSpace (sp13)) :=
  propLogic17 _ _ fact273 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1036 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic17 _ _ fact274 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1037 : ¬(PrespectralSpace (sp13)) :=
  propLogic17 _ _ fact275 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1038 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic24 _ _ fact276 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1039 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic17 _ _ fact277 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1040 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2246 : Nonempty (sp37) := condition337
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1041 : ¬(Finite (sp13)) :=
  propLogic17 _ _ fact279 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1042 : ¬(Countable (sp13)) :=
  propLogic17 _ _ fact280 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1043 : ¬(FirstCountableTopology (sp13)) :=
  propLogic17 _ _ fact281 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1044 : ¬(SecondCountableTopology (sp13)) :=
  propLogic17 _ _ fact282 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1045 : BaireSpace (sp13) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1046 : T0Space (sp13) :=
  propLogic24 _ _ fact284 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1047 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic17 _ _ fact285 («conditional_rule.closed-extension-t-d» (X := (sp58)))
private theorem fact1048 : ¬(T1Space (sp31)) :=
  have _h2263 : Nonempty (sp58) := condition362
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1049 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2266 : Nonempty (sp58) := condition362
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1050 : ¬(T2Space (sp31)) :=
  have _h2269 : Nonempty (sp58) := condition362
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1051 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic17 _ _ fact289 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1052 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic17 _ _ fact290 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1053 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic17 _ _ fact291 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1054 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic13 _ _ fact292 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1055 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic29 _ _ _ fact293 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1056 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic17 _ _ fact294 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1057 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic17 _ _ fact295 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1058 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic24 _ _ fact296 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1059 : ¬(CompactSpace (sp31)) :=
  propLogic17 _ _ fact297 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1060 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic17 _ _ fact298 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1061 : ¬(PrespectralSpace (sp31)) :=
  propLogic17 _ _ fact299 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1062 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic24 _ _ fact300 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1063 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic17 _ _ fact301 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1064 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2298 : Nonempty (sp58) := condition362
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1065 : ¬(Finite (sp31)) :=
  propLogic17 _ _ fact303 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1066 : ¬(Countable (sp31)) :=
  propLogic17 _ _ fact304 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1067 : ¬(FirstCountableTopology (sp31)) :=
  propLogic17 _ _ fact305 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1068 : ¬(SecondCountableTopology (sp31)) :=
  propLogic17 _ _ fact306 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1069 : BaireSpace (sp31) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1070 : T0Space (sp31) :=
  propLogic24 _ _ fact308 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1071 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic73 _ _ fact334 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact1072 : ¬(T1Space (sp2)) :=
  propLogic2 _ _ fact1071 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1073 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic73 _ _ fact342 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1074 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic1 _ _ fact1073 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1075 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp17)))
private theorem fact1076 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp17)) :=
  have _h2325 : Nonempty (sp37) := condition337
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp37)))
private theorem fact1077 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic26 _ _ fact1076 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp17)))
private theorem fact1078 : ¬(T2Space (sp2)) :=
  propLogic37 _ _ _ fact1075 fact1077 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1079 : TopologyByExample.DSpace (sp2) :=
  propLogic47 _ _ fact341 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1080 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic73 _ _ fact343 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1081 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic26 _ _ fact344 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1082 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic76 _ _ _ fact345 fact341 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1083 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic73 _ _ fact346 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1084 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic73 _ _ fact347 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1085 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic73 _ _ fact348 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1086 : CompactSpace (sp2) :=
  propLogic47 _ _ fact349 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1087 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic73 _ _ fact350 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1088 : ¬(PrespectralSpace (sp2)) :=
  propLogic73 _ _ fact351 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1089 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic47 _ _ fact352 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1090 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic73 _ _ fact353 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1091 : LocallyPathConnectedSpace (sp2) :=
  propLogic18 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp17)))
private theorem fact1092 : LocallyConnectedSpace (sp2) :=
  propLogic0 _ _ fact1091 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact1093 : CountablyCompactSpace (sp17) :=
  propLogic18 _ («conditional_rule.open-extension-countably-compact» (X := (sp37)))
private theorem fact1094 : CountablyCompactSpace (sp2) :=
  propLogic47 _ _ fact1093 («conditional_rule.closed-extension-countably-compact» (X := (sp17)))
private theorem fact1095 : ¬(FirstCountableTopology (sp2)) :=
  propLogic73 _ _ fact357 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1096 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic40 _ _ _ fact1094 fact1095 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp2)))
private theorem fact1097 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic40 _ _ _ fact1092 fact1096 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp2)))
private theorem fact1098 : ¬(Finite (sp2)) :=
  propLogic73 _ _ fact355 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1099 : ¬(Countable (sp2)) :=
  propLogic73 _ _ fact356 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1100 : ¬(SecondCountableTopology (sp2)) :=
  propLogic73 _ _ fact358 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1101 : BaireSpace (sp2) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1102 : T0Space (sp2) :=
  propLogic47 _ _ fact360 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1103 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic73 _ _ fact361 («conditional_rule.closed-extension-t-d» (X := (sp36)))
private theorem fact1104 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic73 _ _ fact366 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1105 : ¬(T1Space (sp12)) :=
  propLogic2 _ _ fact1104 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp12)))
private theorem fact1106 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic73 _ _ fact367 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1107 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic1 _ _ fact1106 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp12)))
private theorem fact1108 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp36)))
private theorem fact1109 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp36)) :=
  have _h2392 : Nonempty (sp58) := condition362
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp58)))
private theorem fact1110 : ¬(TopologyByExample.ArcConnectedSpace (sp12)) :=
  propLogic26 _ _ fact1109 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp36)))
private theorem fact1111 : ¬(T2Space (sp12)) :=
  propLogic37 _ _ _ fact1108 fact1110 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp12)))
private theorem fact1112 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic73 _ _ fact368 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1113 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic26 _ _ fact369 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1114 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic98 _ _ _ fact370 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1115 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic73 _ _ fact371 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1116 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic73 _ _ fact372 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1117 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic47 _ _ fact373 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1118 : CompactSpace (sp12) :=
  propLogic47 _ _ fact374 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1119 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic73 _ _ fact375 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1120 : ¬(PrespectralSpace (sp12)) :=
  propLogic73 _ _ fact376 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1121 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic47 _ _ fact377 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1122 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic73 _ _ fact378 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1123 : LocallyPathConnectedSpace (sp12) :=
  propLogic18 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp36)))
private theorem fact1124 : LocallyConnectedSpace (sp12) :=
  propLogic0 _ _ fact1123 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp12)))
private theorem fact1125 : CountablyCompactSpace (sp36) :=
  propLogic18 _ («conditional_rule.open-extension-countably-compact» (X := (sp58)))
private theorem fact1126 : CountablyCompactSpace (sp12) :=
  propLogic47 _ _ fact1125 («conditional_rule.closed-extension-countably-compact» (X := (sp36)))
private theorem fact1127 : ¬(FirstCountableTopology (sp12)) :=
  propLogic73 _ _ fact382 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1128 : ¬(PerfectlyNormalSpace (sp12)) :=
  propLogic40 _ _ _ fact1126 fact1127 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp12)))
private theorem fact1129 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic40 _ _ _ fact1124 fact1128 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp12)))
private theorem fact1130 : ¬(Finite (sp12)) :=
  propLogic73 _ _ fact380 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1131 : ¬(Countable (sp12)) :=
  propLogic73 _ _ fact381 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1132 : ¬(SecondCountableTopology (sp12)) :=
  propLogic73 _ _ fact383 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1133 : BaireSpace (sp12) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1134 : T0Space (sp12) :=
  propLogic47 _ _ fact385 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1135 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact105 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1136 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic16 _ _ _ fact1135 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1137 : ¬(T1Space (sp6)) :=
  propLogic12 _ _ _ Shared03.fact885 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1138 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact869 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1139 : ¬(T2Space (sp6)) :=
  propLogic12 _ _ _ Shared03.fact887 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1140 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic20 _ _ _ Shared03.fact1065 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1141 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic16 _ _ _ fact1140 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1142 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact110 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1143 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic16 _ _ _ fact1142 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1144 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact103 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1145 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic16 _ _ _ fact1144 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1146 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic15 _ _ _ Shared03.fact72 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1147 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic16 _ _ _ fact1146 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1148 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic22 _ _ _ Shared03.fact1075 Shared03.fact99 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1149 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic23 _ _ _ Shared03.fact1302 fact1148 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1150 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact77 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1151 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic16 _ _ _ fact1150 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1152 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact79 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1153 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic16 _ _ _ fact1152 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1154 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact88 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1155 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic16 _ _ _ fact1154 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1156 : ¬(CompactSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1157 : ¬(CompactSpace (sp6)) :=
  propLogic16 _ _ _ fact1156 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1158 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact94 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1159 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic16 _ _ _ fact1158 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1160 : ¬(PrespectralSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact87 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1161 : ¬(PrespectralSpace (sp6)) :=
  propLogic16 _ _ _ fact1160 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1162 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact530 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1163 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact921 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1164 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact892 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1165 : ¬(Finite (sp6)) :=
  propLogic12 _ _ _ Shared00.fact571 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1166 : Countable (sp59) :=
  propLogic47 _ _ Shared03.fact73 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1167 : Countable (sp26) :=
  propLogic22 _ _ _ Shared02.fact389 fact1166 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1168 : Countable (sp6) :=
  propLogic23 _ _ _ Shared03.fact540 fact1167 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1169 : ¬(FirstCountableTopology (sp26)) :=
  propLogic15 _ _ _ Shared03.fact91 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1170 : ¬(FirstCountableTopology (sp6)) :=
  propLogic16 _ _ _ fact1169 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1171 : ¬(SecondCountableTopology (sp26)) :=
  propLogic15 _ _ _ Shared03.fact100 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1172 : ¬(SecondCountableTopology (sp6)) :=
  propLogic16 _ _ _ fact1171 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1173 : BaireSpace (sp26) :=
  propLogic22 _ _ _ Shared03.fact1057 Shared03.fact78 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1174 : BaireSpace (sp6) :=
  propLogic23 _ _ _ Shared03.fact837 fact1173 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1175 : T0Space (sp26) :=
  propLogic22 _ _ _ Shared03.fact1078 Shared03.fact107 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1176 : T0Space (sp6) :=
  propLogic23 _ _ _ Shared03.fact567 fact1175 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1177 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic17 _ _ fact410 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact1178 : ¬(T1Space (sp30)) :=
  have _h2529 : Nonempty (sp57) := condition452
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp57)))
private theorem fact1179 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h2532 : Nonempty (sp57) := condition452
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp57)))
private theorem fact1180 : ¬(T2Space (sp30)) :=
  have _h2535 : Nonempty (sp57) := condition452
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp57)))
private theorem fact1181 : TopologyByExample.DSpace (sp30) :=
  propLogic24 _ _ fact414 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1182 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic17 _ _ fact415 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1183 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic17 _ _ fact416 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1184 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic13 _ _ fact417 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1185 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic118 _ _ _ fact34 fact414 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1186 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic17 _ _ fact418 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1187 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic17 _ _ fact37 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1188 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic17 _ _ fact39 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1189 : ¬(CompactSpace (sp30)) :=
  propLogic17 _ _ fact419 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1190 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic17 _ _ fact42 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1191 : ¬(PrespectralSpace (sp30)) :=
  propLogic17 _ _ fact420 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1192 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic17 _ _ fact45 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1193 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic17 _ _ fact421 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1194 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h2564 : Nonempty (sp57) := condition452
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1195 : ¬(Finite (sp30)) :=
  propLogic17 _ _ fact423 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1196 : Countable (sp30) :=
  propLogic24 _ _ fact424 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1197 : ¬(FirstCountableTopology (sp30)) :=
  propLogic17 _ _ fact51 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1198 : ¬(SecondCountableTopology (sp30)) :=
  propLogic17 _ _ fact53 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1199 : BaireSpace (sp30) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1200 : T0Space (sp30) :=
  propLogic24 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact1201 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic17 _ _ fact1136 («conditional_rule.open-extension-t-d» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1202 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2582 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2582
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1203 : Nonempty (sp6) := by
  have h2583 : Nonempty TopologyByExample.PosetTwoZeros := condition1202
  let : Nonempty TopologyByExample.PosetTwoZeros := h2583
  have h2581 : Nonempty (sp6) := inferInstance
  exact h2581
private theorem fact1204 : ¬(T1Space (sp0)) :=
  have _h2584 : Nonempty (sp6) := condition1203
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp6)))
private theorem fact1205 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2587 : Nonempty (sp6) := condition1203
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp6)))
private theorem fact1206 : ¬(T2Space (sp0)) :=
  have _h2590 : Nonempty (sp6) := condition1203
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp6)))
private theorem fact1207 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic17 _ _ fact1141 («conditional_rule.open-extension-d-space» (X := (sp6)))
private theorem fact1208 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic17 _ _ fact1143 («conditional_rule.open-extension-well-filtered» (X := (sp6)))
private theorem fact1209 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic17 _ _ fact1145 («conditional_rule.open-extension-sober» (X := (sp6)))
private theorem fact1210 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic17 _ _ fact1147 («conditional_rule.open-extension-alexandrov» (X := (sp6)))
private theorem fact1211 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic24 _ _ fact1149 («conditional_rule.open-extension-scott» (X := (sp6)))
private theorem fact1212 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic17 _ _ fact1151 («conditional_rule.open-extension-b-space» (X := (sp6)))
private theorem fact1213 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic17 _ _ fact1153 («conditional_rule.open-extension-c-space» (X := (sp6)))
private theorem fact1214 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic17 _ _ fact1155 («conditional_rule.open-extension-core-compact» (X := (sp6)))
private theorem fact1215 : CompactSpace (sp0) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp6)))
private theorem fact1216 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic17 _ _ fact1159 («conditional_rule.open-extension-locally-compact» (X := (sp6)))
private theorem fact1217 : ¬(PrespectralSpace (sp0)) :=
  propLogic17 _ _ fact1161 («conditional_rule.open-extension-compact-open-basis» (X := (sp6)))
private theorem fact1218 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic17 _ _ fact1162 («conditional_rule.open-extension-coherent» (X := (sp6)))
private theorem fact1219 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic17 _ _ fact1163 («conditional_rule.open-extension-noetherian» (X := (sp6)))
private theorem fact1220 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2619 : Nonempty (sp6) := condition1203
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp6)))
private theorem fact1221 : ¬(Finite (sp0)) :=
  propLogic17 _ _ fact1165 («conditional_rule.open-extension-finite» (X := (sp6)))
private theorem fact1222 : Countable (sp0) :=
  propLogic24 _ _ fact1168 («conditional_rule.open-extension-countable» (X := (sp6)))
private theorem fact1223 : ¬(FirstCountableTopology (sp0)) :=
  propLogic17 _ _ fact1170 («conditional_rule.open-extension-first-countable» (X := (sp6)))
private theorem fact1224 : ¬(SecondCountableTopology (sp0)) :=
  propLogic17 _ _ fact1172 («conditional_rule.open-extension-second-countable» (X := (sp6)))
private theorem fact1225 : BaireSpace (sp0) :=
  propLogic24 _ _ fact1174 («conditional_rule.open-extension-baire» (X := (sp6)))
private theorem fact1226 : T0Space (sp0) :=
  propLogic24 _ _ fact1176 («conditional_rule.open-extension-t0» (X := (sp6)))
private theorem fact1227 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic73 _ _ fact451 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1228 : ¬(T1Space (sp11)) :=
  propLogic2 _ _ fact1227 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1229 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic73 _ _ fact467 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1230 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic2 _ _ fact1229 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp11)))
private theorem fact1231 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1232 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have _h2646 : Nonempty (sp57) := condition452
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp57)))
private theorem fact1233 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic26 _ _ fact1232 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1234 : ¬(T2Space (sp11)) :=
  propLogic37 _ _ _ fact1231 fact1233 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1235 : TopologyByExample.DSpace (sp11) :=
  propLogic47 _ _ fact456 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1236 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic73 _ _ fact457 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1237 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic73 _ _ fact458 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1238 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic26 _ _ fact459 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1239 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic76 _ _ _ fact460 fact456 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1240 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic73 _ _ fact461 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1241 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic73 _ _ fact462 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1242 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic73 _ _ fact463 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1243 : CompactSpace (sp11) :=
  propLogic47 _ _ fact464 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1244 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic73 _ _ fact465 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1245 : ¬(PrespectralSpace (sp11)) :=
  propLogic73 _ _ fact466 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1246 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic73 _ _ fact468 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1247 : LocallyPathConnectedSpace (sp11) :=
  propLogic18 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp35)))
private theorem fact1248 : LocallyConnectedSpace (sp11) :=
  propLogic0 _ _ fact1247 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1249 : CountablyCompactSpace (sp35) :=
  propLogic18 _ («conditional_rule.open-extension-countably-compact» (X := (sp57)))
private theorem fact1250 : CountablyCompactSpace (sp11) :=
  propLogic47 _ _ fact1249 («conditional_rule.closed-extension-countably-compact» (X := (sp35)))
private theorem fact1251 : ¬(FirstCountableTopology (sp11)) :=
  propLogic73 _ _ fact472 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1252 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic40 _ _ _ fact1250 fact1251 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact1253 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic40 _ _ _ fact1248 fact1252 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact1254 : ¬(Finite (sp11)) :=
  propLogic73 _ _ fact470 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1255 : Countable (sp11) :=
  propLogic47 _ _ fact471 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1256 : ¬(SecondCountableTopology (sp11)) :=
  propLogic73 _ _ fact473 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1257 : BaireSpace (sp11) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1258 : T0Space (sp11) :=
  propLogic47 _ _ fact475 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1259 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic17 _ _ fact476 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1260 : ¬(T1Space (sp53)) :=
  have _h2701 : Nonempty (sp69) := condition526
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1261 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h2704 : Nonempty (sp69) := condition526
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1262 : ¬(T2Space (sp53)) :=
  have _h2707 : Nonempty (sp69) := condition526
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1263 : TopologyByExample.DSpace (sp53) :=
  propLogic24 _ _ fact480 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1264 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic17 _ _ fact481 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1265 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic17 _ _ fact482 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1266 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic13 _ _ fact483 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1267 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic29 _ _ _ fact484 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1268 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic17 _ _ fact485 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1269 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic17 _ _ fact486 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1270 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic17 _ _ fact487 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1271 : ¬(CompactSpace (sp53)) :=
  propLogic17 _ _ fact488 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1272 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic17 _ _ fact489 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1273 : ¬(PrespectralSpace (sp53)) :=
  propLogic17 _ _ fact490 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1274 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic24 _ _ fact491 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1275 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic17 _ _ fact492 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1276 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h2736 : Nonempty (sp69) := condition526
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1277 : ¬(Finite (sp53)) :=
  propLogic17 _ _ fact494 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1278 : Countable (sp53) :=
  propLogic24 _ _ fact495 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1279 : ¬(FirstCountableTopology (sp53)) :=
  propLogic17 _ _ fact496 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1280 : ¬(SecondCountableTopology (sp53)) :=
  propLogic17 _ _ fact497 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1281 : BaireSpace (sp53) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1282 : T0Space (sp53) :=
  propLogic24 _ _ fact499 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1283 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
private theorem fact1284 : T2Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1283 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1285 : T1Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1284 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1286 : TopologyByExample.TDSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1285 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1287 : TopologyByExample.TDSpace (sp64) :=
  propLogic70 _ _ _ Shared00.fact41 fact1286 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1288 : T1Space (sp64) :=
  propLogic70 _ _ _ Shared00.fact37 fact1285 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1289 : TopologyByExample.KCSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1284 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1290 : TopologyByExample.KCSpace (sp64) :=
  propLogic70 _ _ _ Shared00.fact27 fact1289 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1291 : T2Space (sp64) :=
  propLogic70 _ _ _ Shared00.fact26 fact1284 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1292 : TopologyByExample.DSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1285 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1293 : TopologyByExample.DSpace (sp64) :=
  propLogic70 _ _ _ Shared00.fact38 fact1292 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1294 : TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1289 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1295 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic70 _ _ _ Shared00.fact43 fact1294 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1296 : TopologyByExample.SoberSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1284 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1297 : TopologyByExample.SoberSpace (sp64) :=
  propLogic70 _ _ _ Shared00.fact35 fact1296 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1298 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic14 _ _ _ Shared00.fact16 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1299 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic14 _ _ _ Shared00.fact42 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1300 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic14 _ _ _ Shared00.fact20 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1301 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic14 _ _ _ Shared00.fact19 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1302 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic14 _ _ _ Shared00.fact36 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1303 : ¬(CompactSpace (sp64)) :=
  propLogic14 _ _ _ Shared00.fact32 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1304 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic14 _ _ _ Shared00.fact33 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1305 : ¬(PrespectralSpace (sp64)) :=
  propLogic14 _ _ _ Shared00.fact34 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1306 : TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1289 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1307 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic70 _ _ _ Shared00.fact28 fact1306 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1308 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic14 _ _ _ Shared00.fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1309 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
private theorem fact1310 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1309 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1311 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1310 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1312 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1311 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1313 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic25 _ _ _ fact1312 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1314 : ¬(Finite (sp64)) :=
  propLogic14 _ _ _ Shared00.fact39 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1315 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
private theorem fact1316 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
private theorem fact1317 : Countable TopologyByExample.IrregularLattice :=
  propLogic32 _ _ _ fact1315 fact1316 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1318 : Countable (sp64) :=
  propLogic70 _ _ _ Shared00.fact17 fact1317 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1319 : ¬(FirstCountableTopology (sp64)) :=
  propLogic14 _ _ _ Shared00.fact15 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1320 : ¬(SecondCountableTopology (sp64)) :=
  propLogic14 _ _ _ Shared00.fact18 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1321 : BaireSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1316 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1322 : BaireSpace (sp64) :=
  propLogic70 _ _ _ Shared00.fact22 fact1321 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1323 : T0Space TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1316 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1324 : T0Space (sp64) :=
  propLogic70 _ _ _ Shared00.fact24 fact1323 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1325 : ¬(T1Space (sp26)) :=
  propLogic15 _ _ _ Shared03.fact108 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1326 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1327 : ¬(T2Space (sp26)) :=
  propLogic15 _ _ _ Shared03.fact109 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1328 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic22 _ _ _ Shared02.fact384 Shared03.fact81 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1329 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact96 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1330 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact111 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1331 : ¬(Finite (sp26)) :=
  propLogic15 _ _ _ Shared03.fact90 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1332 : TopologyByExample.DSpace (sp59) :=
  propLogic47 _ _ Shared03.fact98 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1333 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic73 _ _ fact524 («conditional_rule.closed-extension-t-d» (X := (sp54)))
private theorem fact1334 : ¬(T1Space (sp27)) :=
  propLogic2 _ _ fact1333 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp27)))
private theorem fact1335 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic73 _ _ fact531 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1336 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic1 _ _ fact1335 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp27)))
private theorem fact1337 : TopologyByExample.PathPreconnectedSpace (sp27) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp54)))
private theorem fact1338 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp54)) :=
  have _h2855 : Nonempty (sp69) := condition526
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp69)))
private theorem fact1339 : ¬(TopologyByExample.ArcConnectedSpace (sp27)) :=
  propLogic26 _ _ fact1338 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp54)))
private theorem fact1340 : ¬(T2Space (sp27)) :=
  propLogic37 _ _ _ fact1337 fact1339 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp27)))
private theorem fact1341 : TopologyByExample.DSpace (sp27) :=
  propLogic47 _ _ fact530 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1342 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic73 _ _ fact532 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1343 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic26 _ _ fact533 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1344 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic98 _ _ _ fact534 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1345 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic73 _ _ fact535 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1346 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic73 _ _ fact536 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1347 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic73 _ _ fact537 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1348 : CompactSpace (sp27) :=
  propLogic47 _ _ fact538 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1349 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic73 _ _ fact539 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1350 : ¬(PrespectralSpace (sp27)) :=
  propLogic73 _ _ fact540 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1351 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic47 _ _ fact541 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1352 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic73 _ _ fact542 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1353 : LocallyPathConnectedSpace (sp27) :=
  propLogic18 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp54)))
private theorem fact1354 : LocallyConnectedSpace (sp27) :=
  propLogic0 _ _ fact1353 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp27)))
private theorem fact1355 : CountablyCompactSpace (sp54) :=
  propLogic18 _ («conditional_rule.open-extension-countably-compact» (X := (sp69)))
private theorem fact1356 : CountablyCompactSpace (sp27) :=
  propLogic47 _ _ fact1355 («conditional_rule.closed-extension-countably-compact» (X := (sp54)))
private theorem fact1357 : ¬(FirstCountableTopology (sp27)) :=
  propLogic73 _ _ fact546 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1358 : ¬(PerfectlyNormalSpace (sp27)) :=
  propLogic40 _ _ _ fact1356 fact1357 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp27)))
private theorem fact1359 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic40 _ _ _ fact1354 fact1358 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp27)))
private theorem fact1360 : ¬(Finite (sp27)) :=
  propLogic73 _ _ fact544 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1361 : Countable (sp27) :=
  propLogic47 _ _ fact545 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1362 : ¬(SecondCountableTopology (sp27)) :=
  propLogic73 _ _ fact547 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1363 : BaireSpace (sp27) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1364 : T0Space (sp27) :=
  propLogic47 _ _ fact549 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1365 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic17 _ _ fact1135 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1366 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2911 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2911
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1367 : Nonempty (sp26) := by
  have h2912 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1366
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2912
  have h2910 : Nonempty (sp26) := inferInstance
  exact h2910
private theorem fact1368 : ¬(T1Space (sp7)) :=
  have _h2913 : Nonempty (sp26) := condition1367
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact1369 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2916 : Nonempty (sp26) := condition1367
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact1370 : ¬(T2Space (sp7)) :=
  have _h2919 : Nonempty (sp26) := condition1367
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact1371 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic17 _ _ fact1140 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact1372 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic17 _ _ fact1142 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact1373 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic17 _ _ fact1144 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact1374 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic17 _ _ fact1146 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact1375 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic24 _ _ fact1148 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact1376 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic17 _ _ fact1150 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact1377 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic17 _ _ fact1152 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact1378 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic17 _ _ fact1154 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact1379 : CompactSpace (sp7) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact1380 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic17 _ _ fact1158 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact1381 : ¬(PrespectralSpace (sp7)) :=
  propLogic17 _ _ fact1160 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact1382 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic24 _ _ fact1328 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact1383 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic17 _ _ fact1329 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact1384 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2948 : Nonempty (sp26) := condition1367
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact1385 : ¬(Finite (sp7)) :=
  propLogic17 _ _ fact1331 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact1386 : Countable (sp7) :=
  propLogic24 _ _ fact1167 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact1387 : ¬(FirstCountableTopology (sp7)) :=
  propLogic17 _ _ fact1169 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact1388 : ¬(SecondCountableTopology (sp7)) :=
  propLogic17 _ _ fact1171 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact1389 : BaireSpace (sp7) :=
  propLogic24 _ _ fact1173 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact1390 : T0Space (sp7) :=
  propLogic24 _ _ fact1175 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact1391 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic73 _ _ fact575 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1392 : ¬(T1Space (sp40)) :=
  propLogic2 _ _ fact1391 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp40)))
private theorem fact1393 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic73 _ _ fact580 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1394 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic1 _ _ fact1393 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp40)))
private theorem fact1395 : TopologyByExample.PathPreconnectedSpace (sp40) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp63)))
private theorem fact1396 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp63)) :=
  have _h2975 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1397 : ¬(TopologyByExample.ArcConnectedSpace (sp40)) :=
  propLogic26 _ _ fact1396 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp63)))
private theorem fact1398 : ¬(T2Space (sp40)) :=
  propLogic37 _ _ _ fact1395 fact1397 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp40)))
private theorem fact1399 : TopologyByExample.DSpace (sp40) :=
  propLogic47 _ _ fact579 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1400 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic73 _ _ fact581 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1401 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic26 _ _ fact582 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1402 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic76 _ _ _ fact583 fact579 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1403 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic73 _ _ fact584 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1404 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic73 _ _ fact585 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1405 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic73 _ _ fact586 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1406 : CompactSpace (sp40) :=
  propLogic47 _ _ fact587 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1407 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic73 _ _ fact588 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1408 : ¬(PrespectralSpace (sp40)) :=
  propLogic73 _ _ fact589 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1409 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic47 _ _ fact590 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1410 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic73 _ _ fact591 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1411 : LocallyPathConnectedSpace (sp40) :=
  propLogic18 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp63)))
private theorem fact1412 : LocallyConnectedSpace (sp40) :=
  propLogic0 _ _ fact1411 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp40)))
private theorem fact1413 : CountablyCompactSpace (sp63) :=
  propLogic18 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1414 : CountablyCompactSpace (sp40) :=
  propLogic47 _ _ fact1413 («conditional_rule.closed-extension-countably-compact» (X := (sp63)))
private theorem fact1415 : ¬(FirstCountableTopology (sp40)) :=
  propLogic73 _ _ fact595 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1416 : ¬(PerfectlyNormalSpace (sp40)) :=
  propLogic40 _ _ _ fact1414 fact1415 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp40)))
private theorem fact1417 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic40 _ _ _ fact1412 fact1416 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp40)))
private theorem fact1418 : ¬(Finite (sp40)) :=
  propLogic73 _ _ fact593 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1419 : Countable (sp40) :=
  propLogic47 _ _ fact594 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1420 : ¬(SecondCountableTopology (sp40)) :=
  propLogic73 _ _ fact596 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1421 : BaireSpace (sp40) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1422 : T0Space (sp40) :=
  propLogic47 _ _ fact598 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1423 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic17 _ _ fact599 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1424 : ¬(T1Space (sp19)) :=
  have _h3030 : Nonempty (sp46) := condition626
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1425 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h3033 : Nonempty (sp46) := condition626
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1426 : ¬(T2Space (sp19)) :=
  have _h3036 : Nonempty (sp46) := condition626
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1427 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic17 _ _ fact603 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1428 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic17 _ _ fact604 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1429 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic17 _ _ fact605 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1430 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic13 _ _ fact606 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1431 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic29 _ _ _ fact607 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1432 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic17 _ _ fact608 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1433 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic17 _ _ fact609 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1434 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic24 _ _ fact610 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1435 : ¬(CompactSpace (sp19)) :=
  propLogic17 _ _ fact611 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1436 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic17 _ _ fact612 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1437 : ¬(PrespectralSpace (sp19)) :=
  propLogic17 _ _ fact613 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1438 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic17 _ _ fact614 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1439 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic17 _ _ fact615 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1440 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h3065 : Nonempty (sp46) := condition626
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1441 : ¬(Finite (sp19)) :=
  propLogic17 _ _ fact617 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1442 : ¬(Countable (sp19)) :=
  propLogic17 _ _ fact618 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1443 : FirstCountableTopology (sp19) :=
  propLogic24 _ _ fact620 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1444 : ¬(SecondCountableTopology (sp19)) :=
  propLogic17 _ _ fact621 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1445 : BaireSpace (sp19) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1446 : T0Space (sp19) :=
  propLogic24 _ _ fact623 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1447 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic73 _ _ fact624 («conditional_rule.closed-extension-t-d» (X := (sp22)))
private theorem fact1448 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic73 _ _ fact630 («conditional_rule.closed-extension-d-space» (X := (sp22)))
private theorem fact1449 : ¬(T1Space (sp4)) :=
  propLogic2 _ _ fact1448 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp4)))
private theorem fact1450 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic73 _ _ fact641 («conditional_rule.closed-extension-coherent» (X := (sp22)))
private theorem fact1451 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic2 _ _ fact1450 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact1452 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp22)))
private theorem fact1453 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp22)) :=
  have _h3094 : Nonempty (sp46) := condition626
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp46)))
private theorem fact1454 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic26 _ _ fact1453 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp22)))
private theorem fact1455 : ¬(T2Space (sp4)) :=
  propLogic37 _ _ _ fact1452 fact1454 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1456 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic73 _ _ fact631 («conditional_rule.closed-extension-well-filtered» (X := (sp22)))
private theorem fact1457 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic73 _ _ fact632 («conditional_rule.closed-extension-sober» (X := (sp22)))
private theorem fact1458 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic26 _ _ fact633 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp22)))
private theorem fact1459 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic98 _ _ _ fact634 («conditional_rule.closed-extension-scott» (X := (sp22)))
private theorem fact1460 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic73 _ _ fact635 («conditional_rule.closed-extension-b-space» (X := (sp22)))
private theorem fact1461 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic73 _ _ fact636 («conditional_rule.closed-extension-c-space» (X := (sp22)))
private theorem fact1462 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic47 _ _ fact637 («conditional_rule.closed-extension-core-compact» (X := (sp22)))
private theorem fact1463 : CompactSpace (sp4) :=
  propLogic47 _ _ fact638 («conditional_rule.closed-extension-compact» (X := (sp22)))
private theorem fact1464 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic73 _ _ fact639 («conditional_rule.closed-extension-locally-compact» (X := (sp22)))
private theorem fact1465 : ¬(PrespectralSpace (sp4)) :=
  propLogic73 _ _ fact640 («conditional_rule.closed-extension-compact-open-basis» (X := (sp22)))
private theorem fact1466 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic73 _ _ fact642 («conditional_rule.closed-extension-noetherian» (X := (sp22)))
private theorem fact1467 : PreconnectedSpace (sp4) :=
  propLogic0 _ _ fact1452 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1468 : ¬(SecondCountableTopology (sp4)) :=
  propLogic73 _ _ fact647 («conditional_rule.closed-extension-second-countable» (X := (sp22)))
private theorem fact1469 : ¬(IndiscreteTopology (sp4)) :=
  propLogic1 _ _ fact1468 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp4)))
private theorem fact1470 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic40 _ _ _ fact1467 fact1469 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1471 : ¬(Finite (sp4)) :=
  propLogic73 _ _ fact644 («conditional_rule.closed-extension-finite» (X := (sp22)))
private theorem fact1472 : ¬(Countable (sp4)) :=
  propLogic73 _ _ fact645 («conditional_rule.closed-extension-countable» (X := (sp22)))
private theorem fact1473 : FirstCountableTopology (sp4) :=
  propLogic47 _ _ fact646 («conditional_rule.closed-extension-first-countable» (X := (sp22)))
private theorem fact1474 : BaireSpace (sp4) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp22)))
private theorem fact1475 : T0Space (sp4) :=
  propLogic47 _ _ fact649 («conditional_rule.closed-extension-t0» (X := (sp22)))
private theorem fact1476 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic17 _ _ fact650 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1477 : ¬(T1Space (sp42)) :=
  have _h3141 : Nonempty (sp66) := condition675
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1478 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h3144 : Nonempty (sp66) := condition675
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1479 : ¬(T2Space (sp42)) :=
  have _h3147 : Nonempty (sp66) := condition675
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1480 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic17 _ _ fact654 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1481 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic17 _ _ fact655 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1482 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic17 _ _ fact656 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1483 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic13 _ _ fact657 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1484 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic29 _ _ _ fact658 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1485 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic17 _ _ fact659 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1486 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic17 _ _ fact660 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1487 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic24 _ _ fact661 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1488 : ¬(CompactSpace (sp42)) :=
  propLogic17 _ _ fact662 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1489 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic17 _ _ fact663 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1490 : ¬(PrespectralSpace (sp42)) :=
  propLogic17 _ _ fact664 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1491 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic24 _ _ fact665 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1492 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic17 _ _ fact666 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1493 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h3176 : Nonempty (sp66) := condition675
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1494 : ¬(Finite (sp42)) :=
  propLogic17 _ _ fact668 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1495 : ¬(Countable (sp42)) :=
  propLogic17 _ _ fact669 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1496 : FirstCountableTopology (sp42) :=
  propLogic24 _ _ fact670 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1497 : ¬(SecondCountableTopology (sp42)) :=
  propLogic17 _ _ fact671 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1498 : BaireSpace (sp42) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1499 : T0Space (sp42) :=
  propLogic24 _ _ fact673 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1500 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic73 _ _ fact674 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact1501 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic73 _ _ fact679 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1502 : ¬(T1Space (sp20)) :=
  propLogic2 _ _ fact1501 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp20)))
private theorem fact1503 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic73 _ _ fact680 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1504 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic1 _ _ fact1503 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp20)))
private theorem fact1505 : TopologyByExample.PathPreconnectedSpace (sp20) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp48)))
private theorem fact1506 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp48)) :=
  have _h3205 : Nonempty (sp66) := condition675
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp66)))
private theorem fact1507 : ¬(TopologyByExample.ArcConnectedSpace (sp20)) :=
  propLogic26 _ _ fact1506 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp48)))
private theorem fact1508 : ¬(T2Space (sp20)) :=
  propLogic37 _ _ _ fact1505 fact1507 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp20)))
private theorem fact1509 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic73 _ _ fact681 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1510 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic26 _ _ fact682 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1511 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic98 _ _ _ fact683 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1512 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic73 _ _ fact684 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1513 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic73 _ _ fact685 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1514 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic47 _ _ fact686 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1515 : CompactSpace (sp20) :=
  propLogic47 _ _ fact687 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1516 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic73 _ _ fact688 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1517 : ¬(PrespectralSpace (sp20)) :=
  propLogic73 _ _ fact689 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1518 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic47 _ _ fact690 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1519 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic73 _ _ fact691 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1520 : PreconnectedSpace (sp20) :=
  propLogic0 _ _ fact1505 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp20)))
private theorem fact1521 : ¬(SecondCountableTopology (sp20)) :=
  propLogic73 _ _ fact696 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1522 : ¬(IndiscreteTopology (sp20)) :=
  propLogic1 _ _ fact1521 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp20)))
private theorem fact1523 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic40 _ _ _ fact1520 fact1522 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp20)))
private theorem fact1524 : ¬(Finite (sp20)) :=
  propLogic73 _ _ fact693 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1525 : ¬(Countable (sp20)) :=
  propLogic73 _ _ fact694 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1526 : FirstCountableTopology (sp20) :=
  propLogic47 _ _ fact695 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1527 : BaireSpace (sp20) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1528 : T0Space (sp20) :=
  propLogic47 _ _ fact698 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1529 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic17 _ _ fact83 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact1530 : ¬(T1Space (sp38)) :=
  have _h3252 : Nonempty (sp60) := condition701
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp60)))
private theorem fact1531 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h3255 : Nonempty (sp60) := condition701
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp60)))
private theorem fact1532 : ¬(T2Space (sp38)) :=
  have _h3258 : Nonempty (sp60) := condition701
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp60)))
private theorem fact1533 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic17 _ _ fact94 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1534 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic17 _ _ fact96 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1535 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic17 _ _ fact98 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1536 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic13 _ _ fact100 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1537 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic29 _ _ _ fact102 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1538 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic17 _ _ fact104 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1539 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic17 _ _ fact106 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1540 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic24 _ _ fact108 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1541 : ¬(CompactSpace (sp38)) :=
  propLogic17 _ _ fact110 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1542 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic17 _ _ fact112 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1543 : ¬(PrespectralSpace (sp38)) :=
  propLogic17 _ _ fact114 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1544 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic17 _ _ fact116 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1545 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic17 _ _ fact118 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1546 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h3287 : Nonempty (sp60) := condition701
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact1547 : ¬(Finite (sp38)) :=
  propLogic17 _ _ fact124 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1548 : ¬(Countable (sp38)) :=
  propLogic17 _ _ fact126 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1549 : FirstCountableTopology (sp38) :=
  propLogic24 _ _ fact619 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1550 : SecondCountableTopology (sp38) :=
  propLogic24 _ _ fact699 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1551 : BaireSpace (sp38) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1552 : T0Space (sp38) :=
  propLogic24 _ _ fact133 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1553 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic73 _ _ fact700 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact1554 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic73 _ _ fact705 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1555 : ¬(T1Space (sp15)) :=
  propLogic2 _ _ fact1554 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp15)))
private theorem fact1556 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic73 _ _ fact716 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1557 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic2 _ _ fact1556 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp15)))
private theorem fact1558 : TopologyByExample.PathPreconnectedSpace (sp15) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp43)))
private theorem fact1559 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp43)) :=
  have _h3316 : Nonempty (sp60) := condition701
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp60)))
private theorem fact1560 : ¬(TopologyByExample.ArcConnectedSpace (sp15)) :=
  propLogic26 _ _ fact1559 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp43)))
private theorem fact1561 : ¬(T2Space (sp15)) :=
  propLogic37 _ _ _ fact1558 fact1560 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp15)))
private theorem fact1562 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic73 _ _ fact706 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1563 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic73 _ _ fact707 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1564 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic26 _ _ fact708 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1565 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic98 _ _ _ fact709 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1566 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic73 _ _ fact710 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1567 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic73 _ _ fact711 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1568 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic47 _ _ fact712 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1569 : CompactSpace (sp15) :=
  propLogic47 _ _ fact713 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1570 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic73 _ _ fact714 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1571 : ¬(PrespectralSpace (sp15)) :=
  propLogic73 _ _ fact715 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1572 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic73 _ _ fact717 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1573 : PreconnectedSpace (sp15) :=
  propLogic0 _ _ fact1558 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp15)))
private theorem fact1574 : ¬(IndiscreteTopology (sp15)) :=
  propLogic1 _ _ fact1572 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp15)))
private theorem fact1575 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic40 _ _ _ fact1573 fact1574 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp15)))
private theorem fact1576 : ¬(Finite (sp15)) :=
  propLogic73 _ _ fact719 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1577 : ¬(Countable (sp15)) :=
  propLogic73 _ _ fact720 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1578 : FirstCountableTopology (sp15) :=
  propLogic47 _ _ fact721 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1579 : SecondCountableTopology (sp15) :=
  propLogic47 _ _ fact722 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1580 : BaireSpace (sp15) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1581 : T0Space (sp15) :=
  propLogic47 _ _ fact724 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1582 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic17 _ _ fact725 («conditional_rule.closed-extension-t-d» (X := (sp49)))
private theorem fact1583 : ¬(T1Space (sp23)) :=
  have _h3363 : Nonempty (sp49) := condition801
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1584 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h3366 : Nonempty (sp49) := condition801
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1585 : ¬(T2Space (sp23)) :=
  have _h3369 : Nonempty (sp49) := condition801
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1586 : TopologyByExample.DSpace (sp23) :=
  propLogic24 _ _ fact729 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1587 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic17 _ _ fact730 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1588 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic17 _ _ fact731 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1589 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic13 _ _ fact732 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1590 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic29 _ _ _ fact733 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1591 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic17 _ _ fact734 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1592 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic17 _ _ fact735 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1593 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic17 _ _ fact736 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1594 : ¬(CompactSpace (sp23)) :=
  propLogic17 _ _ fact737 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1595 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic17 _ _ fact738 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1596 : ¬(PrespectralSpace (sp23)) :=
  propLogic17 _ _ fact739 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1597 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic24 _ _ fact740 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1598 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic17 _ _ fact741 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1599 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h3398 : Nonempty (sp49) := condition801
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1600 : ¬(Finite (sp23)) :=
  propLogic17 _ _ fact743 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1601 : ¬(Countable (sp23)) :=
  propLogic17 _ _ fact744 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1602 : FirstCountableTopology (sp23) :=
  propLogic24 _ _ fact745 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1603 : SecondCountableTopology (sp23) :=
  propLogic24 _ _ fact746 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1604 : BaireSpace (sp23) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1605 : T0Space (sp23) :=
  propLogic24 _ _ fact748 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1606 : TopologyByExample.TDSpace (sp50) :=
  propLogic24 _ _ fact773 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1607 : ¬(T1Space (sp50)) :=
  have _h3415 : Nonempty (sp68) := condition826
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1608 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3418 : Nonempty (sp68) := condition826
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1609 : ¬(T2Space (sp50)) :=
  have _h3421 : Nonempty (sp68) := condition826
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1610 : TopologyByExample.DSpace (sp50) :=
  propLogic24 _ _ fact777 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1611 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic17 _ _ fact778 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1612 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic17 _ _ fact779 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1613 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic13 _ _ fact780 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1614 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic29 _ _ _ fact781 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1615 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic17 _ _ fact782 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1616 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic17 _ _ fact783 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1617 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic17 _ _ fact784 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1618 : ¬(CompactSpace (sp50)) :=
  propLogic17 _ _ fact785 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1619 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic17 _ _ fact786 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1620 : ¬(PrespectralSpace (sp50)) :=
  propLogic17 _ _ fact787 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1621 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic24 _ _ fact788 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1622 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic17 _ _ fact789 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1623 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3450 : Nonempty (sp68) := condition826
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1624 : ¬(Finite (sp50)) :=
  propLogic17 _ _ fact791 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1625 : ¬(Countable (sp50)) :=
  propLogic17 _ _ fact792 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1626 : FirstCountableTopology (sp50) :=
  propLogic24 _ _ fact793 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1627 : SecondCountableTopology (sp50) :=
  propLogic24 _ _ fact794 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1628 : BaireSpace (sp50) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1629 : T0Space (sp50) :=
  propLogic24 _ _ fact796 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1630 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic25 _ _ _ Shared03.fact158 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1631 : ¬(T1Space (sp65)) :=
  propLogic25 _ _ _ Shared03.fact760 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1632 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic25 _ _ _ Shared02.fact983 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1633 : ¬(T2Space (sp65)) :=
  propLogic25 _ _ _ Shared02.fact997 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1634 : TopologyByExample.DSpace (sp65) :=
  propLogic70 _ _ _ Shared01.fact374 Shared03.fact545 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1635 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic70 _ _ _ Shared01.fact383 Shared03.fact601 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1636 : TopologyByExample.SoberSpace (sp65) :=
  propLogic70 _ _ _ Shared01.fact369 Shared03.fact575 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1637 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic14 _ _ _ Shared01.fact353 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1638 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact381 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1639 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact359 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1640 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact358 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1641 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact370 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1642 : ¬(CompactSpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1643 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact357 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1644 : ¬(PrespectralSpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact366 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1645 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic70 _ _ _ Shared01.fact362 Shared03.fact176 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1646 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact379 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1647 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact384 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1648 : ¬(Finite (sp65)) :=
  propLogic14 _ _ _ Shared01.fact376 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1649 : ¬(Countable (sp65)) :=
  propLogic14 _ _ _ Shared01.fact373 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1650 : FirstCountableTopology (sp65) :=
  propLogic70 _ _ _ Shared01.fact378 Shared03.fact610 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1651 : SecondCountableTopology (sp65) :=
  propLogic70 _ _ _ Shared01.fact377 Shared03.fact609 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1652 : BaireSpace (sp65) :=
  propLogic70 _ _ _ Shared01.fact360 Shared01.fact389 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1653 : T0Space (sp65) :=
  propLogic70 _ _ _ Shared01.fact382 Shared03.fact157 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1654 : TopologyByExample.TDSpace (sp41) :=
  propLogic24 _ _ Shared00.fact1170 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1655 : Nonempty ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) := by
  have h3516 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1366
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3516
  have h3515 : Nonempty ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) := inferInstance
  exact h3515
private theorem fact1656 : ¬(T1Space (sp41)) :=
  have _h3517 : Nonempty ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) := condition1655
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1657 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h3520 : Nonempty ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) := condition1655
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1658 : ¬(T2Space (sp41)) :=
  have _h3523 : Nonempty ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) := condition1655
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1659 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic17 _ _ Shared00.fact1143 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1660 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic17 _ _ Shared00.fact1173 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1661 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic17 _ _ Shared00.fact1168 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1662 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic17 _ _ Shared00.fact1116 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1663 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic17 _ _ Shared00.fact1161 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1664 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic17 _ _ Shared00.fact1123 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1665 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic17 _ _ Shared00.fact1127 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1666 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic17 _ _ Shared00.fact1137 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1667 : CompactSpace (sp41) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1668 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic17 _ _ Shared00.fact1153 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1669 : ¬(PrespectralSpace (sp41)) :=
  propLogic17 _ _ Shared00.fact1134 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1670 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic24 _ _ Shared00.fact1132 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1671 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic17 _ _ Shared00.fact1158 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1672 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h3552 : Nonempty ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) := condition1655
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1673 : ¬(Finite (sp41)) :=
  propLogic17 _ _ Shared00.fact1147 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1674 : ¬(Countable (sp41)) :=
  propLogic17 _ _ Shared00.fact1141 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1675 : FirstCountableTopology (sp41) :=
  propLogic24 _ _ Shared00.fact1152 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1676 : SecondCountableTopology (sp41) :=
  propLogic24 _ _ Shared00.fact1164 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1677 : BaireSpace (sp41) :=
  propLogic24 _ _ Shared00.fact1126 («conditional_rule.open-extension-baire» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1678 : T0Space (sp41) :=
  propLogic24 _ _ Shared00.fact1172 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1679 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic73 _ _ fact797 («conditional_rule.closed-extension-t-d» (X := (sp24)))
private theorem fact1680 : ¬(T1Space (sp5)) :=
  propLogic2 _ _ fact1679 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp5)))
private theorem fact1681 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic73 _ _ fact806 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact1682 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic1 _ _ fact1681 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp5)))
private theorem fact1683 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp24)))
private theorem fact1684 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp24)) :=
  have _h3579 : Nonempty (sp49) := condition801
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp49)))
private theorem fact1685 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic26 _ _ fact1684 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp24)))
private theorem fact1686 : ¬(T2Space (sp5)) :=
  propLogic37 _ _ _ fact1683 fact1685 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1687 : TopologyByExample.DSpace (sp5) :=
  propLogic47 _ _ fact805 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact1688 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic73 _ _ fact807 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact1689 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic26 _ _ fact808 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact1690 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic98 _ _ _ fact809 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact1691 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic73 _ _ fact810 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact1692 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic73 _ _ fact811 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact1693 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic73 _ _ fact812 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact1694 : CompactSpace (sp5) :=
  propLogic47 _ _ fact813 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact1695 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic73 _ _ fact814 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact1696 : ¬(PrespectralSpace (sp5)) :=
  propLogic73 _ _ fact815 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact1697 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic47 _ _ fact816 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact1698 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic73 _ _ fact817 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact1699 : PreconnectedSpace (sp5) :=
  propLogic0 _ _ fact1683 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp5)))
private theorem fact1700 : ¬(IndiscreteTopology (sp5)) :=
  propLogic1 _ _ fact1698 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp5)))
private theorem fact1701 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic40 _ _ _ fact1699 fact1700 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp5)))
private theorem fact1702 : ¬(Finite (sp5)) :=
  propLogic73 _ _ fact819 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact1703 : ¬(Countable (sp5)) :=
  propLogic73 _ _ fact820 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact1704 : FirstCountableTopology (sp5) :=
  propLogic47 _ _ fact821 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact1705 : SecondCountableTopology (sp5) :=
  propLogic47 _ _ fact822 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact1706 : BaireSpace (sp5) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact1707 : T0Space (sp5) :=
  propLogic47 _ _ fact824 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact1708 : TopologyByExample.TDSpace (sp25) :=
  propLogic47 _ _ fact825 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1709 : TopologyByExample.PathPreconnectedSpace (sp25) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp52)))
private theorem fact1710 : PreconnectedSpace (sp25) :=
  propLogic0 _ _ fact1709 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp25)))
private theorem fact1711 : TopologyByExample.HasIsolatedPoint (sp25) :=
  propLogic18 _ («conditional_rule.closed-extension-isolated-point» (X := (sp52)))
private theorem fact1712 : PreconnectedSpace (sp52) :=
  propLogic18 _ («conditional_rule.open-extension-connected» (X := (sp68)))
private theorem fact1713 : ¬(TotallyDisconnectedSpace (sp68)) :=
  propLogic15 _ _ _ Shared01.fact292 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1714 : ¬(TopologyByExample.HasDispersionPoint (sp52)) :=
  propLogic114 _ _ fact1713 («conditional_rule.open-extension-dispersion-point» (X := (sp68)))
private theorem fact1715 : ¬(CompletelyNormalSpace (sp68)) :=
  propLogic15 _ _ _ Shared01.fact277 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1716 : ¬(CompletelyNormalSpace (sp52)) :=
  propLogic17 _ _ fact1715 («conditional_rule.open-extension-completely-normal» (X := (sp68)))
private theorem fact1717 : ¬(TopologyByExample.BiconnectedSpace (sp52)) :=
  propLogic116 _ _ _ _ fact827 fact1714 fact1716 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp52)) (h1 := h1) (h3 := h3))
private theorem fact1718 : ¬(TopologyByExample.BiconnectedSpace (sp25)) :=
  propLogic117 _ _ _ fact1712 fact1717 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp52)))
private theorem fact1719 : ¬(Subsingleton (sp25)) :=
  propLogic2 _ _ fact1718 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp25)))
private theorem fact1720 : ¬(T1Space (sp25)) :=
  propLogic54 _ _ _ _ fact1710 fact1711 fact1719 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp25)))
private theorem fact1721 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic73 _ _ fact831 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1722 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic1 _ _ fact1721 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp25)))
private theorem fact1723 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp52)) :=
  have _h3658 : Nonempty (sp68) := condition826
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1724 : ¬(TopologyByExample.ArcConnectedSpace (sp25)) :=
  propLogic26 _ _ fact1723 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp52)))
private theorem fact1725 : ¬(T2Space (sp25)) :=
  propLogic37 _ _ _ fact1709 fact1724 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp25)))
private theorem fact1726 : TopologyByExample.DSpace (sp25) :=
  propLogic47 _ _ fact830 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1727 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic73 _ _ fact832 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1728 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic26 _ _ fact833 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1729 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic98 _ _ _ fact834 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1730 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic73 _ _ fact835 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1731 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic73 _ _ fact836 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1732 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic73 _ _ fact837 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1733 : CompactSpace (sp25) :=
  propLogic47 _ _ fact838 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1734 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic73 _ _ fact839 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1735 : ¬(PrespectralSpace (sp25)) :=
  propLogic73 _ _ fact840 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1736 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic47 _ _ fact841 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1737 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic73 _ _ fact842 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1738 : ¬(IndiscreteTopology (sp25)) :=
  propLogic1 _ _ fact1737 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp25)))
private theorem fact1739 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic40 _ _ _ fact1710 fact1738 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp25)))
private theorem fact1740 : ¬(Finite (sp25)) :=
  propLogic73 _ _ fact844 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1741 : ¬(Countable (sp25)) :=
  propLogic73 _ _ fact845 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1742 : FirstCountableTopology (sp25) :=
  propLogic47 _ _ fact846 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1743 : SecondCountableTopology (sp25) :=
  propLogic47 _ _ fact847 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1744 : BaireSpace (sp25) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1745 : T0Space (sp25) :=
  propLogic47 _ _ fact849 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1746 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic17 _ _ fact1630 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1747 : Nonempty (sp65) := by
  have h3706 : Nonempty TopologyByExample.NatTopScottSpace := condition799
  let : Nonempty TopologyByExample.NatTopScottSpace := h3706
  have h3705 : Nonempty (sp65) := inferInstance
  exact h3705
private theorem fact1748 : ¬(T1Space (sp47)) :=
  have _h3707 : Nonempty (sp65) := condition1747
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact1749 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h3710 : Nonempty (sp65) := condition1747
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact1750 : ¬(T2Space (sp47)) :=
  have _h3713 : Nonempty (sp65) := condition1747
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact1751 : TopologyByExample.DSpace (sp47) :=
  propLogic24 _ _ fact1634 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact1752 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic24 _ _ fact1635 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact1753 : TopologyByExample.SoberSpace (sp47) :=
  propLogic24 _ _ fact1636 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact1754 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic17 _ _ fact1637 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact1755 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic17 _ _ fact1638 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact1756 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic17 _ _ fact1639 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact1757 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic17 _ _ fact1640 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact1758 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic17 _ _ fact1641 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact1759 : CompactSpace (sp47) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact1760 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic17 _ _ fact1643 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact1761 : ¬(PrespectralSpace (sp47)) :=
  propLogic17 _ _ fact1644 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact1762 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic24 _ _ fact1645 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact1763 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic17 _ _ fact1646 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact1764 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h3742 : Nonempty (sp65) := condition1747
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1765 : ¬(Finite (sp47)) :=
  propLogic17 _ _ fact1648 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact1766 : ¬(Countable (sp47)) :=
  propLogic17 _ _ fact1649 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact1767 : FirstCountableTopology (sp47) :=
  propLogic24 _ _ fact1650 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact1768 : SecondCountableTopology (sp47) :=
  propLogic24 _ _ fact1651 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact1769 : BaireSpace (sp47) :=
  propLogic24 _ _ fact1652 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact1770 : T0Space (sp47) :=
  propLogic24 _ _ fact1653 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact1771 : TopologyByExample.TDSpace (sp67) :=
  propLogic24 _ _ Shared01.fact380 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact1772 : TopologyByExample.UltraconnectedSpace (sp67) :=
  propLogic18 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.KTopology)))
private theorem fact1773 : ¬(LocallyPathConnectedSpace (sp67)) :=
  propLogic17 _ _ Shared01.fact352 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1774 : ¬(IndiscreteTopology (sp67)) :=
  propLogic1 _ _ fact1773 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp67)))
private theorem fact1775 : ¬(R0Space (sp67)) :=
  propLogic11 _ _ _ fact1772 fact1774 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (sp67)))
private theorem fact1776 : ¬(T1Space (sp67)) :=
  propLogic2 _ _ fact1775 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp67)))
private theorem fact1777 : FirstCountableTopology (sp67) :=
  propLogic24 _ _ Shared01.fact378 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1778 : WeaklyLocallyCompactSpace (sp67) :=
  propLogic18 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1779 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact1780 : ¬(TopologyByExample.SemiregularSpace (sp67)) :=
  propLogic13 _ _ fact1779 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact1781 : ¬(RegularSpace (sp67)) :=
  propLogic1 _ _ fact1780 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp67)))
private theorem fact1782 : ¬(T2Space (sp67)) :=
  propLogic96 _ _ _ fact1778 fact1781 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp67)))
private theorem fact1783 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp67)) :=
  propLogic40 _ _ _ fact1777 fact1782 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp67)))
private theorem fact1784 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic1 _ _ fact1783 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp67)))
private theorem fact1785 : TopologyByExample.DSpace (sp67) :=
  propLogic24 _ _ Shared01.fact374 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact1786 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic24 _ _ Shared01.fact383 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1787 : TopologyByExample.SoberSpace (sp67) :=
  propLogic24 _ _ Shared01.fact369 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact1788 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic17 _ _ Shared01.fact353 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact1789 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic17 _ _ Shared01.fact381 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact1790 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic17 _ _ Shared01.fact359 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact1791 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic17 _ _ Shared01.fact358 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact1792 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic17 _ _ Shared01.fact370 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1793 : CompactSpace (sp67) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1794 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic17 _ _ Shared01.fact357 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1795 : ¬(PrespectralSpace (sp67)) :=
  propLogic17 _ _ Shared01.fact366 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact1796 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic24 _ _ Shared01.fact362 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact1797 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic17 _ _ Shared01.fact379 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact1798 : PreconnectedSpace (sp67) :=
  propLogic18 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1799 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic40 _ _ _ fact1798 fact1774 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp67)))
private theorem fact1800 : ¬(Finite (sp67)) :=
  propLogic17 _ _ Shared01.fact376 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact1801 : ¬(Countable (sp67)) :=
  propLogic17 _ _ Shared01.fact373 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1802 : SecondCountableTopology (sp67) :=
  propLogic24 _ _ Shared01.fact377 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1803 : BaireSpace (sp67) :=
  propLogic24 _ _ Shared01.fact360 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact1804 : T0Space (sp67) :=
  propLogic24 _ _ Shared01.fact382 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact1805 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1315 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1806 : ¬(TopologyByExample.PSpace TopologyByExample.IrregularLattice) :=
  propLogic119 _ _ _ _ fact1284 fact1805 fact1310 (fun _ _ _ ↦ «conditional_rule.p-space-lindelof-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1807 : ¬(AlexandrovDiscrete TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1806 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1808 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice) :=
  propLogic11 _ _ _ fact1286 fact1807 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1809 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic42 _ _ _ fact1284 fact1310 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1810 : ¬(LocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1809 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1811 : ¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1810 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1812 : ¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1811 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1813 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic10 _ _ _ fact1296 fact1810 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1814 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
private theorem fact1815 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1814 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1816 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1815 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1817 : ¬(PrespectralSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1810 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1818 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1816 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1819 : ¬(Finite TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1816 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1820 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1315 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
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
-- 00000000100000010000000: sum(real-scott, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33024 : Nat).testBit i.val) :=
  Core.mk_realises 33024 (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact260, realises73⟩
-- 00001000100000010000000: sum(either-or, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33040 : Nat).testBit i.val) :=
  Core.mk_realises 33040 (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact284, realises74⟩
-- 00000000000100010000000: sum(spec-reals, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (34816 : Nat).testBit i.val) :=
  Core.mk_realises 34816 (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (34816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact308, realises75⟩
-- 00000000100010010000000: open-extension(sum(real-scott, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact309, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37120 : Nat).testBit i.val) :=
  Core.mk_realises 37120 (dec_false fact309) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact333, realises87⟩
-- 00001000100010010000000: open-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact334, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37136 : Nat).testBit i.val) :=
  Core.mk_realises 37136 (dec_false fact334) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_true fact349) (dec_false fact350) (dec_false fact351) (dec_true fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact360, realises88⟩
-- 00000000000110010000000: open-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact361, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (38912 : Nat).testBit i.val) :=
  Core.mk_realises 38912 (dec_false fact361) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_true fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (38912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact385, realises89⟩
-- 00000000100000000001000: sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524544 : Nat).testBit i.val) :=
  Core.mk_realises 524544 (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_true fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_true fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524544 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact409, realises142⟩
-- 00001000100000000001000: sum(johnstone-dcpo, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact34, fact418, fact37, fact39, fact419, fact42, fact420, fact45, fact421, fact422, fact423, fact424, fact51, fact53, fact425⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (524560 : Nat).testBit i.val) :=
  Core.mk_realises 524560 (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_true fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_true fact34) (dec_false fact418) (dec_false fact37) (dec_false fact39) (dec_false fact419) (dec_false fact42) (dec_false fact420) (dec_false fact45) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_false fact51) (dec_false fact53) (dec_false fact425)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact56, realises143⟩
-- 00000000100010000001000: open-extension(sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact426, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528640 : Nat).testBit i.val) :=
  Core.mk_realises 528640 (dec_false fact426) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_true fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_true fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact450, realises154⟩
-- 00001000100010000001000: open-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact451, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (528656 : Nat).testBit i.val) :=
  Core.mk_realises 528656 (dec_false fact451) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_true fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_true fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact475, realises155⟩
-- 00001000000000010001000: sum(rationals, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (557072 : Nat).testBit i.val) :=
  Core.mk_realises 557072 (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_true fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_true fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_true fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557072 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact499, realises168⟩
-- 00000000100000010001000: sum(johnstone-dcpo, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (557312 : Nat).testBit i.val) :=
  Core.mk_realises 557312 (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_true fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_true fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_true fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact523, realises180⟩
-- 00001000100000010001000: johnstone-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T1Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T2Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(Finite TopologyByExample.JohnstoneDcpoSpace)) ∧ (Countable TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace)) := ⟨Shared03.fact104, Shared00.fact287, Shared00.fact281, Shared00.fact288, Shared03.fact98, Shared03.fact101, Shared03.fact102, Shared03.fact71, Shared03.fact97, Shared03.fact76, Shared03.fact75, Shared03.fact84, Shared03.fact82, Shared03.fact85, Shared03.fact86, Shared03.fact80, Shared03.fact95, Shared00.fact290, Shared03.fact89, Shared03.fact73, Shared03.fact70, Shared03.fact74, Shared00.fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow (TopologyByExample.JohnstoneDcpoSpace) = (fun i ↦ (557328 : Nat).testBit i.val) :=
  Core.mk_realises 557328 (dec_false Shared03.fact104) (dec_false Shared00.fact287) (dec_false Shared00.fact281) (dec_false Shared00.fact288) (dec_true Shared03.fact98) (dec_false Shared03.fact101) (dec_false Shared03.fact102) (dec_false Shared03.fact71) (dec_true Shared03.fact97) (dec_false Shared03.fact76) (dec_false Shared03.fact75) (dec_false Shared03.fact84) (dec_false Shared03.fact82) (dec_false Shared03.fact85) (dec_false Shared03.fact86) (dec_true Shared03.fact80) (dec_false Shared03.fact95) (dec_false Shared00.fact290) (dec_false Shared03.fact89) (dec_true Shared03.fact73) (dec_false Shared03.fact70) (dec_false Shared03.fact74) (dec_false Shared00.fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JohnstoneDcpoSpace), inferInstance, Shared03.fact106, realises181⟩
-- 00001000000010010001000: open-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact524, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (561168 : Nat).testBit i.val) :=
  Core.mk_realises 561168 (dec_false fact524) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_true fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_true fact538) (dec_false fact539) (dec_false fact540) (dec_true fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_true fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact549, realises184⟩
-- 00000000100010010001000: open-extension(sum(johnstone-dcpo, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact550, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (561408 : Nat).testBit i.val) :=
  Core.mk_realises 561408 (dec_false fact550) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_true fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_true fact563) (dec_false fact564) (dec_false fact565) (dec_true fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_true fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact574, realises193⟩
-- 00001000100010010001000: open-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (561424 : Nat).testBit i.val) :=
  Core.mk_realises 561424 (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_true fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_true fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_true fact587) (dec_false fact588) (dec_false fact589) (dec_true fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_true fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact598, realises194⟩
-- 00000000000100000000100: sum(long-ray, product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness219 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact620, fact621, fact622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises219 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  Core.mk_realises 1050624 (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_true fact620) (dec_false fact621) (dec_false fact622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact623, realises219⟩
-- 00000000000110000000100: open-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness226 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact624, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises226 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  Core.mk_realises 1054720 (dec_false fact624) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_true fact637) (dec_true fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_true fact646) (dec_false fact647) (dec_false fact648)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact649, realises226⟩
-- 00000000000100010000100: sum(long-ray, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness271 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises271 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  Core.mk_realises 1083392 (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_true fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_true fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_true fact670) (dec_false fact671) (dec_false fact672)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow271 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact673, realises271⟩
-- 00000000000110010000100: open-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness278 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact674, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises278 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  Core.mk_realises 1087488 (dec_false fact674) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_true fact686) (dec_true fact687) (dec_false fact688) (dec_false fact689) (dec_true fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_true fact695) (dec_false fact696) (dec_false fact697)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow278 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact698, realises278⟩
-- 00000000000100000000110: product(telophase, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness331 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact83, fact86, fact89, fact92, fact94, fact96, fact98, fact100, fact102, fact104, fact106, fact108, fact110, fact112, fact114, fact116, fact118, fact122, fact124, fact126, fact619, fact699, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises331 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  Core.mk_realises 3147776 (dec_false fact83) (dec_false fact86) (dec_false fact89) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_false fact106) (dec_true fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact122) (dec_false fact124) (dec_false fact126) (dec_true fact619) (dec_true fact699) (dec_false fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow331 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact133, realises331⟩
-- 00000000000110000000110: open-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness338 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact700, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises338 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  Core.mk_realises 3151872 (dec_false fact700) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_true fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_true fact721) (dec_true fact722) (dec_false fact723)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow338 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact724, realises338⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_true fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_true fact745) (dec_true fact746) (dec_false fact747)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact748, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_true fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_true fact769) (dec_true fact770) (dec_false fact771)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact772, realises374⟩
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
theorem witness379 : (¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T1Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T2Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(CompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Finite TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Countable TopologyByExample.HofmannLawsonSpace)) ∧ (FirstCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (SecondCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (¬(BaireSpace TopologyByExample.HofmannLawsonSpace)) := ⟨Shared01.fact480, fact85, fact88, fact91, Shared01.fact465, Shared01.fact483, Shared01.fact478, Shared01.fact450, Shared01.fact475, Shared01.fact454, Shared01.fact453, Shared01.fact462, Shared01.fact467, Shared01.fact452, Shared01.fact460, Shared01.fact457, Shared01.fact473, fact121, Shared01.fact468, Shared01.fact449, Shared01.fact470, Shared01.fact448, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises379 : Core.studyRow (TopologyByExample.HofmannLawsonSpace) = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  Core.mk_realises 3180544 (dec_false Shared01.fact480) (dec_false fact85) (dec_false fact88) (dec_false fact91) (dec_false Shared01.fact465) (dec_false Shared01.fact483) (dec_false Shared01.fact478) (dec_false Shared01.fact450) (dec_false Shared01.fact475) (dec_false Shared01.fact454) (dec_false Shared01.fact453) (dec_true Shared01.fact462) (dec_false Shared01.fact467) (dec_false Shared01.fact452) (dec_false Shared01.fact460) (dec_true Shared01.fact457) (dec_false Shared01.fact473) (dec_false fact121) (dec_false Shared01.fact468) (dec_false Shared01.fact449) (dec_true Shared01.fact470) (dec_true Shared01.fact448) (dec_false fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow379 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HofmannLawsonSpace), inferInstance, Shared01.fact447, realises379⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact797, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact797) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_true fact813) (dec_false fact814) (dec_false fact815) (dec_true fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_true fact821) (dec_true fact822) (dec_false fact823)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact824, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact825, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact825) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_true fact838) (dec_false fact839) (dec_false fact840) (dec_true fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846) (dec_true fact847) (dec_false fact848)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact849, realises383⟩
-- 00000000000110010000110: open-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness386 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨Shared01.fact481, fact850, fact851, fact852, Shared01.fact466, Shared01.fact484, Shared01.fact479, Shared01.fact451, Shared01.fact476, Shared01.fact455, Shared01.fact456, Shared01.fact463, Shared01.fact459, Shared01.fact472, Shared01.fact461, Shared01.fact458, Shared01.fact474, fact853, Shared01.fact469, Shared01.fact464, Shared01.fact471, Shared01.fact477, fact854⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises386 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  Core.mk_realises 3184640 (dec_false Shared01.fact481) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false Shared01.fact466) (dec_false Shared01.fact484) (dec_false Shared01.fact479) (dec_false Shared01.fact451) (dec_false Shared01.fact476) (dec_false Shared01.fact455) (dec_false Shared01.fact456) (dec_true Shared01.fact463) (dec_true Shared01.fact459) (dec_false Shared01.fact472) (dec_false Shared01.fact461) (dec_true Shared01.fact458) (dec_false Shared01.fact474) (dec_false fact853) (dec_false Shared01.fact469) (dec_false Shared01.fact464) (dec_true Shared01.fact471) (dec_true Shared01.fact477) (dec_false fact854)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow386 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, Shared01.fact482, realises386⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact878, realises501⟩
-- 00001000100000000000001: closed-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness511 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises511 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  Core.mk_realises 4194576 (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_true fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_true fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow511 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact902, realises511⟩
-- 00000000000100000000001: closed-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness512 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises512 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  Core.mk_realises 4196352 (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_true fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow512 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact926, realises512⟩
-- 00001000000010000000001: closed-extension(open-extension(product(telophase, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness515 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact927, fact928, fact930, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact929, fact946, fact953, fact954, fact955, fact951, fact956, fact957⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises515 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  Core.mk_realises 4198416 (dec_false fact927) (dec_false fact928) (dec_false fact930) (dec_false fact934) (dec_true fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_true fact943) (dec_false fact944) (dec_false fact945) (dec_false fact929) (dec_false fact946) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact951) (dec_false fact956) (dec_true fact957)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow515 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact958, realises515⟩
-- 00001000100010000000001: closed-extension(open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness524 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact959, fact960, fact962, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact961, fact978, fact985, fact986, fact987, fact983, fact988, fact989⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises524 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  Core.mk_realises 4198672 (dec_false fact959) (dec_false fact960) (dec_false fact962) (dec_false fact966) (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_true fact975) (dec_false fact976) (dec_false fact977) (dec_false fact961) (dec_false fact978) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact983) (dec_false fact988) (dec_true fact989)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow524 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact990, realises524⟩
-- 00000000000110000000001: closed-extension(open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness525 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact991, fact993, fact995, fact999, fact992, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact994, fact1010, fact1017, fact1018, fact1019, fact1015, fact1020, fact1021⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises525 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  Core.mk_realises 4200448 (dec_false fact991) (dec_false fact993) (dec_false fact995) (dec_false fact999) (dec_false fact992) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_true fact1006) (dec_true fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact994) (dec_false fact1010) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1015) (dec_false fact1020) (dec_true fact1021)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow525 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1022, realises525⟩
-- 00001000100000010000001: closed-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness593 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises593 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  Core.mk_realises 4227344 (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_true fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_true fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_true fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_true fact1045)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow593 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1046, realises593⟩
-- 00000000000100010000001: closed-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness594 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises594 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  Core.mk_realises 4229120 (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_true fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_true fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_true fact1069)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow594 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1070, realises594⟩
-- 00001000100010010000001: closed-extension(open-extension(sum(either-or, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness607 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1071, fact1072, fact1074, fact1078, fact1079, fact1073, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1097, fact1098, fact1099, fact1095, fact1100, fact1101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises607 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  Core.mk_realises 4231440 (dec_false fact1071) (dec_false fact1072) (dec_false fact1074) (dec_false fact1078) (dec_true fact1079) (dec_false fact1073) (dec_false fact1080) (dec_false fact1081) (dec_true fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_true fact1086) (dec_false fact1087) (dec_false fact1088) (dec_true fact1089) (dec_false fact1090) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1095) (dec_false fact1100) (dec_true fact1101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow607 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1102, realises607⟩
-- 00000000000110010000001: closed-extension(open-extension(sum(spec-reals, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness608 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1103, fact1105, fact1107, fact1111, fact1104, fact1106, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1129, fact1130, fact1131, fact1127, fact1132, fact1133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises608 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  Core.mk_realises 4233216 (dec_false fact1103) (dec_false fact1105) (dec_false fact1107) (dec_false fact1111) (dec_false fact1104) (dec_false fact1106) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_true fact1117) (dec_true fact1118) (dec_false fact1119) (dec_false fact1120) (dec_true fact1121) (dec_false fact1122) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1127) (dec_false fact1132) (dec_true fact1133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow608 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1134, realises608⟩
-- 00000000100000000001001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness682 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1136, fact1137, fact1138, fact1139, fact1141, fact1143, fact1145, fact1147, fact1149, fact1151, fact1153, fact1155, fact1157, fact1159, fact1161, fact1162, fact1163, fact1164, fact1165, fact1168, fact1170, fact1172, fact1174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises682 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  Core.mk_realises 4718848 (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1141) (dec_false fact1143) (dec_false fact1145) (dec_false fact1147) (dec_true fact1149) (dec_false fact1151) (dec_false fact1153) (dec_false fact1155) (dec_false fact1157) (dec_false fact1159) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1168) (dec_false fact1170) (dec_false fact1172) (dec_true fact1174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow682 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1176, realises682⟩
-- 00001000100000000001001: closed-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness683 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises683 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  Core.mk_realises 4718864 (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_true fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_true fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow683 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact1200, realises683⟩
-- 00000000100010000001001: open-extension(sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness693 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact1201, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises693 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  Core.mk_realises 4722944 (dec_false fact1201) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_true fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_true fact1222) (dec_false fact1223) (dec_false fact1224) (dec_true fact1225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow693 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact1226, realises693⟩
-- 00001000100010000001001: closed-extension(open-extension(sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness694 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact1227, fact1228, fact1230, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1229, fact1246, fact1253, fact1254, fact1255, fact1251, fact1256, fact1257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises694 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  Core.mk_realises 4722960 (dec_false fact1227) (dec_false fact1228) (dec_false fact1230) (dec_false fact1234) (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_true fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_true fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1229) (dec_false fact1246) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255) (dec_false fact1251) (dec_false fact1256) (dec_true fact1257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow694 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact1258, realises694⟩
-- 00001000000000010001001: closed-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness705 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises705 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  Core.mk_realises 4751376 (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_true fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_true fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_true fact1278) (dec_false fact1279) (dec_false fact1280) (dec_true fact1281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow705 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1282, realises705⟩
-- 11111110000000010001001: sum(arens-space, irregular-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness713 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) := ⟨fact1287, fact1288, fact1290, fact1291, fact1293, fact1295, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1307, fact1308, fact1313, fact1314, fact1318, fact1319, fact1320, fact1322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises713 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)) = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  Core.mk_realises 4751487 (dec_true fact1287) (dec_true fact1288) (dec_true fact1290) (dec_true fact1291) (dec_true fact1293) (dec_true fact1295) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_true fact1307) (dec_false fact1308) (dec_false fact1313) (dec_false fact1314) (dec_true fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow713 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)), inferInstance, fact1324, realises713⟩
-- 00000000100000010001001: sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness714 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1135, fact1325, fact1326, fact1327, fact1140, fact1142, fact1144, fact1146, fact1148, fact1150, fact1152, fact1154, fact1156, fact1158, fact1160, fact1328, fact1329, fact1330, fact1331, fact1167, fact1169, fact1171, fact1173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises714 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  Core.mk_realises 4751616 (dec_false fact1135) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1140) (dec_false fact1142) (dec_false fact1144) (dec_false fact1146) (dec_true fact1148) (dec_false fact1150) (dec_false fact1152) (dec_false fact1154) (dec_false fact1156) (dec_false fact1158) (dec_false fact1160) (dec_true fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1167) (dec_false fact1169) (dec_false fact1171) (dec_true fact1173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow714 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1175, realises714⟩
-- 00001000100000010001001: closed-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness715 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) := ⟨Shared03.fact105, Shared03.fact108, Shared03.fact93, Shared03.fact109, fact1332, Shared03.fact110, Shared03.fact103, Shared03.fact72, Shared03.fact99, Shared03.fact77, Shared03.fact79, Shared03.fact88, Shared03.fact83, Shared03.fact94, Shared03.fact87, Shared03.fact81, Shared03.fact96, Shared03.fact111, Shared03.fact90, fact1166, Shared03.fact91, Shared03.fact100, Shared03.fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises715 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  Core.mk_realises 4751632 (dec_false Shared03.fact105) (dec_false Shared03.fact108) (dec_false Shared03.fact93) (dec_false Shared03.fact109) (dec_true fact1332) (dec_false Shared03.fact110) (dec_false Shared03.fact103) (dec_false Shared03.fact72) (dec_true Shared03.fact99) (dec_false Shared03.fact77) (dec_false Shared03.fact79) (dec_false Shared03.fact88) (dec_false Shared03.fact83) (dec_false Shared03.fact94) (dec_false Shared03.fact87) (dec_true Shared03.fact81) (dec_false Shared03.fact96) (dec_false Shared03.fact111) (dec_false Shared03.fact90) (dec_true fact1166) (dec_false Shared03.fact91) (dec_false Shared03.fact100) (dec_true Shared03.fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow715 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared03.fact107, realises715⟩
-- 00001000000010010001001: closed-extension(open-extension(sum(rationals, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness718 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1333, fact1334, fact1336, fact1340, fact1341, fact1335, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1359, fact1360, fact1361, fact1357, fact1362, fact1363⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises718 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  Core.mk_realises 4755472 (dec_false fact1333) (dec_false fact1334) (dec_false fact1336) (dec_false fact1340) (dec_true fact1341) (dec_false fact1335) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_false fact1349) (dec_false fact1350) (dec_true fact1351) (dec_false fact1352) (dec_false fact1359) (dec_false fact1360) (dec_true fact1361) (dec_false fact1357) (dec_false fact1362) (dec_true fact1363)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow718 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1364, realises718⟩
-- 00000000100010010001001: open-extension(sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness726 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1365, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises726 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  Core.mk_realises 4755712 (dec_false fact1365) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_true fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_true fact1379) (dec_false fact1380) (dec_false fact1381) (dec_true fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_true fact1386) (dec_false fact1387) (dec_false fact1388) (dec_true fact1389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow726 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1390, realises726⟩
-- 00001000100010010001001: closed-extension(open-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness727 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1391, fact1392, fact1394, fact1398, fact1399, fact1393, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1417, fact1418, fact1419, fact1415, fact1420, fact1421⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises727 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  Core.mk_realises 4755728 (dec_false fact1391) (dec_false fact1392) (dec_false fact1394) (dec_false fact1398) (dec_true fact1399) (dec_false fact1393) (dec_false fact1400) (dec_false fact1401) (dec_true fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_true fact1406) (dec_false fact1407) (dec_false fact1408) (dec_true fact1409) (dec_false fact1410) (dec_false fact1417) (dec_false fact1418) (dec_true fact1419) (dec_false fact1415) (dec_false fact1420) (dec_true fact1421)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow727 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1422, realises727⟩
-- 00000000000100000000101: closed-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness748 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises748 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  Core.mk_realises 5244928 (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_true fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_true fact1443) (dec_false fact1444) (dec_true fact1445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow748 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1446, realises748⟩
-- 00000000000110000000101: closed-extension(open-extension(sum(long-ray, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness755 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1447, fact1449, fact1451, fact1455, fact1448, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1450, fact1466, fact1470, fact1471, fact1472, fact1473, fact1468, fact1474⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises755 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  Core.mk_realises 5249024 (dec_false fact1447) (dec_false fact1449) (dec_false fact1451) (dec_false fact1455) (dec_false fact1448) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_true fact1462) (dec_true fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1450) (dec_false fact1466) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_true fact1473) (dec_false fact1468) (dec_true fact1474)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow755 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1475, realises755⟩
-- 00000000000100010000101: closed-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness817 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises817 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  Core.mk_realises 5277696 (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_true fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_false fact1497) (dec_true fact1498)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow817 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1499, realises817⟩
-- 00000000000110010000101: closed-extension(open-extension(sum(long-ray, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness824 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1500, fact1502, fact1504, fact1508, fact1501, fact1503, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1523, fact1524, fact1525, fact1526, fact1521, fact1527⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises824 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  Core.mk_realises 5281792 (dec_false fact1500) (dec_false fact1502) (dec_false fact1504) (dec_false fact1508) (dec_false fact1501) (dec_false fact1503) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_true fact1514) (dec_true fact1515) (dec_false fact1516) (dec_false fact1517) (dec_true fact1518) (dec_false fact1519) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_true fact1526) (dec_false fact1521) (dec_true fact1527)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow824 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1528, realises824⟩
-- 00000000000100000000111: closed-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness895 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises895 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  Core.mk_realises 7342080 (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_true fact1549) (dec_true fact1550) (dec_true fact1551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow895 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1552, realises895⟩
-- 00000000000110000000111: closed-extension(open-extension(product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness902 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1553, fact1555, fact1557, fact1561, fact1554, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1556, fact1572, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises902 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  Core.mk_realises 7346176 (dec_false fact1553) (dec_false fact1555) (dec_false fact1557) (dec_false fact1561) (dec_false fact1554) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_true fact1568) (dec_true fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1556) (dec_false fact1572) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_true fact1578) (dec_true fact1579) (dec_true fact1580)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow902 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1581, realises902⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_true fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_true fact1602) (dec_true fact1603) (dec_true fact1604)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1605, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_true fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_true fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_true fact1626) (dec_true fact1627) (dec_true fact1628)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1629, realises954⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_true fact1634) (dec_true fact1635) (dec_true fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_true fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1653, realises955⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨Shared01.fact380, Shared01.fact371, Shared01.fact361, Shared01.fact354, Shared01.fact374, Shared01.fact383, Shared01.fact369, Shared01.fact353, Shared01.fact381, Shared01.fact359, Shared01.fact358, Shared01.fact370, Shared01.fact365, Shared01.fact357, Shared01.fact366, Shared01.fact362, Shared01.fact379, Shared01.fact384, Shared01.fact376, Shared01.fact373, Shared01.fact378, Shared01.fact377, Shared01.fact360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true Shared01.fact380) (dec_true Shared01.fact371) (dec_true Shared01.fact361) (dec_true Shared01.fact354) (dec_true Shared01.fact374) (dec_true Shared01.fact383) (dec_true Shared01.fact369) (dec_false Shared01.fact353) (dec_false Shared01.fact381) (dec_false Shared01.fact359) (dec_false Shared01.fact358) (dec_false Shared01.fact370) (dec_false Shared01.fact365) (dec_false Shared01.fact357) (dec_false Shared01.fact366) (dec_true Shared01.fact362) (dec_false Shared01.fact379) (dec_false Shared01.fact384) (dec_false Shared01.fact376) (dec_false Shared01.fact373) (dec_true Shared01.fact378) (dec_true Shared01.fact377) (dec_true Shared01.fact360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, Shared01.fact382, realises957⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1654, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1654) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_true fact1667) (dec_false fact1668) (dec_false fact1669) (dec_true fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_true fact1675) (dec_true fact1676) (dec_true fact1677)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1678, realises960⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1679, fact1680, fact1682, fact1686, fact1687, fact1681, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1679) (dec_false fact1680) (dec_false fact1682) (dec_false fact1686) (dec_true fact1687) (dec_false fact1681) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_true fact1694) (dec_false fact1695) (dec_false fact1696) (dec_true fact1697) (dec_false fact1698) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_true fact1704) (dec_true fact1705) (dec_true fact1706)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1707, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1708, fact1720, fact1722, fact1725, fact1726, fact1721, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1708) (dec_false fact1720) (dec_false fact1722) (dec_false fact1725) (dec_true fact1726) (dec_false fact1721) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_true fact1733) (dec_false fact1734) (dec_false fact1735) (dec_true fact1736) (dec_false fact1737) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_true fact1742) (dec_true fact1743) (dec_true fact1744)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1745, realises962⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1746, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1746) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_true fact1751) (dec_true fact1752) (dec_true fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_true fact1759) (dec_false fact1760) (dec_false fact1761) (dec_true fact1762) (dec_false fact1763) (dec_false fact1764) (dec_false fact1765) (dec_false fact1766) (dec_true fact1767) (dec_true fact1768) (dec_true fact1769)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1770, realises963⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact1771, fact1776, fact1784, fact1782, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1799, fact1800, fact1801, fact1777, fact1802, fact1803⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact1771) (dec_false fact1776) (dec_false fact1784) (dec_false fact1782) (dec_true fact1785) (dec_true fact1786) (dec_true fact1787) (dec_false fact1788) (dec_false fact1789) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_true fact1793) (dec_false fact1794) (dec_false fact1795) (dec_true fact1796) (dec_false fact1797) (dec_false fact1799) (dec_false fact1800) (dec_false fact1801) (dec_true fact1777) (dec_true fact1802) (dec_true fact1803)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact1804, realises964⟩
-- 11111110000000010001111: irregular-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1064 : (TopologyByExample.TDSpace TopologyByExample.IrregularLattice) ∧ (T1Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.KCSpace TopologyByExample.IrregularLattice) ∧ (T2Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.DSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.SoberSpace TopologyByExample.IrregularLattice) ∧ (¬(AlexandrovDiscrete TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(CompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(LocallyCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(PrespectralSpace TopologyByExample.IrregularLattice)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice)) ∧ (¬(Finite TopologyByExample.IrregularLattice)) ∧ (Countable TopologyByExample.IrregularLattice) ∧ (FirstCountableTopology TopologyByExample.IrregularLattice) ∧ (SecondCountableTopology TopologyByExample.IrregularLattice) ∧ (BaireSpace TopologyByExample.IrregularLattice) := ⟨fact1286, fact1285, fact1289, fact1284, fact1292, fact1294, fact1296, fact1807, fact1808, fact1812, fact1811, fact1813, fact1816, fact1810, fact1817, fact1306, fact1818, fact1312, fact1819, fact1317, fact1820, fact1315, fact1321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1064 : Core.studyRow (TopologyByExample.IrregularLattice) = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  Core.mk_realises 7897215 (dec_true fact1286) (dec_true fact1285) (dec_true fact1289) (dec_true fact1284) (dec_true fact1292) (dec_true fact1294) (dec_true fact1296) (dec_false fact1807) (dec_false fact1808) (dec_false fact1812) (dec_false fact1811) (dec_false fact1813) (dec_false fact1816) (dec_false fact1810) (dec_false fact1817) (dec_true fact1306) (dec_false fact1818) (dec_false fact1312) (dec_false fact1819) (dec_true fact1317) (dec_true fact1820) (dec_true fact1315) (dec_true fact1321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1064 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IrregularLattice), inferInstance, fact1323, realises1064⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
