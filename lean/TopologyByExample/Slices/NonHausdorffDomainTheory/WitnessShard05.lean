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
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp15 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp27 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp30 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp31 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp33 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp35 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp38 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp39 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp40 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp41 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp42 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp45 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp46 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp47 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp49 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp50 := (TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp51 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp52 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp53 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp54 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp56 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp57 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp58 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp59 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp60 := TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp61 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp62 := (TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp63 := (TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp65 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)
private noncomputable abbrev sp66 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp67 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp68 := TopologyByExample.OpenExtension (TopologyByExample.KTopology)
private noncomputable abbrev sp69 := (TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp70 := (ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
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
private theorem fact2 : ¬(TopologyByExample.TDSpace (sp63)) :=
  have _h3 : Nonempty TopologyByExample.Telophase := condition0
  have _h5 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ _ _ Shared02.fact34 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(T1Space (sp63)) :=
  have _h8 : Nonempty TopologyByExample.Telophase := condition0
  have _h9 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ _ _ Shared01.fact346 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h12 : Nonempty TopologyByExample.Telophase := condition0
  have _h13 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic63 _ _ _ Shared01.fact340 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(T2Space (sp63)) :=
  have _h16 : Nonempty TopologyByExample.Telophase := condition0
  have _h17 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ _ _ Shared01.fact347 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : TopologyByExample.DSpace (sp63) :=
  propLogic37 _ _ _ Shared03.fact794 Shared02.fact28 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  have _h22 : Nonempty TopologyByExample.Telophase := condition0
  have _h23 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic66 _ _ _ _ _ Shared02.fact31 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  have _h26 : Nonempty TopologyByExample.Telophase := condition0
  have _h27 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ _ _ Shared02.fact32 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h30 : Nonempty TopologyByExample.Telophase := condition0
  have _h31 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ _ _ Shared02.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h34 : Nonempty TopologyByExample.Telophase := condition0
  have _h35 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic65 _ _ _ _ _ Shared02.fact861 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h38 : Nonempty TopologyByExample.Telophase := condition0
  have _h39 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ _ _ Shared02.fact6 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h42 : Nonempty TopologyByExample.Telophase := condition0
  have _h43 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ _ _ Shared02.fact5 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  have _h46 : Nonempty TopologyByExample.Telophase := condition0
  have _h47 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ _ _ Shared02.fact14 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact14 : ¬(CompactSpace (sp63)) :=
  have _h50 : Nonempty TopologyByExample.Telophase := condition0
  have _h51 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ _ _ Shared02.fact12 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact15 : ¬(LocallyCompactSpace (sp63)) :=
  have _h54 : Nonempty TopologyByExample.Telophase := condition0
  have _h55 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic63 _ _ _ Shared02.fact15 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact16 : ¬(PrespectralSpace (sp63)) :=
  have _h58 : Nonempty TopologyByExample.Telophase := condition0
  have _h59 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ _ _ Shared02.fact16 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h62 : Nonempty TopologyByExample.Telophase := condition0
  have _h63 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic36 _ _ _ _ _ Shared03.fact790 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact18 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h66 : Nonempty TopologyByExample.Telophase := condition0
  have _h67 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ _ _ Shared02.fact25 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h70 : Nonempty TopologyByExample.Telophase := condition0
  have _h71 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ _ _ Shared01.fact349 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact20 : ¬(Finite (sp63)) :=
  have _h74 : Nonempty TopologyByExample.Telophase := condition0
  have _h75 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic26 _ _ _ Shared02.fact19 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact21 : ¬(Countable (sp63)) :=
  have _h78 : Nonempty TopologyByExample.Telophase := condition0
  have _h79 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic32 _ _ _ Shared02.fact848 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact22 : ¬(FirstCountableTopology (sp63)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition0
  propLogic16 _ _ Shared02.fact0 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : ¬(SecondCountableTopology (sp63)) :=
  have _h85 : Nonempty TopologyByExample.Telophase := condition0
  propLogic16 _ _ Shared02.fact4 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(BaireSpace (sp63)) :=
  have _h88 : Nonempty TopologyByExample.Telophase := condition0
  have _h89 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic64 _ _ _ _ _ _ _ Shared01.fact331 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact25 : T0Space (sp63) :=
  propLogic37 _ _ _ Shared03.fact802 Shared02.fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact26 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic69 _ _ _ Shared03.fact780 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact27 : ¬(T1Space (sp30)) :=
  propLogic69 _ _ _ Shared03.fact783 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic69 _ _ _ Shared00.fact1034 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact29 : ¬(T2Space (sp30)) :=
  propLogic69 _ _ _ Shared00.fact1040 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact30 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic69 _ _ _ Shared03.fact438 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic69 _ _ _ Shared03.fact481 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic69 _ _ _ Shared03.fact482 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact33 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic69 _ _ _ Shared03.fact1041 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact34 : TopologyByExample.ScottTopologySpace (sp58) :=
  propLogic72 _ _ _ Shared02.fact27 Shared03.fact1023 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact35 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic71 _ _ _ Shared03.fact454 fact34 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact36 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic69 _ _ _ Shared03.fact1044 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact37 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic25 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact38 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic70 _ _ _ fact37 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact39 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic25 _ _ _ Shared02.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact40 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic70 _ _ _ fact39 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact41 : ¬(CompactSpace (sp30)) :=
  propLogic69 _ _ _ Shared03.fact1051 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact42 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic25 _ _ _ Shared02.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact43 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic70 _ _ _ fact42 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact44 : ¬(PrespectralSpace (sp30)) :=
  propLogic69 _ _ _ Shared03.fact1043 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact45 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic35 _ _ _ Shared03.fact430 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact46 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic70 _ _ _ fact45 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact47 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic69 _ _ _ Shared00.fact1035 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact48 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic69 _ _ _ Shared00.fact1041 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact49 : ¬(Finite (sp30)) :=
  propLogic69 _ _ _ Shared00.fact1031 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact50 : ¬(Countable (sp30)) :=
  propLogic69 _ _ _ Shared03.fact1040 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact51 : ¬(FirstCountableTopology (sp58)) :=
  propLogic25 _ _ _ Shared02.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact52 : ¬(FirstCountableTopology (sp30)) :=
  propLogic70 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact53 : ¬(SecondCountableTopology (sp58)) :=
  propLogic25 _ _ _ Shared02.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact54 : ¬(SecondCountableTopology (sp30)) :=
  propLogic70 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact55 : ¬(BaireSpace (sp30)) :=
  propLogic69 _ _ _ Shared03.fact767 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact56 : T0Space (sp58) :=
  propLogic72 _ _ _ Shared02.fact36 Shared03.fact487 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact57 : T0Space (sp30) :=
  propLogic71 _ _ _ Shared03.fact480 fact56 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact58 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic32 _ _ _ Shared02.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact59 : ¬(T1Space (sp46)) :=
  propLogic32 _ _ _ Shared01.fact346 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact60 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic32 _ _ _ Shared01.fact340 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact61 : ¬(T2Space (sp46)) :=
  propLogic32 _ _ _ Shared01.fact347 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact62 : TopologyByExample.DSpace (sp46) :=
  propLogic29 _ _ _ Shared02.fact28 Shared03.fact468 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic32 _ _ _ Shared02.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact64 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic32 _ _ _ Shared02.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact65 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic32 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact66 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic29 _ _ _ Shared02.fact27 Shared03.fact469 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic32 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact68 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic32 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact69 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic32 _ _ _ Shared02.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact70 : ¬(CompactSpace (sp46)) :=
  propLogic32 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact71 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic32 _ _ _ Shared02.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact72 : ¬(PrespectralSpace (sp46)) :=
  propLogic32 _ _ _ Shared02.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact73 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic26 _ _ _ Shared03.fact433 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic32 _ _ _ Shared02.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic32 _ _ _ Shared01.fact349 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact76 : ¬(Finite (sp46)) :=
  propLogic32 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact77 : ¬(Countable (sp46)) :=
  propLogic26 _ _ _ Shared03.fact728 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact78 : ¬(FirstCountableTopology (sp46)) :=
  propLogic32 _ _ _ Shared02.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact79 : ¬(SecondCountableTopology (sp46)) :=
  propLogic32 _ _ _ Shared02.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact80 : ¬(BaireSpace (sp46)) :=
  propLogic32 _ _ _ Shared01.fact331 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact81 : T0Space (sp46) :=
  propLogic29 _ _ _ Shared02.fact36 Shared03.fact489 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition82 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h208 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h208
private theorem fact83 : ¬(TopologyByExample.TDSpace (sp62)) :=
  have _h207 : Nonempty TopologyByExample.Telophase := condition0
  have _h209 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ _ _ Shared00.fact430 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact84 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic26 _ _ _ fact83 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact85 : ¬(T1Space (sp62)) :=
  have _h214 : Nonempty TopologyByExample.Telophase := condition0
  have _h215 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ _ _ Shared00.fact431 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact86 : ¬(T1Space (sp35)) :=
  propLogic26 _ _ _ fact85 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact87 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h220 : Nonempty TopologyByExample.Telophase := condition0
  have _h221 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic63 _ _ _ Shared00.fact426 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact88 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic26 _ _ _ fact87 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact89 : ¬(T2Space (sp62)) :=
  have _h226 : Nonempty TopologyByExample.Telophase := condition0
  have _h227 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ _ _ Shared00.fact432 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact90 : ¬(T2Space (sp35)) :=
  propLogic26 _ _ _ fact89 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact91 : ¬(TopologyByExample.DSpace (sp62)) :=
  have _h232 : Nonempty TopologyByExample.Telophase := condition0
  have _h233 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ _ _ Shared00.fact422 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact92 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic26 _ _ _ fact91 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact93 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  have _h238 : Nonempty TopologyByExample.Telophase := condition0
  have _h239 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic66 _ _ _ _ _ Shared00.fact425 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact94 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic26 _ _ _ fact93 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact95 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  have _h244 : Nonempty TopologyByExample.Telophase := condition0
  have _h245 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ _ _ Shared00.fact429 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact96 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic26 _ _ _ fact95 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact97 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h250 : Nonempty TopologyByExample.Telophase := condition0
  have _h251 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ _ _ Shared00.fact413 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact98 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic26 _ _ _ fact97 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact99 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h256 : Nonempty TopologyByExample.Telophase := condition0
  have _h257 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic66 _ _ _ _ _ Shared00.fact428 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact100 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic26 _ _ _ fact99 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact101 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h262 : Nonempty TopologyByExample.Telophase := condition0
  have _h263 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ _ _ Shared00.fact416 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact102 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic26 _ _ _ fact101 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact103 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h268 : Nonempty TopologyByExample.Telophase := condition0
  have _h269 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ _ _ Shared00.fact415 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact104 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic26 _ _ _ fact103 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact105 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic37 _ _ _ Shared02.fact843 Shared00.fact421 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact106 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic29 _ _ _ Shared03.fact580 fact105 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact107 : ¬(CompactSpace (sp62)) :=
  have _h278 : Nonempty TopologyByExample.Telophase := condition0
  have _h279 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ _ _ Shared00.fact419 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact108 : ¬(CompactSpace (sp35)) :=
  propLogic26 _ _ _ fact107 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact109 : ¬(LocallyCompactSpace (sp62)) :=
  have _h284 : Nonempty TopologyByExample.Telophase := condition0
  have _h285 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic63 _ _ _ Shared00.fact414 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact110 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic26 _ _ _ fact109 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact111 : ¬(PrespectralSpace (sp62)) :=
  have _h290 : Nonempty TopologyByExample.Telophase := condition0
  have _h291 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ _ _ Shared00.fact420 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact112 : ¬(PrespectralSpace (sp35)) :=
  propLogic26 _ _ _ fact111 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact113 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h296 : Nonempty TopologyByExample.Telophase := condition0
  have _h297 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic36 _ _ _ _ _ Shared03.fact790 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact114 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic26 _ _ _ fact113 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact115 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h302 : Nonempty TopologyByExample.Telophase := condition0
  have _h303 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ _ _ Shared00.fact427 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact116 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic26 _ _ _ fact115 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact117 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h308 : Nonempty TopologyByExample.Telophase := condition0
  have _h309 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ _ _ Shared00.fact434 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic26 _ _ _ fact117 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact119 : ¬(Finite (sp62)) :=
  have _h314 : Nonempty TopologyByExample.Telophase := condition0
  have _h315 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ _ _ Shared00.fact423 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact120 : ¬(Finite (sp35)) :=
  propLogic26 _ _ _ fact119 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact121 : ¬(Countable (sp62)) :=
  have _h320 : Nonempty TopologyByExample.Telophase := condition0
  have _h321 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic26 _ _ _ Shared00.fact412 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact122 : ¬(Countable (sp35)) :=
  propLogic26 _ _ _ fact121 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact123 : ¬(FirstCountableTopology (sp35)) :=
  propLogic32 _ _ _ Shared03.fact561 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact124 : ¬(SecondCountableTopology (sp35)) :=
  propLogic32 _ _ _ Shared03.fact698 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact125 : ¬(BaireSpace (sp62)) :=
  have _h330 : Nonempty TopologyByExample.Telophase := condition0
  have _h331 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  propLogic64 _ _ _ _ _ _ _ Shared00.fact417 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact126 : ¬(BaireSpace (sp35)) :=
  propLogic26 _ _ _ fact125 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact127 : T0Space (sp62) :=
  propLogic37 _ _ _ Shared03.fact802 Shared00.fact410 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact128 : T0Space (sp35) :=
  propLogic29 _ _ _ Shared03.fact597 fact127 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact129 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic28 _ _ fact2 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition130 : Nonempty (sp63) := by
  have h342 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h342
  have h343 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h343
  have h341 : Nonempty (sp63) := inferInstance
  exact h341
private theorem fact131 : ¬(T1Space (sp45)) :=
  have _h344 : Nonempty (sp63) := condition130
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact132 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h347 : Nonempty (sp63) := condition130
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact133 : ¬(T2Space (sp45)) :=
  have _h350 : Nonempty (sp63) := condition130
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact134 : TopologyByExample.DSpace (sp45) :=
  propLogic30 _ _ fact6 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact135 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic28 _ _ fact7 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact136 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic28 _ _ fact8 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact137 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic28 _ _ fact9 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact138 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic28 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact139 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic28 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact140 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic28 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact141 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic28 _ _ fact13 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact142 : CompactSpace (sp45) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact143 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic28 _ _ fact15 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact144 : ¬(PrespectralSpace (sp45)) :=
  propLogic28 _ _ fact16 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact145 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic28 _ _ fact17 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact146 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic28 _ _ fact18 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact147 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h379 : Nonempty (sp63) := condition130
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact148 : ¬(Finite (sp45)) :=
  propLogic28 _ _ fact20 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact149 : ¬(Countable (sp45)) :=
  propLogic28 _ _ fact21 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact150 : ¬(FirstCountableTopology (sp45)) :=
  propLogic28 _ _ fact22 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact151 : ¬(SecondCountableTopology (sp45)) :=
  propLogic28 _ _ fact23 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact152 : ¬(BaireSpace (sp45)) :=
  propLogic28 _ _ fact24 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact153 : T0Space (sp45) :=
  propLogic30 _ _ fact25 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact154 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic28 _ _ fact26 («conditional_rule.open-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition155 : Nonempty TopologyByExample.RealScottSpace := by
  have h397 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition156 : Nonempty (sp30) := by
  have h398 : Nonempty TopologyByExample.RealScottSpace := condition155
  let : Nonempty TopologyByExample.RealScottSpace := h398
  have h396 : Nonempty (sp30) := inferInstance
  exact h396
private theorem fact157 : ¬(T1Space (sp9)) :=
  have _h399 : Nonempty (sp30) := condition156
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp30)))
private theorem fact158 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h402 : Nonempty (sp30) := condition156
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp30)))
private theorem fact159 : ¬(T2Space (sp9)) :=
  have _h405 : Nonempty (sp30) := condition156
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp30)))
private theorem fact160 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic28 _ _ fact30 («conditional_rule.open-extension-d-space» (X := (sp30)))
private theorem fact161 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic28 _ _ fact31 («conditional_rule.open-extension-well-filtered» (X := (sp30)))
private theorem fact162 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic28 _ _ fact32 («conditional_rule.open-extension-sober» (X := (sp30)))
private theorem fact163 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic28 _ _ fact33 («conditional_rule.open-extension-alexandrov» (X := (sp30)))
private theorem fact164 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic30 _ _ fact35 («conditional_rule.open-extension-scott» (X := (sp30)))
private theorem fact165 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic28 _ _ fact36 («conditional_rule.open-extension-b-space» (X := (sp30)))
private theorem fact166 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic28 _ _ fact38 («conditional_rule.open-extension-c-space» (X := (sp30)))
private theorem fact167 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic28 _ _ fact40 («conditional_rule.open-extension-core-compact» (X := (sp30)))
private theorem fact168 : CompactSpace (sp9) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp30)))
private theorem fact169 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic28 _ _ fact43 («conditional_rule.open-extension-locally-compact» (X := (sp30)))
private theorem fact170 : ¬(PrespectralSpace (sp9)) :=
  propLogic28 _ _ fact44 («conditional_rule.open-extension-compact-open-basis» (X := (sp30)))
private theorem fact171 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic28 _ _ fact46 («conditional_rule.open-extension-coherent» (X := (sp30)))
private theorem fact172 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic28 _ _ fact47 («conditional_rule.open-extension-noetherian» (X := (sp30)))
private theorem fact173 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h434 : Nonempty (sp30) := condition156
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact174 : ¬(Finite (sp9)) :=
  propLogic28 _ _ fact49 («conditional_rule.open-extension-finite» (X := (sp30)))
private theorem fact175 : ¬(Countable (sp9)) :=
  propLogic28 _ _ fact50 («conditional_rule.open-extension-countable» (X := (sp30)))
private theorem fact176 : ¬(FirstCountableTopology (sp9)) :=
  propLogic28 _ _ fact52 («conditional_rule.open-extension-first-countable» (X := (sp30)))
private theorem fact177 : ¬(SecondCountableTopology (sp9)) :=
  propLogic28 _ _ fact54 («conditional_rule.open-extension-second-countable» (X := (sp30)))
private theorem fact178 : ¬(BaireSpace (sp9)) :=
  propLogic28 _ _ fact55 («conditional_rule.open-extension-baire» (X := (sp30)))
private theorem fact179 : T0Space (sp9) :=
  propLogic30 _ _ fact57 («conditional_rule.open-extension-t0» (X := (sp30)))
private theorem fact180 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic28 _ _ fact58 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition181 : Nonempty (sp46) := by
  have h452 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h452
  have h451 : Nonempty (sp46) := inferInstance
  exact h451
private theorem fact182 : ¬(T1Space (sp21)) :=
  have _h453 : Nonempty (sp46) := condition181
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact183 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h456 : Nonempty (sp46) := condition181
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact184 : ¬(T2Space (sp21)) :=
  have _h459 : Nonempty (sp46) := condition181
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact185 : TopologyByExample.DSpace (sp21) :=
  propLogic30 _ _ fact62 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact186 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic28 _ _ fact63 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact187 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic28 _ _ fact64 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact188 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic28 _ _ fact65 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact189 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic30 _ _ fact66 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact190 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic28 _ _ fact67 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact191 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic28 _ _ fact68 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact192 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic28 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact193 : CompactSpace (sp21) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact194 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic28 _ _ fact71 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact195 : ¬(PrespectralSpace (sp21)) :=
  propLogic28 _ _ fact72 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact196 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic28 _ _ fact73 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact197 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic28 _ _ fact74 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact198 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h488 : Nonempty (sp46) := condition181
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact199 : ¬(Finite (sp21)) :=
  propLogic28 _ _ fact76 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact200 : ¬(Countable (sp21)) :=
  propLogic28 _ _ fact77 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact201 : ¬(FirstCountableTopology (sp21)) :=
  propLogic28 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact202 : ¬(SecondCountableTopology (sp21)) :=
  propLogic28 _ _ fact79 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact203 : ¬(BaireSpace (sp21)) :=
  propLogic28 _ _ fact80 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact204 : T0Space (sp21) :=
  propLogic30 _ _ fact81 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact205 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic28 _ _ fact84 («conditional_rule.open-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition206 : Nonempty TopologyByExample.SpecRealSpace := by
  have h506 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition207 : Nonempty (sp35) := by
  have h507 : Nonempty TopologyByExample.SpecRealSpace := condition206
  let : Nonempty TopologyByExample.SpecRealSpace := h507
  have h505 : Nonempty (sp35) := inferInstance
  exact h505
private theorem fact208 : ¬(T1Space (sp15)) :=
  have _h508 : Nonempty (sp35) := condition207
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact209 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h511 : Nonempty (sp35) := condition207
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact210 : ¬(T2Space (sp15)) :=
  have _h514 : Nonempty (sp35) := condition207
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact211 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic28 _ _ fact92 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact212 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic28 _ _ fact94 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact213 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic28 _ _ fact96 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact214 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic28 _ _ fact98 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact215 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic28 _ _ fact100 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact216 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic28 _ _ fact102 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact217 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic28 _ _ fact104 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact218 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic30 _ _ fact106 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact219 : CompactSpace (sp15) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact220 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic28 _ _ fact110 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact221 : ¬(PrespectralSpace (sp15)) :=
  propLogic28 _ _ fact112 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact222 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic28 _ _ fact114 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact223 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic28 _ _ fact116 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact224 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h543 : Nonempty (sp35) := condition207
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact225 : ¬(Finite (sp15)) :=
  propLogic28 _ _ fact120 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact226 : ¬(Countable (sp15)) :=
  propLogic28 _ _ fact122 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact227 : ¬(FirstCountableTopology (sp15)) :=
  propLogic28 _ _ fact123 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact228 : ¬(SecondCountableTopology (sp15)) :=
  propLogic28 _ _ fact124 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact229 : ¬(BaireSpace (sp15)) :=
  propLogic28 _ _ fact126 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact230 : T0Space (sp15) :=
  propLogic30 _ _ fact128 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact231 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic26 _ _ _ Shared02.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact232 : ¬(T1Space (sp56)) :=
  propLogic26 _ _ _ Shared01.fact346 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact233 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic26 _ _ _ Shared01.fact340 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact234 : ¬(T2Space (sp56)) :=
  propLogic26 _ _ _ Shared01.fact347 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact235 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic32 _ _ _ Shared03.fact438 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact236 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic26 _ _ _ Shared02.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact237 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic26 _ _ _ Shared02.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact238 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic26 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact239 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic29 _ _ _ Shared03.fact454 Shared02.fact27 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact240 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic26 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact241 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic26 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact242 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic26 _ _ _ Shared02.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact243 : ¬(CompactSpace (sp56)) :=
  propLogic26 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact244 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic26 _ _ _ Shared02.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact245 : ¬(PrespectralSpace (sp56)) :=
  propLogic26 _ _ _ Shared02.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact246 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic29 _ _ _ Shared03.fact1048 Shared02.fact10 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact247 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic26 _ _ _ Shared02.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact248 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic26 _ _ _ Shared01.fact349 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact249 : ¬(Finite (sp56)) :=
  propLogic26 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact250 : ¬(Countable (sp56)) :=
  propLogic32 _ _ _ Shared03.fact1040 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact251 : ¬(FirstCountableTopology (sp56)) :=
  propLogic26 _ _ _ Shared02.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact252 : ¬(SecondCountableTopology (sp56)) :=
  propLogic26 _ _ _ Shared02.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact253 : ¬(BaireSpace (sp56)) :=
  propLogic26 _ _ _ Shared01.fact331 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact254 : T0Space (sp56) :=
  propLogic29 _ _ _ Shared03.fact480 Shared02.fact36 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact255 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic26 _ _ _ Shared02.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact256 : ¬(T1Space (sp39)) :=
  propLogic32 _ _ _ Shared01.fact311 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact257 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic32 _ _ _ Shared01.fact295 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact258 : ¬(T2Space (sp39)) :=
  propLogic32 _ _ _ Shared01.fact313 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact259 : TopologyByExample.DSpace (sp39) :=
  propLogic29 _ _ _ Shared02.fact697 Shared02.fact28 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact260 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic26 _ _ _ Shared02.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact261 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic26 _ _ _ Shared02.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact262 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic26 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact263 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic29 _ _ _ Shared02.fact980 Shared02.fact27 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact264 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic26 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact265 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic26 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact266 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic26 _ _ _ Shared02.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact267 : ¬(CompactSpace (sp39)) :=
  propLogic26 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact268 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic26 _ _ _ Shared02.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact269 : ¬(PrespectralSpace (sp39)) :=
  propLogic26 _ _ _ Shared02.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact270 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic29 _ _ _ Shared02.fact968 Shared02.fact10 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact271 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic32 _ _ _ Shared01.fact287 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact272 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic32 _ _ _ Shared01.fact324 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact273 : ¬(Finite (sp39)) :=
  propLogic32 _ _ _ Shared01.fact288 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact274 : ¬(Countable (sp39)) :=
  propLogic32 _ _ _ Shared01.fact285 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact275 : ¬(FirstCountableTopology (sp39)) :=
  propLogic26 _ _ _ Shared02.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact276 : ¬(SecondCountableTopology (sp39)) :=
  propLogic32 _ _ _ Shared02.fact708 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact277 : ¬(BaireSpace (sp39)) :=
  propLogic26 _ _ _ Shared01.fact331 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact278 : T0Space (sp39) :=
  propLogic29 _ _ _ Shared02.fact720 Shared02.fact36 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact279 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic26 _ _ _ Shared00.fact430 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact280 : ¬(T1Space (sp59)) :=
  propLogic26 _ _ _ Shared00.fact431 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact281 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic26 _ _ _ Shared00.fact426 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact282 : ¬(T2Space (sp59)) :=
  propLogic26 _ _ _ Shared00.fact432 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact283 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic26 _ _ _ Shared00.fact422 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact284 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic26 _ _ _ Shared00.fact425 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact285 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic26 _ _ _ Shared00.fact429 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact286 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic26 _ _ _ Shared00.fact413 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact287 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic26 _ _ _ Shared00.fact428 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact288 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic26 _ _ _ Shared00.fact416 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact289 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic26 _ _ _ Shared00.fact415 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact290 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic29 _ _ _ Shared03.fact580 Shared00.fact421 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact291 : ¬(CompactSpace (sp59)) :=
  propLogic26 _ _ _ Shared00.fact419 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact292 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic26 _ _ _ Shared00.fact414 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact293 : ¬(PrespectralSpace (sp59)) :=
  propLogic26 _ _ _ Shared00.fact420 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact294 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic29 _ _ _ Shared02.fact911 Shared00.fact418 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact295 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic26 _ _ _ Shared00.fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact296 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic26 _ _ _ Shared00.fact434 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact297 : ¬(Finite (sp59)) :=
  propLogic26 _ _ _ Shared00.fact423 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact298 : ¬(Countable (sp59)) :=
  propLogic26 _ _ _ Shared00.fact412 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact299 : ¬(FirstCountableTopology (sp59)) :=
  propLogic32 _ _ _ Shared03.fact561 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact300 : ¬(SecondCountableTopology (sp59)) :=
  propLogic32 _ _ _ Shared03.fact698 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact301 : ¬(BaireSpace (sp59)) :=
  propLogic26 _ _ _ Shared00.fact417 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact302 : T0Space (sp59) :=
  propLogic29 _ _ _ Shared03.fact597 Shared00.fact410 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact303 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic28 _ _ fact231 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition304 : Nonempty (sp56) := by
  have h705 : Nonempty TopologyByExample.RealScottSpace := condition155
  let : Nonempty TopologyByExample.RealScottSpace := h705
  have h704 : Nonempty (sp56) := inferInstance
  exact h704
private theorem fact305 : ¬(T1Space (sp34)) :=
  have _h706 : Nonempty (sp56) := condition304
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact306 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h709 : Nonempty (sp56) := condition304
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact307 : ¬(T2Space (sp34)) :=
  have _h712 : Nonempty (sp56) := condition304
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact308 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic28 _ _ fact235 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact309 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic28 _ _ fact236 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact310 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic28 _ _ fact237 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact311 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic28 _ _ fact238 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact312 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic30 _ _ fact239 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact313 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic28 _ _ fact240 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact314 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic28 _ _ fact241 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact315 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic28 _ _ fact242 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact316 : CompactSpace (sp34) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact317 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic28 _ _ fact244 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact318 : ¬(PrespectralSpace (sp34)) :=
  propLogic28 _ _ fact245 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact319 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic30 _ _ fact246 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact320 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic28 _ _ fact247 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact321 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h741 : Nonempty (sp56) := condition304
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact322 : ¬(Finite (sp34)) :=
  propLogic28 _ _ fact249 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact323 : ¬(Countable (sp34)) :=
  propLogic28 _ _ fact250 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact324 : ¬(FirstCountableTopology (sp34)) :=
  propLogic28 _ _ fact251 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact325 : ¬(SecondCountableTopology (sp34)) :=
  propLogic28 _ _ fact252 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact326 : ¬(BaireSpace (sp34)) :=
  propLogic28 _ _ fact253 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact327 : T0Space (sp34) :=
  propLogic30 _ _ fact254 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact328 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic28 _ _ fact255 («conditional_rule.open-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition329 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h760 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h760
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition330 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h761 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition329
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h761
  have h759 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition331 : Nonempty (sp39) := by
  have h762 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition330
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h762
  have h758 : Nonempty (sp39) := inferInstance
  exact h758
private theorem fact332 : ¬(T1Space (sp18)) :=
  have _h763 : Nonempty (sp39) := condition331
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact333 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h766 : Nonempty (sp39) := condition331
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact334 : ¬(T2Space (sp18)) :=
  have _h769 : Nonempty (sp39) := condition331
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact335 : TopologyByExample.DSpace (sp18) :=
  propLogic30 _ _ fact259 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact336 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic28 _ _ fact260 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact337 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic28 _ _ fact261 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact338 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic28 _ _ fact262 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact339 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic30 _ _ fact263 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact340 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic28 _ _ fact264 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact341 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic28 _ _ fact265 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact342 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic28 _ _ fact266 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact343 : CompactSpace (sp18) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact344 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic28 _ _ fact268 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact345 : ¬(PrespectralSpace (sp18)) :=
  propLogic28 _ _ fact269 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact346 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic30 _ _ fact270 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact347 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic28 _ _ fact271 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact348 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h798 : Nonempty (sp39) := condition331
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact349 : ¬(Finite (sp18)) :=
  propLogic28 _ _ fact273 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact350 : ¬(Countable (sp18)) :=
  propLogic28 _ _ fact274 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact351 : ¬(FirstCountableTopology (sp18)) :=
  propLogic28 _ _ fact275 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact352 : ¬(SecondCountableTopology (sp18)) :=
  propLogic28 _ _ fact276 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact353 : ¬(BaireSpace (sp18)) :=
  propLogic28 _ _ fact277 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact354 : T0Space (sp18) :=
  propLogic30 _ _ fact278 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact355 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic28 _ _ fact279 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition356 : Nonempty (sp59) := by
  have h816 : Nonempty TopologyByExample.SpecRealSpace := condition206
  let : Nonempty TopologyByExample.SpecRealSpace := h816
  have h815 : Nonempty (sp59) := inferInstance
  exact h815
private theorem fact357 : ¬(T1Space (sp38)) :=
  have _h817 : Nonempty (sp59) := condition356
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact358 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h820 : Nonempty (sp59) := condition356
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact359 : ¬(T2Space (sp38)) :=
  have _h823 : Nonempty (sp59) := condition356
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact360 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic28 _ _ fact283 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact361 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic28 _ _ fact284 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact362 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic28 _ _ fact285 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact363 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic28 _ _ fact286 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact364 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic28 _ _ fact287 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact365 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic28 _ _ fact288 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact366 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic28 _ _ fact289 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact367 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic30 _ _ fact290 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact368 : CompactSpace (sp38) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact369 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic28 _ _ fact292 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact370 : ¬(PrespectralSpace (sp38)) :=
  propLogic28 _ _ fact293 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact371 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic30 _ _ fact294 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact372 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic28 _ _ fact295 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact373 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h852 : Nonempty (sp59) := condition356
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact374 : ¬(Finite (sp38)) :=
  propLogic28 _ _ fact297 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact375 : ¬(Countable (sp38)) :=
  propLogic28 _ _ fact298 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact376 : ¬(FirstCountableTopology (sp38)) :=
  propLogic28 _ _ fact299 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact377 : ¬(SecondCountableTopology (sp38)) :=
  propLogic28 _ _ fact300 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact378 : ¬(BaireSpace (sp38)) :=
  propLogic28 _ _ fact301 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact379 : T0Space (sp38) :=
  propLogic30 _ _ fact302 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact380 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact381 : ¬(T1Space (sp31)) :=
  propLogic32 _ _ _ Shared01.fact346 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact382 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic32 _ _ _ Shared01.fact340 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact383 : ¬(T2Space (sp31)) :=
  propLogic32 _ _ _ Shared01.fact347 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact384 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic26 _ _ _ Shared03.fact1022 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact385 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact386 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact387 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic32 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact388 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic29 _ _ _ Shared02.fact27 Shared03.fact1024 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact389 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact390 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact391 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact392 : ¬(CompactSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact393 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact394 : ¬(PrespectralSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact395 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic26 _ _ _ Shared03.fact1020 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact396 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact397 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic32 _ _ _ Shared01.fact349 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact398 : ¬(Finite (sp31)) :=
  propLogic32 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact399 : Countable (sp31) :=
  propLogic29 _ _ _ Shared02.fact3 Shared03.fact1021 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact400 : ¬(FirstCountableTopology (sp31)) :=
  propLogic32 _ _ _ Shared02.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact401 : ¬(SecondCountableTopology (sp31)) :=
  propLogic32 _ _ _ Shared02.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact402 : ¬(BaireSpace (sp31)) :=
  propLogic32 _ _ _ Shared01.fact331 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact403 : T0Space (sp31) :=
  propLogic29 _ _ _ Shared02.fact36 Shared03.fact1025 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact404 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic25 _ _ _ Shared02.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact405 : ¬(T1Space (sp58)) :=
  propLogic25 _ _ _ Shared01.fact346 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact406 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic25 _ _ _ Shared01.fact340 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact407 : ¬(T2Space (sp58)) :=
  propLogic25 _ _ _ Shared01.fact347 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact408 : TopologyByExample.DSpace (sp58) :=
  propLogic72 _ _ _ Shared02.fact28 Shared03.fact464 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact409 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic25 _ _ _ Shared02.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact410 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic25 _ _ _ Shared02.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact411 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic25 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact412 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic25 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact413 : ¬(CompactSpace (sp58)) :=
  propLogic25 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact414 : ¬(PrespectralSpace (sp58)) :=
  propLogic25 _ _ _ Shared02.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact415 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic25 _ _ _ Shared02.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact416 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic25 _ _ _ Shared01.fact349 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact417 : ¬(Finite (sp58)) :=
  propLogic25 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact418 : Countable (sp58) :=
  propLogic72 _ _ _ Shared02.fact3 Shared03.fact738 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact419 : ¬(BaireSpace (sp58)) :=
  propLogic25 _ _ _ Shared01.fact331 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact420 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic28 _ _ fact380 («conditional_rule.open-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition421 : Nonempty (sp31) := by
  have h950 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h950
  have h949 : Nonempty (sp31) := inferInstance
  exact h949
private theorem fact422 : ¬(T1Space (sp10)) :=
  have _h951 : Nonempty (sp31) := condition421
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp31)))
private theorem fact423 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h954 : Nonempty (sp31) := condition421
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp31)))
private theorem fact424 : ¬(T2Space (sp10)) :=
  have _h957 : Nonempty (sp31) := condition421
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp31)))
private theorem fact425 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic28 _ _ fact384 («conditional_rule.open-extension-d-space» (X := (sp31)))
private theorem fact426 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic28 _ _ fact385 («conditional_rule.open-extension-well-filtered» (X := (sp31)))
private theorem fact427 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic28 _ _ fact386 («conditional_rule.open-extension-sober» (X := (sp31)))
private theorem fact428 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic28 _ _ fact387 («conditional_rule.open-extension-alexandrov» (X := (sp31)))
private theorem fact429 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic30 _ _ fact388 («conditional_rule.open-extension-scott» (X := (sp31)))
private theorem fact430 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic28 _ _ fact389 («conditional_rule.open-extension-b-space» (X := (sp31)))
private theorem fact431 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic28 _ _ fact390 («conditional_rule.open-extension-c-space» (X := (sp31)))
private theorem fact432 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic28 _ _ fact391 («conditional_rule.open-extension-core-compact» (X := (sp31)))
private theorem fact433 : CompactSpace (sp10) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp31)))
private theorem fact434 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic28 _ _ fact393 («conditional_rule.open-extension-locally-compact» (X := (sp31)))
private theorem fact435 : ¬(PrespectralSpace (sp10)) :=
  propLogic28 _ _ fact394 («conditional_rule.open-extension-compact-open-basis» (X := (sp31)))
private theorem fact436 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic28 _ _ fact395 («conditional_rule.open-extension-coherent» (X := (sp31)))
private theorem fact437 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic28 _ _ fact396 («conditional_rule.open-extension-noetherian» (X := (sp31)))
private theorem fact438 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h986 : Nonempty (sp31) := condition421
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact439 : ¬(Finite (sp10)) :=
  propLogic28 _ _ fact398 («conditional_rule.open-extension-finite» (X := (sp31)))
private theorem fact440 : Countable (sp10) :=
  propLogic30 _ _ fact399 («conditional_rule.open-extension-countable» (X := (sp31)))
private theorem fact441 : ¬(FirstCountableTopology (sp10)) :=
  propLogic28 _ _ fact400 («conditional_rule.open-extension-first-countable» (X := (sp31)))
private theorem fact442 : ¬(SecondCountableTopology (sp10)) :=
  propLogic28 _ _ fact401 («conditional_rule.open-extension-second-countable» (X := (sp31)))
private theorem fact443 : ¬(BaireSpace (sp10)) :=
  propLogic28 _ _ fact402 («conditional_rule.open-extension-baire» (X := (sp31)))
private theorem fact444 : T0Space (sp10) :=
  propLogic30 _ _ fact403 («conditional_rule.open-extension-t0» (X := (sp31)))
private theorem fact445 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic28 _ _ fact404 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition446 : Nonempty (sp58) := by
  have h1004 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1004
  have h1003 : Nonempty (sp58) := inferInstance
  exact h1003
private theorem fact447 : ¬(T1Space (sp37)) :=
  have _h1005 : Nonempty (sp58) := condition446
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact448 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h1008 : Nonempty (sp58) := condition446
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact449 : ¬(T2Space (sp37)) :=
  have _h1011 : Nonempty (sp58) := condition446
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact450 : TopologyByExample.DSpace (sp37) :=
  propLogic30 _ _ fact408 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact451 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic28 _ _ fact409 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact452 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic28 _ _ fact410 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact453 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic28 _ _ fact411 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact454 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic30 _ _ fact34 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact455 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic28 _ _ fact412 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact456 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic28 _ _ fact37 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact457 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic28 _ _ fact39 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact458 : CompactSpace (sp37) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact459 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic28 _ _ fact42 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact460 : ¬(PrespectralSpace (sp37)) :=
  propLogic28 _ _ fact414 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact461 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic28 _ _ fact45 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact462 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic28 _ _ fact415 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact463 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h1040 : Nonempty (sp58) := condition446
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact464 : ¬(Finite (sp37)) :=
  propLogic28 _ _ fact417 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact465 : Countable (sp37) :=
  propLogic30 _ _ fact418 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact466 : ¬(FirstCountableTopology (sp37)) :=
  propLogic28 _ _ fact51 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact467 : ¬(SecondCountableTopology (sp37)) :=
  propLogic28 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact468 : ¬(BaireSpace (sp37)) :=
  propLogic28 _ _ fact419 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact469 : T0Space (sp37) :=
  propLogic30 _ _ fact56 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact470 : ¬(TopologyByExample.TDSpace (sp70)) :=
  propLogic26 _ _ _ Shared02.fact34 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact471 : ¬(T1Space (sp70)) :=
  propLogic26 _ _ _ Shared01.fact346 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact472 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic26 _ _ _ Shared01.fact340 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact473 : ¬(T2Space (sp70)) :=
  propLogic26 _ _ _ Shared01.fact347 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact474 : TopologyByExample.DSpace (sp70) :=
  propLogic29 _ _ _ Shared03.fact869 Shared02.fact28 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact475 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic26 _ _ _ Shared02.fact31 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact476 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic26 _ _ _ Shared02.fact32 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact477 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic26 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact478 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic32 _ _ _ Shared03.fact873 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact479 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic26 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact480 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic26 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact481 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic26 _ _ _ Shared02.fact14 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact482 : ¬(CompactSpace (sp70)) :=
  propLogic26 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact483 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic26 _ _ _ Shared02.fact15 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact484 : ¬(PrespectralSpace (sp70)) :=
  propLogic26 _ _ _ Shared02.fact16 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact485 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic29 _ _ _ Shared03.fact858 Shared02.fact10 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact486 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic26 _ _ _ Shared02.fact25 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact487 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic26 _ _ _ Shared01.fact349 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact488 : ¬(Finite (sp70)) :=
  propLogic26 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact489 : Countable (sp70) :=
  propLogic29 _ _ _ Shared03.fact52 Shared02.fact3 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact490 : ¬(FirstCountableTopology (sp70)) :=
  propLogic26 _ _ _ Shared02.fact0 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact491 : ¬(SecondCountableTopology (sp70)) :=
  propLogic26 _ _ _ Shared02.fact4 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact492 : ¬(BaireSpace (sp70)) :=
  propLogic26 _ _ _ Shared01.fact331 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact493 : T0Space (sp70) :=
  propLogic29 _ _ _ Shared03.fact874 Shared02.fact36 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact494 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact495 : ¬(T1Space (sp57)) :=
  propLogic25 _ _ _ Shared01.fact346 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact496 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic25 _ _ _ Shared01.fact340 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact497 : ¬(T2Space (sp57)) :=
  propLogic25 _ _ _ Shared01.fact347 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact498 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic35 _ _ _ Shared03.fact333 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact499 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact500 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact501 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic25 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact502 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic72 _ _ _ Shared02.fact27 Shared03.fact941 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact503 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact504 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact505 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact506 : ¬(CompactSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact507 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact508 : ¬(PrespectralSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact509 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic72 _ _ _ Shared02.fact10 Shared03.fact322 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact510 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact511 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic25 _ _ _ Shared01.fact349 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact512 : ¬(Finite (sp57)) :=
  propLogic25 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact513 : Countable (sp57) :=
  propLogic72 _ _ _ Shared02.fact3 Shared03.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact514 : ¬(FirstCountableTopology (sp57)) :=
  propLogic25 _ _ _ Shared02.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact515 : ¬(SecondCountableTopology (sp57)) :=
  propLogic25 _ _ _ Shared02.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact516 : ¬(BaireSpace (sp57)) :=
  propLogic25 _ _ _ Shared01.fact331 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact517 : T0Space (sp57) :=
  propLogic72 _ _ _ Shared02.fact36 Shared03.fact346 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact518 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic28 _ _ fact470 («conditional_rule.open-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition519 : Nonempty ℚ := by
  have h1154 : Nonempty ℚ := inferInstance
  exact h1154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition520 : Nonempty (sp70) := by
  have h1155 : Nonempty ℚ := condition519
  let : Nonempty ℚ := h1155
  have h1153 : Nonempty (sp70) := inferInstance
  exact h1153
private theorem fact521 : ¬(T1Space (sp55)) :=
  have _h1156 : Nonempty (sp70) := condition520
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp70)))
private theorem fact522 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1159 : Nonempty (sp70) := condition520
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp70)))
private theorem fact523 : ¬(T2Space (sp55)) :=
  have _h1162 : Nonempty (sp70) := condition520
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp70)))
private theorem fact524 : TopologyByExample.DSpace (sp55) :=
  propLogic30 _ _ fact474 («conditional_rule.open-extension-d-space» (X := (sp70)))
private theorem fact525 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic28 _ _ fact475 («conditional_rule.open-extension-well-filtered» (X := (sp70)))
private theorem fact526 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic28 _ _ fact476 («conditional_rule.open-extension-sober» (X := (sp70)))
private theorem fact527 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic28 _ _ fact477 («conditional_rule.open-extension-alexandrov» (X := (sp70)))
private theorem fact528 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic28 _ _ fact478 («conditional_rule.open-extension-scott» (X := (sp70)))
private theorem fact529 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic28 _ _ fact479 («conditional_rule.open-extension-b-space» (X := (sp70)))
private theorem fact530 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic28 _ _ fact480 («conditional_rule.open-extension-c-space» (X := (sp70)))
private theorem fact531 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic28 _ _ fact481 («conditional_rule.open-extension-core-compact» (X := (sp70)))
private theorem fact532 : CompactSpace (sp55) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp70)))
private theorem fact533 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic28 _ _ fact483 («conditional_rule.open-extension-locally-compact» (X := (sp70)))
private theorem fact534 : ¬(PrespectralSpace (sp55)) :=
  propLogic28 _ _ fact484 («conditional_rule.open-extension-compact-open-basis» (X := (sp70)))
private theorem fact535 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic30 _ _ fact485 («conditional_rule.open-extension-coherent» (X := (sp70)))
private theorem fact536 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic28 _ _ fact486 («conditional_rule.open-extension-noetherian» (X := (sp70)))
private theorem fact537 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1191 : Nonempty (sp70) := condition520
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact538 : ¬(Finite (sp55)) :=
  propLogic28 _ _ fact488 («conditional_rule.open-extension-finite» (X := (sp70)))
private theorem fact539 : Countable (sp55) :=
  propLogic30 _ _ fact489 («conditional_rule.open-extension-countable» (X := (sp70)))
private theorem fact540 : ¬(FirstCountableTopology (sp55)) :=
  propLogic28 _ _ fact490 («conditional_rule.open-extension-first-countable» (X := (sp70)))
private theorem fact541 : ¬(SecondCountableTopology (sp55)) :=
  propLogic28 _ _ fact491 («conditional_rule.open-extension-second-countable» (X := (sp70)))
private theorem fact542 : ¬(BaireSpace (sp55)) :=
  propLogic28 _ _ fact492 («conditional_rule.open-extension-baire» (X := (sp70)))
private theorem fact543 : T0Space (sp55) :=
  propLogic30 _ _ fact493 («conditional_rule.open-extension-t0» (X := (sp70)))
private theorem fact544 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic28 _ _ fact494 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition545 : Nonempty (sp57) := by
  have h1209 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1209
  have h1208 : Nonempty (sp57) := inferInstance
  exact h1208
private theorem fact546 : ¬(T1Space (sp36)) :=
  have _h1210 : Nonempty (sp57) := condition545
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact547 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h1213 : Nonempty (sp57) := condition545
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact548 : ¬(T2Space (sp36)) :=
  have _h1216 : Nonempty (sp57) := condition545
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact549 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic28 _ _ fact498 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact550 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic28 _ _ fact499 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact551 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic28 _ _ fact500 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact552 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic28 _ _ fact501 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact553 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic30 _ _ fact502 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact554 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic28 _ _ fact503 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact555 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic28 _ _ fact504 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact556 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic28 _ _ fact505 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact557 : CompactSpace (sp36) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact558 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic28 _ _ fact507 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact559 : ¬(PrespectralSpace (sp36)) :=
  propLogic28 _ _ fact508 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact560 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic30 _ _ fact509 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact561 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic28 _ _ fact510 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact562 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h1245 : Nonempty (sp57) := condition545
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact563 : ¬(Finite (sp36)) :=
  propLogic28 _ _ fact512 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact564 : Countable (sp36) :=
  propLogic30 _ _ fact513 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact565 : ¬(FirstCountableTopology (sp36)) :=
  propLogic28 _ _ fact514 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact566 : ¬(SecondCountableTopology (sp36)) :=
  propLogic28 _ _ fact515 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact567 : ¬(BaireSpace (sp36)) :=
  propLogic28 _ _ fact516 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact568 : T0Space (sp36) :=
  propLogic30 _ _ fact517 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact569 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic28 _ _ Shared02.fact34 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact570 : ¬(T1Space (sp64)) :=
  have _h1262 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact571 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h1265 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact572 : ¬(T2Space (sp64)) :=
  have _h1268 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact573 : TopologyByExample.DSpace (sp64) :=
  propLogic30 _ _ Shared02.fact28 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact574 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic28 _ _ Shared02.fact31 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact575 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic28 _ _ Shared02.fact32 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact576 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic28 _ _ Shared02.fact1 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact577 : TopologyByExample.ScottTopologySpace (sp64) :=
  propLogic30 _ _ Shared02.fact27 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact578 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic28 _ _ Shared02.fact6 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact579 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic28 _ _ Shared02.fact5 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact580 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic28 _ _ Shared02.fact14 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact581 : CompactSpace (sp64) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact582 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic28 _ _ Shared02.fact15 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact583 : ¬(PrespectralSpace (sp64)) :=
  propLogic28 _ _ Shared02.fact16 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact584 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic30 _ _ Shared02.fact10 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact585 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic28 _ _ Shared02.fact25 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact586 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h1297 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact587 : ¬(Finite (sp64)) :=
  propLogic28 _ _ Shared02.fact19 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact588 : Countable (sp64) :=
  propLogic30 _ _ Shared02.fact3 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact589 : ¬(FirstCountableTopology (sp64)) :=
  propLogic28 _ _ Shared02.fact0 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact590 : ¬(SecondCountableTopology (sp64)) :=
  propLogic28 _ _ Shared02.fact4 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact591 : ¬(BaireSpace (sp64)) :=
  propLogic28 _ _ Shared01.fact331 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact592 : T0Space (sp64) :=
  propLogic30 _ _ Shared02.fact36 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact593 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic26 _ _ _ fact83 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact594 : ¬(T1Space (sp47)) :=
  propLogic26 _ _ _ fact85 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact595 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic26 _ _ _ fact87 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact596 : ¬(T2Space (sp47)) :=
  propLogic26 _ _ _ fact89 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact597 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic26 _ _ _ fact91 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact598 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic26 _ _ _ fact93 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact599 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic26 _ _ _ fact95 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact600 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic32 _ _ _ Shared02.fact258 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact601 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic32 _ _ _ Shared02.fact280 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact602 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic32 _ _ _ Shared02.fact265 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact603 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic32 _ _ _ Shared02.fact267 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact604 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic29 _ _ _ Shared02.fact273 fact105 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact605 : ¬(CompactSpace (sp47)) :=
  propLogic32 _ _ _ Shared02.fact269 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact606 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic26 _ _ _ fact109 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact607 : ¬(PrespectralSpace (sp47)) :=
  propLogic32 _ _ _ Shared02.fact264 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact608 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic26 _ _ _ fact113 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact609 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic32 _ _ _ Shared02.fact279 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact610 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic32 _ _ _ Shared02.fact263 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact611 : ¬(Finite (sp47)) :=
  propLogic32 _ _ _ Shared02.fact277 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact612 : ¬(Countable (sp47)) :=
  propLogic32 _ _ _ Shared02.fact276 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact613 : FirstCountableTopology (sp62) :=
  propLogic37 _ _ _ Shared02.fact854 Shared00.fact424 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact614 : FirstCountableTopology (sp47) :=
  propLogic29 _ _ _ Shared02.fact278 fact613 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact615 : ¬(SecondCountableTopology (sp47)) :=
  propLogic32 _ _ _ Shared02.fact281 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact616 : ¬(BaireSpace (sp47)) :=
  propLogic26 _ _ _ fact125 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact617 : T0Space (sp47) :=
  propLogic29 _ _ _ Shared02.fact282 fact127 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact618 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic28 _ _ fact593 («conditional_rule.open-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition619 : Nonempty TopologyByExample.LongRay := by
  have h1365 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition620 : Nonempty (sp47) := by
  have h1366 : Nonempty TopologyByExample.LongRay := condition619
  let : Nonempty TopologyByExample.LongRay := h1366
  have h1364 : Nonempty (sp47) := inferInstance
  exact h1364
private theorem fact621 : ¬(T1Space (sp23)) :=
  have _h1367 : Nonempty (sp47) := condition620
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact622 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h1370 : Nonempty (sp47) := condition620
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact623 : ¬(T2Space (sp23)) :=
  have _h1373 : Nonempty (sp47) := condition620
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact624 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic28 _ _ fact597 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact625 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic28 _ _ fact598 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact626 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic28 _ _ fact599 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact627 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic28 _ _ fact600 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact628 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic28 _ _ fact601 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact629 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic28 _ _ fact602 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact630 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic28 _ _ fact603 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact631 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic30 _ _ fact604 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact632 : CompactSpace (sp23) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact633 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic28 _ _ fact606 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact634 : ¬(PrespectralSpace (sp23)) :=
  propLogic28 _ _ fact607 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact635 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic28 _ _ fact608 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact636 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic28 _ _ fact609 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact637 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h1402 : Nonempty (sp47) := condition620
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact638 : ¬(Finite (sp23)) :=
  propLogic28 _ _ fact611 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact639 : ¬(Countable (sp23)) :=
  propLogic28 _ _ fact612 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact640 : FirstCountableTopology (sp23) :=
  propLogic30 _ _ fact614 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact641 : ¬(SecondCountableTopology (sp23)) :=
  propLogic28 _ _ fact615 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact642 : ¬(BaireSpace (sp23)) :=
  propLogic28 _ _ fact616 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact643 : T0Space (sp23) :=
  propLogic30 _ _ fact617 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact644 : SecondCountableTopology (sp62) :=
  propLogic37 _ _ _ Shared02.fact853 Shared00.fact411 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact645 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic28 _ _ fact83 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition646 : Nonempty (sp62) := by
  have h1422 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h1422
  have h1423 : Nonempty TopologyByExample.HofmannLawsonSpace := condition82
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1423
  have h1421 : Nonempty (sp62) := inferInstance
  exact h1421
private theorem fact647 : ¬(T1Space (sp44)) :=
  have _h1424 : Nonempty (sp62) := condition646
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact648 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1427 : Nonempty (sp62) := condition646
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact649 : ¬(T2Space (sp44)) :=
  have _h1430 : Nonempty (sp62) := condition646
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact650 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic28 _ _ fact91 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact651 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic28 _ _ fact93 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact652 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic28 _ _ fact95 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact653 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic28 _ _ fact97 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact654 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic28 _ _ fact99 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact655 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic28 _ _ fact101 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact656 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic28 _ _ fact103 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact657 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic30 _ _ fact105 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact658 : CompactSpace (sp44) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact659 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic28 _ _ fact109 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact660 : ¬(PrespectralSpace (sp44)) :=
  propLogic28 _ _ fact111 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact661 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic28 _ _ fact113 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact662 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic28 _ _ fact115 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact663 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1459 : Nonempty (sp62) := condition646
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact664 : ¬(Finite (sp44)) :=
  propLogic28 _ _ fact119 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact665 : ¬(Countable (sp44)) :=
  propLogic28 _ _ fact121 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact666 : FirstCountableTopology (sp44) :=
  propLogic30 _ _ fact613 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact667 : SecondCountableTopology (sp44) :=
  propLogic30 _ _ fact644 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact668 : ¬(BaireSpace (sp44)) :=
  propLogic28 _ _ fact125 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact669 : T0Space (sp44) :=
  propLogic30 _ _ fact127 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact670 : TopologyByExample.TDSpace (sp67) :=
  propLogic72 _ _ _ Shared02.fact247 Shared03.fact350 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact671 : ¬(T1Space (sp67)) :=
  propLogic35 _ _ _ Shared03.fact515 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact672 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic35 _ _ _ Shared03.fact693 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact673 : ¬(T2Space (sp67)) :=
  propLogic35 _ _ _ Shared03.fact704 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact674 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic35 _ _ _ Shared03.fact333 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact675 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic35 _ _ _ Shared03.fact347 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact676 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic35 _ _ _ Shared03.fact348 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact677 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic25 _ _ _ Shared02.fact221 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact678 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic25 _ _ _ Shared02.fact248 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact679 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic25 _ _ _ Shared02.fact227 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact680 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic25 _ _ _ Shared02.fact226 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact681 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic25 _ _ _ Shared02.fact236 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact682 : ¬(CompactSpace (sp67)) :=
  propLogic25 _ _ _ Shared02.fact231 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact683 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic25 _ _ _ Shared02.fact225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact684 : ¬(PrespectralSpace (sp67)) :=
  propLogic25 _ _ _ Shared02.fact232 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact685 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic0 _ _ Shared02.fact245 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact686 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic72 _ _ _ fact685 Shared03.fact322 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact687 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic25 _ _ _ Shared02.fact246 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact688 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic25 _ _ _ Shared02.fact251 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact689 : ¬(Finite (sp67)) :=
  propLogic25 _ _ _ Shared02.fact242 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact690 : ¬(Countable (sp67)) :=
  propLogic25 _ _ _ Shared02.fact239 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact691 : FirstCountableTopology (sp67) :=
  propLogic72 _ _ _ Shared02.fact244 Shared03.fact337 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact692 : SecondCountableTopology (sp67) :=
  propLogic72 _ _ _ Shared02.fact243 Shared03.fact344 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact693 : ¬(BaireSpace (sp67)) :=
  propLogic35 _ _ _ Shared03.fact680 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact694 : T0Space (sp67) :=
  propLogic72 _ _ _ Shared02.fact249 Shared03.fact346 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact695 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic70 _ _ _ Shared01.fact689 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact696 : ¬(T1Space (sp50)) :=
  propLogic70 _ _ _ Shared01.fact692 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact697 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic70 _ _ _ Shared01.fact684 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact698 : ¬(T2Space (sp50)) :=
  propLogic70 _ _ _ Shared01.fact693 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact699 : TopologyByExample.DSpace (sp50) :=
  propLogic71 _ _ _ Shared02.fact240 Shared01.fact679 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact700 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic70 _ _ _ Shared01.fact694 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact701 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic70 _ _ _ Shared01.fact688 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact702 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic69 _ _ _ Shared02.fact221 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact703 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic69 _ _ _ Shared02.fact248 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact704 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic69 _ _ _ Shared02.fact227 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact705 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic69 _ _ _ Shared02.fact226 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact706 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic69 _ _ _ Shared02.fact236 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact707 : ¬(CompactSpace (sp50)) :=
  propLogic69 _ _ _ Shared02.fact231 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact708 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic69 _ _ _ Shared02.fact225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact709 : ¬(PrespectralSpace (sp50)) :=
  propLogic69 _ _ _ Shared02.fact232 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact710 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic71 _ _ _ fact685 Shared01.fact673 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact711 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic69 _ _ _ Shared02.fact246 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact712 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic69 _ _ _ Shared02.fact251 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact713 : ¬(Finite (sp50)) :=
  propLogic69 _ _ _ Shared02.fact242 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact714 : ¬(Countable (sp50)) :=
  propLogic69 _ _ _ Shared02.fact239 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact715 : FirstCountableTopology (sp50) :=
  propLogic71 _ _ _ Shared02.fact244 Shared01.fact683 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact716 : SecondCountableTopology (sp50) :=
  propLogic71 _ _ _ Shared02.fact243 Shared01.fact687 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact717 : ¬(BaireSpace (sp50)) :=
  propLogic70 _ _ _ Shared01.fact670 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact718 : T0Space (sp50) :=
  propLogic71 _ _ _ Shared02.fact249 Shared01.fact690 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact719 : TopologyByExample.TDSpace (sp52) :=
  propLogic72 _ _ _ Shared02.fact247 Shared01.fact410 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact720 : ¬(T1Space (sp52)) :=
  propLogic35 _ _ _ Shared01.fact412 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact721 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic35 _ _ _ Shared01.fact405 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact722 : ¬(T2Space (sp52)) :=
  propLogic35 _ _ _ Shared01.fact413 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact723 : TopologyByExample.DSpace (sp52) :=
  propLogic72 _ _ _ Shared02.fact240 Shared01.fact402 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact724 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic35 _ _ _ Shared01.fact414 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact725 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic35 _ _ _ Shared01.fact409 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact726 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic25 _ _ _ Shared02.fact221 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact727 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic25 _ _ _ Shared02.fact248 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact728 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic25 _ _ _ Shared02.fact227 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact729 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic25 _ _ _ Shared02.fact226 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact730 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic25 _ _ _ Shared02.fact236 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact731 : ¬(CompactSpace (sp52)) :=
  propLogic25 _ _ _ Shared02.fact231 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact732 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic25 _ _ _ Shared02.fact225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact733 : ¬(PrespectralSpace (sp52)) :=
  propLogic25 _ _ _ Shared02.fact232 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact734 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic72 _ _ _ fact685 Shared01.fact398 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact735 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic25 _ _ _ Shared02.fact246 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact736 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic25 _ _ _ Shared02.fact251 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact737 : ¬(Finite (sp52)) :=
  propLogic25 _ _ _ Shared02.fact242 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact738 : ¬(Countable (sp52)) :=
  propLogic25 _ _ _ Shared02.fact239 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact739 : FirstCountableTopology (sp52) :=
  propLogic72 _ _ _ Shared02.fact244 Shared01.fact404 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact740 : SecondCountableTopology (sp52) :=
  propLogic72 _ _ _ Shared02.fact243 Shared01.fact408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact741 : ¬(BaireSpace (sp52)) :=
  propLogic35 _ _ _ Shared01.fact396 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact742 : T0Space (sp52) :=
  propLogic72 _ _ _ Shared02.fact249 Shared01.fact411 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact743 : TopologyByExample.TDSpace (sp69) :=
  propLogic29 _ _ _ Shared02.fact247 Shared03.fact419 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact744 : T1Space (sp69) :=
  propLogic29 _ _ _ Shared02.fact237 Shared03.fact386 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact745 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic26 _ _ _ Shared02.fact651 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact746 : ¬(T2Space (sp69)) :=
  propLogic26 _ _ _ Shared02.fact666 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact747 : TopologyByExample.DSpace (sp69) :=
  propLogic29 _ _ _ Shared02.fact240 Shared03.fact398 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact748 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic26 _ _ _ Shared03.fact415 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact749 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic26 _ _ _ Shared03.fact416 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact750 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic26 _ _ _ Shared02.fact606 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact751 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic26 _ _ _ Shared02.fact655 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact752 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic26 _ _ _ Shared02.fact615 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact753 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic26 _ _ _ Shared02.fact614 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact754 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic32 _ _ _ Shared02.fact236 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact755 : ¬(CompactSpace (sp69)) :=
  propLogic32 _ _ _ Shared02.fact231 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact756 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic32 _ _ _ Shared02.fact225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact757 : ¬(PrespectralSpace (sp69)) :=
  propLogic32 _ _ _ Shared02.fact232 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact758 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic29 _ _ _ fact685 Shared01.fact208 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact759 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic32 _ _ _ Shared02.fact246 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact760 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic26 _ _ _ Shared02.fact671 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact761 : ¬(Finite (sp69)) :=
  propLogic26 _ _ _ Shared02.fact647 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact762 : ¬(Countable (sp69)) :=
  propLogic32 _ _ _ Shared02.fact239 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact763 : FirstCountableTopology (sp69) :=
  propLogic29 _ _ _ Shared02.fact244 Shared03.fact404 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact764 : SecondCountableTopology (sp69) :=
  propLogic29 _ _ _ Shared02.fact243 Shared03.fact403 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact765 : ¬(BaireSpace (sp69)) :=
  propLogic26 _ _ _ Shared03.fact389 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact766 : T0Space (sp69) :=
  propLogic29 _ _ _ Shared02.fact249 Shared03.fact422 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact767 : TopologyByExample.TDSpace (sp49) :=
  propLogic30 _ _ fact670 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition768 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1671 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1671
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition769 : Nonempty (sp67) := by
  have h1672 : Nonempty TopologyByExample.NatUpperSpace := condition768
  let : Nonempty TopologyByExample.NatUpperSpace := h1672
  have h1670 : Nonempty (sp67) := inferInstance
  exact h1670
private theorem fact770 : ¬(T1Space (sp49)) :=
  have _h1673 : Nonempty (sp67) := condition769
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact771 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h1676 : Nonempty (sp67) := condition769
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact772 : ¬(T2Space (sp49)) :=
  have _h1679 : Nonempty (sp67) := condition769
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact773 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic28 _ _ fact674 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact774 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic28 _ _ fact675 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact775 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic28 _ _ fact676 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact776 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic28 _ _ fact677 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact777 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic28 _ _ fact678 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact778 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic28 _ _ fact679 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact779 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic28 _ _ fact680 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact780 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic28 _ _ fact681 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact781 : CompactSpace (sp49) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact782 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic28 _ _ fact683 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact783 : ¬(PrespectralSpace (sp49)) :=
  propLogic28 _ _ fact684 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact784 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic30 _ _ fact686 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact785 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic28 _ _ fact687 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact786 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h1708 : Nonempty (sp67) := condition769
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact787 : ¬(Finite (sp49)) :=
  propLogic28 _ _ fact689 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact788 : ¬(Countable (sp49)) :=
  propLogic28 _ _ fact690 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact789 : FirstCountableTopology (sp49) :=
  propLogic30 _ _ fact691 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact790 : SecondCountableTopology (sp49) :=
  propLogic30 _ _ fact692 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact791 : ¬(BaireSpace (sp49)) :=
  propLogic28 _ _ fact693 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact792 : T0Space (sp49) :=
  propLogic30 _ _ fact694 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact793 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic28 _ _ fact695 («conditional_rule.open-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition794 : Nonempty (CofiniteTopology ℕ) := by
  have h1728 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1728
  have h1727 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1728
    exact (inferInstance))
  exact h1727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition795 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1730 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1730
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition796 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h1729 : Nonempty (CofiniteTopology ℕ) := condition794
  let : Nonempty (CofiniteTopology ℕ) := h1729
  have h1731 : Nonempty TopologyByExample.NatTopScottSpace := condition795
  let : Nonempty TopologyByExample.NatTopScottSpace := h1731
  have h1726 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h1726
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition797 : Nonempty (sp50) := by
  have h1732 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition796
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1732
  have h1725 : Nonempty (sp50) := inferInstance
  exact h1725
private theorem fact798 : ¬(T1Space (sp25)) :=
  have _h1733 : Nonempty (sp50) := condition797
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact799 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h1736 : Nonempty (sp50) := condition797
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact800 : ¬(T2Space (sp25)) :=
  have _h1739 : Nonempty (sp50) := condition797
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact801 : TopologyByExample.DSpace (sp25) :=
  propLogic30 _ _ fact699 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact802 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic28 _ _ fact700 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact803 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic28 _ _ fact701 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact804 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic28 _ _ fact702 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact805 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic28 _ _ fact703 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact806 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic28 _ _ fact704 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact807 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic28 _ _ fact705 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact808 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic28 _ _ fact706 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact809 : CompactSpace (sp25) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact810 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic28 _ _ fact708 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact811 : ¬(PrespectralSpace (sp25)) :=
  propLogic28 _ _ fact709 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact812 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic30 _ _ fact710 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact813 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic28 _ _ fact711 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact814 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h1768 : Nonempty (sp50) := condition797
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact815 : ¬(Finite (sp25)) :=
  propLogic28 _ _ fact713 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact816 : ¬(Countable (sp25)) :=
  propLogic28 _ _ fact714 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact817 : FirstCountableTopology (sp25) :=
  propLogic30 _ _ fact715 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact818 : SecondCountableTopology (sp25) :=
  propLogic30 _ _ fact716 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact819 : ¬(BaireSpace (sp25)) :=
  propLogic28 _ _ fact717 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact820 : T0Space (sp25) :=
  propLogic30 _ _ fact718 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact821 : TopologyByExample.TDSpace (sp53) :=
  propLogic30 _ _ fact743 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition822 : Nonempty (sp69) := by
  have h1786 : Nonempty (CofiniteTopology ℕ) := condition794
  let : Nonempty (CofiniteTopology ℕ) := h1786
  have h1785 : Nonempty (sp69) := inferInstance
  exact h1785
private theorem fact823 : ¬(T1Space (sp53)) :=
  have _h1787 : Nonempty (sp69) := condition822
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact824 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h1790 : Nonempty (sp69) := condition822
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact825 : ¬(T2Space (sp53)) :=
  have _h1793 : Nonempty (sp69) := condition822
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact826 : TopologyByExample.DSpace (sp53) :=
  propLogic30 _ _ fact747 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact827 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic28 _ _ fact748 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact828 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic28 _ _ fact749 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact829 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic28 _ _ fact750 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact830 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic28 _ _ fact751 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact831 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic28 _ _ fact752 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact832 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic28 _ _ fact753 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact833 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic28 _ _ fact754 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact834 : CompactSpace (sp53) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact835 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic28 _ _ fact756 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact836 : ¬(PrespectralSpace (sp53)) :=
  propLogic28 _ _ fact757 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact837 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic30 _ _ fact758 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact838 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic28 _ _ fact759 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact839 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h1822 : Nonempty (sp69) := condition822
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact840 : ¬(Finite (sp53)) :=
  propLogic28 _ _ fact761 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact841 : ¬(Countable (sp53)) :=
  propLogic28 _ _ fact762 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact842 : FirstCountableTopology (sp53) :=
  propLogic30 _ _ fact763 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact843 : SecondCountableTopology (sp53) :=
  propLogic30 _ _ fact764 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact844 : ¬(BaireSpace (sp53)) :=
  propLogic28 _ _ fact765 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact845 : T0Space (sp53) :=
  propLogic30 _ _ fact766 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact846 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic28 _ _ fact2 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact847 : ¬(T1Space (sp41)) :=
  have _h1839 : Nonempty (sp63) := condition130
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact848 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h1842 : Nonempty (sp63) := condition130
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact849 : ¬(T2Space (sp41)) :=
  have _h1845 : Nonempty (sp63) := condition130
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact850 : TopologyByExample.DSpace (sp41) :=
  propLogic30 _ _ fact6 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact851 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic28 _ _ fact7 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact852 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic28 _ _ fact8 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact853 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic27 _ _ fact9 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact854 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic33 _ _ _ fact10 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact855 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic28 _ _ fact11 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact856 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic28 _ _ fact12 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact857 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic28 _ _ fact13 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact858 : ¬(CompactSpace (sp41)) :=
  propLogic28 _ _ fact14 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact859 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic28 _ _ fact15 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact860 : ¬(PrespectralSpace (sp41)) :=
  propLogic28 _ _ fact16 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact861 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic28 _ _ fact17 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact862 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic28 _ _ fact18 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact863 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h1874 : Nonempty (sp63) := condition130
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact864 : ¬(Finite (sp41)) :=
  propLogic28 _ _ fact20 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact865 : ¬(Countable (sp41)) :=
  propLogic28 _ _ fact21 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact866 : ¬(FirstCountableTopology (sp41)) :=
  propLogic28 _ _ fact22 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact867 : ¬(SecondCountableTopology (sp41)) :=
  propLogic28 _ _ fact23 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact868 : BaireSpace (sp41) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact869 : T0Space (sp41) :=
  propLogic30 _ _ fact25 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact870 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic28 _ _ fact58 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact871 : ¬(T1Space (sp19)) :=
  have _h1891 : Nonempty (sp46) := condition181
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact872 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h1894 : Nonempty (sp46) := condition181
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact873 : ¬(T2Space (sp19)) :=
  have _h1897 : Nonempty (sp46) := condition181
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact874 : TopologyByExample.DSpace (sp19) :=
  propLogic30 _ _ fact62 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact875 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic28 _ _ fact63 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact876 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic28 _ _ fact64 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact877 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic27 _ _ fact65 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact878 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic118 _ _ _ fact66 fact62 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact879 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic28 _ _ fact67 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact880 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic28 _ _ fact68 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact881 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic28 _ _ fact69 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact882 : ¬(CompactSpace (sp19)) :=
  propLogic28 _ _ fact70 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact883 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic28 _ _ fact71 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact884 : ¬(PrespectralSpace (sp19)) :=
  propLogic28 _ _ fact72 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact885 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic28 _ _ fact73 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact886 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic28 _ _ fact74 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact887 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h1926 : Nonempty (sp46) := condition181
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact888 : ¬(Finite (sp19)) :=
  propLogic28 _ _ fact76 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact889 : ¬(Countable (sp19)) :=
  propLogic28 _ _ fact77 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact890 : ¬(FirstCountableTopology (sp19)) :=
  propLogic28 _ _ fact78 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact891 : ¬(SecondCountableTopology (sp19)) :=
  propLogic28 _ _ fact79 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact892 : BaireSpace (sp19) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact893 : T0Space (sp19) :=
  propLogic30 _ _ fact81 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact894 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic28 _ _ fact84 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact895 : ¬(T1Space (sp11)) :=
  have _h1943 : Nonempty (sp35) := condition207
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact896 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h1946 : Nonempty (sp35) := condition207
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact897 : ¬(T2Space (sp11)) :=
  have _h1949 : Nonempty (sp35) := condition207
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact898 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic28 _ _ fact92 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact899 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic28 _ _ fact94 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact900 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic28 _ _ fact96 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact901 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic27 _ _ fact98 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact902 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic33 _ _ _ fact100 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact903 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic28 _ _ fact102 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact904 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic28 _ _ fact104 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact905 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic30 _ _ fact106 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact906 : ¬(CompactSpace (sp11)) :=
  propLogic28 _ _ fact108 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact907 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic28 _ _ fact110 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact908 : ¬(PrespectralSpace (sp11)) :=
  propLogic28 _ _ fact112 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact909 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic28 _ _ fact114 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact910 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic28 _ _ fact116 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact911 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h1978 : Nonempty (sp35) := condition207
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact912 : ¬(Finite (sp11)) :=
  propLogic28 _ _ fact120 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact913 : ¬(Countable (sp11)) :=
  propLogic28 _ _ fact122 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact914 : ¬(FirstCountableTopology (sp11)) :=
  propLogic28 _ _ fact123 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact915 : ¬(SecondCountableTopology (sp11)) :=
  propLogic28 _ _ fact124 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact916 : BaireSpace (sp11) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact917 : T0Space (sp11) :=
  propLogic30 _ _ fact128 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact918 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic17 _ _ fact129 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact919 : ¬(T1Space (sp17)) :=
  propLogic4 _ _ fact918 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp17)))
private theorem fact920 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic17 _ _ fact145 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact921 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic4 _ _ fact920 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp17)))
private theorem fact922 : TopologyByExample.PathPreconnectedSpace (sp17) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp45)))
private theorem fact923 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp45)) :=
  have _h2005 : Nonempty (sp63) := condition130
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact924 : ¬(TopologyByExample.ArcConnectedSpace (sp17)) :=
  propLogic16 _ _ fact923 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp45)))
private theorem fact925 : ¬(T2Space (sp17)) :=
  propLogic24 _ _ _ fact922 fact924 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp17)))
private theorem fact926 : TopologyByExample.DSpace (sp17) :=
  propLogic20 _ _ fact134 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact927 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic17 _ _ fact135 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact928 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic17 _ _ fact136 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact929 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic16 _ _ fact137 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact930 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic99 _ _ _ fact138 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact931 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic17 _ _ fact139 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact932 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic17 _ _ fact140 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact933 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic17 _ _ fact141 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact934 : CompactSpace (sp17) :=
  propLogic20 _ _ fact142 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact935 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic17 _ _ fact143 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact936 : ¬(PrespectralSpace (sp17)) :=
  propLogic17 _ _ fact144 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact937 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic17 _ _ fact146 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact938 : LocallyPathConnectedSpace (sp17) :=
  propLogic13 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp45)))
private theorem fact939 : LocallyConnectedSpace (sp17) :=
  propLogic0 _ _ fact938 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp17)))
private theorem fact940 : CountablyCompactSpace (sp45) :=
  propLogic13 _ («conditional_rule.open-extension-countably-compact» (X := (sp63)))
private theorem fact941 : CountablyCompactSpace (sp17) :=
  propLogic20 _ _ fact940 («conditional_rule.closed-extension-countably-compact» (X := (sp45)))
private theorem fact942 : ¬(FirstCountableTopology (sp17)) :=
  propLogic17 _ _ fact150 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact943 : ¬(PerfectlyNormalSpace (sp17)) :=
  propLogic39 _ _ _ fact941 fact942 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp17)))
private theorem fact944 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic39 _ _ _ fact939 fact943 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp17)))
private theorem fact945 : ¬(Finite (sp17)) :=
  propLogic17 _ _ fact148 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact946 : ¬(Countable (sp17)) :=
  propLogic17 _ _ fact149 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact947 : ¬(SecondCountableTopology (sp17)) :=
  propLogic17 _ _ fact151 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact948 : BaireSpace (sp17) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact949 : T0Space (sp17) :=
  propLogic20 _ _ fact153 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact950 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic17 _ _ fact180 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact951 : ¬(T1Space (sp3)) :=
  propLogic4 _ _ fact950 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact952 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic17 _ _ fact196 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact953 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic4 _ _ fact952 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp3)))
private theorem fact954 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact955 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h2070 : Nonempty (sp46) := condition181
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp46)))
private theorem fact956 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic16 _ _ fact955 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact957 : ¬(T2Space (sp3)) :=
  propLogic24 _ _ _ fact954 fact956 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact958 : TopologyByExample.DSpace (sp3) :=
  propLogic20 _ _ fact185 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact959 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic17 _ _ fact186 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact960 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic17 _ _ fact187 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact961 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic16 _ _ fact188 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact962 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic23 _ _ _ fact189 fact185 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact963 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic17 _ _ fact190 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact964 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic17 _ _ fact191 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact965 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic17 _ _ fact192 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact966 : CompactSpace (sp3) :=
  propLogic20 _ _ fact193 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact967 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic17 _ _ fact194 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact968 : ¬(PrespectralSpace (sp3)) :=
  propLogic17 _ _ fact195 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact969 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic17 _ _ fact197 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact970 : LocallyPathConnectedSpace (sp3) :=
  propLogic13 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp21)))
private theorem fact971 : LocallyConnectedSpace (sp3) :=
  propLogic0 _ _ fact970 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact972 : CountablyCompactSpace (sp21) :=
  propLogic13 _ («conditional_rule.open-extension-countably-compact» (X := (sp46)))
private theorem fact973 : CountablyCompactSpace (sp3) :=
  propLogic20 _ _ fact972 («conditional_rule.closed-extension-countably-compact» (X := (sp21)))
private theorem fact974 : ¬(FirstCountableTopology (sp3)) :=
  propLogic17 _ _ fact201 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact975 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic39 _ _ _ fact973 fact974 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact976 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic39 _ _ _ fact971 fact975 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact977 : ¬(Finite (sp3)) :=
  propLogic17 _ _ fact199 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact978 : ¬(Countable (sp3)) :=
  propLogic17 _ _ fact200 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact979 : ¬(SecondCountableTopology (sp3)) :=
  propLogic17 _ _ fact202 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact980 : BaireSpace (sp3) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact981 : T0Space (sp3) :=
  propLogic20 _ _ fact204 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact982 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic17 _ _ fact205 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact983 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic17 _ _ fact211 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact984 : ¬(T1Space (sp1)) :=
  propLogic4 _ _ fact983 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact985 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic17 _ _ fact222 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact986 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic4 _ _ fact985 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact987 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp15)))
private theorem fact988 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp15)) :=
  have _h2137 : Nonempty (sp35) := condition207
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp35)))
private theorem fact989 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic16 _ _ fact988 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp15)))
private theorem fact990 : ¬(T2Space (sp1)) :=
  propLogic24 _ _ _ fact987 fact989 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact991 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic17 _ _ fact212 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact992 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic17 _ _ fact213 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact993 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic16 _ _ fact214 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact994 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic99 _ _ _ fact215 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact995 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic17 _ _ fact216 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact996 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic17 _ _ fact217 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact997 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic20 _ _ fact218 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact998 : CompactSpace (sp1) :=
  propLogic20 _ _ fact219 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact999 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic17 _ _ fact220 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1000 : ¬(PrespectralSpace (sp1)) :=
  propLogic17 _ _ fact221 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1001 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic17 _ _ fact223 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1002 : LocallyPathConnectedSpace (sp1) :=
  propLogic13 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp15)))
private theorem fact1003 : LocallyConnectedSpace (sp1) :=
  propLogic0 _ _ fact1002 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1004 : CountablyCompactSpace (sp15) :=
  propLogic13 _ («conditional_rule.open-extension-countably-compact» (X := (sp35)))
private theorem fact1005 : CountablyCompactSpace (sp1) :=
  propLogic20 _ _ fact1004 («conditional_rule.closed-extension-countably-compact» (X := (sp15)))
private theorem fact1006 : ¬(FirstCountableTopology (sp1)) :=
  propLogic17 _ _ fact227 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1007 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic39 _ _ _ fact1005 fact1006 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact1008 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic39 _ _ _ fact1003 fact1007 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact1009 : ¬(Finite (sp1)) :=
  propLogic17 _ _ fact225 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1010 : ¬(Countable (sp1)) :=
  propLogic17 _ _ fact226 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1011 : ¬(SecondCountableTopology (sp1)) :=
  propLogic17 _ _ fact228 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1012 : BaireSpace (sp1) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1013 : T0Space (sp1) :=
  propLogic20 _ _ fact230 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1014 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic28 _ _ fact255 («conditional_rule.closed-extension-t-d» (X := (sp39)))
private theorem fact1015 : ¬(T1Space (sp14)) :=
  have _h2190 : Nonempty (sp39) := condition331
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1016 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2193 : Nonempty (sp39) := condition331
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1017 : ¬(T2Space (sp14)) :=
  have _h2196 : Nonempty (sp39) := condition331
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1018 : TopologyByExample.DSpace (sp14) :=
  propLogic30 _ _ fact259 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1019 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic28 _ _ fact260 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1020 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic28 _ _ fact261 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1021 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic27 _ _ fact262 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1022 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic118 _ _ _ fact263 fact259 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1023 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic28 _ _ fact264 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1024 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic28 _ _ fact265 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1025 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic28 _ _ fact266 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1026 : ¬(CompactSpace (sp14)) :=
  propLogic28 _ _ fact267 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1027 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic28 _ _ fact268 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1028 : ¬(PrespectralSpace (sp14)) :=
  propLogic28 _ _ fact269 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1029 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic30 _ _ fact270 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1030 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic28 _ _ fact271 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1031 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2225 : Nonempty (sp39) := condition331
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1032 : ¬(Finite (sp14)) :=
  propLogic28 _ _ fact273 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1033 : ¬(Countable (sp14)) :=
  propLogic28 _ _ fact274 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1034 : ¬(FirstCountableTopology (sp14)) :=
  propLogic28 _ _ fact275 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1035 : ¬(SecondCountableTopology (sp14)) :=
  propLogic28 _ _ fact276 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1036 : BaireSpace (sp14) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1037 : T0Space (sp14) :=
  propLogic30 _ _ fact278 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1038 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic28 _ _ fact279 («conditional_rule.closed-extension-t-d» (X := (sp59)))
private theorem fact1039 : ¬(T1Space (sp33)) :=
  have _h2242 : Nonempty (sp59) := condition356
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact1040 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h2245 : Nonempty (sp59) := condition356
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact1041 : ¬(T2Space (sp33)) :=
  have _h2248 : Nonempty (sp59) := condition356
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact1042 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic28 _ _ fact283 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact1043 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic28 _ _ fact284 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact1044 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic28 _ _ fact285 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact1045 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic27 _ _ fact286 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact1046 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic33 _ _ _ fact287 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact1047 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic28 _ _ fact288 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact1048 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic28 _ _ fact289 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact1049 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic30 _ _ fact290 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact1050 : ¬(CompactSpace (sp33)) :=
  propLogic28 _ _ fact291 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact1051 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic28 _ _ fact292 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact1052 : ¬(PrespectralSpace (sp33)) :=
  propLogic28 _ _ fact293 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact1053 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic30 _ _ fact294 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact1054 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic28 _ _ fact295 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact1055 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h2277 : Nonempty (sp59) := condition356
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1056 : ¬(Finite (sp33)) :=
  propLogic28 _ _ fact297 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact1057 : ¬(Countable (sp33)) :=
  propLogic28 _ _ fact298 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact1058 : ¬(FirstCountableTopology (sp33)) :=
  propLogic28 _ _ fact299 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact1059 : ¬(SecondCountableTopology (sp33)) :=
  propLogic28 _ _ fact300 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact1060 : BaireSpace (sp33) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact1061 : T0Space (sp33) :=
  propLogic30 _ _ fact302 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact1062 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic17 _ _ fact328 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1063 : ¬(T1Space (sp2)) :=
  propLogic4 _ _ fact1062 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1064 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic17 _ _ fact336 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1065 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic1 _ _ fact1064 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1066 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp18)))
private theorem fact1067 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp18)) :=
  have _h2304 : Nonempty (sp39) := condition331
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp39)))
private theorem fact1068 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic16 _ _ fact1067 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp18)))
private theorem fact1069 : ¬(T2Space (sp2)) :=
  propLogic24 _ _ _ fact1066 fact1068 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1070 : TopologyByExample.DSpace (sp2) :=
  propLogic20 _ _ fact335 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1071 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic17 _ _ fact337 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1072 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic16 _ _ fact338 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1073 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic23 _ _ _ fact339 fact335 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1074 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic17 _ _ fact340 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1075 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic17 _ _ fact341 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1076 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic17 _ _ fact342 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1077 : CompactSpace (sp2) :=
  propLogic20 _ _ fact343 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1078 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic17 _ _ fact344 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1079 : ¬(PrespectralSpace (sp2)) :=
  propLogic17 _ _ fact345 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1080 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic20 _ _ fact346 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1081 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic17 _ _ fact347 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1082 : LocallyPathConnectedSpace (sp2) :=
  propLogic13 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp18)))
private theorem fact1083 : LocallyConnectedSpace (sp2) :=
  propLogic0 _ _ fact1082 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact1084 : CountablyCompactSpace (sp18) :=
  propLogic13 _ («conditional_rule.open-extension-countably-compact» (X := (sp39)))
private theorem fact1085 : CountablyCompactSpace (sp2) :=
  propLogic20 _ _ fact1084 («conditional_rule.closed-extension-countably-compact» (X := (sp18)))
private theorem fact1086 : ¬(FirstCountableTopology (sp2)) :=
  propLogic17 _ _ fact351 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1087 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic39 _ _ _ fact1085 fact1086 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp2)))
private theorem fact1088 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic39 _ _ _ fact1083 fact1087 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp2)))
private theorem fact1089 : ¬(Finite (sp2)) :=
  propLogic17 _ _ fact349 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1090 : ¬(Countable (sp2)) :=
  propLogic17 _ _ fact350 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1091 : ¬(SecondCountableTopology (sp2)) :=
  propLogic17 _ _ fact352 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1092 : BaireSpace (sp2) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1093 : T0Space (sp2) :=
  propLogic20 _ _ fact354 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1094 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic17 _ _ fact355 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1095 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic17 _ _ fact360 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1096 : ¬(T1Space (sp13)) :=
  propLogic4 _ _ fact1095 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp13)))
private theorem fact1097 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic17 _ _ fact361 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1098 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic1 _ _ fact1097 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp13)))
private theorem fact1099 : TopologyByExample.PathPreconnectedSpace (sp13) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp38)))
private theorem fact1100 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp38)) :=
  have _h2371 : Nonempty (sp59) := condition356
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp59)))
private theorem fact1101 : ¬(TopologyByExample.ArcConnectedSpace (sp13)) :=
  propLogic16 _ _ fact1100 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp38)))
private theorem fact1102 : ¬(T2Space (sp13)) :=
  propLogic24 _ _ _ fact1099 fact1101 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp13)))
private theorem fact1103 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic17 _ _ fact362 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1104 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic16 _ _ fact363 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1105 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic99 _ _ _ fact364 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1106 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic17 _ _ fact365 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1107 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic17 _ _ fact366 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1108 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic20 _ _ fact367 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1109 : CompactSpace (sp13) :=
  propLogic20 _ _ fact368 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1110 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic17 _ _ fact369 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1111 : ¬(PrespectralSpace (sp13)) :=
  propLogic17 _ _ fact370 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1112 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic20 _ _ fact371 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1113 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic17 _ _ fact372 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1114 : LocallyPathConnectedSpace (sp13) :=
  propLogic13 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp38)))
private theorem fact1115 : LocallyConnectedSpace (sp13) :=
  propLogic0 _ _ fact1114 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp13)))
private theorem fact1116 : CountablyCompactSpace (sp38) :=
  propLogic13 _ («conditional_rule.open-extension-countably-compact» (X := (sp59)))
private theorem fact1117 : CountablyCompactSpace (sp13) :=
  propLogic20 _ _ fact1116 («conditional_rule.closed-extension-countably-compact» (X := (sp38)))
private theorem fact1118 : ¬(FirstCountableTopology (sp13)) :=
  propLogic17 _ _ fact376 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1119 : ¬(PerfectlyNormalSpace (sp13)) :=
  propLogic39 _ _ _ fact1117 fact1118 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp13)))
private theorem fact1120 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic39 _ _ _ fact1115 fact1119 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp13)))
private theorem fact1121 : ¬(Finite (sp13)) :=
  propLogic17 _ _ fact374 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1122 : ¬(Countable (sp13)) :=
  propLogic17 _ _ fact375 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1123 : ¬(SecondCountableTopology (sp13)) :=
  propLogic17 _ _ fact377 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1124 : BaireSpace (sp13) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1125 : T0Space (sp13) :=
  propLogic20 _ _ fact379 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1126 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic26 _ _ _ Shared02.fact35 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1127 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic70 _ _ _ fact1126 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1128 : ¬(T1Space (sp6)) :=
  propLogic69 _ _ _ Shared03.fact742 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1129 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic69 _ _ _ Shared03.fact730 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1130 : ¬(T2Space (sp6)) :=
  propLogic69 _ _ _ Shared03.fact744 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1131 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic32 _ _ _ Shared03.fact300 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1132 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic70 _ _ _ fact1131 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1133 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic26 _ _ _ Shared02.fact40 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1134 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic70 _ _ _ fact1133 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1135 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic26 _ _ _ Shared02.fact33 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1136 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic70 _ _ _ fact1135 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1137 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic26 _ _ _ Shared02.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1138 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic70 _ _ _ fact1137 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1139 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic29 _ _ _ Shared03.fact304 Shared02.fact29 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1140 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic71 _ _ _ Shared03.fact1023 fact1139 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1141 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic26 _ _ _ Shared02.fact7 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1142 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic70 _ _ _ fact1141 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1143 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic26 _ _ _ Shared02.fact9 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1144 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic70 _ _ _ fact1143 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1145 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic26 _ _ _ Shared02.fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1146 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic70 _ _ _ fact1145 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1147 : ¬(CompactSpace (sp28)) :=
  propLogic26 _ _ _ Shared02.fact13 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1148 : ¬(CompactSpace (sp6)) :=
  propLogic70 _ _ _ fact1147 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1149 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic26 _ _ _ Shared02.fact24 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1150 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic70 _ _ _ fact1149 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1151 : ¬(PrespectralSpace (sp28)) :=
  propLogic26 _ _ _ Shared02.fact17 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1152 : ¬(PrespectralSpace (sp6)) :=
  propLogic70 _ _ _ fact1151 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1153 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic69 _ _ _ Shared03.fact430 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1154 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic69 _ _ _ Shared02.fact513 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1155 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic69 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1156 : ¬(Finite (sp6)) :=
  propLogic69 _ _ _ Shared02.fact509 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1157 : Countable (sp60) :=
  propLogic20 _ _ Shared02.fact3 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1158 : Countable (sp28) :=
  propLogic29 _ _ _ Shared03.fact299 fact1157 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1159 : Countable (sp6) :=
  propLogic71 _ _ _ Shared03.fact738 fact1158 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1160 : ¬(FirstCountableTopology (sp28)) :=
  propLogic26 _ _ _ Shared02.fact21 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1161 : ¬(FirstCountableTopology (sp6)) :=
  propLogic70 _ _ _ fact1160 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1162 : ¬(SecondCountableTopology (sp28)) :=
  propLogic26 _ _ _ Shared02.fact30 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1163 : ¬(SecondCountableTopology (sp6)) :=
  propLogic70 _ _ _ fact1162 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1164 : BaireSpace (sp28) :=
  propLogic29 _ _ _ Shared03.fact291 Shared02.fact8 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1165 : BaireSpace (sp6) :=
  propLogic71 _ _ _ Shared03.fact711 fact1164 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1166 : T0Space (sp28) :=
  propLogic29 _ _ _ Shared03.fact306 Shared02.fact37 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1167 : T0Space (sp6) :=
  propLogic71 _ _ _ Shared03.fact487 fact1166 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp28)))
private theorem fact1168 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic28 _ _ fact404 («conditional_rule.closed-extension-t-d» (X := (sp58)))
private theorem fact1169 : ¬(T1Space (sp32)) :=
  have _h2508 : Nonempty (sp58) := condition446
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1170 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2511 : Nonempty (sp58) := condition446
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1171 : ¬(T2Space (sp32)) :=
  have _h2514 : Nonempty (sp58) := condition446
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1172 : TopologyByExample.DSpace (sp32) :=
  propLogic30 _ _ fact408 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1173 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic28 _ _ fact409 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1174 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic28 _ _ fact410 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1175 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic27 _ _ fact411 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1176 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic118 _ _ _ fact34 fact408 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1177 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic28 _ _ fact412 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1178 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic28 _ _ fact37 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1179 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic28 _ _ fact39 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1180 : ¬(CompactSpace (sp32)) :=
  propLogic28 _ _ fact413 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1181 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic28 _ _ fact42 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1182 : ¬(PrespectralSpace (sp32)) :=
  propLogic28 _ _ fact414 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1183 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic28 _ _ fact45 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1184 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic28 _ _ fact415 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1185 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2543 : Nonempty (sp58) := condition446
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1186 : ¬(Finite (sp32)) :=
  propLogic28 _ _ fact417 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1187 : Countable (sp32) :=
  propLogic30 _ _ fact418 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1188 : ¬(FirstCountableTopology (sp32)) :=
  propLogic28 _ _ fact51 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1189 : ¬(SecondCountableTopology (sp32)) :=
  propLogic28 _ _ fact53 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1190 : BaireSpace (sp32) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1191 : T0Space (sp32) :=
  propLogic30 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1192 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic28 _ _ fact1127 («conditional_rule.open-extension-t-d» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1193 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2561 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2561
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1194 : Nonempty (sp6) := by
  have h2562 : Nonempty TopologyByExample.PosetTwoZeros := condition1193
  let : Nonempty TopologyByExample.PosetTwoZeros := h2562
  have h2560 : Nonempty (sp6) := inferInstance
  exact h2560
private theorem fact1195 : ¬(T1Space (sp0)) :=
  have _h2563 : Nonempty (sp6) := condition1194
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp6)))
private theorem fact1196 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2566 : Nonempty (sp6) := condition1194
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp6)))
private theorem fact1197 : ¬(T2Space (sp0)) :=
  have _h2569 : Nonempty (sp6) := condition1194
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp6)))
private theorem fact1198 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic28 _ _ fact1132 («conditional_rule.open-extension-d-space» (X := (sp6)))
private theorem fact1199 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic28 _ _ fact1134 («conditional_rule.open-extension-well-filtered» (X := (sp6)))
private theorem fact1200 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic28 _ _ fact1136 («conditional_rule.open-extension-sober» (X := (sp6)))
private theorem fact1201 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic28 _ _ fact1138 («conditional_rule.open-extension-alexandrov» (X := (sp6)))
private theorem fact1202 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic30 _ _ fact1140 («conditional_rule.open-extension-scott» (X := (sp6)))
private theorem fact1203 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic28 _ _ fact1142 («conditional_rule.open-extension-b-space» (X := (sp6)))
private theorem fact1204 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic28 _ _ fact1144 («conditional_rule.open-extension-c-space» (X := (sp6)))
private theorem fact1205 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic28 _ _ fact1146 («conditional_rule.open-extension-core-compact» (X := (sp6)))
private theorem fact1206 : CompactSpace (sp0) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp6)))
private theorem fact1207 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic28 _ _ fact1150 («conditional_rule.open-extension-locally-compact» (X := (sp6)))
private theorem fact1208 : ¬(PrespectralSpace (sp0)) :=
  propLogic28 _ _ fact1152 («conditional_rule.open-extension-compact-open-basis» (X := (sp6)))
private theorem fact1209 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic28 _ _ fact1153 («conditional_rule.open-extension-coherent» (X := (sp6)))
private theorem fact1210 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic28 _ _ fact1154 («conditional_rule.open-extension-noetherian» (X := (sp6)))
private theorem fact1211 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2598 : Nonempty (sp6) := condition1194
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp6)))
private theorem fact1212 : ¬(Finite (sp0)) :=
  propLogic28 _ _ fact1156 («conditional_rule.open-extension-finite» (X := (sp6)))
private theorem fact1213 : Countable (sp0) :=
  propLogic30 _ _ fact1159 («conditional_rule.open-extension-countable» (X := (sp6)))
private theorem fact1214 : ¬(FirstCountableTopology (sp0)) :=
  propLogic28 _ _ fact1161 («conditional_rule.open-extension-first-countable» (X := (sp6)))
private theorem fact1215 : ¬(SecondCountableTopology (sp0)) :=
  propLogic28 _ _ fact1163 («conditional_rule.open-extension-second-countable» (X := (sp6)))
private theorem fact1216 : BaireSpace (sp0) :=
  propLogic30 _ _ fact1165 («conditional_rule.open-extension-baire» (X := (sp6)))
private theorem fact1217 : T0Space (sp0) :=
  propLogic30 _ _ fact1167 («conditional_rule.open-extension-t0» (X := (sp6)))
private theorem fact1218 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic17 _ _ fact445 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact1219 : ¬(T1Space (sp12)) :=
  propLogic4 _ _ fact1218 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp12)))
private theorem fact1220 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic17 _ _ fact461 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1221 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic4 _ _ fact1220 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp12)))
private theorem fact1222 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp37)))
private theorem fact1223 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp37)) :=
  have _h2625 : Nonempty (sp58) := condition446
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp58)))
private theorem fact1224 : ¬(TopologyByExample.ArcConnectedSpace (sp12)) :=
  propLogic16 _ _ fact1223 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp37)))
private theorem fact1225 : ¬(T2Space (sp12)) :=
  propLogic24 _ _ _ fact1222 fact1224 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp12)))
private theorem fact1226 : TopologyByExample.DSpace (sp12) :=
  propLogic20 _ _ fact450 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1227 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic17 _ _ fact451 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1228 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic17 _ _ fact452 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1229 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic16 _ _ fact453 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1230 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic23 _ _ _ fact454 fact450 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1231 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic17 _ _ fact455 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1232 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic17 _ _ fact456 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1233 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic17 _ _ fact457 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1234 : CompactSpace (sp12) :=
  propLogic20 _ _ fact458 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1235 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic17 _ _ fact459 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1236 : ¬(PrespectralSpace (sp12)) :=
  propLogic17 _ _ fact460 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1237 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic17 _ _ fact462 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1238 : LocallyPathConnectedSpace (sp12) :=
  propLogic13 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp37)))
private theorem fact1239 : LocallyConnectedSpace (sp12) :=
  propLogic0 _ _ fact1238 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp12)))
private theorem fact1240 : CountablyCompactSpace (sp37) :=
  propLogic13 _ («conditional_rule.open-extension-countably-compact» (X := (sp58)))
private theorem fact1241 : CountablyCompactSpace (sp12) :=
  propLogic20 _ _ fact1240 («conditional_rule.closed-extension-countably-compact» (X := (sp37)))
private theorem fact1242 : ¬(FirstCountableTopology (sp12)) :=
  propLogic17 _ _ fact466 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1243 : ¬(PerfectlyNormalSpace (sp12)) :=
  propLogic39 _ _ _ fact1241 fact1242 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp12)))
private theorem fact1244 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic39 _ _ _ fact1239 fact1243 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp12)))
private theorem fact1245 : ¬(Finite (sp12)) :=
  propLogic17 _ _ fact464 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1246 : Countable (sp12) :=
  propLogic20 _ _ fact465 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1247 : ¬(SecondCountableTopology (sp12)) :=
  propLogic17 _ _ fact467 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1248 : BaireSpace (sp12) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1249 : T0Space (sp12) :=
  propLogic20 _ _ fact469 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1250 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic28 _ _ fact470 («conditional_rule.closed-extension-t-d» (X := (sp70)))
private theorem fact1251 : ¬(T1Space (sp54)) :=
  have _h2680 : Nonempty (sp70) := condition520
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact1252 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2683 : Nonempty (sp70) := condition520
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact1253 : ¬(T2Space (sp54)) :=
  have _h2686 : Nonempty (sp70) := condition520
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact1254 : TopologyByExample.DSpace (sp54) :=
  propLogic30 _ _ fact474 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact1255 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic28 _ _ fact475 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact1256 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic28 _ _ fact476 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact1257 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic27 _ _ fact477 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact1258 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic33 _ _ _ fact478 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact1259 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic28 _ _ fact479 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact1260 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic28 _ _ fact480 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact1261 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic28 _ _ fact481 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact1262 : ¬(CompactSpace (sp54)) :=
  propLogic28 _ _ fact482 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact1263 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic28 _ _ fact483 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact1264 : ¬(PrespectralSpace (sp54)) :=
  propLogic28 _ _ fact484 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact1265 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic30 _ _ fact485 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact1266 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic28 _ _ fact486 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact1267 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2715 : Nonempty (sp70) := condition520
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1268 : ¬(Finite (sp54)) :=
  propLogic28 _ _ fact488 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact1269 : Countable (sp54) :=
  propLogic30 _ _ fact489 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact1270 : ¬(FirstCountableTopology (sp54)) :=
  propLogic28 _ _ fact490 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact1271 : ¬(SecondCountableTopology (sp54)) :=
  propLogic28 _ _ fact491 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact1272 : BaireSpace (sp54) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact1273 : T0Space (sp54) :=
  propLogic30 _ _ fact493 («conditional_rule.closed-extension-t0» (X := (sp70)))
private theorem fact1274 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
private theorem fact1275 : T2Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1274 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1276 : T1Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1275 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1277 : TopologyByExample.TDSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1276 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1278 : TopologyByExample.TDSpace (sp65) :=
  propLogic72 _ _ _ Shared00.fact46 fact1277 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1279 : T1Space (sp65) :=
  propLogic72 _ _ _ Shared00.fact42 fact1276 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1280 : TopologyByExample.KCSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1275 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1281 : TopologyByExample.KCSpace (sp65) :=
  propLogic72 _ _ _ Shared00.fact32 fact1280 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1282 : T2Space (sp65) :=
  propLogic72 _ _ _ Shared00.fact31 fact1275 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1283 : TopologyByExample.DSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1276 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1284 : TopologyByExample.DSpace (sp65) :=
  propLogic72 _ _ _ Shared00.fact43 fact1283 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1285 : TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1280 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1286 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic72 _ _ _ Shared00.fact48 fact1285 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1287 : TopologyByExample.SoberSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1275 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1288 : TopologyByExample.SoberSpace (sp65) :=
  propLogic72 _ _ _ Shared00.fact40 fact1287 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1289 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic25 _ _ _ Shared00.fact21 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1290 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic25 _ _ _ Shared00.fact47 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1291 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic25 _ _ _ Shared00.fact25 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1292 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic25 _ _ _ Shared00.fact24 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1293 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic25 _ _ _ Shared00.fact41 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1294 : ¬(CompactSpace (sp65)) :=
  propLogic25 _ _ _ Shared00.fact37 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1295 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic25 _ _ _ Shared00.fact38 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1296 : ¬(PrespectralSpace (sp65)) :=
  propLogic25 _ _ _ Shared00.fact39 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1297 : TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1280 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1298 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic72 _ _ _ Shared00.fact33 fact1297 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1299 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic25 _ _ _ Shared00.fact45 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1300 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
private theorem fact1301 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1300 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1302 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1301 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1303 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic4 _ _ fact1302 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1304 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic35 _ _ _ fact1303 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1305 : ¬(Finite (sp65)) :=
  propLogic25 _ _ _ Shared00.fact44 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1306 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
private theorem fact1307 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
private theorem fact1308 : Countable TopologyByExample.IrregularLattice :=
  propLogic37 _ _ _ fact1306 fact1307 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1309 : Countable (sp65) :=
  propLogic72 _ _ _ Shared00.fact22 fact1308 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1310 : ¬(FirstCountableTopology (sp65)) :=
  propLogic25 _ _ _ Shared00.fact20 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1311 : ¬(SecondCountableTopology (sp65)) :=
  propLogic25 _ _ _ Shared00.fact23 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1312 : BaireSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1307 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1313 : BaireSpace (sp65) :=
  propLogic72 _ _ _ Shared00.fact27 fact1312 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1314 : T0Space TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1307 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1315 : T0Space (sp65) :=
  propLogic72 _ _ _ Shared00.fact29 fact1314 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1316 : ¬(T1Space (sp28)) :=
  propLogic26 _ _ _ Shared02.fact38 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1317 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic26 _ _ _ Shared02.fact23 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1318 : ¬(T2Space (sp28)) :=
  propLogic26 _ _ _ Shared02.fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1319 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic29 _ _ _ Shared03.fact294 Shared02.fact11 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1320 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic26 _ _ _ Shared02.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1321 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic26 _ _ _ Shared02.fact41 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1322 : ¬(Finite (sp28)) :=
  propLogic26 _ _ _ Shared02.fact20 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1323 : TopologyByExample.DSpace (sp60) :=
  propLogic20 _ _ Shared02.fact28 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1324 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic17 _ _ fact518 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1325 : ¬(T1Space (sp29)) :=
  propLogic4 _ _ fact1324 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp29)))
private theorem fact1326 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic17 _ _ fact525 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1327 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic1 _ _ fact1326 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp29)))
private theorem fact1328 : TopologyByExample.PathPreconnectedSpace (sp29) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp55)))
private theorem fact1329 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp55)) :=
  have _h2834 : Nonempty (sp70) := condition520
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp70)))
private theorem fact1330 : ¬(TopologyByExample.ArcConnectedSpace (sp29)) :=
  propLogic16 _ _ fact1329 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp55)))
private theorem fact1331 : ¬(T2Space (sp29)) :=
  propLogic24 _ _ _ fact1328 fact1330 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp29)))
private theorem fact1332 : TopologyByExample.DSpace (sp29) :=
  propLogic20 _ _ fact524 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1333 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic17 _ _ fact526 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1334 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic16 _ _ fact527 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1335 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic99 _ _ _ fact528 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1336 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic17 _ _ fact529 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1337 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic17 _ _ fact530 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1338 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic17 _ _ fact531 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1339 : CompactSpace (sp29) :=
  propLogic20 _ _ fact532 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1340 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic17 _ _ fact533 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1341 : ¬(PrespectralSpace (sp29)) :=
  propLogic17 _ _ fact534 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1342 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic20 _ _ fact535 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1343 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic17 _ _ fact536 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1344 : LocallyPathConnectedSpace (sp29) :=
  propLogic13 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp55)))
private theorem fact1345 : LocallyConnectedSpace (sp29) :=
  propLogic0 _ _ fact1344 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp29)))
private theorem fact1346 : CountablyCompactSpace (sp55) :=
  propLogic13 _ («conditional_rule.open-extension-countably-compact» (X := (sp70)))
private theorem fact1347 : CountablyCompactSpace (sp29) :=
  propLogic20 _ _ fact1346 («conditional_rule.closed-extension-countably-compact» (X := (sp55)))
private theorem fact1348 : ¬(FirstCountableTopology (sp29)) :=
  propLogic17 _ _ fact540 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1349 : ¬(PerfectlyNormalSpace (sp29)) :=
  propLogic39 _ _ _ fact1347 fact1348 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp29)))
private theorem fact1350 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic39 _ _ _ fact1345 fact1349 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp29)))
private theorem fact1351 : ¬(Finite (sp29)) :=
  propLogic17 _ _ fact538 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1352 : Countable (sp29) :=
  propLogic20 _ _ fact539 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1353 : ¬(SecondCountableTopology (sp29)) :=
  propLogic17 _ _ fact541 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1354 : BaireSpace (sp29) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1355 : T0Space (sp29) :=
  propLogic20 _ _ fact543 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1356 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic28 _ _ fact1126 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1357 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2890 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2890
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1358 : Nonempty (sp28) := by
  have h2891 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1357
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2891
  have h2889 : Nonempty (sp28) := inferInstance
  exact h2889
private theorem fact1359 : ¬(T1Space (sp8)) :=
  have _h2892 : Nonempty (sp28) := condition1358
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact1360 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2895 : Nonempty (sp28) := condition1358
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact1361 : ¬(T2Space (sp8)) :=
  have _h2898 : Nonempty (sp28) := condition1358
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact1362 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic28 _ _ fact1131 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact1363 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic28 _ _ fact1133 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact1364 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic28 _ _ fact1135 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact1365 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic28 _ _ fact1137 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact1366 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic30 _ _ fact1139 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact1367 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic28 _ _ fact1141 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact1368 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic28 _ _ fact1143 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact1369 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic28 _ _ fact1145 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact1370 : CompactSpace (sp8) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact1371 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic28 _ _ fact1149 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact1372 : ¬(PrespectralSpace (sp8)) :=
  propLogic28 _ _ fact1151 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact1373 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic30 _ _ fact1319 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact1374 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic28 _ _ fact1320 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact1375 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2927 : Nonempty (sp28) := condition1358
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact1376 : ¬(Finite (sp8)) :=
  propLogic28 _ _ fact1322 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact1377 : Countable (sp8) :=
  propLogic30 _ _ fact1158 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact1378 : ¬(FirstCountableTopology (sp8)) :=
  propLogic28 _ _ fact1160 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact1379 : ¬(SecondCountableTopology (sp8)) :=
  propLogic28 _ _ fact1162 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact1380 : BaireSpace (sp8) :=
  propLogic30 _ _ fact1164 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact1381 : T0Space (sp8) :=
  propLogic30 _ _ fact1166 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact1382 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic17 _ _ fact569 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1383 : ¬(T1Space (sp42)) :=
  propLogic4 _ _ fact1382 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp42)))
private theorem fact1384 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic17 _ _ fact574 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1385 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic1 _ _ fact1384 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp42)))
private theorem fact1386 : TopologyByExample.PathPreconnectedSpace (sp42) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp64)))
private theorem fact1387 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp64)) :=
  have _h2954 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1388 : ¬(TopologyByExample.ArcConnectedSpace (sp42)) :=
  propLogic16 _ _ fact1387 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp64)))
private theorem fact1389 : ¬(T2Space (sp42)) :=
  propLogic24 _ _ _ fact1386 fact1388 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp42)))
private theorem fact1390 : TopologyByExample.DSpace (sp42) :=
  propLogic20 _ _ fact573 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1391 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic17 _ _ fact575 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1392 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic16 _ _ fact576 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1393 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic23 _ _ _ fact577 fact573 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1394 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic17 _ _ fact578 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1395 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic17 _ _ fact579 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1396 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic17 _ _ fact580 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1397 : CompactSpace (sp42) :=
  propLogic20 _ _ fact581 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1398 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic17 _ _ fact582 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1399 : ¬(PrespectralSpace (sp42)) :=
  propLogic17 _ _ fact583 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1400 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic20 _ _ fact584 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1401 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic17 _ _ fact585 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1402 : LocallyPathConnectedSpace (sp42) :=
  propLogic13 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp64)))
private theorem fact1403 : LocallyConnectedSpace (sp42) :=
  propLogic0 _ _ fact1402 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp42)))
private theorem fact1404 : CountablyCompactSpace (sp64) :=
  propLogic13 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1405 : CountablyCompactSpace (sp42) :=
  propLogic20 _ _ fact1404 («conditional_rule.closed-extension-countably-compact» (X := (sp64)))
private theorem fact1406 : ¬(FirstCountableTopology (sp42)) :=
  propLogic17 _ _ fact589 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1407 : ¬(PerfectlyNormalSpace (sp42)) :=
  propLogic39 _ _ _ fact1405 fact1406 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp42)))
private theorem fact1408 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic39 _ _ _ fact1403 fact1407 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp42)))
private theorem fact1409 : ¬(Finite (sp42)) :=
  propLogic17 _ _ fact587 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1410 : Countable (sp42) :=
  propLogic20 _ _ fact588 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1411 : ¬(SecondCountableTopology (sp42)) :=
  propLogic17 _ _ fact590 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1412 : BaireSpace (sp42) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1413 : T0Space (sp42) :=
  propLogic20 _ _ fact592 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1414 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic28 _ _ fact593 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1415 : ¬(T1Space (sp20)) :=
  have _h3009 : Nonempty (sp47) := condition620
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1416 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h3012 : Nonempty (sp47) := condition620
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1417 : ¬(T2Space (sp20)) :=
  have _h3015 : Nonempty (sp47) := condition620
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1418 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic28 _ _ fact597 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1419 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic28 _ _ fact598 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1420 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic28 _ _ fact599 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1421 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic27 _ _ fact600 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1422 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic33 _ _ _ fact601 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1423 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic28 _ _ fact602 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1424 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic28 _ _ fact603 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1425 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic30 _ _ fact604 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1426 : ¬(CompactSpace (sp20)) :=
  propLogic28 _ _ fact605 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1427 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic28 _ _ fact606 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1428 : ¬(PrespectralSpace (sp20)) :=
  propLogic28 _ _ fact607 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1429 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic28 _ _ fact608 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1430 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic28 _ _ fact609 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1431 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3044 : Nonempty (sp47) := condition620
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1432 : ¬(Finite (sp20)) :=
  propLogic28 _ _ fact611 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1433 : ¬(Countable (sp20)) :=
  propLogic28 _ _ fact612 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1434 : FirstCountableTopology (sp20) :=
  propLogic30 _ _ fact614 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1435 : ¬(SecondCountableTopology (sp20)) :=
  propLogic28 _ _ fact615 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1436 : BaireSpace (sp20) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1437 : T0Space (sp20) :=
  propLogic30 _ _ fact617 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1438 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic17 _ _ fact618 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact1439 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic17 _ _ fact624 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1440 : ¬(T1Space (sp4)) :=
  propLogic4 _ _ fact1439 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp4)))
private theorem fact1441 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic17 _ _ fact635 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1442 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic4 _ _ fact1441 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact1443 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp23)))
private theorem fact1444 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp23)) :=
  have _h3073 : Nonempty (sp47) := condition620
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp47)))
private theorem fact1445 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic16 _ _ fact1444 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp23)))
private theorem fact1446 : ¬(T2Space (sp4)) :=
  propLogic24 _ _ _ fact1443 fact1445 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1447 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic17 _ _ fact625 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1448 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic17 _ _ fact626 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1449 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic16 _ _ fact627 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1450 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic99 _ _ _ fact628 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1451 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic17 _ _ fact629 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1452 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic17 _ _ fact630 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1453 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic20 _ _ fact631 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1454 : CompactSpace (sp4) :=
  propLogic20 _ _ fact632 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1455 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic17 _ _ fact633 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1456 : ¬(PrespectralSpace (sp4)) :=
  propLogic17 _ _ fact634 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1457 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic17 _ _ fact636 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1458 : PreconnectedSpace (sp4) :=
  propLogic0 _ _ fact1443 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1459 : ¬(SecondCountableTopology (sp4)) :=
  propLogic17 _ _ fact641 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1460 : ¬(IndiscreteTopology (sp4)) :=
  propLogic1 _ _ fact1459 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp4)))
private theorem fact1461 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic39 _ _ _ fact1458 fact1460 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1462 : ¬(Finite (sp4)) :=
  propLogic17 _ _ fact638 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1463 : ¬(Countable (sp4)) :=
  propLogic17 _ _ fact639 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1464 : FirstCountableTopology (sp4) :=
  propLogic20 _ _ fact640 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1465 : BaireSpace (sp4) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1466 : T0Space (sp4) :=
  propLogic20 _ _ fact643 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1467 : TopologyByExample.TDSpace (sp27) :=
  propLogic29 _ _ _ Shared02.fact247 Shared02.fact820 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1468 : ¬(T1Space (sp27)) :=
  propLogic26 _ _ _ Shared02.fact823 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1469 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact811 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1470 : ¬(T2Space (sp27)) :=
  propLogic26 _ _ _ Shared02.fact824 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1471 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact807 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1472 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact825 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1473 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact818 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1474 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic32 _ _ _ Shared02.fact221 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1475 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic32 _ _ _ Shared02.fact248 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1476 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic32 _ _ _ Shared02.fact227 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1477 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic32 _ _ _ Shared02.fact226 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1478 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic32 _ _ _ Shared02.fact236 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1479 : ¬(CompactSpace (sp27)) :=
  propLogic32 _ _ _ Shared02.fact231 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1480 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic32 _ _ _ Shared02.fact225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1481 : ¬(PrespectralSpace (sp27)) :=
  propLogic32 _ _ _ Shared02.fact232 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1482 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact805 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1483 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic32 _ _ _ Shared02.fact246 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1484 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic32 _ _ _ Shared02.fact251 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1485 : ¬(Finite (sp27)) :=
  propLogic32 _ _ _ Shared02.fact242 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1486 : ¬(Countable (sp27)) :=
  propLogic32 _ _ _ Shared02.fact239 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1487 : FirstCountableTopology (sp27) :=
  propLogic29 _ _ _ Shared02.fact244 Shared02.fact810 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1488 : SecondCountableTopology (sp27) :=
  propLogic29 _ _ _ Shared02.fact243 Shared02.fact814 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1489 : BaireSpace (sp27) :=
  propLogic29 _ _ _ Shared02.fact228 Shared02.fact804 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1490 : T0Space (sp27) :=
  propLogic29 _ _ _ Shared02.fact249 Shared02.fact821 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1491 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic28 _ _ fact83 («conditional_rule.closed-extension-t-d» (X := (sp62)))
private theorem fact1492 : ¬(T1Space (sp40)) :=
  have _h3168 : Nonempty (sp62) := condition646
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp62)))
private theorem fact1493 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h3171 : Nonempty (sp62) := condition646
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp62)))
private theorem fact1494 : ¬(T2Space (sp40)) :=
  have _h3174 : Nonempty (sp62) := condition646
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp62)))
private theorem fact1495 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic28 _ _ fact91 («conditional_rule.closed-extension-d-space» (X := (sp62)))
private theorem fact1496 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic28 _ _ fact93 («conditional_rule.closed-extension-well-filtered» (X := (sp62)))
private theorem fact1497 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic28 _ _ fact95 («conditional_rule.closed-extension-sober» (X := (sp62)))
private theorem fact1498 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic27 _ _ fact97 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp62)))
private theorem fact1499 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic33 _ _ _ fact99 («conditional_rule.closed-extension-scott» (X := (sp62)))
private theorem fact1500 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic28 _ _ fact101 («conditional_rule.closed-extension-b-space» (X := (sp62)))
private theorem fact1501 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic28 _ _ fact103 («conditional_rule.closed-extension-c-space» (X := (sp62)))
private theorem fact1502 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic30 _ _ fact105 («conditional_rule.closed-extension-core-compact» (X := (sp62)))
private theorem fact1503 : ¬(CompactSpace (sp40)) :=
  propLogic28 _ _ fact107 («conditional_rule.closed-extension-compact» (X := (sp62)))
private theorem fact1504 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic28 _ _ fact109 («conditional_rule.closed-extension-locally-compact» (X := (sp62)))
private theorem fact1505 : ¬(PrespectralSpace (sp40)) :=
  propLogic28 _ _ fact111 («conditional_rule.closed-extension-compact-open-basis» (X := (sp62)))
private theorem fact1506 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic28 _ _ fact113 («conditional_rule.closed-extension-coherent» (X := (sp62)))
private theorem fact1507 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic28 _ _ fact115 («conditional_rule.closed-extension-noetherian» (X := (sp62)))
private theorem fact1508 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h3203 : Nonempty (sp62) := condition646
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact1509 : ¬(Finite (sp40)) :=
  propLogic28 _ _ fact119 («conditional_rule.closed-extension-finite» (X := (sp62)))
private theorem fact1510 : ¬(Countable (sp40)) :=
  propLogic28 _ _ fact121 («conditional_rule.closed-extension-countable» (X := (sp62)))
private theorem fact1511 : FirstCountableTopology (sp40) :=
  propLogic30 _ _ fact613 («conditional_rule.closed-extension-first-countable» (X := (sp62)))
private theorem fact1512 : SecondCountableTopology (sp40) :=
  propLogic30 _ _ fact644 («conditional_rule.closed-extension-second-countable» (X := (sp62)))
private theorem fact1513 : BaireSpace (sp40) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp62)))
private theorem fact1514 : T0Space (sp40) :=
  propLogic30 _ _ fact127 («conditional_rule.closed-extension-t0» (X := (sp62)))
private theorem fact1515 : TopologyByExample.TDSpace (sp7) :=
  propLogic30 _ _ fact1467 («conditional_rule.open-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1516 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h3223 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h3223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1517 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h3222 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1357
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3222
  have h3224 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1516
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3224
  have h3221 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h3221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1518 : Nonempty (sp27) := by
  have h3225 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1517
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h3225
  have h3220 : Nonempty (sp27) := inferInstance
  exact h3220
private theorem fact1519 : ¬(T1Space (sp7)) :=
  have _h3226 : Nonempty (sp27) := condition1518
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact1520 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h3229 : Nonempty (sp27) := condition1518
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact1521 : ¬(T2Space (sp7)) :=
  have _h3232 : Nonempty (sp27) := condition1518
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact1522 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic28 _ _ fact1471 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact1523 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic28 _ _ fact1472 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact1524 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic28 _ _ fact1473 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact1525 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic28 _ _ fact1474 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact1526 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic28 _ _ fact1475 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact1527 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic28 _ _ fact1476 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact1528 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic28 _ _ fact1477 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact1529 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic28 _ _ fact1478 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact1530 : CompactSpace (sp7) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact1531 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic28 _ _ fact1480 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact1532 : ¬(PrespectralSpace (sp7)) :=
  propLogic28 _ _ fact1481 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact1533 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic28 _ _ fact1482 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact1534 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic28 _ _ fact1483 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact1535 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h3261 : Nonempty (sp27) := condition1518
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact1536 : ¬(Finite (sp7)) :=
  propLogic28 _ _ fact1485 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact1537 : ¬(Countable (sp7)) :=
  propLogic28 _ _ fact1486 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact1538 : FirstCountableTopology (sp7) :=
  propLogic30 _ _ fact1487 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact1539 : SecondCountableTopology (sp7) :=
  propLogic30 _ _ fact1488 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact1540 : BaireSpace (sp7) :=
  propLogic30 _ _ fact1489 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact1541 : T0Space (sp7) :=
  propLogic30 _ _ fact1490 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact1542 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic28 _ _ Shared01.fact1053 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1543 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h3280 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h3280
  have h3281 : Nonempty TopologyByExample.NatTopScottSpace := condition795
  let : Nonempty TopologyByExample.NatTopScottSpace := h3281
  have h3279 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1544 : Nonempty ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) := by
  have h3282 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1543
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h3282
  have h3278 : Nonempty ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) := inferInstance
  exact h3278
private theorem fact1545 : ¬(T1Space (sp22)) :=
  have _h3283 : Nonempty ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) := condition1544
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1546 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h3286 : Nonempty ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) := condition1544
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1547 : ¬(T2Space (sp22)) :=
  have _h3289 : Nonempty ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) := condition1544
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1548 : TopologyByExample.DSpace (sp22) :=
  propLogic30 _ _ Shared01.fact1034 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1549 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic30 _ _ Shared01.fact1058 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1550 : TopologyByExample.SoberSpace (sp22) :=
  propLogic30 _ _ Shared01.fact1052 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1551 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic28 _ _ Shared01.fact1012 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1552 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic28 _ _ Shared01.fact1050 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1553 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic28 _ _ Shared01.fact1019 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1554 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic28 _ _ Shared01.fact1022 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1555 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic28 _ _ Shared01.fact1028 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1556 : CompactSpace (sp22) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1557 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic28 _ _ Shared01.fact1042 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1558 : ¬(PrespectralSpace (sp22)) :=
  propLogic28 _ _ Shared01.fact1025 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1559 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic28 _ _ Shared01.fact1023 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1560 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic28 _ _ Shared01.fact1047 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1561 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h3318 : Nonempty ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) := condition1544
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1562 : ¬(Finite (sp22)) :=
  propLogic28 _ _ Shared01.fact1038 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1563 : ¬(Countable (sp22)) :=
  propLogic28 _ _ Shared01.fact1032 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1564 : FirstCountableTopology (sp22) :=
  propLogic30 _ _ Shared01.fact1041 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1565 : SecondCountableTopology (sp22) :=
  propLogic30 _ _ Shared01.fact1051 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1566 : BaireSpace (sp22) :=
  propLogic30 _ _ Shared01.fact1021 («conditional_rule.open-extension-baire» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1567 : T0Space (sp22) :=
  propLogic30 _ _ Shared01.fact1055 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1568 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic17 _ _ fact645 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1569 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic17 _ _ fact650 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1570 : ¬(T1Space (sp16)) :=
  propLogic4 _ _ fact1569 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp16)))
private theorem fact1571 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic17 _ _ fact661 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1572 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic4 _ _ fact1571 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp16)))
private theorem fact1573 : TopologyByExample.PathPreconnectedSpace (sp16) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1574 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h3347 : Nonempty (sp62) := condition646
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp62)))
private theorem fact1575 : ¬(TopologyByExample.ArcConnectedSpace (sp16)) :=
  propLogic16 _ _ fact1574 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1576 : ¬(T2Space (sp16)) :=
  propLogic24 _ _ _ fact1573 fact1575 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp16)))
private theorem fact1577 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic17 _ _ fact651 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1578 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic17 _ _ fact652 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1579 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic16 _ _ fact653 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1580 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic99 _ _ _ fact654 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1581 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic17 _ _ fact655 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1582 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic17 _ _ fact656 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1583 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic20 _ _ fact657 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1584 : CompactSpace (sp16) :=
  propLogic20 _ _ fact658 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1585 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic17 _ _ fact659 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1586 : ¬(PrespectralSpace (sp16)) :=
  propLogic17 _ _ fact660 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1587 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic17 _ _ fact662 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1588 : PreconnectedSpace (sp16) :=
  propLogic0 _ _ fact1573 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp16)))
private theorem fact1589 : ¬(IndiscreteTopology (sp16)) :=
  propLogic1 _ _ fact1587 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp16)))
private theorem fact1590 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic39 _ _ _ fact1588 fact1589 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp16)))
private theorem fact1591 : ¬(Finite (sp16)) :=
  propLogic17 _ _ fact664 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1592 : ¬(Countable (sp16)) :=
  propLogic17 _ _ fact665 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1593 : FirstCountableTopology (sp16) :=
  propLogic20 _ _ fact666 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1594 : SecondCountableTopology (sp16) :=
  propLogic20 _ _ fact667 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1595 : BaireSpace (sp16) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1596 : T0Space (sp16) :=
  propLogic20 _ _ fact669 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1597 : TopologyByExample.TDSpace (sp61) :=
  propLogic72 _ _ _ Shared02.fact247 Shared03.fact309 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1598 : ¬(T1Space (sp61)) :=
  propLogic35 _ _ _ Shared03.fact310 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1599 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact303 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1600 : ¬(T2Space (sp61)) :=
  propLogic35 _ _ _ Shared03.fact311 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1601 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact300 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1602 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact307 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1603 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact308 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1604 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic25 _ _ _ Shared02.fact221 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1605 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic25 _ _ _ Shared02.fact248 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1606 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic25 _ _ _ Shared02.fact227 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1607 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic25 _ _ _ Shared02.fact226 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1608 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic25 _ _ _ Shared02.fact236 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1609 : ¬(CompactSpace (sp61)) :=
  propLogic25 _ _ _ Shared02.fact231 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1610 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic25 _ _ _ Shared02.fact225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1611 : ¬(PrespectralSpace (sp61)) :=
  propLogic25 _ _ _ Shared02.fact232 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1612 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic72 _ _ _ fact685 Shared03.fact294 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1613 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic25 _ _ _ Shared02.fact246 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1614 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic25 _ _ _ Shared02.fact251 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1615 : ¬(Finite (sp61)) :=
  propLogic25 _ _ _ Shared02.fact242 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1616 : ¬(Countable (sp61)) :=
  propLogic25 _ _ _ Shared02.fact239 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1617 : FirstCountableTopology (sp61) :=
  propLogic72 _ _ _ Shared02.fact244 Shared03.fact302 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1618 : SecondCountableTopology (sp61) :=
  propLogic72 _ _ _ Shared02.fact243 Shared03.fact305 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1619 : BaireSpace (sp61) :=
  propLogic72 _ _ _ Shared02.fact228 Shared03.fact291 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1620 : T0Space (sp61) :=
  propLogic72 _ _ _ Shared02.fact249 Shared03.fact306 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1621 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic28 _ _ fact695 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1622 : ¬(T1Space (sp24)) :=
  have _h3442 : Nonempty (sp50) := condition797
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1623 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h3445 : Nonempty (sp50) := condition797
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1624 : ¬(T2Space (sp24)) :=
  have _h3448 : Nonempty (sp50) := condition797
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1625 : TopologyByExample.DSpace (sp24) :=
  propLogic30 _ _ fact699 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1626 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic28 _ _ fact700 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1627 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic28 _ _ fact701 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1628 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic27 _ _ fact702 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1629 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic33 _ _ _ fact703 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1630 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic28 _ _ fact704 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1631 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic28 _ _ fact705 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1632 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic28 _ _ fact706 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1633 : ¬(CompactSpace (sp24)) :=
  propLogic28 _ _ fact707 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1634 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic28 _ _ fact708 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1635 : ¬(PrespectralSpace (sp24)) :=
  propLogic28 _ _ fact709 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1636 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic30 _ _ fact710 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1637 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic28 _ _ fact711 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1638 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h3477 : Nonempty (sp50) := condition797
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1639 : ¬(Finite (sp24)) :=
  propLogic28 _ _ fact713 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1640 : ¬(Countable (sp24)) :=
  propLogic28 _ _ fact714 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1641 : FirstCountableTopology (sp24) :=
  propLogic30 _ _ fact715 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1642 : SecondCountableTopology (sp24) :=
  propLogic30 _ _ fact716 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1643 : BaireSpace (sp24) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1644 : T0Space (sp24) :=
  propLogic30 _ _ fact718 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1645 : TopologyByExample.TDSpace (sp51) :=
  propLogic30 _ _ fact743 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1646 : ¬(T1Space (sp51)) :=
  have _h3494 : Nonempty (sp69) := condition822
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1647 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h3497 : Nonempty (sp69) := condition822
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1648 : ¬(T2Space (sp51)) :=
  have _h3500 : Nonempty (sp69) := condition822
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1649 : TopologyByExample.DSpace (sp51) :=
  propLogic30 _ _ fact747 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1650 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic28 _ _ fact748 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1651 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic28 _ _ fact749 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1652 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic27 _ _ fact750 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1653 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic33 _ _ _ fact751 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1654 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic28 _ _ fact752 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1655 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic28 _ _ fact753 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1656 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic28 _ _ fact754 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1657 : ¬(CompactSpace (sp51)) :=
  propLogic28 _ _ fact755 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1658 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic28 _ _ fact756 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1659 : ¬(PrespectralSpace (sp51)) :=
  propLogic28 _ _ fact757 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1660 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic30 _ _ fact758 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1661 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic28 _ _ fact759 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1662 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h3529 : Nonempty (sp69) := condition822
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1663 : ¬(Finite (sp51)) :=
  propLogic28 _ _ fact761 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1664 : ¬(Countable (sp51)) :=
  propLogic28 _ _ fact762 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1665 : FirstCountableTopology (sp51) :=
  propLogic30 _ _ fact763 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1666 : SecondCountableTopology (sp51) :=
  propLogic30 _ _ fact764 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1667 : BaireSpace (sp51) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1668 : T0Space (sp51) :=
  propLogic30 _ _ fact766 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1669 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic35 _ _ _ Shared03.fact924 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1670 : ¬(T1Space (sp66)) :=
  propLogic35 _ _ _ Shared02.fact333 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1671 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic35 _ _ _ Shared02.fact331 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1672 : ¬(T2Space (sp66)) :=
  propLogic35 _ _ _ Shared02.fact334 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1673 : TopologyByExample.DSpace (sp66) :=
  propLogic72 _ _ _ Shared02.fact240 Shared02.fact321 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1674 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic72 _ _ _ Shared02.fact250 Shared02.fact323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1675 : TopologyByExample.SoberSpace (sp66) :=
  propLogic72 _ _ _ Shared02.fact235 Shared02.fact322 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1676 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic25 _ _ _ Shared02.fact221 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1677 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic25 _ _ _ Shared02.fact248 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1678 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic25 _ _ _ Shared02.fact227 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1679 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic25 _ _ _ Shared02.fact226 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1680 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic25 _ _ _ Shared02.fact236 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1681 : ¬(CompactSpace (sp66)) :=
  propLogic25 _ _ _ Shared02.fact231 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1682 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic25 _ _ _ Shared02.fact225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1683 : ¬(PrespectralSpace (sp66)) :=
  propLogic25 _ _ _ Shared02.fact232 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1684 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic72 _ _ _ fact685 Shared02.fact326 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1685 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic25 _ _ _ Shared02.fact246 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1686 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic25 _ _ _ Shared02.fact251 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1687 : ¬(Finite (sp66)) :=
  propLogic25 _ _ _ Shared02.fact242 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1688 : ¬(Countable (sp66)) :=
  propLogic25 _ _ _ Shared02.fact239 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1689 : FirstCountableTopology (sp66) :=
  propLogic72 _ _ _ Shared02.fact244 Shared02.fact330 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1690 : SecondCountableTopology (sp66) :=
  propLogic72 _ _ _ Shared02.fact243 Shared02.fact329 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1691 : BaireSpace (sp66) :=
  propLogic72 _ _ _ Shared02.fact228 Shared02.fact324 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1692 : T0Space (sp66) :=
  propLogic72 _ _ _ Shared02.fact249 Shared03.fact927 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1693 : TopologyByExample.TDSpace (sp43) :=
  propLogic30 _ _ fact1597 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1694 : Nonempty (sp61) := by
  have h3595 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1357
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3595
  have h3594 : Nonempty (sp61) := inferInstance
  exact h3594
private theorem fact1695 : ¬(T1Space (sp43)) :=
  have _h3596 : Nonempty (sp61) := condition1694
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact1696 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h3599 : Nonempty (sp61) := condition1694
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact1697 : ¬(T2Space (sp43)) :=
  have _h3602 : Nonempty (sp61) := condition1694
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact1698 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic28 _ _ fact1601 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact1699 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic28 _ _ fact1602 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact1700 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic28 _ _ fact1603 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact1701 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic28 _ _ fact1604 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact1702 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic28 _ _ fact1605 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact1703 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic28 _ _ fact1606 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact1704 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic28 _ _ fact1607 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact1705 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic28 _ _ fact1608 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact1706 : CompactSpace (sp43) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact1707 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic28 _ _ fact1610 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact1708 : ¬(PrespectralSpace (sp43)) :=
  propLogic28 _ _ fact1611 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact1709 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic30 _ _ fact1612 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact1710 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic28 _ _ fact1613 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact1711 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h3631 : Nonempty (sp61) := condition1694
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1712 : ¬(Finite (sp43)) :=
  propLogic28 _ _ fact1615 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact1713 : ¬(Countable (sp43)) :=
  propLogic28 _ _ fact1616 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact1714 : FirstCountableTopology (sp43) :=
  propLogic30 _ _ fact1617 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact1715 : SecondCountableTopology (sp43) :=
  propLogic30 _ _ fact1618 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact1716 : BaireSpace (sp43) :=
  propLogic30 _ _ fact1619 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact1717 : T0Space (sp43) :=
  propLogic30 _ _ fact1620 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact1718 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic17 _ _ fact793 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1719 : ¬(T1Space (sp5)) :=
  propLogic4 _ _ fact1718 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp5)))
private theorem fact1720 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic17 _ _ fact802 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1721 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic1 _ _ fact1720 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp5)))
private theorem fact1722 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp25)))
private theorem fact1723 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp25)) :=
  have _h3658 : Nonempty (sp50) := condition797
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp50)))
private theorem fact1724 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic16 _ _ fact1723 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp25)))
private theorem fact1725 : ¬(T2Space (sp5)) :=
  propLogic24 _ _ _ fact1722 fact1724 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1726 : TopologyByExample.DSpace (sp5) :=
  propLogic20 _ _ fact801 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1727 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic17 _ _ fact803 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1728 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic16 _ _ fact804 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1729 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic99 _ _ _ fact805 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1730 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic17 _ _ fact806 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1731 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic17 _ _ fact807 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1732 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic17 _ _ fact808 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1733 : CompactSpace (sp5) :=
  propLogic20 _ _ fact809 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1734 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic17 _ _ fact810 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1735 : ¬(PrespectralSpace (sp5)) :=
  propLogic17 _ _ fact811 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1736 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic20 _ _ fact812 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1737 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic17 _ _ fact813 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1738 : PreconnectedSpace (sp5) :=
  propLogic0 _ _ fact1722 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp5)))
private theorem fact1739 : ¬(IndiscreteTopology (sp5)) :=
  propLogic1 _ _ fact1737 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp5)))
private theorem fact1740 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic39 _ _ _ fact1738 fact1739 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp5)))
private theorem fact1741 : ¬(Finite (sp5)) :=
  propLogic17 _ _ fact815 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1742 : ¬(Countable (sp5)) :=
  propLogic17 _ _ fact816 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1743 : FirstCountableTopology (sp5) :=
  propLogic20 _ _ fact817 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1744 : SecondCountableTopology (sp5) :=
  propLogic20 _ _ fact818 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1745 : BaireSpace (sp5) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1746 : T0Space (sp5) :=
  propLogic20 _ _ fact820 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1747 : TopologyByExample.TDSpace (sp26) :=
  propLogic20 _ _ fact821 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact1748 : TopologyByExample.PathPreconnectedSpace (sp26) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp53)))
private theorem fact1749 : PreconnectedSpace (sp26) :=
  propLogic0 _ _ fact1748 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp26)))
private theorem fact1750 : TopologyByExample.HasIsolatedPoint (sp26) :=
  propLogic13 _ («conditional_rule.closed-extension-isolated-point» (X := (sp53)))
private theorem fact1751 : PreconnectedSpace (sp53) :=
  propLogic13 _ («conditional_rule.open-extension-connected» (X := (sp69)))
private theorem fact1752 : ¬(TotallyDisconnectedSpace (sp69)) :=
  propLogic26 _ _ _ Shared01.fact230 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1753 : ¬(TopologyByExample.HasDispersionPoint (sp53)) :=
  propLogic114 _ _ fact1752 («conditional_rule.open-extension-dispersion-point» (X := (sp69)))
private theorem fact1754 : ¬(CompletelyNormalSpace (sp69)) :=
  propLogic26 _ _ _ Shared01.fact215 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1755 : ¬(CompletelyNormalSpace (sp53)) :=
  propLogic28 _ _ fact1754 («conditional_rule.open-extension-completely-normal» (X := (sp69)))
private theorem fact1756 : ¬(TopologyByExample.BiconnectedSpace (sp53)) :=
  propLogic116 _ _ _ _ fact823 fact1753 fact1755 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp53)) (h1 := h1) (h3 := h3))
private theorem fact1757 : ¬(TopologyByExample.BiconnectedSpace (sp26)) :=
  propLogic117 _ _ _ fact1751 fact1756 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp53)))
private theorem fact1758 : ¬(Subsingleton (sp26)) :=
  propLogic4 _ _ fact1757 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp26)))
private theorem fact1759 : ¬(T1Space (sp26)) :=
  propLogic48 _ _ _ _ fact1749 fact1750 fact1758 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp26)))
private theorem fact1760 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic17 _ _ fact827 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1761 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic1 _ _ fact1760 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp26)))
private theorem fact1762 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp53)) :=
  have _h3737 : Nonempty (sp69) := condition822
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp69)))
private theorem fact1763 : ¬(TopologyByExample.ArcConnectedSpace (sp26)) :=
  propLogic16 _ _ fact1762 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp53)))
private theorem fact1764 : ¬(T2Space (sp26)) :=
  propLogic24 _ _ _ fact1748 fact1763 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp26)))
private theorem fact1765 : TopologyByExample.DSpace (sp26) :=
  propLogic20 _ _ fact826 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1766 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic17 _ _ fact828 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1767 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic16 _ _ fact829 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1768 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic99 _ _ _ fact830 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1769 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic17 _ _ fact831 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1770 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic17 _ _ fact832 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1771 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic17 _ _ fact833 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1772 : CompactSpace (sp26) :=
  propLogic20 _ _ fact834 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1773 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic17 _ _ fact835 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1774 : ¬(PrespectralSpace (sp26)) :=
  propLogic17 _ _ fact836 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1775 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic20 _ _ fact837 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1776 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic17 _ _ fact838 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1777 : ¬(IndiscreteTopology (sp26)) :=
  propLogic1 _ _ fact1776 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp26)))
private theorem fact1778 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic39 _ _ _ fact1749 fact1777 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp26)))
private theorem fact1779 : ¬(Finite (sp26)) :=
  propLogic17 _ _ fact840 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1780 : ¬(Countable (sp26)) :=
  propLogic17 _ _ fact841 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1781 : FirstCountableTopology (sp26) :=
  propLogic20 _ _ fact842 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1782 : SecondCountableTopology (sp26) :=
  propLogic20 _ _ fact843 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1783 : BaireSpace (sp26) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1784 : T0Space (sp26) :=
  propLogic20 _ _ fact845 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1785 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic28 _ _ fact1669 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1786 : Nonempty (sp66) := by
  have h3785 : Nonempty TopologyByExample.NatTopScottSpace := condition795
  let : Nonempty TopologyByExample.NatTopScottSpace := h3785
  have h3784 : Nonempty (sp66) := inferInstance
  exact h3784
private theorem fact1787 : ¬(T1Space (sp48)) :=
  have _h3786 : Nonempty (sp66) := condition1786
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact1788 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h3789 : Nonempty (sp66) := condition1786
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact1789 : ¬(T2Space (sp48)) :=
  have _h3792 : Nonempty (sp66) := condition1786
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact1790 : TopologyByExample.DSpace (sp48) :=
  propLogic30 _ _ fact1673 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact1791 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic30 _ _ fact1674 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact1792 : TopologyByExample.SoberSpace (sp48) :=
  propLogic30 _ _ fact1675 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact1793 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic28 _ _ fact1676 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact1794 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic28 _ _ fact1677 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact1795 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic28 _ _ fact1678 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact1796 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic28 _ _ fact1679 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact1797 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic28 _ _ fact1680 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact1798 : CompactSpace (sp48) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact1799 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic28 _ _ fact1682 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact1800 : ¬(PrespectralSpace (sp48)) :=
  propLogic28 _ _ fact1683 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact1801 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic30 _ _ fact1684 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact1802 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic28 _ _ fact1685 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact1803 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h3821 : Nonempty (sp66) := condition1786
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1804 : ¬(Finite (sp48)) :=
  propLogic28 _ _ fact1687 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact1805 : ¬(Countable (sp48)) :=
  propLogic28 _ _ fact1688 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact1806 : FirstCountableTopology (sp48) :=
  propLogic30 _ _ fact1689 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact1807 : SecondCountableTopology (sp48) :=
  propLogic30 _ _ fact1690 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact1808 : BaireSpace (sp48) :=
  propLogic30 _ _ fact1691 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact1809 : T0Space (sp48) :=
  propLogic30 _ _ fact1692 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact1810 : TopologyByExample.TDSpace (sp68) :=
  propLogic30 _ _ Shared02.fact247 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact1811 : TopologyByExample.UltraconnectedSpace (sp68) :=
  propLogic13 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.KTopology)))
private theorem fact1812 : ¬(LocallyPathConnectedSpace (sp68)) :=
  propLogic28 _ _ Shared02.fact220 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1813 : ¬(IndiscreteTopology (sp68)) :=
  propLogic1 _ _ fact1812 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp68)))
private theorem fact1814 : ¬(R0Space (sp68)) :=
  propLogic12 _ _ _ fact1811 fact1813 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (sp68)))
private theorem fact1815 : ¬(T1Space (sp68)) :=
  propLogic4 _ _ fact1814 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp68)))
private theorem fact1816 : FirstCountableTopology (sp68) :=
  propLogic30 _ _ Shared02.fact244 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1817 : WeaklyLocallyCompactSpace (sp68) :=
  propLogic13 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1818 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact1819 : ¬(TopologyByExample.SemiregularSpace (sp68)) :=
  propLogic27 _ _ fact1818 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact1820 : ¬(RegularSpace (sp68)) :=
  propLogic1 _ _ fact1819 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp68)))
private theorem fact1821 : ¬(T2Space (sp68)) :=
  propLogic94 _ _ _ fact1817 fact1820 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp68)))
private theorem fact1822 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp68)) :=
  propLogic39 _ _ _ fact1816 fact1821 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp68)))
private theorem fact1823 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic1 _ _ fact1822 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp68)))
private theorem fact1824 : TopologyByExample.DSpace (sp68) :=
  propLogic30 _ _ Shared02.fact240 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact1825 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic30 _ _ Shared02.fact250 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1826 : TopologyByExample.SoberSpace (sp68) :=
  propLogic30 _ _ Shared02.fact235 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact1827 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic28 _ _ Shared02.fact221 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact1828 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic28 _ _ Shared02.fact248 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact1829 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic28 _ _ Shared02.fact227 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact1830 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic28 _ _ Shared02.fact226 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact1831 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic28 _ _ Shared02.fact236 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1832 : CompactSpace (sp68) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1833 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic28 _ _ Shared02.fact225 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1834 : ¬(PrespectralSpace (sp68)) :=
  propLogic28 _ _ Shared02.fact232 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact1835 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic30 _ _ fact685 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact1836 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic28 _ _ Shared02.fact246 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact1837 : PreconnectedSpace (sp68) :=
  propLogic13 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1838 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic39 _ _ _ fact1837 fact1813 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp68)))
private theorem fact1839 : ¬(Finite (sp68)) :=
  propLogic28 _ _ Shared02.fact242 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact1840 : ¬(Countable (sp68)) :=
  propLogic28 _ _ Shared02.fact239 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1841 : SecondCountableTopology (sp68) :=
  propLogic30 _ _ Shared02.fact243 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1842 : BaireSpace (sp68) :=
  propLogic30 _ _ Shared02.fact228 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact1843 : T0Space (sp68) :=
  propLogic30 _ _ Shared02.fact249 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact1844 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1306 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1845 : ¬(TopologyByExample.PSpace TopologyByExample.IrregularLattice) :=
  propLogic119 _ _ _ _ fact1275 fact1844 fact1301 (fun _ _ _ ↦ «conditional_rule.p-space-lindelof-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1846 : ¬(AlexandrovDiscrete TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1845 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1847 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice) :=
  propLogic12 _ _ _ fact1277 fact1846 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1848 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic34 _ _ _ fact1275 fact1301 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1849 : ¬(LocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1848 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1850 : ¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1849 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1851 : ¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1850 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1852 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic11 _ _ _ fact1287 fact1849 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1853 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
private theorem fact1854 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1853 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1855 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1854 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1856 : ¬(PrespectralSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1849 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1857 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice) :=
  propLogic4 _ _ fact1855 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1858 : ¬(Finite TopologyByExample.IrregularLattice) :=
  propLogic4 _ _ fact1855 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1859 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1306 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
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
theorem witness13 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact84, fact86, fact88, fact90, fact92, fact94, fact96, fact98, fact100, fact102, fact104, fact106, fact108, fact110, fact112, fact114, fact116, fact118, fact120, fact122, fact123, fact124, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (2048 : Nat).testBit i.val) :=
  Core.mk_realises 2048 (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_true fact106) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact128, realises13⟩
-- 00001000000010000000000: open-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact129, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4112 : Nat).testBit i.val) :=
  Core.mk_realises 4112 (dec_false fact129) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact153, realises16⟩
-- 00000000100010000000000: open-extension(sum(real-scott, sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) := ⟨fact154, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4352 : Nat).testBit i.val) :=
  Core.mk_realises 4352 (dec_false fact154) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact179, realises24⟩
-- 00001000100010000000000: open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact180, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4368 : Nat).testBit i.val) :=
  Core.mk_realises 4368 (dec_false fact180) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_true fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact204, realises25⟩
-- 00000000000110000000000: open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact205, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (6144 : Nat).testBit i.val) :=
  Core.mk_realises 6144 (dec_false fact205) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact230, realises26⟩
-- 00000000100000010000000: sum(real-scott, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33024 : Nat).testBit i.val) :=
  Core.mk_realises 33024 (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact254, realises73⟩
-- 00001000100000010000000: sum(either-or, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (33040 : Nat).testBit i.val) :=
  Core.mk_realises 33040 (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_true fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact278, realises74⟩
-- 00000000000100010000000: sum(spec-reals, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (34816 : Nat).testBit i.val) :=
  Core.mk_realises 34816 (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (34816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact302, realises75⟩
-- 00000000100010010000000: open-extension(sum(real-scott, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact303, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37120 : Nat).testBit i.val) :=
  Core.mk_realises 37120 (dec_false fact303) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316) (dec_false fact317) (dec_false fact318) (dec_true fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact327, realises87⟩
-- 00001000100010010000000: open-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact328, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (37136 : Nat).testBit i.val) :=
  Core.mk_realises 37136 (dec_false fact328) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_false fact344) (dec_false fact345) (dec_true fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact354, realises88⟩
-- 00000000000110010000000: open-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact355, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (38912 : Nat).testBit i.val) :=
  Core.mk_realises 38912 (dec_false fact355) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_true fact368) (dec_false fact369) (dec_false fact370) (dec_true fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (38912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact379, realises89⟩
-- 00000000100000000001000: sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524544 : Nat).testBit i.val) :=
  Core.mk_realises 524544 (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_true fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_true fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524544 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact403, realises142⟩
-- 00001000100000000001000: sum(johnstone-dcpo, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact34, fact412, fact37, fact39, fact413, fact42, fact414, fact45, fact415, fact416, fact417, fact418, fact51, fact53, fact419⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (524560 : Nat).testBit i.val) :=
  Core.mk_realises 524560 (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_true fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_true fact34) (dec_false fact412) (dec_false fact37) (dec_false fact39) (dec_false fact413) (dec_false fact42) (dec_false fact414) (dec_false fact45) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_true fact418) (dec_false fact51) (dec_false fact53) (dec_false fact419)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact56, realises143⟩
-- 00000000100010000001000: open-extension(sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact420, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528640 : Nat).testBit i.val) :=
  Core.mk_realises 528640 (dec_false fact420) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact444, realises154⟩
-- 00001000100010000001000: open-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact445, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (528656 : Nat).testBit i.val) :=
  Core.mk_realises 528656 (dec_false fact445) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_true fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_true fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_true fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_true fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact469, realises155⟩
-- 00001000000000010001000: sum(rationals, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (557072 : Nat).testBit i.val) :=
  Core.mk_realises 557072 (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_true fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_true fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_true fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557072 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact493, realises168⟩
-- 00000000100000010001000: sum(johnstone-dcpo, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (557312 : Nat).testBit i.val) :=
  Core.mk_realises 557312 (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_true fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_true fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_true fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact517, realises180⟩
-- 00001000100000010001000: johnstone-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T1Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T2Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(Finite TopologyByExample.JohnstoneDcpoSpace)) ∧ (Countable TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace)) := ⟨Shared02.fact34, Shared01.fact346, Shared01.fact340, Shared01.fact347, Shared02.fact28, Shared02.fact31, Shared02.fact32, Shared02.fact1, Shared02.fact27, Shared02.fact6, Shared02.fact5, Shared02.fact14, Shared02.fact12, Shared02.fact15, Shared02.fact16, Shared02.fact10, Shared02.fact25, Shared01.fact349, Shared02.fact19, Shared02.fact3, Shared02.fact0, Shared02.fact4, Shared01.fact331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow (TopologyByExample.JohnstoneDcpoSpace) = (fun i ↦ (557328 : Nat).testBit i.val) :=
  Core.mk_realises 557328 (dec_false Shared02.fact34) (dec_false Shared01.fact346) (dec_false Shared01.fact340) (dec_false Shared01.fact347) (dec_true Shared02.fact28) (dec_false Shared02.fact31) (dec_false Shared02.fact32) (dec_false Shared02.fact1) (dec_true Shared02.fact27) (dec_false Shared02.fact6) (dec_false Shared02.fact5) (dec_false Shared02.fact14) (dec_false Shared02.fact12) (dec_false Shared02.fact15) (dec_false Shared02.fact16) (dec_true Shared02.fact10) (dec_false Shared02.fact25) (dec_false Shared01.fact349) (dec_false Shared02.fact19) (dec_true Shared02.fact3) (dec_false Shared02.fact0) (dec_false Shared02.fact4) (dec_false Shared01.fact331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JohnstoneDcpoSpace), inferInstance, Shared02.fact36, realises181⟩
-- 00001000000010010001000: open-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact518, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (561168 : Nat).testBit i.val) :=
  Core.mk_realises 561168 (dec_false fact518) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_true fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_true fact532) (dec_false fact533) (dec_false fact534) (dec_true fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_true fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact543, realises184⟩
-- 00000000100010010001000: open-extension(sum(johnstone-dcpo, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact544, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (561408 : Nat).testBit i.val) :=
  Core.mk_realises 561408 (dec_false fact544) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_true fact557) (dec_false fact558) (dec_false fact559) (dec_true fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_true fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact568, realises193⟩
-- 00001000100010010001000: open-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (561424 : Nat).testBit i.val) :=
  Core.mk_realises 561424 (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_true fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_true fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_true fact581) (dec_false fact582) (dec_false fact583) (dec_true fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_true fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact592, realises194⟩
-- 00000000000100000000100: sum(long-ray, product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness219 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact614, fact615, fact616⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises219 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  Core.mk_realises 1050624 (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_true fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_true fact614) (dec_false fact615) (dec_false fact616)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact617, realises219⟩
-- 00000000000110000000100: open-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness226 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact618, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises226 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  Core.mk_realises 1054720 (dec_false fact618) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631) (dec_true fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_true fact640) (dec_false fact641) (dec_false fact642)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact643, realises226⟩
-- 00000000000100000000110: product(telophase, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness331 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact83, fact85, fact87, fact89, fact91, fact93, fact95, fact97, fact99, fact101, fact103, fact105, fact107, fact109, fact111, fact113, fact115, fact117, fact119, fact121, fact613, fact644, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises331 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  Core.mk_realises 3147776 (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_true fact105) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_true fact613) (dec_true fact644) (dec_false fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow331 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact127, realises331⟩
-- 00000000000110000000110: open-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness338 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact645, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises338 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  Core.mk_realises 3151872 (dec_false fact645) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true fact657) (dec_true fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_true fact666) (dec_true fact667) (dec_false fact668)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow338 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact669, realises338⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_true fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691) (dec_true fact692) (dec_false fact693)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact694, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_true fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_true fact715) (dec_true fact716) (dec_false fact717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact718, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_true fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_true fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_true fact739) (dec_true fact740) (dec_false fact741)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact742, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true fact743) (dec_true fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_true fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763) (dec_true fact764) (dec_false fact765)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, fact766, realises375⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact767, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact767) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_true fact781) (dec_false fact782) (dec_false fact783) (dec_true fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_true fact789) (dec_true fact790) (dec_false fact791)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact792, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact793, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact793) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_true fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_true fact817) (dec_true fact818) (dec_false fact819)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact820, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact821, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact821) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_true fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834) (dec_false fact835) (dec_false fact836) (dec_true fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_true fact842) (dec_true fact843) (dec_false fact844)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact845, realises383⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_true fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_true fact868)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact869, realises501⟩
-- 00001000100000000000001: closed-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness511 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises511 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  Core.mk_realises 4194576 (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_true fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_true fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_true fact892)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow511 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact893, realises511⟩
-- 00000000000100000000001: closed-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness512 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises512 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  Core.mk_realises 4196352 (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_true fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_true fact916)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow512 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact917, realises512⟩
-- 00001000000010000000001: closed-extension(open-extension(product(telophase, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness515 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact918, fact919, fact921, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact920, fact937, fact944, fact945, fact946, fact942, fact947, fact948⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises515 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  Core.mk_realises 4198416 (dec_false fact918) (dec_false fact919) (dec_false fact921) (dec_false fact925) (dec_true fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_true fact934) (dec_false fact935) (dec_false fact936) (dec_false fact920) (dec_false fact937) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact942) (dec_false fact947) (dec_true fact948)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow515 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact949, realises515⟩
-- 00001000100010000000001: closed-extension(open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness524 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact950, fact951, fact953, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact952, fact969, fact976, fact977, fact978, fact974, fact979, fact980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises524 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  Core.mk_realises 4198672 (dec_false fact950) (dec_false fact951) (dec_false fact953) (dec_false fact957) (dec_true fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_true fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_true fact966) (dec_false fact967) (dec_false fact968) (dec_false fact952) (dec_false fact969) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact974) (dec_false fact979) (dec_true fact980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow524 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact981, realises524⟩
-- 00000000000110000000001: closed-extension(open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness525 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact982, fact984, fact986, fact990, fact983, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact985, fact1001, fact1008, fact1009, fact1010, fact1006, fact1011, fact1012⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises525 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  Core.mk_realises 4200448 (dec_false fact982) (dec_false fact984) (dec_false fact986) (dec_false fact990) (dec_false fact983) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_true fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact985) (dec_false fact1001) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1006) (dec_false fact1011) (dec_true fact1012)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow525 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1013, realises525⟩
-- 00001000100000010000001: closed-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness593 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises593 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  Core.mk_realises 4227344 (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_true fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_true fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_true fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_true fact1036)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow593 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1037, realises593⟩
-- 00000000000100010000001: closed-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness594 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises594 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  Core.mk_realises 4229120 (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_true fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_true fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_true fact1060)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow594 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1061, realises594⟩
-- 00001000100010010000001: closed-extension(open-extension(sum(either-or, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness607 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1062, fact1063, fact1065, fact1069, fact1070, fact1064, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1088, fact1089, fact1090, fact1086, fact1091, fact1092⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises607 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  Core.mk_realises 4231440 (dec_false fact1062) (dec_false fact1063) (dec_false fact1065) (dec_false fact1069) (dec_true fact1070) (dec_false fact1064) (dec_false fact1071) (dec_false fact1072) (dec_true fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_true fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1086) (dec_false fact1091) (dec_true fact1092)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow607 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1093, realises607⟩
-- 00000000000110010000001: closed-extension(open-extension(sum(spec-reals, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness608 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1094, fact1096, fact1098, fact1102, fact1095, fact1097, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1120, fact1121, fact1122, fact1118, fact1123, fact1124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises608 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  Core.mk_realises 4233216 (dec_false fact1094) (dec_false fact1096) (dec_false fact1098) (dec_false fact1102) (dec_false fact1095) (dec_false fact1097) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108) (dec_true fact1109) (dec_false fact1110) (dec_false fact1111) (dec_true fact1112) (dec_false fact1113) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1118) (dec_false fact1123) (dec_true fact1124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow608 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1125, realises608⟩
-- 00000000100000000001001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness682 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1127, fact1128, fact1129, fact1130, fact1132, fact1134, fact1136, fact1138, fact1140, fact1142, fact1144, fact1146, fact1148, fact1150, fact1152, fact1153, fact1154, fact1155, fact1156, fact1159, fact1161, fact1163, fact1165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises682 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  Core.mk_realises 4718848 (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1132) (dec_false fact1134) (dec_false fact1136) (dec_false fact1138) (dec_true fact1140) (dec_false fact1142) (dec_false fact1144) (dec_false fact1146) (dec_false fact1148) (dec_false fact1150) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1159) (dec_false fact1161) (dec_false fact1163) (dec_true fact1165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow682 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1167, realises682⟩
-- 00001000100000000001001: closed-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness683 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises683 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  Core.mk_realises 4718864 (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_true fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187) (dec_false fact1188) (dec_false fact1189) (dec_true fact1190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow683 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact1191, realises683⟩
-- 00000000100010000001001: open-extension(sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness693 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact1192, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises693 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  Core.mk_realises 4722944 (dec_false fact1192) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_true fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_true fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_true fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow693 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact1217, realises693⟩
-- 00001000100010000001001: closed-extension(open-extension(sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness694 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact1218, fact1219, fact1221, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1220, fact1237, fact1244, fact1245, fact1246, fact1242, fact1247, fact1248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises694 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  Core.mk_realises 4722960 (dec_false fact1218) (dec_false fact1219) (dec_false fact1221) (dec_false fact1225) (dec_true fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_true fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1220) (dec_false fact1237) (dec_false fact1244) (dec_false fact1245) (dec_true fact1246) (dec_false fact1242) (dec_false fact1247) (dec_true fact1248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow694 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact1249, realises694⟩
-- 00001000000000010001001: closed-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness705 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises705 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  Core.mk_realises 4751376 (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_true fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_false fact1270) (dec_false fact1271) (dec_true fact1272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow705 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1273, realises705⟩
-- 11111110000000010001001: sum(arens-space, irregular-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness713 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) := ⟨fact1278, fact1279, fact1281, fact1282, fact1284, fact1286, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1298, fact1299, fact1304, fact1305, fact1309, fact1310, fact1311, fact1313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises713 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)) = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  Core.mk_realises 4751487 (dec_true fact1278) (dec_true fact1279) (dec_true fact1281) (dec_true fact1282) (dec_true fact1284) (dec_true fact1286) (dec_true fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1298) (dec_false fact1299) (dec_false fact1304) (dec_false fact1305) (dec_true fact1309) (dec_false fact1310) (dec_false fact1311) (dec_true fact1313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow713 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)), inferInstance, fact1315, realises713⟩
-- 00000000100000010001001: sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness714 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1126, fact1316, fact1317, fact1318, fact1131, fact1133, fact1135, fact1137, fact1139, fact1141, fact1143, fact1145, fact1147, fact1149, fact1151, fact1319, fact1320, fact1321, fact1322, fact1158, fact1160, fact1162, fact1164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises714 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  Core.mk_realises 4751616 (dec_false fact1126) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1131) (dec_false fact1133) (dec_false fact1135) (dec_false fact1137) (dec_true fact1139) (dec_false fact1141) (dec_false fact1143) (dec_false fact1145) (dec_false fact1147) (dec_false fact1149) (dec_false fact1151) (dec_true fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_true fact1158) (dec_false fact1160) (dec_false fact1162) (dec_true fact1164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow714 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1166, realises714⟩
-- 00001000100000010001001: closed-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness715 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) := ⟨Shared02.fact35, Shared02.fact38, Shared02.fact23, Shared02.fact39, fact1323, Shared02.fact40, Shared02.fact33, Shared02.fact2, Shared02.fact29, Shared02.fact7, Shared02.fact9, Shared02.fact18, Shared02.fact13, Shared02.fact24, Shared02.fact17, Shared02.fact11, Shared02.fact26, Shared02.fact41, Shared02.fact20, fact1157, Shared02.fact21, Shared02.fact30, Shared02.fact8⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises715 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  Core.mk_realises 4751632 (dec_false Shared02.fact35) (dec_false Shared02.fact38) (dec_false Shared02.fact23) (dec_false Shared02.fact39) (dec_true fact1323) (dec_false Shared02.fact40) (dec_false Shared02.fact33) (dec_false Shared02.fact2) (dec_true Shared02.fact29) (dec_false Shared02.fact7) (dec_false Shared02.fact9) (dec_false Shared02.fact18) (dec_false Shared02.fact13) (dec_false Shared02.fact24) (dec_false Shared02.fact17) (dec_true Shared02.fact11) (dec_false Shared02.fact26) (dec_false Shared02.fact41) (dec_false Shared02.fact20) (dec_true fact1157) (dec_false Shared02.fact21) (dec_false Shared02.fact30) (dec_true Shared02.fact8)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow715 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared02.fact37, realises715⟩
-- 00001000000010010001001: closed-extension(open-extension(sum(rationals, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness718 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1324, fact1325, fact1327, fact1331, fact1332, fact1326, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1350, fact1351, fact1352, fact1348, fact1353, fact1354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises718 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  Core.mk_realises 4755472 (dec_false fact1324) (dec_false fact1325) (dec_false fact1327) (dec_false fact1331) (dec_true fact1332) (dec_false fact1326) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_true fact1339) (dec_false fact1340) (dec_false fact1341) (dec_true fact1342) (dec_false fact1343) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352) (dec_false fact1348) (dec_false fact1353) (dec_true fact1354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow718 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1355, realises718⟩
-- 00000000100010010001001: open-extension(sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness726 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1356, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises726 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  Core.mk_realises 4755712 (dec_false fact1356) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_true fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_true fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_true fact1377) (dec_false fact1378) (dec_false fact1379) (dec_true fact1380)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow726 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1381, realises726⟩
-- 00001000100010010001001: closed-extension(open-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness727 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1382, fact1383, fact1385, fact1389, fact1390, fact1384, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1408, fact1409, fact1410, fact1406, fact1411, fact1412⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises727 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  Core.mk_realises 4755728 (dec_false fact1382) (dec_false fact1383) (dec_false fact1385) (dec_false fact1389) (dec_true fact1390) (dec_false fact1384) (dec_false fact1391) (dec_false fact1392) (dec_true fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_true fact1397) (dec_false fact1398) (dec_false fact1399) (dec_true fact1400) (dec_false fact1401) (dec_false fact1408) (dec_false fact1409) (dec_true fact1410) (dec_false fact1406) (dec_false fact1411) (dec_true fact1412)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow727 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1413, realises727⟩
-- 00000000000100000000101: closed-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness748 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises748 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  Core.mk_realises 5244928 (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_true fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_true fact1434) (dec_false fact1435) (dec_true fact1436)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow748 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1437, realises748⟩
-- 00000000000110000000101: closed-extension(open-extension(sum(long-ray, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness755 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1438, fact1440, fact1442, fact1446, fact1439, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1441, fact1457, fact1461, fact1462, fact1463, fact1464, fact1459, fact1465⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises755 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  Core.mk_realises 5249024 (dec_false fact1438) (dec_false fact1440) (dec_false fact1442) (dec_false fact1446) (dec_false fact1439) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_true fact1453) (dec_true fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1441) (dec_false fact1457) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_false fact1459) (dec_true fact1465)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow755 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1466, realises755⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_true fact1487) (dec_true fact1488) (dec_true fact1489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1490, realises889⟩
-- 00000000000100000000111: closed-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness895 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises895 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  Core.mk_realises 7342080 (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_true fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_true fact1512) (dec_true fact1513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow895 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1514, realises895⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1515, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1515) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_true fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1541, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1542, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1542) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_true fact1548) (dec_true fact1549) (dec_true fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_true fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1567, realises900⟩
-- 00000000000110000000111: closed-extension(open-extension(product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness902 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1568, fact1570, fact1572, fact1576, fact1569, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1571, fact1587, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises902 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  Core.mk_realises 7346176 (dec_false fact1568) (dec_false fact1570) (dec_false fact1572) (dec_false fact1576) (dec_false fact1569) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1583) (dec_true fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1571) (dec_false fact1587) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_true fact1593) (dec_true fact1594) (dec_true fact1595)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow902 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1596, realises902⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_true fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1620, realises952⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_true fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_true fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_true fact1641) (dec_true fact1642) (dec_true fact1643)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1644, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_true fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_true fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_true fact1665) (dec_true fact1666) (dec_true fact1667)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1668, realises954⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_true fact1673) (dec_true fact1674) (dec_true fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_true fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_true fact1689) (dec_true fact1690) (dec_true fact1691)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1692, realises955⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨Shared02.fact247, Shared02.fact237, Shared02.fact245, Shared02.fact222, Shared02.fact240, Shared02.fact250, Shared02.fact235, Shared02.fact221, Shared02.fact248, Shared02.fact227, Shared02.fact226, Shared02.fact236, Shared02.fact231, Shared02.fact225, Shared02.fact232, fact685, Shared02.fact246, Shared02.fact251, Shared02.fact242, Shared02.fact239, Shared02.fact244, Shared02.fact243, Shared02.fact228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true Shared02.fact247) (dec_true Shared02.fact237) (dec_true Shared02.fact245) (dec_true Shared02.fact222) (dec_true Shared02.fact240) (dec_true Shared02.fact250) (dec_true Shared02.fact235) (dec_false Shared02.fact221) (dec_false Shared02.fact248) (dec_false Shared02.fact227) (dec_false Shared02.fact226) (dec_false Shared02.fact236) (dec_false Shared02.fact231) (dec_false Shared02.fact225) (dec_false Shared02.fact232) (dec_true fact685) (dec_false Shared02.fact246) (dec_false Shared02.fact251) (dec_false Shared02.fact242) (dec_false Shared02.fact239) (dec_true Shared02.fact244) (dec_true Shared02.fact243) (dec_true Shared02.fact228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, Shared02.fact249, realises957⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1693, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1693) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_true fact1706) (dec_false fact1707) (dec_false fact1708) (dec_true fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_true fact1714) (dec_true fact1715) (dec_true fact1716)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1717, realises960⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1718, fact1719, fact1721, fact1725, fact1726, fact1720, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1718) (dec_false fact1719) (dec_false fact1721) (dec_false fact1725) (dec_true fact1726) (dec_false fact1720) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_true fact1733) (dec_false fact1734) (dec_false fact1735) (dec_true fact1736) (dec_false fact1737) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_true fact1743) (dec_true fact1744) (dec_true fact1745)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1746, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1747, fact1759, fact1761, fact1764, fact1765, fact1760, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1747) (dec_false fact1759) (dec_false fact1761) (dec_false fact1764) (dec_true fact1765) (dec_false fact1760) (dec_false fact1766) (dec_false fact1767) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_true fact1772) (dec_false fact1773) (dec_false fact1774) (dec_true fact1775) (dec_false fact1776) (dec_false fact1778) (dec_false fact1779) (dec_false fact1780) (dec_true fact1781) (dec_true fact1782) (dec_true fact1783)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1784, realises962⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1785, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1785) (dec_false fact1787) (dec_false fact1788) (dec_false fact1789) (dec_true fact1790) (dec_true fact1791) (dec_true fact1792) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_true fact1798) (dec_false fact1799) (dec_false fact1800) (dec_true fact1801) (dec_false fact1802) (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_true fact1806) (dec_true fact1807) (dec_true fact1808)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1809, realises963⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact1810, fact1815, fact1823, fact1821, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1838, fact1839, fact1840, fact1816, fact1841, fact1842⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact1810) (dec_false fact1815) (dec_false fact1823) (dec_false fact1821) (dec_true fact1824) (dec_true fact1825) (dec_true fact1826) (dec_false fact1827) (dec_false fact1828) (dec_false fact1829) (dec_false fact1830) (dec_false fact1831) (dec_true fact1832) (dec_false fact1833) (dec_false fact1834) (dec_true fact1835) (dec_false fact1836) (dec_false fact1838) (dec_false fact1839) (dec_false fact1840) (dec_true fact1816) (dec_true fact1841) (dec_true fact1842)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact1843, realises964⟩
-- 11111110000000010001111: irregular-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1064 : (TopologyByExample.TDSpace TopologyByExample.IrregularLattice) ∧ (T1Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.KCSpace TopologyByExample.IrregularLattice) ∧ (T2Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.DSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.SoberSpace TopologyByExample.IrregularLattice) ∧ (¬(AlexandrovDiscrete TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(CompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(LocallyCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(PrespectralSpace TopologyByExample.IrregularLattice)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice)) ∧ (¬(Finite TopologyByExample.IrregularLattice)) ∧ (Countable TopologyByExample.IrregularLattice) ∧ (FirstCountableTopology TopologyByExample.IrregularLattice) ∧ (SecondCountableTopology TopologyByExample.IrregularLattice) ∧ (BaireSpace TopologyByExample.IrregularLattice) := ⟨fact1277, fact1276, fact1280, fact1275, fact1283, fact1285, fact1287, fact1846, fact1847, fact1851, fact1850, fact1852, fact1855, fact1849, fact1856, fact1297, fact1857, fact1303, fact1858, fact1308, fact1859, fact1306, fact1312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1064 : Core.studyRow (TopologyByExample.IrregularLattice) = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  Core.mk_realises 7897215 (dec_true fact1277) (dec_true fact1276) (dec_true fact1280) (dec_true fact1275) (dec_true fact1283) (dec_true fact1285) (dec_true fact1287) (dec_false fact1846) (dec_false fact1847) (dec_false fact1851) (dec_false fact1850) (dec_false fact1852) (dec_false fact1855) (dec_false fact1849) (dec_false fact1856) (dec_true fact1297) (dec_false fact1857) (dec_false fact1303) (dec_false fact1858) (dec_true fact1308) (dec_true fact1859) (dec_true fact1306) (dec_true fact1312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1064 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IrregularLattice), inferInstance, fact1314, realises1064⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
