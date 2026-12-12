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
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp5 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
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
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp25 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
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
private noncomputable abbrev sp42 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp44 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp45 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp48 := (TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp49 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp50 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp51 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp53 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp54 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp55 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp56 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp57 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp58 := TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp59 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp60 := (TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp61 := (TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp63 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)
private noncomputable abbrev sp64 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp65 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (TopologyByExample.KTopology)
private noncomputable abbrev sp67 := (TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := (ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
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
  propLogic18 _ _ _ Shared02.fact34 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(T1Space (sp61)) :=
  have _h8 : Nonempty TopologyByExample.Telophase := condition0
  have _h9 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ _ _ Shared02.fact252 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h12 : Nonempty TopologyByExample.Telophase := condition0
  have _h13 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic44 _ _ _ Shared02.fact251 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(T2Space (sp61)) :=
  have _h16 : Nonempty TopologyByExample.Telophase := condition0
  have _h17 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ _ _ Shared02.fact253 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : TopologyByExample.DSpace (sp61) :=
  propLogic10 _ _ _ Shared01.fact1017 Shared02.fact28 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  have _h22 : Nonempty TopologyByExample.Telophase := condition0
  have _h23 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic46 _ _ _ _ _ Shared02.fact31 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  have _h26 : Nonempty TopologyByExample.Telophase := condition0
  have _h27 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ _ _ Shared02.fact32 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h30 : Nonempty TopologyByExample.Telophase := condition0
  have _h31 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ _ _ Shared02.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h34 : Nonempty TopologyByExample.Telophase := condition0
  have _h35 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic60 _ _ _ _ _ Shared01.fact837 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h38 : Nonempty TopologyByExample.Telophase := condition0
  have _h39 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ _ _ Shared02.fact6 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h42 : Nonempty TopologyByExample.Telophase := condition0
  have _h43 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ _ _ Shared02.fact5 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h46 : Nonempty TopologyByExample.Telophase := condition0
  have _h47 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ _ _ Shared02.fact14 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact14 : ¬(CompactSpace (sp61)) :=
  have _h50 : Nonempty TopologyByExample.Telophase := condition0
  have _h51 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ _ _ Shared02.fact12 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact15 : ¬(LocallyCompactSpace (sp61)) :=
  have _h54 : Nonempty TopologyByExample.Telophase := condition0
  have _h55 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic44 _ _ _ Shared02.fact15 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact16 : ¬(PrespectralSpace (sp61)) :=
  have _h58 : Nonempty TopologyByExample.Telophase := condition0
  have _h59 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ _ _ Shared02.fact16 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h62 : Nonempty TopologyByExample.Telophase := condition0
  have _h63 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic22 _ _ _ _ _ Shared03.fact751 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact18 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h66 : Nonempty TopologyByExample.Telophase := condition0
  have _h67 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ _ _ Shared02.fact25 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h70 : Nonempty TopologyByExample.Telophase := condition0
  have _h71 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ _ _ Shared02.fact255 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact20 : ¬(Finite (sp61)) :=
  have _h74 : Nonempty TopologyByExample.Telophase := condition0
  have _h75 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ _ _ Shared02.fact19 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact21 : ¬(Countable (sp61)) :=
  have _h78 : Nonempty TopologyByExample.Telophase := condition0
  have _h79 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic23 _ _ _ Shared01.fact827 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact22 : ¬(FirstCountableTopology (sp61)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition0
  propLogic26 _ _ Shared02.fact0 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : ¬(SecondCountableTopology (sp61)) :=
  have _h85 : Nonempty TopologyByExample.Telophase := condition0
  propLogic26 _ _ Shared02.fact4 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(BaireSpace (sp61)) :=
  have _h88 : Nonempty TopologyByExample.Telophase := condition0
  have _h89 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic57 _ _ _ _ _ _ _ Shared02.fact250 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact25 : T0Space (sp61) :=
  propLogic10 _ _ _ Shared03.fact773 Shared02.fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact26 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact1168 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact27 : ¬(T1Space (sp28)) :=
  propLogic70 _ _ _ Shared02.fact788 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic70 _ _ _ Shared01.fact906 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact29 : ¬(T2Space (sp28)) :=
  propLogic70 _ _ _ Shared01.fact912 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact30 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact1155 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact1165 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact1166 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact33 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic70 _ _ _ Shared03.fact1132 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact34 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic62 _ _ _ Shared02.fact27 Shared03.fact484 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact35 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic72 _ _ _ Shared03.fact1162 fact34 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact36 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact1135 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact37 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic17 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact38 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic71 _ _ _ fact37 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact39 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic17 _ _ _ Shared02.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact40 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic71 _ _ _ fact39 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact41 : ¬(CompactSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact1145 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact42 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic17 _ _ _ Shared02.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact43 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic71 _ _ _ fact42 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact44 : ¬(PrespectralSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact1134 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact45 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic25 _ _ _ Shared03.fact468 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact46 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic71 _ _ _ fact45 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact47 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic70 _ _ _ Shared01.fact907 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact48 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic70 _ _ _ Shared01.fact913 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact49 : ¬(Finite (sp28)) :=
  propLogic70 _ _ _ Shared01.fact903 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact50 : ¬(Countable (sp28)) :=
  propLogic70 _ _ _ Shared03.fact1131 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact51 : ¬(FirstCountableTopology (sp56)) :=
  propLogic17 _ _ _ Shared02.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact52 : ¬(FirstCountableTopology (sp28)) :=
  propLogic71 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact53 : ¬(SecondCountableTopology (sp56)) :=
  propLogic17 _ _ _ Shared02.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact54 : ¬(SecondCountableTopology (sp28)) :=
  propLogic71 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact55 : ¬(BaireSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact1137 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact56 : T0Space (sp56) :=
  propLogic62 _ _ _ Shared02.fact36 Shared03.fact487 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact57 : T0Space (sp28) :=
  propLogic72 _ _ _ Shared03.fact1129 fact56 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp56)))
private theorem fact58 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact59 : ¬(T1Space (sp44)) :=
  propLogic23 _ _ _ Shared02.fact252 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact60 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact251 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact61 : ¬(T2Space (sp44)) :=
  propLogic23 _ _ _ Shared02.fact253 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact62 : TopologyByExample.DSpace (sp44) :=
  propLogic24 _ _ _ Shared02.fact28 Shared03.fact1046 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact64 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact65 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic23 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact66 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic24 _ _ _ Shared02.fact27 Shared03.fact1047 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact68 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact69 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact70 : ¬(CompactSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact71 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact72 : ¬(PrespectralSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact73 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic18 _ _ _ Shared03.fact1005 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact255 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact76 : ¬(Finite (sp44)) :=
  propLogic23 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact77 : ¬(Countable (sp44)) :=
  propLogic18 _ _ _ Shared03.fact1026 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact78 : ¬(FirstCountableTopology (sp44)) :=
  propLogic23 _ _ _ Shared02.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact79 : ¬(SecondCountableTopology (sp44)) :=
  propLogic23 _ _ _ Shared02.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact80 : ¬(BaireSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact250 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact81 : T0Space (sp44) :=
  propLogic24 _ _ _ Shared02.fact36 Shared03.fact1055 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact82 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic18 _ _ _ Shared03.fact771 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h210 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h210
private theorem fact84 : ¬(T1Space (sp60)) :=
  have _h209 : Nonempty TopologyByExample.Telophase := condition0
  have _h211 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ _ _ Shared01.fact335 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact85 : ¬(T1Space (sp33)) :=
  propLogic18 _ _ _ fact84 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h216 : Nonempty TopologyByExample.Telophase := condition0
  have _h217 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic44 _ _ _ Shared01.fact330 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact87 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic18 _ _ _ fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact88 : ¬(T2Space (sp60)) :=
  have _h222 : Nonempty TopologyByExample.Telophase := condition0
  have _h223 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ _ _ Shared01.fact336 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact89 : ¬(T2Space (sp33)) :=
  propLogic18 _ _ _ fact88 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact90 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic18 _ _ _ Shared03.fact760 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic18 _ _ _ Shared03.fact777 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact92 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic18 _ _ _ Shared03.fact769 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact93 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h234 : Nonempty TopologyByExample.Telophase := condition0
  have _h235 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ _ _ Shared01.fact317 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact94 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic18 _ _ _ fact93 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact95 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h240 : Nonempty TopologyByExample.Telophase := condition0
  have _h241 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic46 _ _ _ _ _ Shared01.fact332 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact96 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic18 _ _ _ fact95 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact97 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h246 : Nonempty TopologyByExample.Telophase := condition0
  have _h247 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ _ _ Shared01.fact320 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact98 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic18 _ _ _ fact97 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact99 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h252 : Nonempty TopologyByExample.Telophase := condition0
  have _h253 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ _ _ Shared01.fact319 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact100 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic18 _ _ _ fact99 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact101 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic24 _ _ _ Shared02.fact621 Shared03.fact758 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact102 : ¬(CompactSpace (sp60)) :=
  have _h260 : Nonempty TopologyByExample.Telophase := condition0
  have _h261 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ _ _ Shared01.fact323 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact103 : ¬(CompactSpace (sp33)) :=
  propLogic18 _ _ _ fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact104 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic18 _ _ _ Shared03.fact767 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact105 : ¬(PrespectralSpace (sp60)) :=
  have _h268 : Nonempty TopologyByExample.Telophase := condition0
  have _h269 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ _ _ Shared01.fact324 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact106 : ¬(PrespectralSpace (sp33)) :=
  propLogic18 _ _ _ fact105 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact107 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic18 _ _ _ Shared03.fact754 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact108 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h276 : Nonempty TopologyByExample.Telophase := condition0
  have _h277 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ _ _ Shared01.fact331 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact109 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic18 _ _ _ fact108 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact110 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h282 : Nonempty TopologyByExample.Telophase := condition0
  have _h283 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ _ _ Shared01.fact338 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact111 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic18 _ _ _ fact110 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact112 : ¬(Finite (sp60)) :=
  have _h288 : Nonempty TopologyByExample.Telophase := condition0
  have _h289 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ _ _ Shared01.fact327 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact113 : ¬(Finite (sp33)) :=
  propLogic18 _ _ _ fact112 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact114 : ¬(Countable (sp60)) :=
  have _h294 : Nonempty TopologyByExample.Telophase := condition0
  have _h295 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ _ _ Shared01.fact316 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact115 : ¬(Countable (sp33)) :=
  propLogic18 _ _ _ fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact116 : ¬(FirstCountableTopology (sp33)) :=
  propLogic23 _ _ _ Shared02.fact602 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact117 : ¬(SecondCountableTopology (sp33)) :=
  propLogic23 _ _ _ Shared02.fact709 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact118 : ¬(BaireSpace (sp60)) :=
  have _h304 : Nonempty TopologyByExample.Telophase := condition0
  have _h305 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic57 _ _ _ _ _ _ _ Shared01.fact321 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact119 : ¬(BaireSpace (sp33)) :=
  propLogic18 _ _ _ fact118 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact120 : T0Space (sp33) :=
  propLogic24 _ _ _ Shared02.fact638 Shared03.fact775 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact121 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic20 _ _ fact2 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nonempty (sp61) := by
  have h314 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h314
  have h315 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h315
  have h313 : Nonempty (sp61) := inferInstance
  exact h313
private theorem fact123 : ¬(T1Space (sp43)) :=
  have _h316 : Nonempty (sp61) := condition122
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact124 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h319 : Nonempty (sp61) := condition122
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact125 : ¬(T2Space (sp43)) :=
  have _h322 : Nonempty (sp61) := condition122
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact126 : TopologyByExample.DSpace (sp43) :=
  propLogic6 _ _ fact6 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact127 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic20 _ _ fact7 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact128 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic20 _ _ fact8 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact129 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic20 _ _ fact9 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact130 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic20 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact131 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic20 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact132 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic20 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact133 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic20 _ _ fact13 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact134 : CompactSpace (sp43) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact135 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic20 _ _ fact15 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact136 : ¬(PrespectralSpace (sp43)) :=
  propLogic20 _ _ fact16 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact137 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic20 _ _ fact17 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic20 _ _ fact18 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h351 : Nonempty (sp61) := condition122
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact140 : ¬(Finite (sp43)) :=
  propLogic20 _ _ fact20 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact141 : ¬(Countable (sp43)) :=
  propLogic20 _ _ fact21 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact142 : ¬(FirstCountableTopology (sp43)) :=
  propLogic20 _ _ fact22 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact143 : ¬(SecondCountableTopology (sp43)) :=
  propLogic20 _ _ fact23 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact144 : ¬(BaireSpace (sp43)) :=
  propLogic20 _ _ fact24 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact145 : T0Space (sp43) :=
  propLogic6 _ _ fact25 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact146 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic20 _ _ fact26 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition147 : Nonempty TopologyByExample.RealScottSpace := by
  have h369 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition148 : Nonempty (sp28) := by
  have h370 : Nonempty TopologyByExample.RealScottSpace := condition147
  let : Nonempty TopologyByExample.RealScottSpace := h370
  have h368 : Nonempty (sp28) := inferInstance
  exact h368
private theorem fact149 : ¬(T1Space (sp8)) :=
  have _h371 : Nonempty (sp28) := condition148
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact150 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h374 : Nonempty (sp28) := condition148
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact151 : ¬(T2Space (sp8)) :=
  have _h377 : Nonempty (sp28) := condition148
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact152 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic20 _ _ fact30 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact153 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic20 _ _ fact31 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact154 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic20 _ _ fact32 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact155 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic20 _ _ fact33 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact156 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic6 _ _ fact35 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact157 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic20 _ _ fact36 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact158 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic20 _ _ fact38 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact159 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic20 _ _ fact40 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact160 : CompactSpace (sp8) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact161 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic20 _ _ fact43 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact162 : ¬(PrespectralSpace (sp8)) :=
  propLogic20 _ _ fact44 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact163 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic20 _ _ fact46 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact164 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic20 _ _ fact47 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact165 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h406 : Nonempty (sp28) := condition148
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact166 : ¬(Finite (sp8)) :=
  propLogic20 _ _ fact49 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact167 : ¬(Countable (sp8)) :=
  propLogic20 _ _ fact50 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact168 : ¬(FirstCountableTopology (sp8)) :=
  propLogic20 _ _ fact52 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact169 : ¬(SecondCountableTopology (sp8)) :=
  propLogic20 _ _ fact54 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact170 : ¬(BaireSpace (sp8)) :=
  propLogic20 _ _ fact55 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact171 : T0Space (sp8) :=
  propLogic6 _ _ fact57 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact172 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic20 _ _ fact58 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition173 : Nonempty (sp44) := by
  have h424 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h424
  have h423 : Nonempty (sp44) := inferInstance
  exact h423
private theorem fact174 : ¬(T1Space (sp20)) :=
  have _h425 : Nonempty (sp44) := condition173
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact175 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h428 : Nonempty (sp44) := condition173
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact176 : ¬(T2Space (sp20)) :=
  have _h431 : Nonempty (sp44) := condition173
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact177 : TopologyByExample.DSpace (sp20) :=
  propLogic6 _ _ fact62 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact178 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic20 _ _ fact63 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact179 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic20 _ _ fact64 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact180 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic20 _ _ fact65 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact181 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic6 _ _ fact66 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact182 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic20 _ _ fact67 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact183 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic20 _ _ fact68 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact184 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic20 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact185 : CompactSpace (sp20) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact186 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic20 _ _ fact71 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact187 : ¬(PrespectralSpace (sp20)) :=
  propLogic20 _ _ fact72 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact188 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic20 _ _ fact73 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact189 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic20 _ _ fact74 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact190 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h460 : Nonempty (sp44) := condition173
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact191 : ¬(Finite (sp20)) :=
  propLogic20 _ _ fact76 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact192 : ¬(Countable (sp20)) :=
  propLogic20 _ _ fact77 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact193 : ¬(FirstCountableTopology (sp20)) :=
  propLogic20 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact194 : ¬(SecondCountableTopology (sp20)) :=
  propLogic20 _ _ fact79 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact195 : ¬(BaireSpace (sp20)) :=
  propLogic20 _ _ fact80 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact196 : T0Space (sp20) :=
  propLogic6 _ _ fact81 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact197 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic20 _ _ fact82 («conditional_rule.open-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition198 : Nonempty TopologyByExample.SpecRealSpace := by
  have h478 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition199 : Nonempty (sp33) := by
  have h479 : Nonempty TopologyByExample.SpecRealSpace := condition198
  let : Nonempty TopologyByExample.SpecRealSpace := h479
  have h477 : Nonempty (sp33) := inferInstance
  exact h477
private theorem fact200 : ¬(T1Space (sp14)) :=
  have _h480 : Nonempty (sp33) := condition199
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact201 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h483 : Nonempty (sp33) := condition199
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact202 : ¬(T2Space (sp14)) :=
  have _h486 : Nonempty (sp33) := condition199
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact203 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic20 _ _ fact90 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact204 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic20 _ _ fact91 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact205 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic20 _ _ fact92 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact206 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic20 _ _ fact94 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact207 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic20 _ _ fact96 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact208 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic20 _ _ fact98 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact209 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic20 _ _ fact100 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact210 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic6 _ _ fact101 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact211 : CompactSpace (sp14) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact212 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic20 _ _ fact104 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact213 : ¬(PrespectralSpace (sp14)) :=
  propLogic20 _ _ fact106 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact214 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic20 _ _ fact107 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact215 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic20 _ _ fact109 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h515 : Nonempty (sp33) := condition199
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact217 : ¬(Finite (sp14)) :=
  propLogic20 _ _ fact113 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact218 : ¬(Countable (sp14)) :=
  propLogic20 _ _ fact115 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact219 : ¬(FirstCountableTopology (sp14)) :=
  propLogic20 _ _ fact116 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact220 : ¬(SecondCountableTopology (sp14)) :=
  propLogic20 _ _ fact117 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact221 : ¬(BaireSpace (sp14)) :=
  propLogic20 _ _ fact119 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact222 : T0Space (sp14) :=
  propLogic6 _ _ fact120 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact223 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic18 _ _ _ Shared02.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact224 : ¬(T1Space (sp54)) :=
  propLogic18 _ _ _ Shared02.fact252 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact225 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic18 _ _ _ Shared02.fact251 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact226 : ¬(T2Space (sp54)) :=
  propLogic18 _ _ _ Shared02.fact253 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact227 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic23 _ _ _ Shared03.fact1155 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact228 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic18 _ _ _ Shared02.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact229 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic18 _ _ _ Shared02.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact230 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic18 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact231 : TopologyByExample.ScottTopologySpace (sp54) :=
  propLogic24 _ _ _ Shared03.fact1162 Shared02.fact27 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact232 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic18 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact233 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic18 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact234 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic18 _ _ _ Shared02.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact235 : ¬(CompactSpace (sp54)) :=
  propLogic18 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact236 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic18 _ _ _ Shared02.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact237 : ¬(PrespectralSpace (sp54)) :=
  propLogic18 _ _ _ Shared02.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact238 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic24 _ _ _ Shared03.fact1141 Shared02.fact10 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact239 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic18 _ _ _ Shared02.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact240 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic18 _ _ _ Shared02.fact255 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact241 : ¬(Finite (sp54)) :=
  propLogic18 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact242 : ¬(Countable (sp54)) :=
  propLogic23 _ _ _ Shared03.fact1131 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact243 : ¬(FirstCountableTopology (sp54)) :=
  propLogic18 _ _ _ Shared02.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact244 : ¬(SecondCountableTopology (sp54)) :=
  propLogic18 _ _ _ Shared02.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact245 : ¬(BaireSpace (sp54)) :=
  propLogic18 _ _ _ Shared02.fact250 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact246 : T0Space (sp54) :=
  propLogic24 _ _ _ Shared03.fact1129 Shared02.fact36 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact247 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact248 : ¬(T1Space (sp37)) :=
  propLogic23 _ _ _ Shared01.fact269 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact249 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic23 _ _ _ Shared01.fact249 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact250 : ¬(T2Space (sp37)) :=
  propLogic23 _ _ _ Shared01.fact271 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact251 : TopologyByExample.DSpace (sp37) :=
  propLogic24 _ _ _ Shared01.fact237 Shared02.fact28 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact252 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact253 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact254 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic18 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact255 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic24 _ _ _ Shared01.fact254 Shared02.fact27 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact256 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact257 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact258 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact259 : ¬(CompactSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact260 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact261 : ¬(PrespectralSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact262 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic24 _ _ _ Shared01.fact222 Shared02.fact10 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact263 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic23 _ _ _ Shared01.fact238 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact264 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic23 _ _ _ Shared01.fact282 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact265 : ¬(Finite (sp37)) :=
  propLogic23 _ _ _ Shared01.fact239 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact266 : ¬(Countable (sp37)) :=
  propLogic23 _ _ _ Shared01.fact236 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact267 : ¬(FirstCountableTopology (sp37)) :=
  propLogic18 _ _ _ Shared02.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact268 : ¬(SecondCountableTopology (sp37)) :=
  propLogic23 _ _ _ Shared01.fact256 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact269 : ¬(BaireSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact250 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact270 : T0Space (sp37) :=
  propLogic24 _ _ _ Shared01.fact268 Shared02.fact36 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact271 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic18 _ _ _ Shared03.fact770 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact272 : ¬(T1Space (sp57)) :=
  propLogic18 _ _ _ Shared01.fact335 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact273 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic18 _ _ _ Shared01.fact330 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact274 : ¬(T2Space (sp57)) :=
  propLogic18 _ _ _ Shared01.fact336 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact275 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic18 _ _ _ Shared03.fact759 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact276 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic18 _ _ _ Shared03.fact776 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact277 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic18 _ _ _ Shared03.fact768 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact278 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic18 _ _ _ Shared01.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact279 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic18 _ _ _ Shared01.fact332 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact280 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic18 _ _ _ Shared01.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact281 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic18 _ _ _ Shared01.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact282 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic24 _ _ _ Shared02.fact621 Shared03.fact757 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact283 : ¬(CompactSpace (sp57)) :=
  propLogic18 _ _ _ Shared01.fact323 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact284 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic18 _ _ _ Shared03.fact766 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact285 : ¬(PrespectralSpace (sp57)) :=
  propLogic18 _ _ _ Shared01.fact324 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact286 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic24 _ _ _ Shared00.fact948 Shared01.fact322 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact287 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic18 _ _ _ Shared01.fact331 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact288 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic18 _ _ _ Shared01.fact338 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact289 : ¬(Finite (sp57)) :=
  propLogic18 _ _ _ Shared01.fact327 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact290 : ¬(Countable (sp57)) :=
  propLogic18 _ _ _ Shared01.fact316 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact291 : ¬(FirstCountableTopology (sp57)) :=
  propLogic23 _ _ _ Shared02.fact602 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact292 : ¬(SecondCountableTopology (sp57)) :=
  propLogic23 _ _ _ Shared02.fact709 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact293 : ¬(BaireSpace (sp57)) :=
  propLogic18 _ _ _ Shared01.fact321 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact294 : T0Space (sp57) :=
  propLogic24 _ _ _ Shared02.fact638 Shared03.fact774 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact295 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic20 _ _ fact223 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition296 : Nonempty (sp54) := by
  have h677 : Nonempty TopologyByExample.RealScottSpace := condition147
  let : Nonempty TopologyByExample.RealScottSpace := h677
  have h676 : Nonempty (sp54) := inferInstance
  exact h676
private theorem fact297 : ¬(T1Space (sp32)) :=
  have _h678 : Nonempty (sp54) := condition296
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact298 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h681 : Nonempty (sp54) := condition296
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact299 : ¬(T2Space (sp32)) :=
  have _h684 : Nonempty (sp54) := condition296
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact300 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic20 _ _ fact227 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact301 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic20 _ _ fact228 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact302 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic20 _ _ fact229 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact303 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic20 _ _ fact230 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact304 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic6 _ _ fact231 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact305 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic20 _ _ fact232 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact306 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic20 _ _ fact233 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact307 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic20 _ _ fact234 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact308 : CompactSpace (sp32) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact309 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic20 _ _ fact236 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact310 : ¬(PrespectralSpace (sp32)) :=
  propLogic20 _ _ fact237 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact311 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic6 _ _ fact238 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact312 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic20 _ _ fact239 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact313 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h713 : Nonempty (sp54) := condition296
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact314 : ¬(Finite (sp32)) :=
  propLogic20 _ _ fact241 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact315 : ¬(Countable (sp32)) :=
  propLogic20 _ _ fact242 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact316 : ¬(FirstCountableTopology (sp32)) :=
  propLogic20 _ _ fact243 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact317 : ¬(SecondCountableTopology (sp32)) :=
  propLogic20 _ _ fact244 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact318 : ¬(BaireSpace (sp32)) :=
  propLogic20 _ _ fact245 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact319 : T0Space (sp32) :=
  propLogic6 _ _ fact246 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact320 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic20 _ _ fact247 («conditional_rule.open-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition321 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h732 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h732
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition322 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h733 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition321
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h733
  have h731 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition323 : Nonempty (sp37) := by
  have h734 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition322
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h734
  have h730 : Nonempty (sp37) := inferInstance
  exact h730
private theorem fact324 : ¬(T1Space (sp17)) :=
  have _h735 : Nonempty (sp37) := condition323
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact325 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h738 : Nonempty (sp37) := condition323
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact326 : ¬(T2Space (sp17)) :=
  have _h741 : Nonempty (sp37) := condition323
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact327 : TopologyByExample.DSpace (sp17) :=
  propLogic6 _ _ fact251 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact328 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic20 _ _ fact252 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact329 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic20 _ _ fact253 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact330 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic20 _ _ fact254 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact331 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic6 _ _ fact255 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact332 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic20 _ _ fact256 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact333 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic20 _ _ fact257 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact334 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic20 _ _ fact258 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact335 : CompactSpace (sp17) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact336 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic20 _ _ fact260 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact337 : ¬(PrespectralSpace (sp17)) :=
  propLogic20 _ _ fact261 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact338 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic6 _ _ fact262 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact339 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic20 _ _ fact263 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact340 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h770 : Nonempty (sp37) := condition323
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact341 : ¬(Finite (sp17)) :=
  propLogic20 _ _ fact265 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact342 : ¬(Countable (sp17)) :=
  propLogic20 _ _ fact266 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact343 : ¬(FirstCountableTopology (sp17)) :=
  propLogic20 _ _ fact267 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact344 : ¬(SecondCountableTopology (sp17)) :=
  propLogic20 _ _ fact268 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact345 : ¬(BaireSpace (sp17)) :=
  propLogic20 _ _ fact269 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact346 : T0Space (sp17) :=
  propLogic6 _ _ fact270 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact347 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic20 _ _ fact271 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition348 : Nonempty (sp57) := by
  have h788 : Nonempty TopologyByExample.SpecRealSpace := condition198
  let : Nonempty TopologyByExample.SpecRealSpace := h788
  have h787 : Nonempty (sp57) := inferInstance
  exact h787
private theorem fact349 : ¬(T1Space (sp36)) :=
  have _h789 : Nonempty (sp57) := condition348
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact350 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h792 : Nonempty (sp57) := condition348
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact351 : ¬(T2Space (sp36)) :=
  have _h795 : Nonempty (sp57) := condition348
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact352 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic20 _ _ fact275 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact353 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic20 _ _ fact276 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact354 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic20 _ _ fact277 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact355 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic20 _ _ fact278 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact356 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic20 _ _ fact279 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact357 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic20 _ _ fact280 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact358 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic20 _ _ fact281 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact359 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic6 _ _ fact282 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact360 : CompactSpace (sp36) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact361 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic20 _ _ fact284 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact362 : ¬(PrespectralSpace (sp36)) :=
  propLogic20 _ _ fact285 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact363 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic6 _ _ fact286 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact364 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic20 _ _ fact287 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact365 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h824 : Nonempty (sp57) := condition348
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact366 : ¬(Finite (sp36)) :=
  propLogic20 _ _ fact289 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact367 : ¬(Countable (sp36)) :=
  propLogic20 _ _ fact290 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact368 : ¬(FirstCountableTopology (sp36)) :=
  propLogic20 _ _ fact291 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact369 : ¬(SecondCountableTopology (sp36)) :=
  propLogic20 _ _ fact292 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact370 : ¬(BaireSpace (sp36)) :=
  propLogic20 _ _ fact293 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact371 : T0Space (sp36) :=
  propLogic6 _ _ fact294 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact372 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic23 _ _ _ Shared02.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact373 : ¬(T1Space (sp29)) :=
  propLogic23 _ _ _ Shared02.fact252 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact374 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic23 _ _ _ Shared02.fact251 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact375 : ¬(T2Space (sp29)) :=
  propLogic23 _ _ _ Shared02.fact253 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact376 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic18 _ _ _ Shared02.fact1046 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact377 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic23 _ _ _ Shared02.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact378 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic23 _ _ _ Shared02.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact379 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic23 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact380 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic24 _ _ _ Shared02.fact27 Shared02.fact1048 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact381 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic23 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact382 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic23 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact383 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic23 _ _ _ Shared02.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact384 : ¬(CompactSpace (sp29)) :=
  propLogic23 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact385 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic23 _ _ _ Shared02.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact386 : ¬(PrespectralSpace (sp29)) :=
  propLogic23 _ _ _ Shared02.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact387 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic18 _ _ _ Shared02.fact1044 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact388 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic23 _ _ _ Shared02.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact389 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic23 _ _ _ Shared02.fact255 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact390 : ¬(Finite (sp29)) :=
  propLogic23 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact391 : Countable (sp29) :=
  propLogic24 _ _ _ Shared02.fact3 Shared02.fact1045 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact392 : ¬(FirstCountableTopology (sp29)) :=
  propLogic23 _ _ _ Shared02.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact393 : ¬(SecondCountableTopology (sp29)) :=
  propLogic23 _ _ _ Shared02.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact394 : ¬(BaireSpace (sp29)) :=
  propLogic23 _ _ _ Shared02.fact250 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact395 : T0Space (sp29) :=
  propLogic24 _ _ _ Shared02.fact36 Shared02.fact1049 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact396 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic17 _ _ _ Shared02.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact397 : ¬(T1Space (sp56)) :=
  propLogic17 _ _ _ Shared02.fact252 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact398 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic17 _ _ _ Shared02.fact251 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact399 : ¬(T2Space (sp56)) :=
  propLogic17 _ _ _ Shared02.fact253 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact400 : TopologyByExample.DSpace (sp56) :=
  propLogic62 _ _ _ Shared02.fact28 Shared03.fact475 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact401 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic17 _ _ _ Shared02.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact402 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic17 _ _ _ Shared02.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact403 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic17 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact404 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic17 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact405 : ¬(CompactSpace (sp56)) :=
  propLogic17 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact406 : ¬(PrespectralSpace (sp56)) :=
  propLogic17 _ _ _ Shared02.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact407 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic17 _ _ _ Shared02.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact408 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic17 _ _ _ Shared02.fact255 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact409 : ¬(Finite (sp56)) :=
  propLogic17 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact410 : Countable (sp56) :=
  propLogic62 _ _ _ Shared02.fact3 Shared03.fact474 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact411 : ¬(BaireSpace (sp56)) :=
  propLogic17 _ _ _ Shared02.fact250 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact412 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic20 _ _ fact372 («conditional_rule.open-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition413 : Nonempty (sp29) := by
  have h922 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h922
  have h921 : Nonempty (sp29) := inferInstance
  exact h921
private theorem fact414 : ¬(T1Space (sp9)) :=
  have _h923 : Nonempty (sp29) := condition413
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact415 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h926 : Nonempty (sp29) := condition413
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact416 : ¬(T2Space (sp9)) :=
  have _h929 : Nonempty (sp29) := condition413
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact417 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic20 _ _ fact376 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact418 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic20 _ _ fact377 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact419 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic20 _ _ fact378 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact420 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic20 _ _ fact379 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact421 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic6 _ _ fact380 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact422 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic20 _ _ fact381 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact423 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic20 _ _ fact382 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact424 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic20 _ _ fact383 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact425 : CompactSpace (sp9) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact426 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic20 _ _ fact385 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact427 : ¬(PrespectralSpace (sp9)) :=
  propLogic20 _ _ fact386 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact428 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic20 _ _ fact387 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic20 _ _ fact388 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h958 : Nonempty (sp29) := condition413
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact431 : ¬(Finite (sp9)) :=
  propLogic20 _ _ fact390 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact432 : Countable (sp9) :=
  propLogic6 _ _ fact391 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact433 : ¬(FirstCountableTopology (sp9)) :=
  propLogic20 _ _ fact392 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact434 : ¬(SecondCountableTopology (sp9)) :=
  propLogic20 _ _ fact393 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact435 : ¬(BaireSpace (sp9)) :=
  propLogic20 _ _ fact394 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact436 : T0Space (sp9) :=
  propLogic6 _ _ fact395 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact437 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic20 _ _ fact396 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition438 : Nonempty (sp56) := by
  have h976 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h976
  have h975 : Nonempty (sp56) := inferInstance
  exact h975
private theorem fact439 : ¬(T1Space (sp35)) :=
  have _h977 : Nonempty (sp56) := condition438
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact440 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h980 : Nonempty (sp56) := condition438
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact441 : ¬(T2Space (sp35)) :=
  have _h983 : Nonempty (sp56) := condition438
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact442 : TopologyByExample.DSpace (sp35) :=
  propLogic6 _ _ fact400 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact443 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic20 _ _ fact401 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact444 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic20 _ _ fact402 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact445 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic20 _ _ fact403 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact446 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic6 _ _ fact34 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact447 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic20 _ _ fact404 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact448 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic20 _ _ fact37 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact449 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic20 _ _ fact39 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact450 : CompactSpace (sp35) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact451 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic20 _ _ fact42 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact452 : ¬(PrespectralSpace (sp35)) :=
  propLogic20 _ _ fact406 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact453 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic20 _ _ fact45 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact454 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic20 _ _ fact407 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact455 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1012 : Nonempty (sp56) := condition438
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact456 : ¬(Finite (sp35)) :=
  propLogic20 _ _ fact409 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact457 : Countable (sp35) :=
  propLogic6 _ _ fact410 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact458 : ¬(FirstCountableTopology (sp35)) :=
  propLogic20 _ _ fact51 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact459 : ¬(SecondCountableTopology (sp35)) :=
  propLogic20 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact460 : ¬(BaireSpace (sp35)) :=
  propLogic20 _ _ fact411 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact461 : T0Space (sp35) :=
  propLogic6 _ _ fact56 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact462 : ¬(TopologyByExample.TDSpace (sp68)) :=
  propLogic18 _ _ _ Shared02.fact34 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact463 : ¬(T1Space (sp68)) :=
  propLogic18 _ _ _ Shared02.fact252 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact464 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic18 _ _ _ Shared02.fact251 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact465 : ¬(T2Space (sp68)) :=
  propLogic18 _ _ _ Shared02.fact253 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact466 : TopologyByExample.DSpace (sp68) :=
  propLogic24 _ _ _ Shared03.fact800 Shared02.fact28 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact467 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic18 _ _ _ Shared02.fact31 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact468 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic18 _ _ _ Shared02.fact32 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact469 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic18 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact470 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic23 _ _ _ Shared03.fact862 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact471 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic18 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact472 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic18 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact473 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic18 _ _ _ Shared02.fact14 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact474 : ¬(CompactSpace (sp68)) :=
  propLogic18 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact475 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic18 _ _ _ Shared02.fact15 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact476 : ¬(PrespectralSpace (sp68)) :=
  propLogic18 _ _ _ Shared02.fact16 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact477 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic24 _ _ _ Shared03.fact849 Shared02.fact10 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact478 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic18 _ _ _ Shared02.fact25 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact479 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic18 _ _ _ Shared02.fact255 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact480 : ¬(Finite (sp68)) :=
  propLogic18 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact481 : Countable (sp68) :=
  propLogic24 _ _ _ Shared03.fact781 Shared02.fact3 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact482 : ¬(FirstCountableTopology (sp68)) :=
  propLogic18 _ _ _ Shared02.fact0 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact483 : ¬(SecondCountableTopology (sp68)) :=
  propLogic18 _ _ _ Shared02.fact4 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact484 : ¬(BaireSpace (sp68)) :=
  propLogic18 _ _ _ Shared02.fact250 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact485 : T0Space (sp68) :=
  propLogic24 _ _ _ Shared03.fact811 Shared02.fact36 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact486 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic17 _ _ _ Shared02.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact487 : ¬(T1Space (sp55)) :=
  propLogic17 _ _ _ Shared02.fact252 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact488 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic17 _ _ _ Shared02.fact251 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact489 : ¬(T2Space (sp55)) :=
  propLogic17 _ _ _ Shared02.fact253 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact490 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic25 _ _ _ Shared03.fact155 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact491 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic17 _ _ _ Shared02.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact492 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic17 _ _ _ Shared02.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact493 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic17 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact494 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic62 _ _ _ Shared02.fact27 Shared03.fact937 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact495 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic17 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact496 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic17 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact497 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic17 _ _ _ Shared02.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact498 : ¬(CompactSpace (sp55)) :=
  propLogic17 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact499 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic17 _ _ _ Shared02.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact500 : ¬(PrespectralSpace (sp55)) :=
  propLogic17 _ _ _ Shared02.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact501 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic62 _ _ _ Shared02.fact10 Shared02.fact324 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact502 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic17 _ _ _ Shared02.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact503 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic17 _ _ _ Shared02.fact255 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact504 : ¬(Finite (sp55)) :=
  propLogic17 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact505 : Countable (sp55) :=
  propLogic62 _ _ _ Shared02.fact3 Shared03.fact150 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact506 : ¬(FirstCountableTopology (sp55)) :=
  propLogic17 _ _ _ Shared02.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact507 : ¬(SecondCountableTopology (sp55)) :=
  propLogic17 _ _ _ Shared02.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact508 : ¬(BaireSpace (sp55)) :=
  propLogic17 _ _ _ Shared02.fact250 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact509 : T0Space (sp55) :=
  propLogic62 _ _ _ Shared02.fact36 Shared03.fact198 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact510 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic20 _ _ fact462 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition511 : Nonempty ℚ := by
  have h1126 : Nonempty ℚ := inferInstance
  exact h1126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition512 : Nonempty (sp68) := by
  have h1127 : Nonempty ℚ := condition511
  let : Nonempty ℚ := h1127
  have h1125 : Nonempty (sp68) := inferInstance
  exact h1125
private theorem fact513 : ¬(T1Space (sp53)) :=
  have _h1128 : Nonempty (sp68) := condition512
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact514 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h1131 : Nonempty (sp68) := condition512
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact515 : ¬(T2Space (sp53)) :=
  have _h1134 : Nonempty (sp68) := condition512
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact516 : TopologyByExample.DSpace (sp53) :=
  propLogic6 _ _ fact466 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact517 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic20 _ _ fact467 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact518 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic20 _ _ fact468 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact519 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic20 _ _ fact469 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact520 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic20 _ _ fact470 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact521 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic20 _ _ fact471 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact522 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic20 _ _ fact472 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact523 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic20 _ _ fact473 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact524 : CompactSpace (sp53) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact525 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic20 _ _ fact475 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact526 : ¬(PrespectralSpace (sp53)) :=
  propLogic20 _ _ fact476 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact527 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic6 _ _ fact477 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact528 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic20 _ _ fact478 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact529 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h1163 : Nonempty (sp68) := condition512
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact530 : ¬(Finite (sp53)) :=
  propLogic20 _ _ fact480 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact531 : Countable (sp53) :=
  propLogic6 _ _ fact481 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact532 : ¬(FirstCountableTopology (sp53)) :=
  propLogic20 _ _ fact482 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact533 : ¬(SecondCountableTopology (sp53)) :=
  propLogic20 _ _ fact483 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact534 : ¬(BaireSpace (sp53)) :=
  propLogic20 _ _ fact484 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact535 : T0Space (sp53) :=
  propLogic6 _ _ fact485 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact536 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic20 _ _ fact486 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition537 : Nonempty (sp55) := by
  have h1181 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1181
  have h1180 : Nonempty (sp55) := inferInstance
  exact h1180
private theorem fact538 : ¬(T1Space (sp34)) :=
  have _h1182 : Nonempty (sp55) := condition537
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact539 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h1185 : Nonempty (sp55) := condition537
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact540 : ¬(T2Space (sp34)) :=
  have _h1188 : Nonempty (sp55) := condition537
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact541 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic20 _ _ fact490 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact542 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic20 _ _ fact491 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact543 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic20 _ _ fact492 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact544 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic20 _ _ fact493 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact545 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic6 _ _ fact494 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact546 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic20 _ _ fact495 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact547 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic20 _ _ fact496 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact548 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic20 _ _ fact497 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact549 : CompactSpace (sp34) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact550 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic20 _ _ fact499 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact551 : ¬(PrespectralSpace (sp34)) :=
  propLogic20 _ _ fact500 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact552 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic6 _ _ fact501 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact553 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic20 _ _ fact502 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact554 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h1217 : Nonempty (sp55) := condition537
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact555 : ¬(Finite (sp34)) :=
  propLogic20 _ _ fact504 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact556 : Countable (sp34) :=
  propLogic6 _ _ fact505 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact557 : ¬(FirstCountableTopology (sp34)) :=
  propLogic20 _ _ fact506 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact558 : ¬(SecondCountableTopology (sp34)) :=
  propLogic20 _ _ fact507 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact559 : ¬(BaireSpace (sp34)) :=
  propLogic20 _ _ fact508 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact560 : T0Space (sp34) :=
  propLogic6 _ _ fact509 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact561 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic20 _ _ Shared02.fact34 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact562 : ¬(T1Space (sp62)) :=
  have _h1234 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact563 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1237 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact564 : ¬(T2Space (sp62)) :=
  have _h1240 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact565 : TopologyByExample.DSpace (sp62) :=
  propLogic6 _ _ Shared02.fact28 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact566 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic20 _ _ Shared02.fact31 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact567 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic20 _ _ Shared02.fact32 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact568 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic20 _ _ Shared02.fact1 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact569 : TopologyByExample.ScottTopologySpace (sp62) :=
  propLogic6 _ _ Shared02.fact27 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact570 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic20 _ _ Shared02.fact6 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact571 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic20 _ _ Shared02.fact5 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact572 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic20 _ _ Shared02.fact14 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact573 : CompactSpace (sp62) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact574 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic20 _ _ Shared02.fact15 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact575 : ¬(PrespectralSpace (sp62)) :=
  propLogic20 _ _ Shared02.fact16 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact576 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic6 _ _ Shared02.fact10 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact577 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic20 _ _ Shared02.fact25 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact578 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h1269 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact579 : ¬(Finite (sp62)) :=
  propLogic20 _ _ Shared02.fact19 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact580 : Countable (sp62) :=
  propLogic6 _ _ Shared02.fact3 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact581 : ¬(FirstCountableTopology (sp62)) :=
  propLogic20 _ _ Shared02.fact0 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact582 : ¬(SecondCountableTopology (sp62)) :=
  propLogic20 _ _ Shared02.fact4 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact583 : ¬(BaireSpace (sp62)) :=
  propLogic20 _ _ Shared02.fact250 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact584 : T0Space (sp62) :=
  propLogic6 _ _ Shared02.fact36 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact585 : ¬(T1Space (sp45)) :=
  propLogic18 _ _ _ fact84 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact586 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic18 _ _ _ fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact587 : ¬(T2Space (sp45)) :=
  propLogic18 _ _ _ fact88 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact588 : ¬(CompactSpace (sp45)) :=
  propLogic23 _ _ _ Shared01.fact389 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact589 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic23 _ _ _ Shared01.fact383 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
private theorem fact590 : ¬(BaireSpace (sp45)) :=
  propLogic18 _ _ _ fact118 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition591 : Nonempty TopologyByExample.LongRay := by
  have h1297 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition592 : Nonempty (sp45) := by
  have h1298 : Nonempty TopologyByExample.LongRay := condition591
  let : Nonempty TopologyByExample.LongRay := h1298
  have h1296 : Nonempty (sp45) := inferInstance
  exact h1296
private theorem fact593 : ¬(T1Space (sp21)) :=
  have _h1299 : Nonempty (sp45) := condition592
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact594 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1302 : Nonempty (sp45) := condition592
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact595 : ¬(T2Space (sp21)) :=
  have _h1305 : Nonempty (sp45) := condition592
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact596 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1308 : Nonempty (sp45) := condition592
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact597 : ¬(BaireSpace (sp21)) :=
  propLogic20 _ _ fact590 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact598 : SecondCountableTopology (sp60) :=
  propLogic10 _ _ _ Shared03.fact761 Shared03.fact763 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact599 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic20 _ _ Shared03.fact771 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition600 : Nonempty (sp60) := by
  have h1318 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h1318
  have h1319 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1319
  have h1317 : Nonempty (sp60) := inferInstance
  exact h1317
private theorem fact601 : ¬(T1Space (sp42)) :=
  have _h1320 : Nonempty (sp60) := condition600
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact602 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h1323 : Nonempty (sp60) := condition600
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact603 : ¬(T2Space (sp42)) :=
  have _h1326 : Nonempty (sp60) := condition600
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact604 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic20 _ _ Shared03.fact760 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact605 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic20 _ _ Shared03.fact777 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact606 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic20 _ _ Shared03.fact769 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact607 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic20 _ _ fact93 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact608 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic20 _ _ fact95 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact609 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic20 _ _ fact97 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact610 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic20 _ _ fact99 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact611 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic6 _ _ Shared03.fact758 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact612 : CompactSpace (sp42) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact613 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic20 _ _ Shared03.fact767 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact614 : ¬(PrespectralSpace (sp42)) :=
  propLogic20 _ _ fact105 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact615 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic20 _ _ Shared03.fact754 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact616 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic20 _ _ fact108 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact617 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h1355 : Nonempty (sp60) := condition600
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact618 : ¬(Finite (sp42)) :=
  propLogic20 _ _ fact112 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact619 : ¬(Countable (sp42)) :=
  propLogic20 _ _ fact114 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact620 : FirstCountableTopology (sp42) :=
  propLogic6 _ _ Shared03.fact765 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact621 : SecondCountableTopology (sp42) :=
  propLogic6 _ _ fact598 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact622 : ¬(BaireSpace (sp42)) :=
  propLogic20 _ _ fact118 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact623 : T0Space (sp42) :=
  propLogic6 _ _ Shared03.fact775 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact624 : TopologyByExample.TDSpace (sp65) :=
  propLogic62 _ _ _ Shared01.fact367 Shared03.fact686 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact625 : ¬(T1Space (sp65)) :=
  propLogic25 _ _ _ Shared03.fact689 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact626 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic25 _ _ _ Shared03.fact1093 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact627 : ¬(T2Space (sp65)) :=
  propLogic25 _ _ _ Shared03.fact1102 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact628 : ¬(TopologyByExample.DSpace (sp65)) :=
  propLogic25 _ _ _ Shared03.fact155 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact629 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic25 _ _ _ Shared03.fact941 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact630 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic25 _ _ _ Shared03.fact942 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact631 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic17 _ _ _ Shared01.fact341 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact632 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic17 _ _ _ Shared01.fact368 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact633 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic17 _ _ _ Shared01.fact347 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact634 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic17 _ _ _ Shared01.fact346 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact635 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic17 _ _ _ Shared01.fact356 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact636 : ¬(CompactSpace (sp65)) :=
  propLogic17 _ _ _ Shared01.fact351 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact637 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic17 _ _ _ Shared01.fact345 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact638 : ¬(PrespectralSpace (sp65)) :=
  propLogic17 _ _ _ Shared01.fact352 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact639 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic5 _ _ Shared01.fact365 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact640 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic62 _ _ _ fact639 Shared02.fact324 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact641 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic17 _ _ _ Shared01.fact366 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact642 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic17 _ _ _ Shared01.fact371 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact643 : ¬(Finite (sp65)) :=
  propLogic17 _ _ _ Shared01.fact362 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact644 : ¬(Countable (sp65)) :=
  propLogic17 _ _ _ Shared01.fact359 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact645 : FirstCountableTopology (sp65) :=
  propLogic62 _ _ _ Shared01.fact364 Shared03.fact932 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact646 : SecondCountableTopology (sp65) :=
  propLogic62 _ _ _ Shared01.fact363 Shared03.fact939 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact647 : ¬(BaireSpace (sp65)) :=
  propLogic25 _ _ _ Shared03.fact664 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact648 : T0Space (sp65) :=
  propLogic62 _ _ _ Shared01.fact369 Shared03.fact198 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact649 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic71 _ _ _ Shared02.fact1123 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact650 : ¬(T1Space (sp48)) :=
  propLogic71 _ _ _ Shared00.fact617 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact651 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic71 _ _ _ Shared00.fact607 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact652 : ¬(T2Space (sp48)) :=
  propLogic71 _ _ _ Shared00.fact619 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact653 : TopologyByExample.DSpace (sp48) :=
  propLogic72 _ _ _ Shared01.fact360 Shared02.fact1098 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact654 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic71 _ _ _ Shared02.fact1130 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact655 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic71 _ _ _ Shared02.fact1121 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact656 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic70 _ _ _ Shared01.fact341 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact657 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic70 _ _ _ Shared01.fact368 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact658 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic70 _ _ _ Shared01.fact347 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact659 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic70 _ _ _ Shared01.fact346 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact660 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic70 _ _ _ Shared01.fact356 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact661 : ¬(CompactSpace (sp48)) :=
  propLogic70 _ _ _ Shared01.fact351 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact662 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic70 _ _ _ Shared01.fact345 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact663 : ¬(PrespectralSpace (sp48)) :=
  propLogic70 _ _ _ Shared01.fact352 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact664 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic72 _ _ _ fact639 Shared02.fact1064 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact665 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic70 _ _ _ Shared01.fact366 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact666 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic70 _ _ _ Shared01.fact371 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact667 : ¬(Finite (sp48)) :=
  propLogic70 _ _ _ Shared01.fact362 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact668 : ¬(Countable (sp48)) :=
  propLogic70 _ _ _ Shared01.fact359 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact669 : FirstCountableTopology (sp48) :=
  propLogic72 _ _ _ Shared01.fact364 Shared02.fact1106 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact670 : SecondCountableTopology (sp48) :=
  propLogic72 _ _ _ Shared01.fact363 Shared02.fact1119 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact671 : ¬(BaireSpace (sp48)) :=
  propLogic71 _ _ _ Shared00.fact585 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact672 : T0Space (sp48) :=
  propLogic72 _ _ _ Shared01.fact369 Shared02.fact1128 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact673 : TopologyByExample.TDSpace (sp50) :=
  propLogic62 _ _ _ Shared01.fact367 Shared02.fact511 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact674 : ¬(T1Space (sp50)) :=
  propLogic25 _ _ _ Shared02.fact514 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact675 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic25 _ _ _ Shared02.fact504 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact676 : ¬(T2Space (sp50)) :=
  propLogic25 _ _ _ Shared02.fact515 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact677 : TopologyByExample.DSpace (sp50) :=
  propLogic62 _ _ _ Shared01.fact360 Shared02.fact496 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact678 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic25 _ _ _ Shared02.fact516 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact679 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic25 _ _ _ Shared02.fact510 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact680 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic17 _ _ _ Shared01.fact341 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact681 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic17 _ _ _ Shared01.fact368 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact682 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic17 _ _ _ Shared01.fact347 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact683 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic17 _ _ _ Shared01.fact346 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact684 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic17 _ _ _ Shared01.fact356 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact685 : ¬(CompactSpace (sp50)) :=
  propLogic17 _ _ _ Shared01.fact351 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact686 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic17 _ _ _ Shared01.fact345 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact687 : ¬(PrespectralSpace (sp50)) :=
  propLogic17 _ _ _ Shared01.fact352 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact688 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic62 _ _ _ fact639 Shared02.fact489 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact689 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic17 _ _ _ Shared01.fact366 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact690 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic17 _ _ _ Shared01.fact371 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact691 : ¬(Finite (sp50)) :=
  propLogic17 _ _ _ Shared01.fact362 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact692 : ¬(Countable (sp50)) :=
  propLogic17 _ _ _ Shared01.fact359 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact693 : FirstCountableTopology (sp50) :=
  propLogic62 _ _ _ Shared01.fact364 Shared02.fact503 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact694 : SecondCountableTopology (sp50) :=
  propLogic62 _ _ _ Shared01.fact363 Shared02.fact509 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact695 : ¬(BaireSpace (sp50)) :=
  propLogic25 _ _ _ Shared02.fact485 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact696 : T0Space (sp50) :=
  propLogic62 _ _ _ Shared01.fact369 Shared02.fact513 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact697 : TopologyByExample.TDSpace (sp67) :=
  propLogic24 _ _ _ Shared01.fact367 Shared03.fact392 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact698 : T1Space (sp67) :=
  propLogic24 _ _ _ Shared01.fact357 Shared03.fact351 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact699 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact643 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact700 : ¬(T2Space (sp67)) :=
  propLogic18 _ _ _ Shared03.fact656 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact701 : TopologyByExample.DSpace (sp67) :=
  propLogic24 _ _ _ Shared01.fact360 Shared03.fact365 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact702 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact388 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact703 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact389 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact704 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic18 _ _ _ Shared03.fact626 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact705 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact648 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact706 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact629 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact707 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact628 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact708 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic23 _ _ _ Shared01.fact356 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact709 : ¬(CompactSpace (sp67)) :=
  propLogic23 _ _ _ Shared01.fact351 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact710 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic23 _ _ _ Shared01.fact345 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact711 : ¬(PrespectralSpace (sp67)) :=
  propLogic23 _ _ _ Shared01.fact352 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact712 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic24 _ _ _ fact639 Shared02.fact488 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact713 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic23 _ _ _ Shared01.fact366 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact714 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact660 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact715 : ¬(Finite (sp67)) :=
  propLogic18 _ _ _ Shared03.fact640 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact716 : ¬(Countable (sp67)) :=
  propLogic23 _ _ _ Shared01.fact359 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact717 : FirstCountableTopology (sp67) :=
  propLogic24 _ _ _ Shared01.fact364 Shared03.fact373 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact718 : SecondCountableTopology (sp67) :=
  propLogic24 _ _ _ Shared01.fact363 Shared03.fact372 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact719 : ¬(BaireSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact354 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact720 : T0Space (sp67) :=
  propLogic24 _ _ _ Shared01.fact369 Shared03.fact396 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact721 : TopologyByExample.TDSpace (sp47) :=
  propLogic6 _ _ fact624 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition722 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1567 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1567
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition723 : Nonempty (sp65) := by
  have h1568 : Nonempty TopologyByExample.NatUpperSpace := condition722
  let : Nonempty TopologyByExample.NatUpperSpace := h1568
  have h1566 : Nonempty (sp65) := inferInstance
  exact h1566
private theorem fact724 : ¬(T1Space (sp47)) :=
  have _h1569 : Nonempty (sp65) := condition723
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact725 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1572 : Nonempty (sp65) := condition723
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact726 : ¬(T2Space (sp47)) :=
  have _h1575 : Nonempty (sp65) := condition723
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact727 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic20 _ _ fact628 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact728 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic20 _ _ fact629 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact729 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic20 _ _ fact630 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact730 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic20 _ _ fact631 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact731 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic20 _ _ fact632 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact732 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic20 _ _ fact633 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact733 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic20 _ _ fact634 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact734 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic20 _ _ fact635 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact735 : CompactSpace (sp47) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact736 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic20 _ _ fact637 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact737 : ¬(PrespectralSpace (sp47)) :=
  propLogic20 _ _ fact638 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact738 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic6 _ _ fact640 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact739 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic20 _ _ fact641 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact740 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1604 : Nonempty (sp65) := condition723
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact741 : ¬(Finite (sp47)) :=
  propLogic20 _ _ fact643 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact742 : ¬(Countable (sp47)) :=
  propLogic20 _ _ fact644 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact743 : FirstCountableTopology (sp47) :=
  propLogic6 _ _ fact645 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact744 : SecondCountableTopology (sp47) :=
  propLogic6 _ _ fact646 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact745 : ¬(BaireSpace (sp47)) :=
  propLogic20 _ _ fact647 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact746 : T0Space (sp47) :=
  propLogic6 _ _ fact648 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact747 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic20 _ _ fact649 («conditional_rule.open-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition748 : Nonempty (CofiniteTopology ℕ) := by
  have h1624 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1624
  have h1623 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1624
    exact (inferInstance))
  exact h1623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition749 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1626 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition750 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h1625 : Nonempty (CofiniteTopology ℕ) := condition748
  let : Nonempty (CofiniteTopology ℕ) := h1625
  have h1627 : Nonempty TopologyByExample.NatTopScottSpace := condition749
  let : Nonempty TopologyByExample.NatTopScottSpace := h1627
  have h1622 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h1622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition751 : Nonempty (sp48) := by
  have h1628 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition750
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1628
  have h1621 : Nonempty (sp48) := inferInstance
  exact h1621
private theorem fact752 : ¬(T1Space (sp23)) :=
  have _h1629 : Nonempty (sp48) := condition751
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp48)))
private theorem fact753 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h1632 : Nonempty (sp48) := condition751
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp48)))
private theorem fact754 : ¬(T2Space (sp23)) :=
  have _h1635 : Nonempty (sp48) := condition751
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp48)))
private theorem fact755 : TopologyByExample.DSpace (sp23) :=
  propLogic6 _ _ fact653 («conditional_rule.open-extension-d-space» (X := (sp48)))
private theorem fact756 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic20 _ _ fact654 («conditional_rule.open-extension-well-filtered» (X := (sp48)))
private theorem fact757 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic20 _ _ fact655 («conditional_rule.open-extension-sober» (X := (sp48)))
private theorem fact758 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic20 _ _ fact656 («conditional_rule.open-extension-alexandrov» (X := (sp48)))
private theorem fact759 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic20 _ _ fact657 («conditional_rule.open-extension-scott» (X := (sp48)))
private theorem fact760 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic20 _ _ fact658 («conditional_rule.open-extension-b-space» (X := (sp48)))
private theorem fact761 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic20 _ _ fact659 («conditional_rule.open-extension-c-space» (X := (sp48)))
private theorem fact762 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic20 _ _ fact660 («conditional_rule.open-extension-core-compact» (X := (sp48)))
private theorem fact763 : CompactSpace (sp23) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp48)))
private theorem fact764 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic20 _ _ fact662 («conditional_rule.open-extension-locally-compact» (X := (sp48)))
private theorem fact765 : ¬(PrespectralSpace (sp23)) :=
  propLogic20 _ _ fact663 («conditional_rule.open-extension-compact-open-basis» (X := (sp48)))
private theorem fact766 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic6 _ _ fact664 («conditional_rule.open-extension-coherent» (X := (sp48)))
private theorem fact767 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic20 _ _ fact665 («conditional_rule.open-extension-noetherian» (X := (sp48)))
private theorem fact768 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h1664 : Nonempty (sp48) := condition751
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact769 : ¬(Finite (sp23)) :=
  propLogic20 _ _ fact667 («conditional_rule.open-extension-finite» (X := (sp48)))
private theorem fact770 : ¬(Countable (sp23)) :=
  propLogic20 _ _ fact668 («conditional_rule.open-extension-countable» (X := (sp48)))
private theorem fact771 : FirstCountableTopology (sp23) :=
  propLogic6 _ _ fact669 («conditional_rule.open-extension-first-countable» (X := (sp48)))
private theorem fact772 : SecondCountableTopology (sp23) :=
  propLogic6 _ _ fact670 («conditional_rule.open-extension-second-countable» (X := (sp48)))
private theorem fact773 : ¬(BaireSpace (sp23)) :=
  propLogic20 _ _ fact671 («conditional_rule.open-extension-baire» (X := (sp48)))
private theorem fact774 : T0Space (sp23) :=
  propLogic6 _ _ fact672 («conditional_rule.open-extension-t0» (X := (sp48)))
private theorem fact775 : TopologyByExample.TDSpace (sp51) :=
  propLogic6 _ _ fact697 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition776 : Nonempty (sp67) := by
  have h1682 : Nonempty (CofiniteTopology ℕ) := condition748
  let : Nonempty (CofiniteTopology ℕ) := h1682
  have h1681 : Nonempty (sp67) := inferInstance
  exact h1681
private theorem fact777 : ¬(T1Space (sp51)) :=
  have _h1683 : Nonempty (sp67) := condition776
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact778 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1686 : Nonempty (sp67) := condition776
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact779 : ¬(T2Space (sp51)) :=
  have _h1689 : Nonempty (sp67) := condition776
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact780 : TopologyByExample.DSpace (sp51) :=
  propLogic6 _ _ fact701 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact781 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic20 _ _ fact702 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact782 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic20 _ _ fact703 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact783 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic20 _ _ fact704 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact784 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic20 _ _ fact705 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact785 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic20 _ _ fact706 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact786 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic20 _ _ fact707 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact787 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic20 _ _ fact708 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact788 : CompactSpace (sp51) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact789 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic20 _ _ fact710 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact790 : ¬(PrespectralSpace (sp51)) :=
  propLogic20 _ _ fact711 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact791 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic6 _ _ fact712 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact792 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic20 _ _ fact713 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact793 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1718 : Nonempty (sp67) := condition776
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact794 : ¬(Finite (sp51)) :=
  propLogic20 _ _ fact715 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact795 : ¬(Countable (sp51)) :=
  propLogic20 _ _ fact716 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact796 : FirstCountableTopology (sp51) :=
  propLogic6 _ _ fact717 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact797 : SecondCountableTopology (sp51) :=
  propLogic6 _ _ fact718 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact798 : ¬(BaireSpace (sp51)) :=
  propLogic20 _ _ fact719 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact799 : T0Space (sp51) :=
  propLogic6 _ _ fact720 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact800 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic20 _ _ fact2 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact801 : ¬(T1Space (sp39)) :=
  have _h1735 : Nonempty (sp61) := condition122
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact802 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h1738 : Nonempty (sp61) := condition122
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact803 : ¬(T2Space (sp39)) :=
  have _h1741 : Nonempty (sp61) := condition122
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact804 : TopologyByExample.DSpace (sp39) :=
  propLogic6 _ _ fact6 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact805 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic20 _ _ fact7 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact806 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic20 _ _ fact8 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact807 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic19 _ _ fact9 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact808 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic29 _ _ _ fact10 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact809 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic20 _ _ fact11 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact810 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic20 _ _ fact12 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact811 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic20 _ _ fact13 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact812 : ¬(CompactSpace (sp39)) :=
  propLogic20 _ _ fact14 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact813 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic20 _ _ fact15 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact814 : ¬(PrespectralSpace (sp39)) :=
  propLogic20 _ _ fact16 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact815 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic20 _ _ fact17 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact816 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic20 _ _ fact18 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact817 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h1770 : Nonempty (sp61) := condition122
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact818 : ¬(Finite (sp39)) :=
  propLogic20 _ _ fact20 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact819 : ¬(Countable (sp39)) :=
  propLogic20 _ _ fact21 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact820 : ¬(FirstCountableTopology (sp39)) :=
  propLogic20 _ _ fact22 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact821 : ¬(SecondCountableTopology (sp39)) :=
  propLogic20 _ _ fact23 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact822 : BaireSpace (sp39) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact823 : T0Space (sp39) :=
  propLogic6 _ _ fact25 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact824 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic20 _ _ fact58 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact825 : ¬(T1Space (sp18)) :=
  have _h1787 : Nonempty (sp44) := condition173
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact826 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1790 : Nonempty (sp44) := condition173
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact827 : ¬(T2Space (sp18)) :=
  have _h1793 : Nonempty (sp44) := condition173
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact828 : TopologyByExample.DSpace (sp18) :=
  propLogic6 _ _ fact62 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact829 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic20 _ _ fact63 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact830 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic20 _ _ fact64 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact831 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic19 _ _ fact65 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact832 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic118 _ _ _ fact66 fact62 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact833 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic20 _ _ fact67 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact834 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic20 _ _ fact68 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact835 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic20 _ _ fact69 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact836 : ¬(CompactSpace (sp18)) :=
  propLogic20 _ _ fact70 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact837 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic20 _ _ fact71 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact838 : ¬(PrespectralSpace (sp18)) :=
  propLogic20 _ _ fact72 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact839 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic20 _ _ fact73 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact840 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic20 _ _ fact74 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact841 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1822 : Nonempty (sp44) := condition173
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact842 : ¬(Finite (sp18)) :=
  propLogic20 _ _ fact76 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact843 : ¬(Countable (sp18)) :=
  propLogic20 _ _ fact77 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact844 : ¬(FirstCountableTopology (sp18)) :=
  propLogic20 _ _ fact78 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact845 : ¬(SecondCountableTopology (sp18)) :=
  propLogic20 _ _ fact79 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact846 : BaireSpace (sp18) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact847 : T0Space (sp18) :=
  propLogic6 _ _ fact81 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact848 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic20 _ _ fact82 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact849 : ¬(T1Space (sp10)) :=
  have _h1839 : Nonempty (sp33) := condition199
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact850 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1842 : Nonempty (sp33) := condition199
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact851 : ¬(T2Space (sp10)) :=
  have _h1845 : Nonempty (sp33) := condition199
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact852 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic20 _ _ fact90 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact853 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic20 _ _ fact91 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact854 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic20 _ _ fact92 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact855 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic19 _ _ fact94 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact856 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic29 _ _ _ fact96 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact857 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic20 _ _ fact98 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact858 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic20 _ _ fact100 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact859 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic6 _ _ fact101 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact860 : ¬(CompactSpace (sp10)) :=
  propLogic20 _ _ fact103 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact861 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic20 _ _ fact104 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact862 : ¬(PrespectralSpace (sp10)) :=
  propLogic20 _ _ fact106 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact863 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic20 _ _ fact107 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact864 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic20 _ _ fact109 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact865 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1874 : Nonempty (sp33) := condition199
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact866 : ¬(Finite (sp10)) :=
  propLogic20 _ _ fact113 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact867 : ¬(Countable (sp10)) :=
  propLogic20 _ _ fact115 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact868 : ¬(FirstCountableTopology (sp10)) :=
  propLogic20 _ _ fact116 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact869 : ¬(SecondCountableTopology (sp10)) :=
  propLogic20 _ _ fact117 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact870 : BaireSpace (sp10) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact871 : T0Space (sp10) :=
  propLogic6 _ _ fact120 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact872 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic41 _ _ fact121 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact873 : ¬(T1Space (sp16)) :=
  propLogic1 _ _ fact872 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp16)))
private theorem fact874 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic41 _ _ fact137 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact875 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic1 _ _ fact874 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp16)))
private theorem fact876 : TopologyByExample.PathPreconnectedSpace (sp16) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp43)))
private theorem fact877 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp43)) :=
  have _h1901 : Nonempty (sp61) := condition122
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp61)))
private theorem fact878 : ¬(TopologyByExample.ArcConnectedSpace (sp16)) :=
  propLogic26 _ _ fact877 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp43)))
private theorem fact879 : ¬(T2Space (sp16)) :=
  propLogic34 _ _ _ fact876 fact878 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp16)))
private theorem fact880 : TopologyByExample.DSpace (sp16) :=
  propLogic42 _ _ fact126 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact881 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic41 _ _ fact127 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact882 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic41 _ _ fact128 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact883 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic26 _ _ fact129 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact884 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic97 _ _ _ fact130 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact885 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic41 _ _ fact131 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact886 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic41 _ _ fact132 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact887 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic41 _ _ fact133 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact888 : CompactSpace (sp16) :=
  propLogic42 _ _ fact134 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact889 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic41 _ _ fact135 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact890 : ¬(PrespectralSpace (sp16)) :=
  propLogic41 _ _ fact136 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact891 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic41 _ _ fact138 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact892 : LocallyPathConnectedSpace (sp16) :=
  propLogic21 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp43)))
private theorem fact893 : LocallyConnectedSpace (sp16) :=
  propLogic5 _ _ fact892 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp16)))
private theorem fact894 : CountablyCompactSpace (sp43) :=
  propLogic21 _ («conditional_rule.open-extension-countably-compact» (X := (sp61)))
private theorem fact895 : CountablyCompactSpace (sp16) :=
  propLogic42 _ _ fact894 («conditional_rule.closed-extension-countably-compact» (X := (sp43)))
private theorem fact896 : ¬(FirstCountableTopology (sp16)) :=
  propLogic41 _ _ fact142 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact897 : ¬(PerfectlyNormalSpace (sp16)) :=
  propLogic32 _ _ _ fact895 fact896 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp16)))
private theorem fact898 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic32 _ _ _ fact893 fact897 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp16)))
private theorem fact899 : ¬(Finite (sp16)) :=
  propLogic41 _ _ fact140 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact900 : ¬(Countable (sp16)) :=
  propLogic41 _ _ fact141 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact901 : ¬(SecondCountableTopology (sp16)) :=
  propLogic41 _ _ fact143 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact902 : BaireSpace (sp16) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact903 : T0Space (sp16) :=
  propLogic42 _ _ fact145 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact904 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic41 _ _ fact172 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact905 : ¬(T1Space (sp3)) :=
  propLogic1 _ _ fact904 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact906 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic41 _ _ fact188 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact907 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic1 _ _ fact906 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp3)))
private theorem fact908 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp20)))
private theorem fact909 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp20)) :=
  have _h1966 : Nonempty (sp44) := condition173
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp44)))
private theorem fact910 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic26 _ _ fact909 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp20)))
private theorem fact911 : ¬(T2Space (sp3)) :=
  propLogic34 _ _ _ fact908 fact910 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact912 : TopologyByExample.DSpace (sp3) :=
  propLogic42 _ _ fact177 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact913 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic41 _ _ fact178 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact914 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic41 _ _ fact179 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact915 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic26 _ _ fact180 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact916 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic74 _ _ _ fact181 fact177 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact917 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic41 _ _ fact182 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact918 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic41 _ _ fact183 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact919 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic41 _ _ fact184 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact920 : CompactSpace (sp3) :=
  propLogic42 _ _ fact185 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact921 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic41 _ _ fact186 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact922 : ¬(PrespectralSpace (sp3)) :=
  propLogic41 _ _ fact187 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact923 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic41 _ _ fact189 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact924 : LocallyPathConnectedSpace (sp3) :=
  propLogic21 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp20)))
private theorem fact925 : LocallyConnectedSpace (sp3) :=
  propLogic5 _ _ fact924 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact926 : CountablyCompactSpace (sp20) :=
  propLogic21 _ («conditional_rule.open-extension-countably-compact» (X := (sp44)))
private theorem fact927 : CountablyCompactSpace (sp3) :=
  propLogic42 _ _ fact926 («conditional_rule.closed-extension-countably-compact» (X := (sp20)))
private theorem fact928 : ¬(FirstCountableTopology (sp3)) :=
  propLogic41 _ _ fact193 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact929 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic32 _ _ _ fact927 fact928 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact930 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic32 _ _ _ fact925 fact929 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact931 : ¬(Finite (sp3)) :=
  propLogic41 _ _ fact191 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact932 : ¬(Countable (sp3)) :=
  propLogic41 _ _ fact192 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact933 : ¬(SecondCountableTopology (sp3)) :=
  propLogic41 _ _ fact194 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact934 : BaireSpace (sp3) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact935 : T0Space (sp3) :=
  propLogic42 _ _ fact196 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact936 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic41 _ _ fact197 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact937 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic41 _ _ fact203 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact938 : ¬(T1Space (sp1)) :=
  propLogic1 _ _ fact937 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact939 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic41 _ _ fact214 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact940 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic1 _ _ fact939 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact941 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact942 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2033 : Nonempty (sp33) := condition199
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp33)))
private theorem fact943 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic26 _ _ fact942 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact944 : ¬(T2Space (sp1)) :=
  propLogic34 _ _ _ fact941 fact943 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact945 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic41 _ _ fact204 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact946 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic41 _ _ fact205 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact947 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic26 _ _ fact206 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact948 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic97 _ _ _ fact207 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact949 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic41 _ _ fact208 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact950 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic41 _ _ fact209 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact951 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic42 _ _ fact210 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact952 : CompactSpace (sp1) :=
  propLogic42 _ _ fact211 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact953 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic41 _ _ fact212 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact954 : ¬(PrespectralSpace (sp1)) :=
  propLogic41 _ _ fact213 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact955 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic41 _ _ fact215 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact956 : LocallyPathConnectedSpace (sp1) :=
  propLogic21 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp14)))
private theorem fact957 : LocallyConnectedSpace (sp1) :=
  propLogic5 _ _ fact956 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact958 : CountablyCompactSpace (sp14) :=
  propLogic21 _ («conditional_rule.open-extension-countably-compact» (X := (sp33)))
private theorem fact959 : CountablyCompactSpace (sp1) :=
  propLogic42 _ _ fact958 («conditional_rule.closed-extension-countably-compact» (X := (sp14)))
private theorem fact960 : ¬(FirstCountableTopology (sp1)) :=
  propLogic41 _ _ fact219 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact961 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic32 _ _ _ fact959 fact960 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact962 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic32 _ _ _ fact957 fact961 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact963 : ¬(Finite (sp1)) :=
  propLogic41 _ _ fact217 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact964 : ¬(Countable (sp1)) :=
  propLogic41 _ _ fact218 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact965 : ¬(SecondCountableTopology (sp1)) :=
  propLogic41 _ _ fact220 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact966 : BaireSpace (sp1) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact967 : T0Space (sp1) :=
  propLogic42 _ _ fact222 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact968 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic20 _ _ fact247 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact969 : ¬(T1Space (sp13)) :=
  have _h2086 : Nonempty (sp37) := condition323
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact970 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2089 : Nonempty (sp37) := condition323
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact971 : ¬(T2Space (sp13)) :=
  have _h2092 : Nonempty (sp37) := condition323
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact972 : TopologyByExample.DSpace (sp13) :=
  propLogic6 _ _ fact251 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact973 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic20 _ _ fact252 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact974 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic20 _ _ fact253 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact975 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic19 _ _ fact254 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact976 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic118 _ _ _ fact255 fact251 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact977 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic20 _ _ fact256 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact978 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic20 _ _ fact257 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact979 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic20 _ _ fact258 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact980 : ¬(CompactSpace (sp13)) :=
  propLogic20 _ _ fact259 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact981 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic20 _ _ fact260 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact982 : ¬(PrespectralSpace (sp13)) :=
  propLogic20 _ _ fact261 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact983 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic6 _ _ fact262 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact984 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic20 _ _ fact263 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact985 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2121 : Nonempty (sp37) := condition323
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact986 : ¬(Finite (sp13)) :=
  propLogic20 _ _ fact265 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact987 : ¬(Countable (sp13)) :=
  propLogic20 _ _ fact266 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact988 : ¬(FirstCountableTopology (sp13)) :=
  propLogic20 _ _ fact267 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact989 : ¬(SecondCountableTopology (sp13)) :=
  propLogic20 _ _ fact268 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact990 : BaireSpace (sp13) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact991 : T0Space (sp13) :=
  propLogic6 _ _ fact270 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact992 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic20 _ _ fact271 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact993 : ¬(T1Space (sp31)) :=
  have _h2138 : Nonempty (sp57) := condition348
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp57)))
private theorem fact994 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2141 : Nonempty (sp57) := condition348
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp57)))
private theorem fact995 : ¬(T2Space (sp31)) :=
  have _h2144 : Nonempty (sp57) := condition348
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp57)))
private theorem fact996 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic20 _ _ fact275 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact997 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic20 _ _ fact276 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact998 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic20 _ _ fact277 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact999 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic19 _ _ fact278 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1000 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic29 _ _ _ fact279 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1001 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic20 _ _ fact280 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1002 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic20 _ _ fact281 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1003 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic6 _ _ fact282 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1004 : ¬(CompactSpace (sp31)) :=
  propLogic20 _ _ fact283 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1005 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic20 _ _ fact284 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1006 : ¬(PrespectralSpace (sp31)) :=
  propLogic20 _ _ fact285 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1007 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic6 _ _ fact286 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1008 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic20 _ _ fact287 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1009 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2173 : Nonempty (sp57) := condition348
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1010 : ¬(Finite (sp31)) :=
  propLogic20 _ _ fact289 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1011 : ¬(Countable (sp31)) :=
  propLogic20 _ _ fact290 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1012 : ¬(FirstCountableTopology (sp31)) :=
  propLogic20 _ _ fact291 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1013 : ¬(SecondCountableTopology (sp31)) :=
  propLogic20 _ _ fact292 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1014 : BaireSpace (sp31) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1015 : T0Space (sp31) :=
  propLogic6 _ _ fact294 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact1016 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic41 _ _ fact320 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact1017 : ¬(T1Space (sp2)) :=
  propLogic1 _ _ fact1016 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1018 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic41 _ _ fact328 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1019 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic3 _ _ fact1018 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1020 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp17)))
private theorem fact1021 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp17)) :=
  have _h2200 : Nonempty (sp37) := condition323
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp37)))
private theorem fact1022 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic26 _ _ fact1021 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp17)))
private theorem fact1023 : ¬(T2Space (sp2)) :=
  propLogic34 _ _ _ fact1020 fact1022 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1024 : TopologyByExample.DSpace (sp2) :=
  propLogic42 _ _ fact327 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1025 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic41 _ _ fact329 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1026 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic26 _ _ fact330 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1027 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic74 _ _ _ fact331 fact327 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1028 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic41 _ _ fact332 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1029 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic41 _ _ fact333 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1030 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic41 _ _ fact334 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1031 : CompactSpace (sp2) :=
  propLogic42 _ _ fact335 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1032 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic41 _ _ fact336 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1033 : ¬(PrespectralSpace (sp2)) :=
  propLogic41 _ _ fact337 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1034 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic42 _ _ fact338 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1035 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic41 _ _ fact339 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1036 : LocallyPathConnectedSpace (sp2) :=
  propLogic21 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp17)))
private theorem fact1037 : LocallyConnectedSpace (sp2) :=
  propLogic5 _ _ fact1036 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact1038 : CountablyCompactSpace (sp17) :=
  propLogic21 _ («conditional_rule.open-extension-countably-compact» (X := (sp37)))
private theorem fact1039 : CountablyCompactSpace (sp2) :=
  propLogic42 _ _ fact1038 («conditional_rule.closed-extension-countably-compact» (X := (sp17)))
private theorem fact1040 : ¬(FirstCountableTopology (sp2)) :=
  propLogic41 _ _ fact343 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1041 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic32 _ _ _ fact1039 fact1040 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp2)))
private theorem fact1042 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic32 _ _ _ fact1037 fact1041 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp2)))
private theorem fact1043 : ¬(Finite (sp2)) :=
  propLogic41 _ _ fact341 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1044 : ¬(Countable (sp2)) :=
  propLogic41 _ _ fact342 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1045 : ¬(SecondCountableTopology (sp2)) :=
  propLogic41 _ _ fact344 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1046 : BaireSpace (sp2) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1047 : T0Space (sp2) :=
  propLogic42 _ _ fact346 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1048 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic41 _ _ fact347 («conditional_rule.closed-extension-t-d» (X := (sp36)))
private theorem fact1049 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic41 _ _ fact352 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1050 : ¬(T1Space (sp12)) :=
  propLogic1 _ _ fact1049 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp12)))
private theorem fact1051 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic41 _ _ fact353 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1052 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic3 _ _ fact1051 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp12)))
private theorem fact1053 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp36)))
private theorem fact1054 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp36)) :=
  have _h2267 : Nonempty (sp57) := condition348
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp57)))
private theorem fact1055 : ¬(TopologyByExample.ArcConnectedSpace (sp12)) :=
  propLogic26 _ _ fact1054 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp36)))
private theorem fact1056 : ¬(T2Space (sp12)) :=
  propLogic34 _ _ _ fact1053 fact1055 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp12)))
private theorem fact1057 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic41 _ _ fact354 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1058 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic26 _ _ fact355 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1059 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic97 _ _ _ fact356 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1060 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic41 _ _ fact357 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1061 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic41 _ _ fact358 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1062 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic42 _ _ fact359 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1063 : CompactSpace (sp12) :=
  propLogic42 _ _ fact360 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1064 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic41 _ _ fact361 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1065 : ¬(PrespectralSpace (sp12)) :=
  propLogic41 _ _ fact362 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1066 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic42 _ _ fact363 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1067 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic41 _ _ fact364 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1068 : LocallyPathConnectedSpace (sp12) :=
  propLogic21 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp36)))
private theorem fact1069 : LocallyConnectedSpace (sp12) :=
  propLogic5 _ _ fact1068 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp12)))
private theorem fact1070 : CountablyCompactSpace (sp36) :=
  propLogic21 _ («conditional_rule.open-extension-countably-compact» (X := (sp57)))
private theorem fact1071 : CountablyCompactSpace (sp12) :=
  propLogic42 _ _ fact1070 («conditional_rule.closed-extension-countably-compact» (X := (sp36)))
private theorem fact1072 : ¬(FirstCountableTopology (sp12)) :=
  propLogic41 _ _ fact368 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1073 : ¬(PerfectlyNormalSpace (sp12)) :=
  propLogic32 _ _ _ fact1071 fact1072 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp12)))
private theorem fact1074 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic32 _ _ _ fact1069 fact1073 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp12)))
private theorem fact1075 : ¬(Finite (sp12)) :=
  propLogic41 _ _ fact366 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1076 : ¬(Countable (sp12)) :=
  propLogic41 _ _ fact367 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1077 : ¬(SecondCountableTopology (sp12)) :=
  propLogic41 _ _ fact369 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1078 : BaireSpace (sp12) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1079 : T0Space (sp12) :=
  propLogic42 _ _ fact371 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1080 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic18 _ _ _ Shared02.fact35 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1081 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic71 _ _ _ fact1080 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1082 : ¬(T1Space (sp5)) :=
  propLogic70 _ _ _ Shared03.fact489 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1083 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic70 _ _ _ Shared03.fact479 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1084 : ¬(T2Space (sp5)) :=
  propLogic70 _ _ _ Shared03.fact490 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1085 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic23 _ _ _ Shared03.fact701 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1086 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic71 _ _ _ fact1085 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1087 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic18 _ _ _ Shared02.fact40 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1088 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic71 _ _ _ fact1087 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1089 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic18 _ _ _ Shared02.fact33 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1090 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic71 _ _ _ fact1089 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1091 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic18 _ _ _ Shared02.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1092 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic71 _ _ _ fact1091 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1093 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic24 _ _ _ Shared03.fact1041 Shared02.fact29 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1094 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic72 _ _ _ Shared03.fact484 fact1093 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1095 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic18 _ _ _ Shared02.fact7 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1096 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic71 _ _ _ fact1095 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1097 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic18 _ _ _ Shared02.fact9 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1098 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic71 _ _ _ fact1097 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1099 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic18 _ _ _ Shared02.fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1100 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic71 _ _ _ fact1099 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1101 : ¬(CompactSpace (sp26)) :=
  propLogic18 _ _ _ Shared02.fact13 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1102 : ¬(CompactSpace (sp5)) :=
  propLogic71 _ _ _ fact1101 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1103 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic18 _ _ _ Shared02.fact24 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1104 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic71 _ _ _ fact1103 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1105 : ¬(PrespectralSpace (sp26)) :=
  propLogic18 _ _ _ Shared02.fact17 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1106 : ¬(PrespectralSpace (sp5)) :=
  propLogic71 _ _ _ fact1105 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1107 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic70 _ _ _ Shared03.fact468 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1108 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic70 _ _ _ Shared03.fact481 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1109 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic70 _ _ _ Shared03.fact492 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1110 : ¬(Finite (sp5)) :=
  propLogic70 _ _ _ Shared03.fact476 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1111 : Countable (sp58) :=
  propLogic42 _ _ Shared02.fact3 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1112 : Countable (sp26) :=
  propLogic24 _ _ _ Shared03.fact707 fact1111 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1113 : Countable (sp5) :=
  propLogic72 _ _ _ Shared03.fact474 fact1112 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1114 : ¬(FirstCountableTopology (sp26)) :=
  propLogic18 _ _ _ Shared02.fact21 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1115 : ¬(FirstCountableTopology (sp5)) :=
  propLogic71 _ _ _ fact1114 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1116 : ¬(SecondCountableTopology (sp26)) :=
  propLogic18 _ _ _ Shared02.fact30 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1117 : ¬(SecondCountableTopology (sp5)) :=
  propLogic71 _ _ _ fact1116 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1118 : BaireSpace (sp26) :=
  propLogic24 _ _ _ Shared03.fact697 Shared02.fact8 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1119 : BaireSpace (sp5) :=
  propLogic72 _ _ _ Shared03.fact466 fact1118 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1120 : T0Space (sp26) :=
  propLogic24 _ _ _ Shared03.fact710 Shared02.fact37 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1121 : T0Space (sp5) :=
  propLogic72 _ _ _ Shared03.fact487 fact1120 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1122 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic20 _ _ fact396 («conditional_rule.closed-extension-t-d» (X := (sp56)))
private theorem fact1123 : ¬(T1Space (sp30)) :=
  have _h2404 : Nonempty (sp56) := condition438
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact1124 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h2407 : Nonempty (sp56) := condition438
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact1125 : ¬(T2Space (sp30)) :=
  have _h2410 : Nonempty (sp56) := condition438
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact1126 : TopologyByExample.DSpace (sp30) :=
  propLogic6 _ _ fact400 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact1127 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic20 _ _ fact401 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact1128 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic20 _ _ fact402 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact1129 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic19 _ _ fact403 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact1130 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic118 _ _ _ fact34 fact400 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact1131 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic20 _ _ fact404 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact1132 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic20 _ _ fact37 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact1133 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic20 _ _ fact39 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact1134 : ¬(CompactSpace (sp30)) :=
  propLogic20 _ _ fact405 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact1135 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic20 _ _ fact42 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact1136 : ¬(PrespectralSpace (sp30)) :=
  propLogic20 _ _ fact406 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact1137 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic20 _ _ fact45 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact1138 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic20 _ _ fact407 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact1139 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h2439 : Nonempty (sp56) := condition438
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1140 : ¬(Finite (sp30)) :=
  propLogic20 _ _ fact409 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact1141 : Countable (sp30) :=
  propLogic6 _ _ fact410 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact1142 : ¬(FirstCountableTopology (sp30)) :=
  propLogic20 _ _ fact51 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact1143 : ¬(SecondCountableTopology (sp30)) :=
  propLogic20 _ _ fact53 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact1144 : BaireSpace (sp30) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact1145 : T0Space (sp30) :=
  propLogic6 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact1146 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic20 _ _ fact1081 («conditional_rule.open-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1147 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2457 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1148 : Nonempty (sp5) := by
  have h2458 : Nonempty TopologyByExample.PosetTwoZeros := condition1147
  let : Nonempty TopologyByExample.PosetTwoZeros := h2458
  have h2456 : Nonempty (sp5) := inferInstance
  exact h2456
private theorem fact1149 : ¬(T1Space (sp0)) :=
  have _h2459 : Nonempty (sp5) := condition1148
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp5)))
private theorem fact1150 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2462 : Nonempty (sp5) := condition1148
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp5)))
private theorem fact1151 : ¬(T2Space (sp0)) :=
  have _h2465 : Nonempty (sp5) := condition1148
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp5)))
private theorem fact1152 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic20 _ _ fact1086 («conditional_rule.open-extension-d-space» (X := (sp5)))
private theorem fact1153 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic20 _ _ fact1088 («conditional_rule.open-extension-well-filtered» (X := (sp5)))
private theorem fact1154 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic20 _ _ fact1090 («conditional_rule.open-extension-sober» (X := (sp5)))
private theorem fact1155 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic20 _ _ fact1092 («conditional_rule.open-extension-alexandrov» (X := (sp5)))
private theorem fact1156 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic6 _ _ fact1094 («conditional_rule.open-extension-scott» (X := (sp5)))
private theorem fact1157 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic20 _ _ fact1096 («conditional_rule.open-extension-b-space» (X := (sp5)))
private theorem fact1158 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic20 _ _ fact1098 («conditional_rule.open-extension-c-space» (X := (sp5)))
private theorem fact1159 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic20 _ _ fact1100 («conditional_rule.open-extension-core-compact» (X := (sp5)))
private theorem fact1160 : CompactSpace (sp0) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp5)))
private theorem fact1161 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic20 _ _ fact1104 («conditional_rule.open-extension-locally-compact» (X := (sp5)))
private theorem fact1162 : ¬(PrespectralSpace (sp0)) :=
  propLogic20 _ _ fact1106 («conditional_rule.open-extension-compact-open-basis» (X := (sp5)))
private theorem fact1163 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic20 _ _ fact1107 («conditional_rule.open-extension-coherent» (X := (sp5)))
private theorem fact1164 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic20 _ _ fact1108 («conditional_rule.open-extension-noetherian» (X := (sp5)))
private theorem fact1165 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2494 : Nonempty (sp5) := condition1148
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact1166 : ¬(Finite (sp0)) :=
  propLogic20 _ _ fact1110 («conditional_rule.open-extension-finite» (X := (sp5)))
private theorem fact1167 : Countable (sp0) :=
  propLogic6 _ _ fact1113 («conditional_rule.open-extension-countable» (X := (sp5)))
private theorem fact1168 : ¬(FirstCountableTopology (sp0)) :=
  propLogic20 _ _ fact1115 («conditional_rule.open-extension-first-countable» (X := (sp5)))
private theorem fact1169 : ¬(SecondCountableTopology (sp0)) :=
  propLogic20 _ _ fact1117 («conditional_rule.open-extension-second-countable» (X := (sp5)))
private theorem fact1170 : BaireSpace (sp0) :=
  propLogic6 _ _ fact1119 («conditional_rule.open-extension-baire» (X := (sp5)))
private theorem fact1171 : T0Space (sp0) :=
  propLogic6 _ _ fact1121 («conditional_rule.open-extension-t0» (X := (sp5)))
private theorem fact1172 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic41 _ _ fact437 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1173 : ¬(T1Space (sp11)) :=
  propLogic1 _ _ fact1172 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1174 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic41 _ _ fact453 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1175 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic1 _ _ fact1174 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp11)))
private theorem fact1176 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1177 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have _h2521 : Nonempty (sp56) := condition438
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp56)))
private theorem fact1178 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic26 _ _ fact1177 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1179 : ¬(T2Space (sp11)) :=
  propLogic34 _ _ _ fact1176 fact1178 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1180 : TopologyByExample.DSpace (sp11) :=
  propLogic42 _ _ fact442 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1181 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic41 _ _ fact443 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1182 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic41 _ _ fact444 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1183 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic26 _ _ fact445 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1184 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic74 _ _ _ fact446 fact442 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1185 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic41 _ _ fact447 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1186 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic41 _ _ fact448 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1187 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic41 _ _ fact449 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1188 : CompactSpace (sp11) :=
  propLogic42 _ _ fact450 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1189 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic41 _ _ fact451 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1190 : ¬(PrespectralSpace (sp11)) :=
  propLogic41 _ _ fact452 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1191 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic41 _ _ fact454 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1192 : LocallyPathConnectedSpace (sp11) :=
  propLogic21 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp35)))
private theorem fact1193 : LocallyConnectedSpace (sp11) :=
  propLogic5 _ _ fact1192 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1194 : CountablyCompactSpace (sp35) :=
  propLogic21 _ («conditional_rule.open-extension-countably-compact» (X := (sp56)))
private theorem fact1195 : CountablyCompactSpace (sp11) :=
  propLogic42 _ _ fact1194 («conditional_rule.closed-extension-countably-compact» (X := (sp35)))
private theorem fact1196 : ¬(FirstCountableTopology (sp11)) :=
  propLogic41 _ _ fact458 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1197 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic32 _ _ _ fact1195 fact1196 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact1198 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic32 _ _ _ fact1193 fact1197 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact1199 : ¬(Finite (sp11)) :=
  propLogic41 _ _ fact456 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1200 : Countable (sp11) :=
  propLogic42 _ _ fact457 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1201 : ¬(SecondCountableTopology (sp11)) :=
  propLogic41 _ _ fact459 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1202 : BaireSpace (sp11) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1203 : T0Space (sp11) :=
  propLogic42 _ _ fact461 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1204 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic20 _ _ fact462 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1205 : ¬(T1Space (sp52)) :=
  have _h2576 : Nonempty (sp68) := condition512
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1206 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h2579 : Nonempty (sp68) := condition512
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1207 : ¬(T2Space (sp52)) :=
  have _h2582 : Nonempty (sp68) := condition512
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1208 : TopologyByExample.DSpace (sp52) :=
  propLogic6 _ _ fact466 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1209 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic20 _ _ fact467 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1210 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic20 _ _ fact468 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1211 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic19 _ _ fact469 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1212 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic29 _ _ _ fact470 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1213 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic20 _ _ fact471 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1214 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic20 _ _ fact472 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1215 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic20 _ _ fact473 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1216 : ¬(CompactSpace (sp52)) :=
  propLogic20 _ _ fact474 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1217 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic20 _ _ fact475 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1218 : ¬(PrespectralSpace (sp52)) :=
  propLogic20 _ _ fact476 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1219 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic6 _ _ fact477 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1220 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic20 _ _ fact478 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1221 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2611 : Nonempty (sp68) := condition512
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1222 : ¬(Finite (sp52)) :=
  propLogic20 _ _ fact480 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1223 : Countable (sp52) :=
  propLogic6 _ _ fact481 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1224 : ¬(FirstCountableTopology (sp52)) :=
  propLogic20 _ _ fact482 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1225 : ¬(SecondCountableTopology (sp52)) :=
  propLogic20 _ _ fact483 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1226 : BaireSpace (sp52) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1227 : T0Space (sp52) :=
  propLogic6 _ _ fact485 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1228 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
private theorem fact1229 : T2Space TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1228 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1230 : T1Space TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1229 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1231 : TopologyByExample.TDSpace TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1230 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1232 : TopologyByExample.TDSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact53 fact1231 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1233 : T1Space (sp63) :=
  propLogic62 _ _ _ Shared03.fact49 fact1230 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1234 : TopologyByExample.KCSpace TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1229 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1235 : TopologyByExample.KCSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact39 fact1234 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1236 : T2Space (sp63) :=
  propLogic62 _ _ _ Shared03.fact38 fact1229 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1237 : TopologyByExample.DSpace TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1230 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1238 : TopologyByExample.DSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact50 fact1237 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1239 : TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1234 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1240 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact55 fact1239 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1241 : TopologyByExample.SoberSpace TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1229 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1242 : TopologyByExample.SoberSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact47 fact1241 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1243 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic17 _ _ _ Shared03.fact28 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1244 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact54 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1245 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact32 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1246 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact31 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1247 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact48 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1248 : ¬(CompactSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact44 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1249 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact45 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1250 : ¬(PrespectralSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact46 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1251 : TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1234 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1252 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact40 fact1251 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1253 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact52 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1254 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
private theorem fact1255 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1254 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1256 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1255 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1257 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1256 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1258 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic25 _ _ _ fact1257 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1259 : ¬(Finite (sp63)) :=
  propLogic17 _ _ _ Shared03.fact51 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1260 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
private theorem fact1261 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
private theorem fact1262 : Countable TopologyByExample.IrregularLattice :=
  propLogic10 _ _ _ fact1260 fact1261 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1263 : Countable (sp63) :=
  propLogic62 _ _ _ Shared03.fact29 fact1262 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1264 : ¬(FirstCountableTopology (sp63)) :=
  propLogic17 _ _ _ Shared03.fact27 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1265 : ¬(SecondCountableTopology (sp63)) :=
  propLogic17 _ _ _ Shared03.fact30 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1266 : BaireSpace TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1261 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1267 : BaireSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact34 fact1266 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1268 : T0Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1261 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1269 : T0Space (sp63) :=
  propLogic62 _ _ _ Shared03.fact36 fact1268 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1270 : ¬(T1Space (sp26)) :=
  propLogic18 _ _ _ Shared02.fact38 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1271 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic18 _ _ _ Shared02.fact23 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1272 : ¬(T2Space (sp26)) :=
  propLogic18 _ _ _ Shared02.fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1273 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic24 _ _ _ Shared01.fact408 Shared02.fact11 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1274 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic18 _ _ _ Shared02.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1275 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic18 _ _ _ Shared02.fact41 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1276 : ¬(Finite (sp26)) :=
  propLogic18 _ _ _ Shared02.fact20 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1277 : TopologyByExample.DSpace (sp58) :=
  propLogic42 _ _ Shared02.fact28 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1278 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic41 _ _ fact510 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact1279 : ¬(T1Space (sp27)) :=
  propLogic1 _ _ fact1278 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp27)))
private theorem fact1280 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic41 _ _ fact517 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1281 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic3 _ _ fact1280 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp27)))
private theorem fact1282 : TopologyByExample.PathPreconnectedSpace (sp27) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp53)))
private theorem fact1283 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp53)) :=
  have _h2730 : Nonempty (sp68) := condition512
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1284 : ¬(TopologyByExample.ArcConnectedSpace (sp27)) :=
  propLogic26 _ _ fact1283 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp53)))
private theorem fact1285 : ¬(T2Space (sp27)) :=
  propLogic34 _ _ _ fact1282 fact1284 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp27)))
private theorem fact1286 : TopologyByExample.DSpace (sp27) :=
  propLogic42 _ _ fact516 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1287 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic41 _ _ fact518 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1288 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic26 _ _ fact519 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1289 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic97 _ _ _ fact520 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1290 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic41 _ _ fact521 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1291 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic41 _ _ fact522 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1292 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic41 _ _ fact523 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1293 : CompactSpace (sp27) :=
  propLogic42 _ _ fact524 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1294 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic41 _ _ fact525 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1295 : ¬(PrespectralSpace (sp27)) :=
  propLogic41 _ _ fact526 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1296 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic42 _ _ fact527 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1297 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic41 _ _ fact528 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1298 : LocallyPathConnectedSpace (sp27) :=
  propLogic21 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp53)))
private theorem fact1299 : LocallyConnectedSpace (sp27) :=
  propLogic5 _ _ fact1298 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp27)))
private theorem fact1300 : CountablyCompactSpace (sp53) :=
  propLogic21 _ («conditional_rule.open-extension-countably-compact» (X := (sp68)))
private theorem fact1301 : CountablyCompactSpace (sp27) :=
  propLogic42 _ _ fact1300 («conditional_rule.closed-extension-countably-compact» (X := (sp53)))
private theorem fact1302 : ¬(FirstCountableTopology (sp27)) :=
  propLogic41 _ _ fact532 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1303 : ¬(PerfectlyNormalSpace (sp27)) :=
  propLogic32 _ _ _ fact1301 fact1302 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp27)))
private theorem fact1304 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic32 _ _ _ fact1299 fact1303 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp27)))
private theorem fact1305 : ¬(Finite (sp27)) :=
  propLogic41 _ _ fact530 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1306 : Countable (sp27) :=
  propLogic42 _ _ fact531 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1307 : ¬(SecondCountableTopology (sp27)) :=
  propLogic41 _ _ fact533 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1308 : BaireSpace (sp27) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1309 : T0Space (sp27) :=
  propLogic42 _ _ fact535 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1310 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic20 _ _ fact1080 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1311 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2786 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2786
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1312 : Nonempty (sp26) := by
  have h2787 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1311
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2787
  have h2785 : Nonempty (sp26) := inferInstance
  exact h2785
private theorem fact1313 : ¬(T1Space (sp7)) :=
  have _h2788 : Nonempty (sp26) := condition1312
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact1314 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2791 : Nonempty (sp26) := condition1312
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact1315 : ¬(T2Space (sp7)) :=
  have _h2794 : Nonempty (sp26) := condition1312
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact1316 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic20 _ _ fact1085 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact1317 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic20 _ _ fact1087 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact1318 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic20 _ _ fact1089 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact1319 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic20 _ _ fact1091 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact1320 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic6 _ _ fact1093 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact1321 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic20 _ _ fact1095 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact1322 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic20 _ _ fact1097 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact1323 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic20 _ _ fact1099 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact1324 : CompactSpace (sp7) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact1325 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic20 _ _ fact1103 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact1326 : ¬(PrespectralSpace (sp7)) :=
  propLogic20 _ _ fact1105 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact1327 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic6 _ _ fact1273 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact1328 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic20 _ _ fact1274 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact1329 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2823 : Nonempty (sp26) := condition1312
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact1330 : ¬(Finite (sp7)) :=
  propLogic20 _ _ fact1276 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact1331 : Countable (sp7) :=
  propLogic6 _ _ fact1112 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact1332 : ¬(FirstCountableTopology (sp7)) :=
  propLogic20 _ _ fact1114 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact1333 : ¬(SecondCountableTopology (sp7)) :=
  propLogic20 _ _ fact1116 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact1334 : BaireSpace (sp7) :=
  propLogic6 _ _ fact1118 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact1335 : T0Space (sp7) :=
  propLogic6 _ _ fact1120 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact1336 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic41 _ _ fact561 («conditional_rule.closed-extension-t-d» (X := (sp62)))
private theorem fact1337 : ¬(T1Space (sp40)) :=
  propLogic1 _ _ fact1336 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp40)))
private theorem fact1338 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic41 _ _ fact566 («conditional_rule.closed-extension-well-filtered» (X := (sp62)))
private theorem fact1339 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic3 _ _ fact1338 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp40)))
private theorem fact1340 : TopologyByExample.PathPreconnectedSpace (sp40) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp62)))
private theorem fact1341 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp62)) :=
  have _h2850 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1342 : ¬(TopologyByExample.ArcConnectedSpace (sp40)) :=
  propLogic26 _ _ fact1341 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp62)))
private theorem fact1343 : ¬(T2Space (sp40)) :=
  propLogic34 _ _ _ fact1340 fact1342 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp40)))
private theorem fact1344 : TopologyByExample.DSpace (sp40) :=
  propLogic42 _ _ fact565 («conditional_rule.closed-extension-d-space» (X := (sp62)))
private theorem fact1345 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic41 _ _ fact567 («conditional_rule.closed-extension-sober» (X := (sp62)))
private theorem fact1346 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic26 _ _ fact568 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp62)))
private theorem fact1347 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic74 _ _ _ fact569 fact565 («conditional_rule.closed-extension-scott» (X := (sp62)))
private theorem fact1348 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic41 _ _ fact570 («conditional_rule.closed-extension-b-space» (X := (sp62)))
private theorem fact1349 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic41 _ _ fact571 («conditional_rule.closed-extension-c-space» (X := (sp62)))
private theorem fact1350 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic41 _ _ fact572 («conditional_rule.closed-extension-core-compact» (X := (sp62)))
private theorem fact1351 : CompactSpace (sp40) :=
  propLogic42 _ _ fact573 («conditional_rule.closed-extension-compact» (X := (sp62)))
private theorem fact1352 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic41 _ _ fact574 («conditional_rule.closed-extension-locally-compact» (X := (sp62)))
private theorem fact1353 : ¬(PrespectralSpace (sp40)) :=
  propLogic41 _ _ fact575 («conditional_rule.closed-extension-compact-open-basis» (X := (sp62)))
private theorem fact1354 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic42 _ _ fact576 («conditional_rule.closed-extension-coherent» (X := (sp62)))
private theorem fact1355 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic41 _ _ fact577 («conditional_rule.closed-extension-noetherian» (X := (sp62)))
private theorem fact1356 : LocallyPathConnectedSpace (sp40) :=
  propLogic21 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp62)))
private theorem fact1357 : LocallyConnectedSpace (sp40) :=
  propLogic5 _ _ fact1356 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp40)))
private theorem fact1358 : CountablyCompactSpace (sp62) :=
  propLogic21 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1359 : CountablyCompactSpace (sp40) :=
  propLogic42 _ _ fact1358 («conditional_rule.closed-extension-countably-compact» (X := (sp62)))
private theorem fact1360 : ¬(FirstCountableTopology (sp40)) :=
  propLogic41 _ _ fact581 («conditional_rule.closed-extension-first-countable» (X := (sp62)))
private theorem fact1361 : ¬(PerfectlyNormalSpace (sp40)) :=
  propLogic32 _ _ _ fact1359 fact1360 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp40)))
private theorem fact1362 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic32 _ _ _ fact1357 fact1361 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp40)))
private theorem fact1363 : ¬(Finite (sp40)) :=
  propLogic41 _ _ fact579 («conditional_rule.closed-extension-finite» (X := (sp62)))
private theorem fact1364 : Countable (sp40) :=
  propLogic42 _ _ fact580 («conditional_rule.closed-extension-countable» (X := (sp62)))
private theorem fact1365 : ¬(SecondCountableTopology (sp40)) :=
  propLogic41 _ _ fact582 («conditional_rule.closed-extension-second-countable» (X := (sp62)))
private theorem fact1366 : BaireSpace (sp40) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp62)))
private theorem fact1367 : T0Space (sp40) :=
  propLogic42 _ _ fact584 («conditional_rule.closed-extension-t0» (X := (sp62)))
private theorem fact1368 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic20 _ _ Shared00.fact422 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1369 : ¬(T1Space (sp19)) :=
  have _h2905 : Nonempty (sp45) := condition592
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1370 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2908 : Nonempty (sp45) := condition592
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1371 : ¬(T2Space (sp19)) :=
  have _h2911 : Nonempty (sp45) := condition592
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1372 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic20 _ _ Shared00.fact389 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1373 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic20 _ _ Shared00.fact433 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1374 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic20 _ _ Shared00.fact418 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1375 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic19 _ _ Shared00.fact348 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1376 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic29 _ _ _ Shared00.fact411 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1377 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic20 _ _ Shared00.fact357 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1378 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic20 _ _ Shared00.fact361 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1379 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic6 _ _ Shared00.fact380 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1380 : ¬(CompactSpace (sp19)) :=
  propLogic20 _ _ fact588 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1381 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic20 _ _ Shared00.fact405 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1382 : ¬(PrespectralSpace (sp19)) :=
  propLogic20 _ _ Shared00.fact370 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1383 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic20 _ _ Shared00.fact367 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1384 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic20 _ _ Shared00.fact408 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1385 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2940 : Nonempty (sp45) := condition592
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1386 : ¬(Finite (sp19)) :=
  propLogic20 _ _ Shared00.fact393 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1387 : ¬(Countable (sp19)) :=
  propLogic20 _ _ Shared00.fact385 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1388 : FirstCountableTopology (sp19) :=
  propLogic6 _ _ Shared00.fact401 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1389 : ¬(SecondCountableTopology (sp19)) :=
  propLogic20 _ _ Shared00.fact414 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1390 : BaireSpace (sp19) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1391 : T0Space (sp19) :=
  propLogic6 _ _ Shared00.fact429 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1392 : TopologyByExample.TDSpace (sp25) :=
  propLogic24 _ _ _ Shared01.fact367 Shared03.fact715 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1393 : ¬(T1Space (sp25)) :=
  propLogic18 _ _ _ Shared03.fact718 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1394 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic18 _ _ _ Shared03.fact706 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1395 : ¬(T2Space (sp25)) :=
  propLogic18 _ _ _ Shared03.fact719 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1396 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic18 _ _ _ Shared03.fact702 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1397 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic18 _ _ _ Shared03.fact720 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1398 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic18 _ _ _ Shared03.fact713 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1399 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic23 _ _ _ Shared01.fact341 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1400 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic23 _ _ _ Shared01.fact368 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1401 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic23 _ _ _ Shared01.fact347 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1402 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic23 _ _ _ Shared01.fact346 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1403 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic23 _ _ _ Shared01.fact356 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1404 : ¬(CompactSpace (sp25)) :=
  propLogic23 _ _ _ Shared01.fact351 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1405 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic23 _ _ _ Shared01.fact345 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1406 : ¬(PrespectralSpace (sp25)) :=
  propLogic23 _ _ _ Shared01.fact352 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1407 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic18 _ _ _ Shared03.fact700 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1408 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic23 _ _ _ Shared01.fact366 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1409 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic23 _ _ _ Shared01.fact371 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1410 : ¬(Finite (sp25)) :=
  propLogic23 _ _ _ Shared01.fact362 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1411 : ¬(Countable (sp25)) :=
  propLogic23 _ _ _ Shared01.fact359 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1412 : FirstCountableTopology (sp25) :=
  propLogic24 _ _ _ Shared01.fact364 Shared03.fact705 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1413 : SecondCountableTopology (sp25) :=
  propLogic24 _ _ _ Shared01.fact363 Shared03.fact709 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1414 : BaireSpace (sp25) :=
  propLogic24 _ _ _ Shared01.fact348 Shared03.fact699 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1415 : T0Space (sp25) :=
  propLogic24 _ _ _ Shared01.fact369 Shared03.fact716 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1416 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic20 _ _ Shared03.fact771 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact1417 : ¬(T1Space (sp38)) :=
  have _h3005 : Nonempty (sp60) := condition600
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp60)))
private theorem fact1418 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h3008 : Nonempty (sp60) := condition600
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp60)))
private theorem fact1419 : ¬(T2Space (sp38)) :=
  have _h3011 : Nonempty (sp60) := condition600
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp60)))
private theorem fact1420 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic20 _ _ Shared03.fact760 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1421 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic20 _ _ Shared03.fact777 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1422 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic20 _ _ Shared03.fact769 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1423 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic19 _ _ fact93 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1424 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic29 _ _ _ fact95 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1425 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic20 _ _ fact97 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1426 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic20 _ _ fact99 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1427 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic6 _ _ Shared03.fact758 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1428 : ¬(CompactSpace (sp38)) :=
  propLogic20 _ _ fact102 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1429 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic20 _ _ Shared03.fact767 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1430 : ¬(PrespectralSpace (sp38)) :=
  propLogic20 _ _ fact105 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1431 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic20 _ _ Shared03.fact754 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1432 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic20 _ _ fact108 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1433 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h3040 : Nonempty (sp60) := condition600
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact1434 : ¬(Finite (sp38)) :=
  propLogic20 _ _ fact112 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1435 : ¬(Countable (sp38)) :=
  propLogic20 _ _ fact114 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1436 : FirstCountableTopology (sp38) :=
  propLogic6 _ _ Shared03.fact765 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1437 : SecondCountableTopology (sp38) :=
  propLogic6 _ _ fact598 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1438 : BaireSpace (sp38) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1439 : T0Space (sp38) :=
  propLogic6 _ _ Shared03.fact775 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1440 : TopologyByExample.TDSpace (sp6) :=
  propLogic6 _ _ fact1392 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1441 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h3060 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h3060
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1442 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h3059 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1311
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3059
  have h3061 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1441
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3061
  have h3058 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h3058
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1443 : Nonempty (sp25) := by
  have h3062 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1442
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h3062
  have h3057 : Nonempty (sp25) := inferInstance
  exact h3057
private theorem fact1444 : ¬(T1Space (sp6)) :=
  have _h3063 : Nonempty (sp25) := condition1443
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact1445 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h3066 : Nonempty (sp25) := condition1443
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact1446 : ¬(T2Space (sp6)) :=
  have _h3069 : Nonempty (sp25) := condition1443
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact1447 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic20 _ _ fact1396 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact1448 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic20 _ _ fact1397 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact1449 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic20 _ _ fact1398 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact1450 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic20 _ _ fact1399 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact1451 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic20 _ _ fact1400 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact1452 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic20 _ _ fact1401 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact1453 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic20 _ _ fact1402 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact1454 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic20 _ _ fact1403 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact1455 : CompactSpace (sp6) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact1456 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic20 _ _ fact1405 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact1457 : ¬(PrespectralSpace (sp6)) :=
  propLogic20 _ _ fact1406 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact1458 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic20 _ _ fact1407 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact1459 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic20 _ _ fact1408 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact1460 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h3098 : Nonempty (sp25) := condition1443
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1461 : ¬(Finite (sp6)) :=
  propLogic20 _ _ fact1410 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact1462 : ¬(Countable (sp6)) :=
  propLogic20 _ _ fact1411 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact1463 : FirstCountableTopology (sp6) :=
  propLogic6 _ _ fact1412 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact1464 : SecondCountableTopology (sp6) :=
  propLogic6 _ _ fact1413 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact1465 : BaireSpace (sp6) :=
  propLogic6 _ _ fact1414 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact1466 : T0Space (sp6) :=
  propLogic6 _ _ fact1415 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact1467 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic41 _ _ fact599 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1468 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic41 _ _ fact604 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1469 : ¬(T1Space (sp15)) :=
  propLogic1 _ _ fact1468 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp15)))
private theorem fact1470 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic41 _ _ fact615 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1471 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic1 _ _ fact1470 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp15)))
private theorem fact1472 : TopologyByExample.PathPreconnectedSpace (sp15) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp42)))
private theorem fact1473 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp42)) :=
  have _h3127 : Nonempty (sp60) := condition600
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp60)))
private theorem fact1474 : ¬(TopologyByExample.ArcConnectedSpace (sp15)) :=
  propLogic26 _ _ fact1473 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp42)))
private theorem fact1475 : ¬(T2Space (sp15)) :=
  propLogic34 _ _ _ fact1472 fact1474 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp15)))
private theorem fact1476 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic41 _ _ fact605 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1477 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic41 _ _ fact606 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1478 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic26 _ _ fact607 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1479 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic97 _ _ _ fact608 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1480 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic41 _ _ fact609 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1481 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic41 _ _ fact610 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1482 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic42 _ _ fact611 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1483 : CompactSpace (sp15) :=
  propLogic42 _ _ fact612 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1484 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic41 _ _ fact613 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1485 : ¬(PrespectralSpace (sp15)) :=
  propLogic41 _ _ fact614 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1486 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic41 _ _ fact616 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1487 : PreconnectedSpace (sp15) :=
  propLogic5 _ _ fact1472 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp15)))
private theorem fact1488 : ¬(IndiscreteTopology (sp15)) :=
  propLogic3 _ _ fact1486 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp15)))
private theorem fact1489 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic32 _ _ _ fact1487 fact1488 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp15)))
private theorem fact1490 : ¬(Finite (sp15)) :=
  propLogic41 _ _ fact618 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1491 : ¬(Countable (sp15)) :=
  propLogic41 _ _ fact619 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1492 : FirstCountableTopology (sp15) :=
  propLogic42 _ _ fact620 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1493 : SecondCountableTopology (sp15) :=
  propLogic42 _ _ fact621 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1494 : BaireSpace (sp15) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1495 : T0Space (sp15) :=
  propLogic42 _ _ fact623 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1496 : TopologyByExample.TDSpace (sp59) :=
  propLogic62 _ _ _ Shared01.fact367 Shared03.fact714 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1497 : ¬(T1Space (sp59)) :=
  propLogic25 _ _ _ Shared03.fact717 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1498 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic25 _ _ _ Shared03.fact1034 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1499 : ¬(T2Space (sp59)) :=
  propLogic25 _ _ _ Shared03.fact1058 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1500 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic25 _ _ _ Shared03.fact701 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1501 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic25 _ _ _ Shared03.fact711 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1502 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic25 _ _ _ Shared03.fact712 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1503 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic17 _ _ _ Shared01.fact341 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1504 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic17 _ _ _ Shared01.fact368 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1505 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic17 _ _ _ Shared01.fact347 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1506 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic17 _ _ _ Shared01.fact346 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1507 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic17 _ _ _ Shared01.fact356 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1508 : ¬(CompactSpace (sp59)) :=
  propLogic17 _ _ _ Shared01.fact351 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1509 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic17 _ _ _ Shared01.fact345 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1510 : ¬(PrespectralSpace (sp59)) :=
  propLogic17 _ _ _ Shared01.fact352 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1511 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic62 _ _ _ fact639 Shared01.fact408 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1512 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic17 _ _ _ Shared01.fact366 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1513 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic17 _ _ _ Shared01.fact371 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1514 : ¬(Finite (sp59)) :=
  propLogic17 _ _ _ Shared01.fact362 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1515 : ¬(Countable (sp59)) :=
  propLogic17 _ _ _ Shared01.fact359 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1516 : FirstCountableTopology (sp59) :=
  propLogic62 _ _ _ Shared01.fact364 Shared03.fact704 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1517 : SecondCountableTopology (sp59) :=
  propLogic62 _ _ _ Shared01.fact363 Shared03.fact708 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1518 : BaireSpace (sp59) :=
  propLogic62 _ _ _ Shared01.fact348 Shared03.fact697 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1519 : T0Space (sp59) :=
  propLogic62 _ _ _ Shared01.fact369 Shared03.fact710 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1520 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic20 _ _ fact649 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact1521 : ¬(T1Space (sp22)) :=
  have _h3222 : Nonempty (sp48) := condition751
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1522 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h3225 : Nonempty (sp48) := condition751
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1523 : ¬(T2Space (sp22)) :=
  have _h3228 : Nonempty (sp48) := condition751
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1524 : TopologyByExample.DSpace (sp22) :=
  propLogic6 _ _ fact653 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1525 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic20 _ _ fact654 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1526 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic20 _ _ fact655 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1527 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic19 _ _ fact656 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1528 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic29 _ _ _ fact657 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1529 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic20 _ _ fact658 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1530 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic20 _ _ fact659 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1531 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic20 _ _ fact660 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1532 : ¬(CompactSpace (sp22)) :=
  propLogic20 _ _ fact661 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1533 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic20 _ _ fact662 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1534 : ¬(PrespectralSpace (sp22)) :=
  propLogic20 _ _ fact663 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1535 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic6 _ _ fact664 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1536 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic20 _ _ fact665 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1537 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h3257 : Nonempty (sp48) := condition751
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1538 : ¬(Finite (sp22)) :=
  propLogic20 _ _ fact667 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1539 : ¬(Countable (sp22)) :=
  propLogic20 _ _ fact668 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1540 : FirstCountableTopology (sp22) :=
  propLogic6 _ _ fact669 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1541 : SecondCountableTopology (sp22) :=
  propLogic6 _ _ fact670 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1542 : BaireSpace (sp22) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1543 : T0Space (sp22) :=
  propLogic6 _ _ fact672 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1544 : TopologyByExample.TDSpace (sp49) :=
  propLogic6 _ _ fact697 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact1545 : ¬(T1Space (sp49)) :=
  have _h3274 : Nonempty (sp67) := condition776
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1546 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h3277 : Nonempty (sp67) := condition776
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1547 : ¬(T2Space (sp49)) :=
  have _h3280 : Nonempty (sp67) := condition776
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1548 : TopologyByExample.DSpace (sp49) :=
  propLogic6 _ _ fact701 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1549 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic20 _ _ fact702 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1550 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic20 _ _ fact703 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1551 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic19 _ _ fact704 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1552 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic29 _ _ _ fact705 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1553 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic20 _ _ fact706 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1554 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic20 _ _ fact707 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1555 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic20 _ _ fact708 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1556 : ¬(CompactSpace (sp49)) :=
  propLogic20 _ _ fact709 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1557 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic20 _ _ fact710 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1558 : ¬(PrespectralSpace (sp49)) :=
  propLogic20 _ _ fact711 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1559 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic6 _ _ fact712 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1560 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic20 _ _ fact713 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1561 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3309 : Nonempty (sp67) := condition776
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1562 : ¬(Finite (sp49)) :=
  propLogic20 _ _ fact715 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1563 : ¬(Countable (sp49)) :=
  propLogic20 _ _ fact716 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1564 : FirstCountableTopology (sp49) :=
  propLogic6 _ _ fact717 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1565 : SecondCountableTopology (sp49) :=
  propLogic6 _ _ fact718 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1566 : BaireSpace (sp49) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1567 : T0Space (sp49) :=
  propLogic6 _ _ fact720 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1568 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic25 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1569 : ¬(T1Space (sp64)) :=
  propLogic25 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1570 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic25 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1571 : ¬(T2Space (sp64)) :=
  propLogic25 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1572 : TopologyByExample.DSpace (sp64) :=
  propLogic62 _ _ _ Shared01.fact360 Shared03.fact500 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1573 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic62 _ _ _ Shared01.fact370 Shared03.fact502 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1574 : TopologyByExample.SoberSpace (sp64) :=
  propLogic62 _ _ _ Shared01.fact355 Shared03.fact501 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1575 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic17 _ _ _ Shared01.fact341 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1576 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic17 _ _ _ Shared01.fact368 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1577 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic17 _ _ _ Shared01.fact347 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1578 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic17 _ _ _ Shared01.fact346 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1579 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic17 _ _ _ Shared01.fact356 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1580 : ¬(CompactSpace (sp64)) :=
  propLogic17 _ _ _ Shared01.fact351 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1581 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic17 _ _ _ Shared01.fact345 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1582 : ¬(PrespectralSpace (sp64)) :=
  propLogic17 _ _ _ Shared01.fact352 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1583 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic62 _ _ _ fact639 Shared02.fact61 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1584 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic17 _ _ _ Shared01.fact366 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1585 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic17 _ _ _ Shared01.fact371 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1586 : ¬(Finite (sp64)) :=
  propLogic17 _ _ _ Shared01.fact362 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1587 : ¬(Countable (sp64)) :=
  propLogic17 _ _ _ Shared01.fact359 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1588 : FirstCountableTopology (sp64) :=
  propLogic62 _ _ _ Shared01.fact364 Shared03.fact516 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1589 : SecondCountableTopology (sp64) :=
  propLogic62 _ _ _ Shared01.fact363 Shared03.fact515 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1590 : BaireSpace (sp64) :=
  propLogic62 _ _ _ Shared01.fact348 Shared00.fact288 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1591 : T0Space (sp64) :=
  propLogic62 _ _ _ Shared01.fact369 Shared03.fact98 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1592 : TopologyByExample.TDSpace (sp41) :=
  propLogic6 _ _ fact1496 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1593 : Nonempty (sp59) := by
  have h3375 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1311
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3375
  have h3374 : Nonempty (sp59) := inferInstance
  exact h3374
private theorem fact1594 : ¬(T1Space (sp41)) :=
  have _h3376 : Nonempty (sp59) := condition1593
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact1595 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h3379 : Nonempty (sp59) := condition1593
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact1596 : ¬(T2Space (sp41)) :=
  have _h3382 : Nonempty (sp59) := condition1593
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact1597 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic20 _ _ fact1500 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact1598 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic20 _ _ fact1501 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact1599 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic20 _ _ fact1502 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact1600 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic20 _ _ fact1503 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact1601 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic20 _ _ fact1504 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact1602 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic20 _ _ fact1505 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact1603 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic20 _ _ fact1506 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact1604 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic20 _ _ fact1507 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact1605 : CompactSpace (sp41) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact1606 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic20 _ _ fact1509 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact1607 : ¬(PrespectralSpace (sp41)) :=
  propLogic20 _ _ fact1510 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact1608 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic6 _ _ fact1511 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact1609 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic20 _ _ fact1512 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact1610 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h3411 : Nonempty (sp59) := condition1593
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1611 : ¬(Finite (sp41)) :=
  propLogic20 _ _ fact1514 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact1612 : ¬(Countable (sp41)) :=
  propLogic20 _ _ fact1515 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact1613 : FirstCountableTopology (sp41) :=
  propLogic6 _ _ fact1516 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact1614 : SecondCountableTopology (sp41) :=
  propLogic6 _ _ fact1517 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact1615 : BaireSpace (sp41) :=
  propLogic6 _ _ fact1518 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact1616 : T0Space (sp41) :=
  propLogic6 _ _ fact1519 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact1617 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic41 _ _ fact747 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact1618 : ¬(T1Space (sp4)) :=
  propLogic1 _ _ fact1617 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1619 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic41 _ _ fact756 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1620 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic3 _ _ fact1619 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp4)))
private theorem fact1621 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp23)))
private theorem fact1622 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp23)) :=
  have _h3438 : Nonempty (sp48) := condition751
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp48)))
private theorem fact1623 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic26 _ _ fact1622 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp23)))
private theorem fact1624 : ¬(T2Space (sp4)) :=
  propLogic34 _ _ _ fact1621 fact1623 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1625 : TopologyByExample.DSpace (sp4) :=
  propLogic42 _ _ fact755 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1626 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic41 _ _ fact757 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1627 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic26 _ _ fact758 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1628 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic97 _ _ _ fact759 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1629 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic41 _ _ fact760 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1630 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic41 _ _ fact761 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1631 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic41 _ _ fact762 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1632 : CompactSpace (sp4) :=
  propLogic42 _ _ fact763 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1633 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic41 _ _ fact764 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1634 : ¬(PrespectralSpace (sp4)) :=
  propLogic41 _ _ fact765 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1635 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic42 _ _ fact766 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1636 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic41 _ _ fact767 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1637 : PreconnectedSpace (sp4) :=
  propLogic5 _ _ fact1621 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1638 : ¬(IndiscreteTopology (sp4)) :=
  propLogic3 _ _ fact1636 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp4)))
private theorem fact1639 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic32 _ _ _ fact1637 fact1638 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1640 : ¬(Finite (sp4)) :=
  propLogic41 _ _ fact769 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1641 : ¬(Countable (sp4)) :=
  propLogic41 _ _ fact770 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1642 : FirstCountableTopology (sp4) :=
  propLogic42 _ _ fact771 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1643 : SecondCountableTopology (sp4) :=
  propLogic42 _ _ fact772 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1644 : BaireSpace (sp4) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1645 : T0Space (sp4) :=
  propLogic42 _ _ fact774 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1646 : TopologyByExample.TDSpace (sp24) :=
  propLogic42 _ _ fact775 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact1647 : TopologyByExample.PathPreconnectedSpace (sp24) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp51)))
private theorem fact1648 : PreconnectedSpace (sp24) :=
  propLogic5 _ _ fact1647 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp24)))
private theorem fact1649 : TopologyByExample.HasIsolatedPoint (sp24) :=
  propLogic21 _ («conditional_rule.closed-extension-isolated-point» (X := (sp51)))
private theorem fact1650 : PreconnectedSpace (sp51) :=
  propLogic21 _ («conditional_rule.open-extension-connected» (X := (sp67)))
private theorem fact1651 : ¬(TotallyDisconnectedSpace (sp67)) :=
  propLogic18 _ _ _ Shared01.fact147 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1652 : ¬(TopologyByExample.HasDispersionPoint (sp51)) :=
  propLogic114 _ _ fact1651 («conditional_rule.open-extension-dispersion-point» (X := (sp67)))
private theorem fact1653 : ¬(CompletelyNormalSpace (sp67)) :=
  propLogic18 _ _ _ Shared01.fact132 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1654 : ¬(CompletelyNormalSpace (sp51)) :=
  propLogic20 _ _ fact1653 («conditional_rule.open-extension-completely-normal» (X := (sp67)))
private theorem fact1655 : ¬(TopologyByExample.BiconnectedSpace (sp51)) :=
  propLogic116 _ _ _ _ fact777 fact1652 fact1654 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp51)) (h1 := h1) (h3 := h3))
private theorem fact1656 : ¬(TopologyByExample.BiconnectedSpace (sp24)) :=
  propLogic117 _ _ _ fact1650 fact1655 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp51)))
private theorem fact1657 : ¬(Subsingleton (sp24)) :=
  propLogic1 _ _ fact1656 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp24)))
private theorem fact1658 : ¬(T1Space (sp24)) :=
  propLogic43 _ _ _ _ fact1648 fact1649 fact1657 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp24)))
private theorem fact1659 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic41 _ _ fact781 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1660 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic3 _ _ fact1659 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp24)))
private theorem fact1661 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp51)) :=
  have _h3517 : Nonempty (sp67) := condition776
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp67)))
private theorem fact1662 : ¬(TopologyByExample.ArcConnectedSpace (sp24)) :=
  propLogic26 _ _ fact1661 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp51)))
private theorem fact1663 : ¬(T2Space (sp24)) :=
  propLogic34 _ _ _ fact1647 fact1662 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp24)))
private theorem fact1664 : TopologyByExample.DSpace (sp24) :=
  propLogic42 _ _ fact780 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1665 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic41 _ _ fact782 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1666 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic26 _ _ fact783 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1667 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic97 _ _ _ fact784 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1668 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic41 _ _ fact785 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1669 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic41 _ _ fact786 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1670 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic41 _ _ fact787 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1671 : CompactSpace (sp24) :=
  propLogic42 _ _ fact788 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1672 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic41 _ _ fact789 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1673 : ¬(PrespectralSpace (sp24)) :=
  propLogic41 _ _ fact790 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1674 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic42 _ _ fact791 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1675 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic41 _ _ fact792 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1676 : ¬(IndiscreteTopology (sp24)) :=
  propLogic3 _ _ fact1675 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp24)))
private theorem fact1677 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic32 _ _ _ fact1648 fact1676 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp24)))
private theorem fact1678 : ¬(Finite (sp24)) :=
  propLogic41 _ _ fact794 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1679 : ¬(Countable (sp24)) :=
  propLogic41 _ _ fact795 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1680 : FirstCountableTopology (sp24) :=
  propLogic42 _ _ fact796 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1681 : SecondCountableTopology (sp24) :=
  propLogic42 _ _ fact797 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1682 : BaireSpace (sp24) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1683 : T0Space (sp24) :=
  propLogic42 _ _ fact799 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1684 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic20 _ _ fact1568 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1685 : Nonempty (sp64) := by
  have h3565 : Nonempty TopologyByExample.NatTopScottSpace := condition749
  let : Nonempty TopologyByExample.NatTopScottSpace := h3565
  have h3564 : Nonempty (sp64) := inferInstance
  exact h3564
private theorem fact1686 : ¬(T1Space (sp46)) :=
  have _h3566 : Nonempty (sp64) := condition1685
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact1687 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h3569 : Nonempty (sp64) := condition1685
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact1688 : ¬(T2Space (sp46)) :=
  have _h3572 : Nonempty (sp64) := condition1685
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact1689 : TopologyByExample.DSpace (sp46) :=
  propLogic6 _ _ fact1572 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact1690 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic6 _ _ fact1573 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact1691 : TopologyByExample.SoberSpace (sp46) :=
  propLogic6 _ _ fact1574 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact1692 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic20 _ _ fact1575 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact1693 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic20 _ _ fact1576 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact1694 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic20 _ _ fact1577 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact1695 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic20 _ _ fact1578 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact1696 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic20 _ _ fact1579 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact1697 : CompactSpace (sp46) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact1698 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic20 _ _ fact1581 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact1699 : ¬(PrespectralSpace (sp46)) :=
  propLogic20 _ _ fact1582 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact1700 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic6 _ _ fact1583 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact1701 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic20 _ _ fact1584 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact1702 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h3601 : Nonempty (sp64) := condition1685
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1703 : ¬(Finite (sp46)) :=
  propLogic20 _ _ fact1586 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact1704 : ¬(Countable (sp46)) :=
  propLogic20 _ _ fact1587 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact1705 : FirstCountableTopology (sp46) :=
  propLogic6 _ _ fact1588 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact1706 : SecondCountableTopology (sp46) :=
  propLogic6 _ _ fact1589 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact1707 : BaireSpace (sp46) :=
  propLogic6 _ _ fact1590 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact1708 : T0Space (sp46) :=
  propLogic6 _ _ fact1591 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact1709 : TopologyByExample.TDSpace (sp66) :=
  propLogic6 _ _ Shared01.fact367 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact1710 : TopologyByExample.UltraconnectedSpace (sp66) :=
  propLogic21 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.KTopology)))
private theorem fact1711 : ¬(LocallyPathConnectedSpace (sp66)) :=
  propLogic20 _ _ Shared01.fact340 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1712 : ¬(IndiscreteTopology (sp66)) :=
  propLogic3 _ _ fact1711 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp66)))
private theorem fact1713 : ¬(R0Space (sp66)) :=
  propLogic7 _ _ _ fact1710 fact1712 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (sp66)))
private theorem fact1714 : ¬(T1Space (sp66)) :=
  propLogic1 _ _ fact1713 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp66)))
private theorem fact1715 : FirstCountableTopology (sp66) :=
  propLogic6 _ _ Shared01.fact364 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1716 : WeaklyLocallyCompactSpace (sp66) :=
  propLogic21 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1717 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact1718 : ¬(TopologyByExample.SemiregularSpace (sp66)) :=
  propLogic19 _ _ fact1717 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact1719 : ¬(RegularSpace (sp66)) :=
  propLogic3 _ _ fact1718 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp66)))
private theorem fact1720 : ¬(T2Space (sp66)) :=
  propLogic76 _ _ _ fact1716 fact1719 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp66)))
private theorem fact1721 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp66)) :=
  propLogic32 _ _ _ fact1715 fact1720 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp66)))
private theorem fact1722 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic3 _ _ fact1721 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp66)))
private theorem fact1723 : TopologyByExample.DSpace (sp66) :=
  propLogic6 _ _ Shared01.fact360 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact1724 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic6 _ _ Shared01.fact370 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1725 : TopologyByExample.SoberSpace (sp66) :=
  propLogic6 _ _ Shared01.fact355 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact1726 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic20 _ _ Shared01.fact341 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact1727 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic20 _ _ Shared01.fact368 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact1728 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic20 _ _ Shared01.fact347 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact1729 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic20 _ _ Shared01.fact346 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact1730 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic20 _ _ Shared01.fact356 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1731 : CompactSpace (sp66) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1732 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic20 _ _ Shared01.fact345 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1733 : ¬(PrespectralSpace (sp66)) :=
  propLogic20 _ _ Shared01.fact352 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact1734 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic6 _ _ fact639 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact1735 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic20 _ _ Shared01.fact366 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact1736 : PreconnectedSpace (sp66) :=
  propLogic21 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1737 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic32 _ _ _ fact1736 fact1712 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp66)))
private theorem fact1738 : ¬(Finite (sp66)) :=
  propLogic20 _ _ Shared01.fact362 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact1739 : ¬(Countable (sp66)) :=
  propLogic20 _ _ Shared01.fact359 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1740 : SecondCountableTopology (sp66) :=
  propLogic6 _ _ Shared01.fact363 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1741 : BaireSpace (sp66) :=
  propLogic6 _ _ Shared01.fact348 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact1742 : T0Space (sp66) :=
  propLogic6 _ _ Shared01.fact369 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact1743 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1260 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1744 : ¬(TopologyByExample.PSpace TopologyByExample.IrregularLattice) :=
  propLogic119 _ _ _ _ fact1229 fact1743 fact1255 (fun _ _ _ ↦ «conditional_rule.p-space-lindelof-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1745 : ¬(AlexandrovDiscrete TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1744 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1746 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ _ fact1231 fact1745 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1747 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic45 _ _ _ fact1229 fact1255 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1748 : ¬(LocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1747 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1749 : ¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1748 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1750 : ¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1749 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1751 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic30 _ _ _ fact1241 fact1748 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1752 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
private theorem fact1753 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1752 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1754 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1753 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1755 : ¬(PrespectralSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1748 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1756 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1754 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1757 : ¬(Finite TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1754 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1758 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1260 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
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
theorem witness13 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact82, fact85, fact87, fact89, fact90, fact91, fact92, fact94, fact96, fact98, fact100, fact101, fact103, fact104, fact106, fact107, fact109, fact111, fact113, fact115, fact116, fact117, fact119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (2048 : Nat).testBit i.val) :=
  Core.mk_realises 2048 (dec_false fact82) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_true fact101) (dec_false fact103) (dec_false fact104) (dec_false fact106) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact120, realises13⟩
-- 00001000000010000000000: open-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact121, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4112 : Nat).testBit i.val) :=
  Core.mk_realises 4112 (dec_false fact121) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact145, realises16⟩
-- 00000000100010000000000: open-extension(sum(real-scott, sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) := ⟨fact146, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4352 : Nat).testBit i.val) :=
  Core.mk_realises 4352 (dec_false fact146) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact171, realises24⟩
-- 00001000100010000000000: open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact172, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4368 : Nat).testBit i.val) :=
  Core.mk_realises 4368 (dec_false fact172) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_true fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact196, realises25⟩
-- 00000000000110000000000: open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact197, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (6144 : Nat).testBit i.val) :=
  Core.mk_realises 6144 (dec_false fact197) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact222, realises26⟩
-- 00000000100000010000000: sum(real-scott, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33024 : Nat).testBit i.val) :=
  Core.mk_realises 33024 (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_true fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact246, realises73⟩
-- 00001000100000010000000: sum(either-or, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33040 : Nat).testBit i.val) :=
  Core.mk_realises 33040 (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_true fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact270, realises74⟩
-- 00000000000100010000000: sum(spec-reals, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (34816 : Nat).testBit i.val) :=
  Core.mk_realises 34816 (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (34816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact294, realises75⟩
-- 00000000100010010000000: open-extension(sum(real-scott, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact295, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37120 : Nat).testBit i.val) :=
  Core.mk_realises 37120 (dec_false fact295) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_true fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_true fact308) (dec_false fact309) (dec_false fact310) (dec_true fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact319, realises87⟩
-- 00001000100010010000000: open-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact320, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37136 : Nat).testBit i.val) :=
  Core.mk_realises 37136 (dec_false fact320) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_false fact337) (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact346, realises88⟩
-- 00000000000110010000000: open-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact347, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (38912 : Nat).testBit i.val) :=
  Core.mk_realises 38912 (dec_false fact347) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (38912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact371, realises89⟩
-- 00000000100000000001000: sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524544 : Nat).testBit i.val) :=
  Core.mk_realises 524544 (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_true fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524544 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact395, realises142⟩
-- 00001000100000000001000: sum(johnstone-dcpo, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact34, fact404, fact37, fact39, fact405, fact42, fact406, fact45, fact407, fact408, fact409, fact410, fact51, fact53, fact411⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (524560 : Nat).testBit i.val) :=
  Core.mk_realises 524560 (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_true fact34) (dec_false fact404) (dec_false fact37) (dec_false fact39) (dec_false fact405) (dec_false fact42) (dec_false fact406) (dec_false fact45) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_true fact410) (dec_false fact51) (dec_false fact53) (dec_false fact411)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact56, realises143⟩
-- 00000000100010000001000: open-extension(sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact412, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528640 : Nat).testBit i.val) :=
  Core.mk_realises 528640 (dec_false fact412) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_true fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact436, realises154⟩
-- 00001000100010000001000: open-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact437, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (528656 : Nat).testBit i.val) :=
  Core.mk_realises 528656 (dec_false fact437) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_true fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_true fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_true fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact461, realises155⟩
-- 00001000000000010001000: sum(rationals, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (557072 : Nat).testBit i.val) :=
  Core.mk_realises 557072 (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_true fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_true fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557072 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact485, realises168⟩
-- 00000000100000010001000: sum(johnstone-dcpo, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (557312 : Nat).testBit i.val) :=
  Core.mk_realises 557312 (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_true fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_true fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact509, realises180⟩
-- 00001000100000010001000: johnstone-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T1Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T2Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(Finite TopologyByExample.JohnstoneDcpoSpace)) ∧ (Countable TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace)) := ⟨Shared02.fact34, Shared02.fact252, Shared02.fact251, Shared02.fact253, Shared02.fact28, Shared02.fact31, Shared02.fact32, Shared02.fact1, Shared02.fact27, Shared02.fact6, Shared02.fact5, Shared02.fact14, Shared02.fact12, Shared02.fact15, Shared02.fact16, Shared02.fact10, Shared02.fact25, Shared02.fact255, Shared02.fact19, Shared02.fact3, Shared02.fact0, Shared02.fact4, Shared02.fact250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow (TopologyByExample.JohnstoneDcpoSpace) = (fun i ↦ (557328 : Nat).testBit i.val) :=
  Core.mk_realises 557328 (dec_false Shared02.fact34) (dec_false Shared02.fact252) (dec_false Shared02.fact251) (dec_false Shared02.fact253) (dec_true Shared02.fact28) (dec_false Shared02.fact31) (dec_false Shared02.fact32) (dec_false Shared02.fact1) (dec_true Shared02.fact27) (dec_false Shared02.fact6) (dec_false Shared02.fact5) (dec_false Shared02.fact14) (dec_false Shared02.fact12) (dec_false Shared02.fact15) (dec_false Shared02.fact16) (dec_true Shared02.fact10) (dec_false Shared02.fact25) (dec_false Shared02.fact255) (dec_false Shared02.fact19) (dec_true Shared02.fact3) (dec_false Shared02.fact0) (dec_false Shared02.fact4) (dec_false Shared02.fact250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JohnstoneDcpoSpace), inferInstance, Shared02.fact36, realises181⟩
-- 00001000000010010001000: open-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact510, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (561168 : Nat).testBit i.val) :=
  Core.mk_realises 561168 (dec_false fact510) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_true fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_true fact524) (dec_false fact525) (dec_false fact526) (dec_true fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_true fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact535, realises184⟩
-- 00000000100010010001000: open-extension(sum(johnstone-dcpo, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact536, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (561408 : Nat).testBit i.val) :=
  Core.mk_realises 561408 (dec_false fact536) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_true fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_true fact549) (dec_false fact550) (dec_false fact551) (dec_true fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_true fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact560, realises193⟩
-- 00001000100010010001000: open-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (561424 : Nat).testBit i.val) :=
  Core.mk_realises 561424 (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_true fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_true fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_true fact573) (dec_false fact574) (dec_false fact575) (dec_true fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_true fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact584, realises194⟩
-- 00000000000100000000100: sum(long-ray, product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness219 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨Shared00.fact422, fact585, fact586, fact587, Shared00.fact389, Shared00.fact433, Shared00.fact418, Shared00.fact348, Shared00.fact411, Shared00.fact357, Shared00.fact361, Shared00.fact380, fact588, Shared00.fact405, Shared00.fact370, Shared00.fact367, Shared00.fact408, fact589, Shared00.fact393, Shared00.fact385, Shared00.fact401, Shared00.fact414, fact590⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises219 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  Core.mk_realises 1050624 (dec_false Shared00.fact422) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false Shared00.fact389) (dec_false Shared00.fact433) (dec_false Shared00.fact418) (dec_false Shared00.fact348) (dec_false Shared00.fact411) (dec_false Shared00.fact357) (dec_false Shared00.fact361) (dec_true Shared00.fact380) (dec_false fact588) (dec_false Shared00.fact405) (dec_false Shared00.fact370) (dec_false Shared00.fact367) (dec_false Shared00.fact408) (dec_false fact589) (dec_false Shared00.fact393) (dec_false Shared00.fact385) (dec_true Shared00.fact401) (dec_false Shared00.fact414) (dec_false fact590)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, Shared00.fact429, realises219⟩
-- 00000000000110000000100: open-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness226 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨Shared00.fact423, fact593, fact594, fact595, Shared00.fact390, Shared00.fact434, Shared00.fact419, Shared00.fact349, Shared00.fact412, Shared00.fact358, Shared00.fact362, Shared00.fact381, Shared00.fact369, Shared00.fact406, Shared00.fact371, Shared00.fact368, Shared00.fact409, fact596, Shared00.fact394, Shared00.fact386, Shared00.fact402, Shared00.fact415, fact597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises226 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  Core.mk_realises 1054720 (dec_false Shared00.fact423) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false Shared00.fact390) (dec_false Shared00.fact434) (dec_false Shared00.fact419) (dec_false Shared00.fact349) (dec_false Shared00.fact412) (dec_false Shared00.fact358) (dec_false Shared00.fact362) (dec_true Shared00.fact381) (dec_true Shared00.fact369) (dec_false Shared00.fact406) (dec_false Shared00.fact371) (dec_false Shared00.fact368) (dec_false Shared00.fact409) (dec_false fact596) (dec_false Shared00.fact394) (dec_false Shared00.fact386) (dec_true Shared00.fact402) (dec_false Shared00.fact415) (dec_false fact597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, Shared00.fact430, realises226⟩
-- 00000000000100000000110: product(telophase, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness331 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨Shared03.fact771, fact84, fact86, fact88, Shared03.fact760, Shared03.fact777, Shared03.fact769, fact93, fact95, fact97, fact99, Shared03.fact758, fact102, Shared03.fact767, fact105, Shared03.fact754, fact108, fact110, fact112, fact114, Shared03.fact765, fact598, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises331 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  Core.mk_realises 3147776 (dec_false Shared03.fact771) (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false Shared03.fact760) (dec_false Shared03.fact777) (dec_false Shared03.fact769) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_true Shared03.fact758) (dec_false fact102) (dec_false Shared03.fact767) (dec_false fact105) (dec_false Shared03.fact754) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_true Shared03.fact765) (dec_true fact598) (dec_false fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow331 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)), inferInstance, Shared03.fact775, realises331⟩
-- 00000000000110000000110: open-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness338 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact599, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises338 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  Core.mk_realises 3151872 (dec_false fact599) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_true fact611) (dec_true fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_true fact620) (dec_true fact621) (dec_false fact622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow338 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact623, realises338⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_true fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_true fact645) (dec_true fact646) (dec_false fact647)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact648, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_true fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_true fact669) (dec_true fact670) (dec_false fact671)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact672, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_true fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_true fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_true fact693) (dec_true fact694) (dec_false fact695)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact696, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true fact697) (dec_true fact698) (dec_false fact699) (dec_false fact700) (dec_true fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_true fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_true fact717) (dec_true fact718) (dec_false fact719)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, fact720, realises375⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact721, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact721) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_true fact735) (dec_false fact736) (dec_false fact737) (dec_true fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_true fact743) (dec_true fact744) (dec_false fact745)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact746, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact747, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact747) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_true fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771) (dec_true fact772) (dec_false fact773)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact774, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact775, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact775) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_true fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_true fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_true fact796) (dec_true fact797) (dec_false fact798)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact799, realises383⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_true fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact823, realises501⟩
-- 00001000100000000000001: closed-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness511 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises511 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  Core.mk_realises 4194576 (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_true fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow511 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact847, realises511⟩
-- 00000000000100000000001: closed-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness512 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises512 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  Core.mk_realises 4196352 (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_true fact870)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow512 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact871, realises512⟩
-- 00001000000010000000001: closed-extension(open-extension(product(telophase, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness515 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact872, fact873, fact875, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact874, fact891, fact898, fact899, fact900, fact896, fact901, fact902⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises515 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  Core.mk_realises 4198416 (dec_false fact872) (dec_false fact873) (dec_false fact875) (dec_false fact879) (dec_true fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_true fact888) (dec_false fact889) (dec_false fact890) (dec_false fact874) (dec_false fact891) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact896) (dec_false fact901) (dec_true fact902)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow515 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact903, realises515⟩
-- 00001000100010000000001: closed-extension(open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness524 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact904, fact905, fact907, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact906, fact923, fact930, fact931, fact932, fact928, fact933, fact934⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises524 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  Core.mk_realises 4198672 (dec_false fact904) (dec_false fact905) (dec_false fact907) (dec_false fact911) (dec_true fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_true fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_true fact920) (dec_false fact921) (dec_false fact922) (dec_false fact906) (dec_false fact923) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact928) (dec_false fact933) (dec_true fact934)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow524 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact935, realises524⟩
-- 00000000000110000000001: closed-extension(open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness525 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact936, fact938, fact940, fact944, fact937, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact939, fact955, fact962, fact963, fact964, fact960, fact965, fact966⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises525 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  Core.mk_realises 4200448 (dec_false fact936) (dec_false fact938) (dec_false fact940) (dec_false fact944) (dec_false fact937) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_true fact951) (dec_true fact952) (dec_false fact953) (dec_false fact954) (dec_false fact939) (dec_false fact955) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact960) (dec_false fact965) (dec_true fact966)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow525 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact967, realises525⟩
-- 00001000100000010000001: closed-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness593 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises593 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  Core.mk_realises 4227344 (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_true fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_true fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_true fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_true fact990)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow593 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact991, realises593⟩
-- 00000000000100010000001: closed-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness594 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises594 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  Core.mk_realises 4229120 (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_true fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_true fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_true fact1014)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow594 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1015, realises594⟩
-- 00001000100010010000001: closed-extension(open-extension(sum(either-or, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness607 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1016, fact1017, fact1019, fact1023, fact1024, fact1018, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1042, fact1043, fact1044, fact1040, fact1045, fact1046⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises607 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  Core.mk_realises 4231440 (dec_false fact1016) (dec_false fact1017) (dec_false fact1019) (dec_false fact1023) (dec_true fact1024) (dec_false fact1018) (dec_false fact1025) (dec_false fact1026) (dec_true fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_true fact1031) (dec_false fact1032) (dec_false fact1033) (dec_true fact1034) (dec_false fact1035) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1040) (dec_false fact1045) (dec_true fact1046)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow607 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1047, realises607⟩
-- 00000000000110010000001: closed-extension(open-extension(sum(spec-reals, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness608 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1048, fact1050, fact1052, fact1056, fact1049, fact1051, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1074, fact1075, fact1076, fact1072, fact1077, fact1078⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises608 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  Core.mk_realises 4233216 (dec_false fact1048) (dec_false fact1050) (dec_false fact1052) (dec_false fact1056) (dec_false fact1049) (dec_false fact1051) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_true fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_true fact1066) (dec_false fact1067) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1072) (dec_false fact1077) (dec_true fact1078)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow608 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1079, realises608⟩
-- 00000000100000000001001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness682 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1081, fact1082, fact1083, fact1084, fact1086, fact1088, fact1090, fact1092, fact1094, fact1096, fact1098, fact1100, fact1102, fact1104, fact1106, fact1107, fact1108, fact1109, fact1110, fact1113, fact1115, fact1117, fact1119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises682 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  Core.mk_realises 4718848 (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1086) (dec_false fact1088) (dec_false fact1090) (dec_false fact1092) (dec_true fact1094) (dec_false fact1096) (dec_false fact1098) (dec_false fact1100) (dec_false fact1102) (dec_false fact1104) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_true fact1113) (dec_false fact1115) (dec_false fact1117) (dec_true fact1119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow682 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1121, realises682⟩
-- 00001000100000000001001: closed-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness683 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises683 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  Core.mk_realises 4718864 (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_true fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_true fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_true fact1141) (dec_false fact1142) (dec_false fact1143) (dec_true fact1144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow683 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact1145, realises683⟩
-- 00000000100010000001001: open-extension(sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness693 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact1146, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises693 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  Core.mk_realises 4722944 (dec_false fact1146) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_true fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167) (dec_false fact1168) (dec_false fact1169) (dec_true fact1170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow693 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact1171, realises693⟩
-- 00001000100010000001001: closed-extension(open-extension(sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness694 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact1172, fact1173, fact1175, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1174, fact1191, fact1198, fact1199, fact1200, fact1196, fact1201, fact1202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises694 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  Core.mk_realises 4722960 (dec_false fact1172) (dec_false fact1173) (dec_false fact1175) (dec_false fact1179) (dec_true fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_true fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_true fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1174) (dec_false fact1191) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200) (dec_false fact1196) (dec_false fact1201) (dec_true fact1202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow694 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact1203, realises694⟩
-- 00001000000000010001001: closed-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness705 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises705 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  Core.mk_realises 4751376 (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_true fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_true fact1223) (dec_false fact1224) (dec_false fact1225) (dec_true fact1226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow705 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1227, realises705⟩
-- 11111110000000010001001: sum(arens-space, irregular-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness713 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) := ⟨fact1232, fact1233, fact1235, fact1236, fact1238, fact1240, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1252, fact1253, fact1258, fact1259, fact1263, fact1264, fact1265, fact1267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises713 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)) = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  Core.mk_realises 4751487 (dec_true fact1232) (dec_true fact1233) (dec_true fact1235) (dec_true fact1236) (dec_true fact1238) (dec_true fact1240) (dec_true fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_true fact1252) (dec_false fact1253) (dec_false fact1258) (dec_false fact1259) (dec_true fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow713 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)), inferInstance, fact1269, realises713⟩
-- 00000000100000010001001: sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness714 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1080, fact1270, fact1271, fact1272, fact1085, fact1087, fact1089, fact1091, fact1093, fact1095, fact1097, fact1099, fact1101, fact1103, fact1105, fact1273, fact1274, fact1275, fact1276, fact1112, fact1114, fact1116, fact1118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises714 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  Core.mk_realises 4751616 (dec_false fact1080) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1085) (dec_false fact1087) (dec_false fact1089) (dec_false fact1091) (dec_true fact1093) (dec_false fact1095) (dec_false fact1097) (dec_false fact1099) (dec_false fact1101) (dec_false fact1103) (dec_false fact1105) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1112) (dec_false fact1114) (dec_false fact1116) (dec_true fact1118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow714 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1120, realises714⟩
-- 00001000100000010001001: closed-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness715 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) := ⟨Shared02.fact35, Shared02.fact38, Shared02.fact23, Shared02.fact39, fact1277, Shared02.fact40, Shared02.fact33, Shared02.fact2, Shared02.fact29, Shared02.fact7, Shared02.fact9, Shared02.fact18, Shared02.fact13, Shared02.fact24, Shared02.fact17, Shared02.fact11, Shared02.fact26, Shared02.fact41, Shared02.fact20, fact1111, Shared02.fact21, Shared02.fact30, Shared02.fact8⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises715 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  Core.mk_realises 4751632 (dec_false Shared02.fact35) (dec_false Shared02.fact38) (dec_false Shared02.fact23) (dec_false Shared02.fact39) (dec_true fact1277) (dec_false Shared02.fact40) (dec_false Shared02.fact33) (dec_false Shared02.fact2) (dec_true Shared02.fact29) (dec_false Shared02.fact7) (dec_false Shared02.fact9) (dec_false Shared02.fact18) (dec_false Shared02.fact13) (dec_false Shared02.fact24) (dec_false Shared02.fact17) (dec_true Shared02.fact11) (dec_false Shared02.fact26) (dec_false Shared02.fact41) (dec_false Shared02.fact20) (dec_true fact1111) (dec_false Shared02.fact21) (dec_false Shared02.fact30) (dec_true Shared02.fact8)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow715 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared02.fact37, realises715⟩
-- 00001000000010010001001: closed-extension(open-extension(sum(rationals, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness718 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1278, fact1279, fact1281, fact1285, fact1286, fact1280, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1304, fact1305, fact1306, fact1302, fact1307, fact1308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises718 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  Core.mk_realises 4755472 (dec_false fact1278) (dec_false fact1279) (dec_false fact1281) (dec_false fact1285) (dec_true fact1286) (dec_false fact1280) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_true fact1293) (dec_false fact1294) (dec_false fact1295) (dec_true fact1296) (dec_false fact1297) (dec_false fact1304) (dec_false fact1305) (dec_true fact1306) (dec_false fact1302) (dec_false fact1307) (dec_true fact1308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow718 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1309, realises718⟩
-- 00000000100010010001001: open-extension(sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness726 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1310, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises726 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  Core.mk_realises 4755712 (dec_false fact1310) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_true fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_true fact1324) (dec_false fact1325) (dec_false fact1326) (dec_true fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_true fact1331) (dec_false fact1332) (dec_false fact1333) (dec_true fact1334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow726 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1335, realises726⟩
-- 00001000100010010001001: closed-extension(open-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness727 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1336, fact1337, fact1339, fact1343, fact1344, fact1338, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1362, fact1363, fact1364, fact1360, fact1365, fact1366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises727 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  Core.mk_realises 4755728 (dec_false fact1336) (dec_false fact1337) (dec_false fact1339) (dec_false fact1343) (dec_true fact1344) (dec_false fact1338) (dec_false fact1345) (dec_false fact1346) (dec_true fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_true fact1351) (dec_false fact1352) (dec_false fact1353) (dec_true fact1354) (dec_false fact1355) (dec_false fact1362) (dec_false fact1363) (dec_true fact1364) (dec_false fact1360) (dec_false fact1365) (dec_true fact1366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow727 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1367, realises727⟩
-- 00000000000100000000101: closed-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness748 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises748 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  Core.mk_realises 5244928 (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_true fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_true fact1388) (dec_false fact1389) (dec_true fact1390)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow748 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1391, realises748⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_true fact1412) (dec_true fact1413) (dec_true fact1414)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1415, realises889⟩
-- 00000000000100000000111: closed-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness895 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises895 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  Core.mk_realises 7342080 (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_true fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1436) (dec_true fact1437) (dec_true fact1438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow895 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1439, realises895⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1440, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1440) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_true fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_true fact1463) (dec_true fact1464) (dec_true fact1465)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1466, realises897⟩
-- 00000000000110000000111: closed-extension(open-extension(product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness902 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1467, fact1469, fact1471, fact1475, fact1468, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1470, fact1486, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises902 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  Core.mk_realises 7346176 (dec_false fact1467) (dec_false fact1469) (dec_false fact1471) (dec_false fact1475) (dec_false fact1468) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_true fact1482) (dec_true fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1470) (dec_false fact1486) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_true fact1492) (dec_true fact1493) (dec_true fact1494)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow902 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1495, realises902⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_true fact1516) (dec_true fact1517) (dec_true fact1518)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1519, realises952⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_true fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_true fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_true fact1541) (dec_true fact1542)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1543, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_true fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_true fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1567, realises954⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_true fact1572) (dec_true fact1573) (dec_true fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1591, realises955⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨Shared01.fact367, Shared01.fact357, Shared01.fact365, Shared01.fact342, Shared01.fact360, Shared01.fact370, Shared01.fact355, Shared01.fact341, Shared01.fact368, Shared01.fact347, Shared01.fact346, Shared01.fact356, Shared01.fact351, Shared01.fact345, Shared01.fact352, fact639, Shared01.fact366, Shared01.fact371, Shared01.fact362, Shared01.fact359, Shared01.fact364, Shared01.fact363, Shared01.fact348⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true Shared01.fact367) (dec_true Shared01.fact357) (dec_true Shared01.fact365) (dec_true Shared01.fact342) (dec_true Shared01.fact360) (dec_true Shared01.fact370) (dec_true Shared01.fact355) (dec_false Shared01.fact341) (dec_false Shared01.fact368) (dec_false Shared01.fact347) (dec_false Shared01.fact346) (dec_false Shared01.fact356) (dec_false Shared01.fact351) (dec_false Shared01.fact345) (dec_false Shared01.fact352) (dec_true fact639) (dec_false Shared01.fact366) (dec_false Shared01.fact371) (dec_false Shared01.fact362) (dec_false Shared01.fact359) (dec_true Shared01.fact364) (dec_true Shared01.fact363) (dec_true Shared01.fact348)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, Shared01.fact369, realises957⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1592, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1592) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_true fact1605) (dec_false fact1606) (dec_false fact1607) (dec_true fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1616, realises960⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1617, fact1618, fact1620, fact1624, fact1625, fact1619, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1617) (dec_false fact1618) (dec_false fact1620) (dec_false fact1624) (dec_true fact1625) (dec_false fact1619) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_true fact1632) (dec_false fact1633) (dec_false fact1634) (dec_true fact1635) (dec_false fact1636) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_true fact1642) (dec_true fact1643) (dec_true fact1644)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1645, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1646, fact1658, fact1660, fact1663, fact1664, fact1659, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1646) (dec_false fact1658) (dec_false fact1660) (dec_false fact1663) (dec_true fact1664) (dec_false fact1659) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_true fact1671) (dec_false fact1672) (dec_false fact1673) (dec_true fact1674) (dec_false fact1675) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_true fact1680) (dec_true fact1681) (dec_true fact1682)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1683, realises962⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1684, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1684) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_true fact1689) (dec_true fact1690) (dec_true fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_true fact1697) (dec_false fact1698) (dec_false fact1699) (dec_true fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_true fact1705) (dec_true fact1706) (dec_true fact1707)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1708, realises963⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact1709, fact1714, fact1722, fact1720, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1737, fact1738, fact1739, fact1715, fact1740, fact1741⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact1709) (dec_false fact1714) (dec_false fact1722) (dec_false fact1720) (dec_true fact1723) (dec_true fact1724) (dec_true fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_true fact1731) (dec_false fact1732) (dec_false fact1733) (dec_true fact1734) (dec_false fact1735) (dec_false fact1737) (dec_false fact1738) (dec_false fact1739) (dec_true fact1715) (dec_true fact1740) (dec_true fact1741)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact1742, realises964⟩
-- 11111110000000010001111: irregular-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1064 : (TopologyByExample.TDSpace TopologyByExample.IrregularLattice) ∧ (T1Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.KCSpace TopologyByExample.IrregularLattice) ∧ (T2Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.DSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.SoberSpace TopologyByExample.IrregularLattice) ∧ (¬(AlexandrovDiscrete TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(CompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(LocallyCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(PrespectralSpace TopologyByExample.IrregularLattice)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice)) ∧ (¬(Finite TopologyByExample.IrregularLattice)) ∧ (Countable TopologyByExample.IrregularLattice) ∧ (FirstCountableTopology TopologyByExample.IrregularLattice) ∧ (SecondCountableTopology TopologyByExample.IrregularLattice) ∧ (BaireSpace TopologyByExample.IrregularLattice) := ⟨fact1231, fact1230, fact1234, fact1229, fact1237, fact1239, fact1241, fact1745, fact1746, fact1750, fact1749, fact1751, fact1754, fact1748, fact1755, fact1251, fact1756, fact1257, fact1757, fact1262, fact1758, fact1260, fact1266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1064 : Core.studyRow (TopologyByExample.IrregularLattice) = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  Core.mk_realises 7897215 (dec_true fact1231) (dec_true fact1230) (dec_true fact1234) (dec_true fact1229) (dec_true fact1237) (dec_true fact1239) (dec_true fact1241) (dec_false fact1745) (dec_false fact1746) (dec_false fact1750) (dec_false fact1749) (dec_false fact1751) (dec_false fact1754) (dec_false fact1748) (dec_false fact1755) (dec_true fact1251) (dec_false fact1756) (dec_false fact1257) (dec_false fact1757) (dec_true fact1262) (dec_true fact1758) (dec_true fact1260) (dec_true fact1266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1064 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IrregularLattice), inferInstance, fact1268, realises1064⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
