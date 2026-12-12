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
private noncomputable abbrev sp40 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp41 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp42 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp43 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp45 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp46 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp47 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp49 := (TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp50 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp51 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp52 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp53 := (TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp54 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp56 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp57 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp58 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp59 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp60 := TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp61 := TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp62 := (TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp63 := (TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp66 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)
private noncomputable abbrev sp67 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)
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
  propLogic14 _ _ _ Shared02.fact406 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(T1Space (sp63)) :=
  have _h8 : Nonempty TopologyByExample.Telophase := condition0
  have _h9 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic14 _ _ _ Shared02.fact408 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h12 : Nonempty TopologyByExample.Telophase := condition0
  have _h13 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic59 _ _ _ Shared02.fact402 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(T2Space (sp63)) :=
  have _h16 : Nonempty TopologyByExample.Telophase := condition0
  have _h17 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic14 _ _ _ Shared02.fact409 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : TopologyByExample.DSpace (sp63) :=
  propLogic10 _ _ _ Shared02.fact977 Shared02.fact399 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  have _h22 : Nonempty TopologyByExample.Telophase := condition0
  have _h23 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic61 _ _ _ _ _ Shared02.fact401 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  have _h26 : Nonempty TopologyByExample.Telophase := condition0
  have _h27 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic14 _ _ _ Shared02.fact405 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h30 : Nonempty TopologyByExample.Telophase := condition0
  have _h31 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic14 _ _ _ Shared02.fact388 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h34 : Nonempty TopologyByExample.Telophase := condition0
  have _h35 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic45 _ _ _ _ _ Shared03.fact1042 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h38 : Nonempty TopologyByExample.Telophase := condition0
  have _h39 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic14 _ _ _ Shared02.fact392 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h42 : Nonempty TopologyByExample.Telophase := condition0
  have _h43 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic14 _ _ _ Shared02.fact391 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  have _h46 : Nonempty TopologyByExample.Telophase := condition0
  have _h47 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic14 _ _ _ Shared02.fact396 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact14 : ¬(CompactSpace (sp63)) :=
  have _h50 : Nonempty TopologyByExample.Telophase := condition0
  have _h51 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic14 _ _ _ Shared02.fact395 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact15 : ¬(LocallyCompactSpace (sp63)) :=
  have _h54 : Nonempty TopologyByExample.Telophase := condition0
  have _h55 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic59 _ _ _ Shared02.fact397 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact16 : ¬(PrespectralSpace (sp63)) :=
  have _h58 : Nonempty TopologyByExample.Telophase := condition0
  have _h59 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic14 _ _ _ Shared02.fact398 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h62 : Nonempty TopologyByExample.Telophase := condition0
  have _h63 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ _ _ _ _ Shared03.fact1018 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact18 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h66 : Nonempty TopologyByExample.Telophase := condition0
  have _h67 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic14 _ _ _ Shared02.fact403 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h70 : Nonempty TopologyByExample.Telophase := condition0
  have _h71 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic14 _ _ _ Shared02.fact411 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact20 : ¬(Finite (sp63)) :=
  have _h74 : Nonempty TopologyByExample.Telophase := condition0
  have _h75 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic14 _ _ _ Shared02.fact400 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact21 : ¬(Countable (sp63)) :=
  have _h78 : Nonempty TopologyByExample.Telophase := condition0
  have _h79 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic19 _ _ _ Shared03.fact1029 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact22 : ¬(FirstCountableTopology (sp63)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition0
  propLogic22 _ _ Shared02.fact387 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : ¬(SecondCountableTopology (sp63)) :=
  have _h85 : Nonempty TopologyByExample.Telophase := condition0
  propLogic22 _ _ Shared02.fact390 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(BaireSpace (sp63)) :=
  have _h88 : Nonempty TopologyByExample.Telophase := condition0
  have _h89 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic60 _ _ _ _ _ _ _ Shared02.fact393 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact25 : T0Space (sp63) :=
  propLogic10 _ _ _ Shared03.fact1047 Shared02.fact407 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact26 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic47 _ _ _ Shared01.fact937 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact27 : ¬(T1Space (sp28)) :=
  propLogic47 _ _ _ Shared01.fact940 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic47 _ _ _ Shared01.fact981 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact29 : ¬(T2Space (sp28)) :=
  propLogic47 _ _ _ Shared01.fact984 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact30 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic47 _ _ _ Shared03.fact526 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic47 _ _ _ Shared03.fact563 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic47 _ _ _ Shared03.fact564 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact33 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic47 _ _ _ Shared01.fact975 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact34 : TopologyByExample.ScottTopologySpace (sp58) :=
  propLogic48 _ _ _ Shared02.fact404 Shared02.fact743 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact35 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic49 _ _ _ Shared03.fact550 fact34 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact36 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic47 _ _ _ Shared01.fact977 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact37 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact391 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact38 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic46 _ _ _ fact37 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact39 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact396 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact40 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic46 _ _ _ fact39 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact41 : ¬(CompactSpace (sp28)) :=
  propLogic47 _ _ _ Shared01.fact979 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact42 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact397 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact43 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic46 _ _ _ fact42 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact44 : ¬(PrespectralSpace (sp28)) :=
  propLogic47 _ _ _ Shared01.fact976 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact45 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic21 _ _ _ Shared03.fact972 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact46 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic46 _ _ _ fact45 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact47 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic47 _ _ _ Shared01.fact982 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact48 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic47 _ _ _ Shared01.fact985 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact49 : ¬(Finite (sp28)) :=
  propLogic47 _ _ _ Shared01.fact980 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact50 : ¬(Countable (sp28)) :=
  propLogic47 _ _ _ Shared01.fact974 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact51 : ¬(FirstCountableTopology (sp58)) :=
  propLogic13 _ _ _ Shared02.fact387 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact52 : ¬(FirstCountableTopology (sp28)) :=
  propLogic46 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact53 : ¬(SecondCountableTopology (sp58)) :=
  propLogic13 _ _ _ Shared02.fact390 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact54 : ¬(SecondCountableTopology (sp28)) :=
  propLogic46 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact55 : ¬(BaireSpace (sp28)) :=
  propLogic47 _ _ _ Shared01.fact918 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact56 : T0Space (sp58) :=
  propLogic48 _ _ _ Shared02.fact407 Shared03.fact995 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact57 : T0Space (sp28) :=
  propLogic49 _ _ _ Shared03.fact562 fact56 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact58 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact406 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact59 : ¬(T1Space (sp46)) :=
  propLogic19 _ _ _ Shared02.fact408 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact60 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact61 : ¬(T2Space (sp46)) :=
  propLogic19 _ _ _ Shared02.fact409 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact62 : TopologyByExample.DSpace (sp46) :=
  propLogic20 _ _ _ Shared02.fact399 Shared03.fact1358 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact401 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact64 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact405 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact65 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic19 _ _ _ Shared02.fact388 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact66 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic20 _ _ _ Shared02.fact404 Shared03.fact1359 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact392 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact68 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact391 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact69 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact396 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact70 : ¬(CompactSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact395 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact71 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact397 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact72 : ¬(PrespectralSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact398 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact73 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic14 _ _ _ Shared03.fact1353 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact403 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact411 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact76 : ¬(Finite (sp46)) :=
  propLogic19 _ _ _ Shared02.fact400 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact77 : ¬(Countable (sp46)) :=
  propLogic14 _ _ _ Shared01.fact839 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact78 : ¬(FirstCountableTopology (sp46)) :=
  propLogic19 _ _ _ Shared02.fact387 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact79 : ¬(SecondCountableTopology (sp46)) :=
  propLogic19 _ _ _ Shared02.fact390 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact80 : ¬(BaireSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact393 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact81 : T0Space (sp46) :=
  propLogic20 _ _ _ Shared02.fact407 Shared03.fact1363 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact82 : ¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_tdSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h208 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h208
private theorem fact84 : ¬(TopologyByExample.TDSpace (sp62)) :=
  have _h207 : Nonempty TopologyByExample.Telophase := condition0
  have _h209 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic14 _ _ _ fact82 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact85 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic14 _ _ _ fact84 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact86 : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_dSpace
private theorem fact87 : ¬(T1Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact88 : ¬(T1Space (sp62)) :=
  have _h216 : Nonempty TopologyByExample.Telophase := condition0
  have _h217 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic14 _ _ _ fact87 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact89 : ¬(T1Space (sp33)) :=
  propLogic14 _ _ _ fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact90 : T0Space TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instT0Space
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic28 _ _ _ fact90 fact86 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact92 : ¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact93 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h226 : Nonempty TopologyByExample.Telophase := condition0
  have _h227 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic59 _ _ _ fact92 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact94 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic14 _ _ _ fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact95 : ¬(T2Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact87 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact96 : ¬(T2Space (sp62)) :=
  have _h234 : Nonempty TopologyByExample.Telophase := condition0
  have _h235 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic14 _ _ _ fact95 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact97 : ¬(T2Space (sp33)) :=
  propLogic14 _ _ _ fact96 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact98 : ¬(TopologyByExample.DSpace (sp62)) :=
  have _h240 : Nonempty TopologyByExample.Telophase := condition0
  have _h241 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic14 _ _ _ fact86 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact99 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic14 _ _ _ fact98 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact100 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  have _h246 : Nonempty TopologyByExample.Telophase := condition0
  have _h247 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic61 _ _ _ _ _ fact91 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact101 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic14 _ _ _ fact100 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact102 : TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoreCompactSpace
private theorem fact103 : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
private theorem fact104 : ¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic37 _ _ _ fact102 fact103 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact105 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  have _h254 : Nonempty TopologyByExample.Telophase := condition0
  have _h255 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic14 _ _ _ fact104 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact106 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic14 _ _ _ fact105 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact107 : SecondCountableTopology TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
private theorem fact108 : ¬(Countable TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_countable
private theorem fact109 : ¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace) :=
  propLogic56 _ _ _ _ fact90 fact107 fact108 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact110 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h262 : Nonempty TopologyByExample.Telophase := condition0
  have _h263 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic14 _ _ _ fact109 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact111 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic14 _ _ _ fact110 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact112 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_scottTopologySpace
private theorem fact113 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h268 : Nonempty TopologyByExample.Telophase := condition0
  have _h269 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic61 _ _ _ _ _ fact112 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact114 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic14 _ _ _ fact113 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact115 : ¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact116 : ¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic3 _ _ fact115 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact117 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h278 : Nonempty TopologyByExample.Telophase := condition0
  have _h279 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic14 _ _ _ fact116 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact118 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic14 _ _ _ fact117 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact119 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h284 : Nonempty TopologyByExample.Telophase := condition0
  have _h285 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic14 _ _ _ fact115 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact120 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic14 _ _ _ fact119 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact121 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic10 _ _ _ Shared03.fact1024 fact102 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact122 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic20 _ _ _ Shared03.fact808 fact121 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact123 : ¬(CompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_compactSpace
private theorem fact124 : ¬(CompactSpace (sp62)) :=
  have _h294 : Nonempty TopologyByExample.Telophase := condition0
  have _h295 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic14 _ _ _ fact123 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact125 : ¬(CompactSpace (sp33)) :=
  propLogic14 _ _ _ fact124 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact126 : ¬(LocallyCompactSpace (sp62)) :=
  have _h300 : Nonempty TopologyByExample.Telophase := condition0
  have _h301 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic59 _ _ _ fact103 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact127 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic14 _ _ _ fact126 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact128 : ¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact129 : ¬(PrespectralSpace (sp62)) :=
  have _h308 : Nonempty TopologyByExample.Telophase := condition0
  have _h309 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic14 _ _ _ fact128 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact130 : ¬(PrespectralSpace (sp33)) :=
  propLogic14 _ _ _ fact129 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact131 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h314 : Nonempty TopologyByExample.Telophase := condition0
  have _h315 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ _ _ _ _ Shared03.fact1018 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact132 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic14 _ _ _ fact131 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact133 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact134 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h322 : Nonempty TopologyByExample.Telophase := condition0
  have _h323 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic14 _ _ _ fact133 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact135 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic14 _ _ _ fact134 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact136 : ¬(TotallySeparatedSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact137 : ¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic37 _ _ _ fact90 fact136 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact138 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h332 : Nonempty TopologyByExample.Telophase := condition0
  have _h333 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic14 _ _ _ fact137 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic14 _ _ _ fact138 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact140 : ¬(Finite TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact141 : ¬(Finite (sp62)) :=
  have _h340 : Nonempty TopologyByExample.Telophase := condition0
  have _h341 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic14 _ _ _ fact140 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact142 : ¬(Finite (sp33)) :=
  propLogic14 _ _ _ fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact143 : ¬(Countable (sp62)) :=
  have _h346 : Nonempty TopologyByExample.Telophase := condition0
  have _h347 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic14 _ _ _ fact108 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact144 : ¬(Countable (sp33)) :=
  propLogic14 _ _ _ fact143 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact145 : ¬(FirstCountableTopology (sp33)) :=
  propLogic19 _ _ _ Shared03.fact821 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact146 : ¬(SecondCountableTopology (sp33)) :=
  propLogic19 _ _ _ Shared03.fact829 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact147 : ¬(BaireSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_baireSpace
private theorem fact148 : ¬(BaireSpace (sp62)) :=
  have _h356 : Nonempty TopologyByExample.Telophase := condition0
  have _h357 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic60 _ _ _ _ _ _ _ fact147 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact149 : ¬(BaireSpace (sp33)) :=
  propLogic14 _ _ _ fact148 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact150 : T0Space (sp62) :=
  propLogic10 _ _ _ Shared03.fact1047 fact90 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact151 : T0Space (sp33) :=
  propLogic20 _ _ _ Shared03.fact812 fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact152 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic16 _ _ fact2 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition153 : Nonempty (sp63) := by
  have h368 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h368
  have h369 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h369
  have h367 : Nonempty (sp63) := inferInstance
  exact h367
private theorem fact154 : ¬(T1Space (sp45)) :=
  have _h370 : Nonempty (sp63) := condition153
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact155 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h373 : Nonempty (sp63) := condition153
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact156 : ¬(T2Space (sp45)) :=
  have _h376 : Nonempty (sp63) := condition153
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact157 : TopologyByExample.DSpace (sp45) :=
  propLogic6 _ _ fact6 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact158 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic16 _ _ fact7 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact159 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic16 _ _ fact8 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact160 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic16 _ _ fact9 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact161 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic16 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact162 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic16 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact163 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic16 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact164 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic16 _ _ fact13 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact165 : CompactSpace (sp45) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact166 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic16 _ _ fact15 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact167 : ¬(PrespectralSpace (sp45)) :=
  propLogic16 _ _ fact16 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact168 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic16 _ _ fact17 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact169 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic16 _ _ fact18 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact170 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h405 : Nonempty (sp63) := condition153
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact171 : ¬(Finite (sp45)) :=
  propLogic16 _ _ fact20 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact172 : ¬(Countable (sp45)) :=
  propLogic16 _ _ fact21 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact173 : ¬(FirstCountableTopology (sp45)) :=
  propLogic16 _ _ fact22 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact174 : ¬(SecondCountableTopology (sp45)) :=
  propLogic16 _ _ fact23 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact175 : ¬(BaireSpace (sp45)) :=
  propLogic16 _ _ fact24 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact176 : T0Space (sp45) :=
  propLogic6 _ _ fact25 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact177 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic16 _ _ fact26 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition178 : Nonempty TopologyByExample.RealScottSpace := by
  have h423 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition179 : Nonempty (sp28) := by
  have h424 : Nonempty TopologyByExample.RealScottSpace := condition178
  let : Nonempty TopologyByExample.RealScottSpace := h424
  have h422 : Nonempty (sp28) := inferInstance
  exact h422
private theorem fact180 : ¬(T1Space (sp8)) :=
  have _h425 : Nonempty (sp28) := condition179
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact181 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h428 : Nonempty (sp28) := condition179
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact182 : ¬(T2Space (sp8)) :=
  have _h431 : Nonempty (sp28) := condition179
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact183 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic16 _ _ fact30 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact184 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic16 _ _ fact31 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact185 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic16 _ _ fact32 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact186 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic16 _ _ fact33 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact187 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic6 _ _ fact35 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact188 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic16 _ _ fact36 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact189 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic16 _ _ fact38 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact190 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic16 _ _ fact40 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact191 : CompactSpace (sp8) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact192 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic16 _ _ fact43 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact193 : ¬(PrespectralSpace (sp8)) :=
  propLogic16 _ _ fact44 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact194 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic16 _ _ fact46 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact195 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic16 _ _ fact47 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h460 : Nonempty (sp28) := condition179
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact197 : ¬(Finite (sp8)) :=
  propLogic16 _ _ fact49 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact198 : ¬(Countable (sp8)) :=
  propLogic16 _ _ fact50 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact199 : ¬(FirstCountableTopology (sp8)) :=
  propLogic16 _ _ fact52 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact200 : ¬(SecondCountableTopology (sp8)) :=
  propLogic16 _ _ fact54 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact201 : ¬(BaireSpace (sp8)) :=
  propLogic16 _ _ fact55 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact202 : T0Space (sp8) :=
  propLogic6 _ _ fact57 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact203 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic16 _ _ fact58 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition204 : Nonempty (sp46) := by
  have h478 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h478
  have h477 : Nonempty (sp46) := inferInstance
  exact h477
private theorem fact205 : ¬(T1Space (sp21)) :=
  have _h479 : Nonempty (sp46) := condition204
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact206 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h482 : Nonempty (sp46) := condition204
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact207 : ¬(T2Space (sp21)) :=
  have _h485 : Nonempty (sp46) := condition204
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact208 : TopologyByExample.DSpace (sp21) :=
  propLogic6 _ _ fact62 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact209 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic16 _ _ fact63 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact210 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic16 _ _ fact64 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact211 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic16 _ _ fact65 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact212 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic6 _ _ fact66 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact213 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic16 _ _ fact67 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact214 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic16 _ _ fact68 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact215 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic16 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact216 : CompactSpace (sp21) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact217 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic16 _ _ fact71 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact218 : ¬(PrespectralSpace (sp21)) :=
  propLogic16 _ _ fact72 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact219 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic16 _ _ fact73 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact220 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic16 _ _ fact74 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact221 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h514 : Nonempty (sp46) := condition204
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact222 : ¬(Finite (sp21)) :=
  propLogic16 _ _ fact76 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact223 : ¬(Countable (sp21)) :=
  propLogic16 _ _ fact77 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact224 : ¬(FirstCountableTopology (sp21)) :=
  propLogic16 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact225 : ¬(SecondCountableTopology (sp21)) :=
  propLogic16 _ _ fact79 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact226 : ¬(BaireSpace (sp21)) :=
  propLogic16 _ _ fact80 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact227 : T0Space (sp21) :=
  propLogic6 _ _ fact81 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact228 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic16 _ _ fact85 («conditional_rule.open-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition229 : Nonempty TopologyByExample.SpecRealSpace := by
  have h532 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition230 : Nonempty (sp33) := by
  have h533 : Nonempty TopologyByExample.SpecRealSpace := condition229
  let : Nonempty TopologyByExample.SpecRealSpace := h533
  have h531 : Nonempty (sp33) := inferInstance
  exact h531
private theorem fact231 : ¬(T1Space (sp14)) :=
  have _h534 : Nonempty (sp33) := condition230
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact232 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h537 : Nonempty (sp33) := condition230
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact233 : ¬(T2Space (sp14)) :=
  have _h540 : Nonempty (sp33) := condition230
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact234 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic16 _ _ fact99 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact235 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic16 _ _ fact101 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact236 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic16 _ _ fact106 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact237 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic16 _ _ fact111 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact238 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic16 _ _ fact114 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact239 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic16 _ _ fact118 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact240 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic16 _ _ fact120 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact241 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic6 _ _ fact122 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact242 : CompactSpace (sp14) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact243 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic16 _ _ fact127 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact244 : ¬(PrespectralSpace (sp14)) :=
  propLogic16 _ _ fact130 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact245 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic16 _ _ fact132 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact246 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic16 _ _ fact135 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact247 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h569 : Nonempty (sp33) := condition230
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact248 : ¬(Finite (sp14)) :=
  propLogic16 _ _ fact142 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact249 : ¬(Countable (sp14)) :=
  propLogic16 _ _ fact144 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact250 : ¬(FirstCountableTopology (sp14)) :=
  propLogic16 _ _ fact145 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact251 : ¬(SecondCountableTopology (sp14)) :=
  propLogic16 _ _ fact146 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact252 : ¬(BaireSpace (sp14)) :=
  propLogic16 _ _ fact149 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact253 : T0Space (sp14) :=
  propLogic6 _ _ fact151 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact254 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic14 _ _ _ Shared02.fact406 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact255 : ¬(T1Space (sp56)) :=
  propLogic14 _ _ _ Shared02.fact408 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact256 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic14 _ _ _ Shared02.fact402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact257 : ¬(T2Space (sp56)) :=
  propLogic14 _ _ _ Shared02.fact409 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact258 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic19 _ _ _ Shared03.fact526 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact259 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic14 _ _ _ Shared02.fact401 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact260 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic14 _ _ _ Shared02.fact405 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact261 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic14 _ _ _ Shared02.fact388 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact262 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic20 _ _ _ Shared03.fact550 Shared02.fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact263 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic14 _ _ _ Shared02.fact392 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact264 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic14 _ _ _ Shared02.fact391 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact265 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic14 _ _ _ Shared02.fact396 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact266 : ¬(CompactSpace (sp56)) :=
  propLogic14 _ _ _ Shared02.fact395 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact267 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic14 _ _ _ Shared02.fact397 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact268 : ¬(PrespectralSpace (sp56)) :=
  propLogic14 _ _ _ Shared02.fact398 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact269 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic20 _ _ _ Shared03.fact519 Shared02.fact394 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact270 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic14 _ _ _ Shared02.fact403 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact271 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic14 _ _ _ Shared02.fact411 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact272 : ¬(Finite (sp56)) :=
  propLogic14 _ _ _ Shared02.fact400 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact273 : ¬(Countable (sp56)) :=
  propLogic19 _ _ _ Shared01.fact974 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact274 : ¬(FirstCountableTopology (sp56)) :=
  propLogic14 _ _ _ Shared02.fact387 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact275 : ¬(SecondCountableTopology (sp56)) :=
  propLogic14 _ _ _ Shared02.fact390 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact276 : ¬(BaireSpace (sp56)) :=
  propLogic14 _ _ _ Shared02.fact393 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact277 : T0Space (sp56) :=
  propLogic20 _ _ _ Shared03.fact562 Shared02.fact407 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact278 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic14 _ _ _ Shared02.fact406 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact279 : ¬(T1Space (sp37)) :=
  propLogic19 _ _ _ Shared02.fact373 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact280 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic19 _ _ _ Shared02.fact353 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact281 : ¬(T2Space (sp37)) :=
  propLogic19 _ _ _ Shared02.fact375 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact282 : TopologyByExample.DSpace (sp37) :=
  propLogic20 _ _ _ Shared03.fact862 Shared02.fact399 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact283 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic14 _ _ _ Shared02.fact401 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact284 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic14 _ _ _ Shared02.fact405 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact285 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic14 _ _ _ Shared02.fact388 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact286 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic20 _ _ _ Shared03.fact549 Shared02.fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact287 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic14 _ _ _ Shared02.fact392 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact288 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic14 _ _ _ Shared02.fact391 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact289 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic14 _ _ _ Shared02.fact396 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact290 : ¬(CompactSpace (sp37)) :=
  propLogic14 _ _ _ Shared02.fact395 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact291 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic14 _ _ _ Shared02.fact397 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact292 : ¬(PrespectralSpace (sp37)) :=
  propLogic14 _ _ _ Shared02.fact398 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact293 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic20 _ _ _ Shared03.fact518 Shared02.fact394 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact294 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic19 _ _ _ Shared02.fact342 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact295 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic19 _ _ _ Shared02.fact386 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact296 : ¬(Finite (sp37)) :=
  propLogic19 _ _ _ Shared02.fact343 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact297 : ¬(Countable (sp37)) :=
  propLogic19 _ _ _ Shared02.fact340 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact298 : ¬(FirstCountableTopology (sp37)) :=
  propLogic14 _ _ _ Shared02.fact387 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact299 : ¬(SecondCountableTopology (sp37)) :=
  propLogic19 _ _ _ Shared03.fact559 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact300 : ¬(BaireSpace (sp37)) :=
  propLogic14 _ _ _ Shared02.fact393 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact301 : T0Space (sp37) :=
  propLogic20 _ _ _ Shared03.fact572 Shared02.fact407 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact302 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic14 _ _ _ fact82 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact303 : ¬(T1Space (sp59)) :=
  propLogic14 _ _ _ fact87 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact304 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic14 _ _ _ fact92 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact305 : ¬(T2Space (sp59)) :=
  propLogic14 _ _ _ fact95 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact306 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic14 _ _ _ fact86 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact307 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic14 _ _ _ fact91 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact308 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic14 _ _ _ fact104 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact309 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic14 _ _ _ fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact310 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic14 _ _ _ fact112 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact311 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic14 _ _ _ fact116 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact312 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic14 _ _ _ fact115 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact313 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic20 _ _ _ Shared03.fact808 fact102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact314 : ¬(CompactSpace (sp59)) :=
  propLogic14 _ _ _ fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact315 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic14 _ _ _ fact103 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact316 : ¬(PrespectralSpace (sp59)) :=
  propLogic14 _ _ _ fact128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact317 : TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoherentSpace
private theorem fact318 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic20 _ _ _ Shared00.fact884 fact317 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact319 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic14 _ _ _ fact133 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact320 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic14 _ _ _ fact137 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact321 : ¬(Finite (sp59)) :=
  propLogic14 _ _ _ fact140 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact322 : ¬(Countable (sp59)) :=
  propLogic14 _ _ _ fact108 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact323 : ¬(FirstCountableTopology (sp59)) :=
  propLogic19 _ _ _ Shared03.fact821 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact324 : ¬(SecondCountableTopology (sp59)) :=
  propLogic19 _ _ _ Shared03.fact829 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact325 : ¬(BaireSpace (sp59)) :=
  propLogic14 _ _ _ fact147 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact326 : T0Space (sp59) :=
  propLogic20 _ _ _ Shared03.fact812 fact90 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact327 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic16 _ _ fact254 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition328 : Nonempty (sp56) := by
  have h731 : Nonempty TopologyByExample.RealScottSpace := condition178
  let : Nonempty TopologyByExample.RealScottSpace := h731
  have h730 : Nonempty (sp56) := inferInstance
  exact h730
private theorem fact329 : ¬(T1Space (sp32)) :=
  have _h732 : Nonempty (sp56) := condition328
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact330 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h735 : Nonempty (sp56) := condition328
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact331 : ¬(T2Space (sp32)) :=
  have _h738 : Nonempty (sp56) := condition328
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact332 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic16 _ _ fact258 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact333 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic16 _ _ fact259 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact334 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic16 _ _ fact260 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact335 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic16 _ _ fact261 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact336 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic6 _ _ fact262 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact337 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic16 _ _ fact263 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact338 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic16 _ _ fact264 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact339 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic16 _ _ fact265 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact340 : CompactSpace (sp32) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact341 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic16 _ _ fact267 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact342 : ¬(PrespectralSpace (sp32)) :=
  propLogic16 _ _ fact268 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact343 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic6 _ _ fact269 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact344 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic16 _ _ fact270 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact345 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h767 : Nonempty (sp56) := condition328
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact346 : ¬(Finite (sp32)) :=
  propLogic16 _ _ fact272 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact347 : ¬(Countable (sp32)) :=
  propLogic16 _ _ fact273 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact348 : ¬(FirstCountableTopology (sp32)) :=
  propLogic16 _ _ fact274 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact349 : ¬(SecondCountableTopology (sp32)) :=
  propLogic16 _ _ fact275 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact350 : ¬(BaireSpace (sp32)) :=
  propLogic16 _ _ fact276 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact351 : T0Space (sp32) :=
  propLogic6 _ _ fact277 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact352 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic16 _ _ fact278 («conditional_rule.open-extension-t-d» (X := (sp37)))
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
private theorem condition355 : Nonempty (sp37) := by
  have h788 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition354
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h788
  have h784 : Nonempty (sp37) := inferInstance
  exact h784
private theorem fact356 : ¬(T1Space (sp17)) :=
  have _h789 : Nonempty (sp37) := condition355
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact357 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h792 : Nonempty (sp37) := condition355
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact358 : ¬(T2Space (sp17)) :=
  have _h795 : Nonempty (sp37) := condition355
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact359 : TopologyByExample.DSpace (sp17) :=
  propLogic6 _ _ fact282 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact360 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic16 _ _ fact283 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact361 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic16 _ _ fact284 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact362 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic16 _ _ fact285 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact363 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic6 _ _ fact286 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact364 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic16 _ _ fact287 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact365 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic16 _ _ fact288 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact366 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic16 _ _ fact289 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact367 : CompactSpace (sp17) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact368 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic16 _ _ fact291 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact369 : ¬(PrespectralSpace (sp17)) :=
  propLogic16 _ _ fact292 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact370 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic6 _ _ fact293 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact371 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic16 _ _ fact294 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact372 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h824 : Nonempty (sp37) := condition355
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact373 : ¬(Finite (sp17)) :=
  propLogic16 _ _ fact296 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact374 : ¬(Countable (sp17)) :=
  propLogic16 _ _ fact297 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact375 : ¬(FirstCountableTopology (sp17)) :=
  propLogic16 _ _ fact298 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact376 : ¬(SecondCountableTopology (sp17)) :=
  propLogic16 _ _ fact299 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact377 : ¬(BaireSpace (sp17)) :=
  propLogic16 _ _ fact300 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact378 : T0Space (sp17) :=
  propLogic6 _ _ fact301 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact379 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic16 _ _ fact302 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition380 : Nonempty (sp59) := by
  have h842 : Nonempty TopologyByExample.SpecRealSpace := condition229
  let : Nonempty TopologyByExample.SpecRealSpace := h842
  have h841 : Nonempty (sp59) := inferInstance
  exact h841
private theorem fact381 : ¬(T1Space (sp36)) :=
  have _h843 : Nonempty (sp59) := condition380
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact382 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h846 : Nonempty (sp59) := condition380
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact383 : ¬(T2Space (sp36)) :=
  have _h849 : Nonempty (sp59) := condition380
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact384 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic16 _ _ fact306 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact385 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic16 _ _ fact307 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact386 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic16 _ _ fact308 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact387 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic16 _ _ fact309 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact388 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic16 _ _ fact310 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact389 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic16 _ _ fact311 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact390 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic16 _ _ fact312 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact391 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic6 _ _ fact313 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact392 : CompactSpace (sp36) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact393 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic16 _ _ fact315 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact394 : ¬(PrespectralSpace (sp36)) :=
  propLogic16 _ _ fact316 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact395 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic6 _ _ fact318 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact396 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic16 _ _ fact319 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact397 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h878 : Nonempty (sp59) := condition380
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact398 : ¬(Finite (sp36)) :=
  propLogic16 _ _ fact321 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact399 : ¬(Countable (sp36)) :=
  propLogic16 _ _ fact322 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact400 : ¬(FirstCountableTopology (sp36)) :=
  propLogic16 _ _ fact323 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact401 : ¬(SecondCountableTopology (sp36)) :=
  propLogic16 _ _ fact324 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact402 : ¬(BaireSpace (sp36)) :=
  propLogic16 _ _ fact325 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact403 : T0Space (sp36) :=
  propLogic6 _ _ fact326 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact404 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic19 _ _ _ Shared02.fact406 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact405 : ¬(T1Space (sp29)) :=
  propLogic19 _ _ _ Shared02.fact408 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact406 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic19 _ _ _ Shared02.fact402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact407 : ¬(T2Space (sp29)) :=
  propLogic19 _ _ _ Shared02.fact409 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact408 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic14 _ _ _ Shared00.fact1062 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact409 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic19 _ _ _ Shared02.fact401 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact410 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic19 _ _ _ Shared02.fact405 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact411 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic19 _ _ _ Shared02.fact388 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact412 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic20 _ _ _ Shared02.fact404 Shared00.fact1063 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact413 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic19 _ _ _ Shared02.fact392 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact414 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic19 _ _ _ Shared02.fact391 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic19 _ _ _ Shared02.fact396 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact416 : ¬(CompactSpace (sp29)) :=
  propLogic19 _ _ _ Shared02.fact395 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact417 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic19 _ _ _ Shared02.fact397 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact418 : ¬(PrespectralSpace (sp29)) :=
  propLogic19 _ _ _ Shared02.fact398 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact419 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic14 _ _ _ Shared00.fact1060 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact420 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic19 _ _ _ Shared02.fact403 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact421 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic19 _ _ _ Shared02.fact411 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact422 : ¬(Finite (sp29)) :=
  propLogic19 _ _ _ Shared02.fact400 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact423 : Countable (sp29) :=
  propLogic20 _ _ _ Shared02.fact389 Shared00.fact1061 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact424 : ¬(FirstCountableTopology (sp29)) :=
  propLogic19 _ _ _ Shared02.fact387 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact425 : ¬(SecondCountableTopology (sp29)) :=
  propLogic19 _ _ _ Shared02.fact390 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact426 : ¬(BaireSpace (sp29)) :=
  propLogic19 _ _ _ Shared02.fact393 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact427 : T0Space (sp29) :=
  propLogic20 _ _ _ Shared02.fact407 Shared00.fact1064 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact428 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact406 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact429 : ¬(T1Space (sp58)) :=
  propLogic13 _ _ _ Shared02.fact408 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact430 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact431 : ¬(T2Space (sp58)) :=
  propLogic13 _ _ _ Shared02.fact409 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact432 : TopologyByExample.DSpace (sp58) :=
  propLogic48 _ _ _ Shared02.fact399 Shared03.fact983 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact433 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact401 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact434 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact405 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact435 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic13 _ _ _ Shared02.fact388 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact436 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact392 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact437 : ¬(CompactSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact395 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact438 : ¬(PrespectralSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact398 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact439 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact403 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact440 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact411 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact441 : ¬(Finite (sp58)) :=
  propLogic13 _ _ _ Shared02.fact400 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact442 : Countable (sp58) :=
  propLogic48 _ _ _ Shared02.fact389 Shared03.fact981 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact443 : ¬(BaireSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact393 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact444 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic16 _ _ fact404 («conditional_rule.open-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition445 : Nonempty (sp29) := by
  have h976 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h976
  have h975 : Nonempty (sp29) := inferInstance
  exact h975
private theorem fact446 : ¬(T1Space (sp9)) :=
  have _h977 : Nonempty (sp29) := condition445
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact447 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h980 : Nonempty (sp29) := condition445
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact448 : ¬(T2Space (sp9)) :=
  have _h983 : Nonempty (sp29) := condition445
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact449 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic16 _ _ fact408 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact450 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic16 _ _ fact409 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact451 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic16 _ _ fact410 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact452 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic16 _ _ fact411 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact453 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic6 _ _ fact412 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact454 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic16 _ _ fact413 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact455 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic16 _ _ fact414 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact456 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic16 _ _ fact415 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact457 : CompactSpace (sp9) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact458 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic16 _ _ fact417 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact459 : ¬(PrespectralSpace (sp9)) :=
  propLogic16 _ _ fact418 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact460 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic16 _ _ fact419 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact461 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic16 _ _ fact420 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact462 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1012 : Nonempty (sp29) := condition445
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact463 : ¬(Finite (sp9)) :=
  propLogic16 _ _ fact422 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact464 : Countable (sp9) :=
  propLogic6 _ _ fact423 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact465 : ¬(FirstCountableTopology (sp9)) :=
  propLogic16 _ _ fact424 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact466 : ¬(SecondCountableTopology (sp9)) :=
  propLogic16 _ _ fact425 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact467 : ¬(BaireSpace (sp9)) :=
  propLogic16 _ _ fact426 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact468 : T0Space (sp9) :=
  propLogic6 _ _ fact427 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact469 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic16 _ _ fact428 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition470 : Nonempty (sp58) := by
  have h1030 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1030
  have h1029 : Nonempty (sp58) := inferInstance
  exact h1029
private theorem fact471 : ¬(T1Space (sp35)) :=
  have _h1031 : Nonempty (sp58) := condition470
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact472 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1034 : Nonempty (sp58) := condition470
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact473 : ¬(T2Space (sp35)) :=
  have _h1037 : Nonempty (sp58) := condition470
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact474 : TopologyByExample.DSpace (sp35) :=
  propLogic6 _ _ fact432 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact475 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic16 _ _ fact433 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact476 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic16 _ _ fact434 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact477 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic16 _ _ fact435 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact478 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic6 _ _ fact34 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact479 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic16 _ _ fact436 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact480 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic16 _ _ fact37 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact481 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic16 _ _ fact39 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact482 : CompactSpace (sp35) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact483 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic16 _ _ fact42 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact484 : ¬(PrespectralSpace (sp35)) :=
  propLogic16 _ _ fact438 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact485 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic16 _ _ fact45 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact486 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic16 _ _ fact439 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact487 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1066 : Nonempty (sp58) := condition470
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact488 : ¬(Finite (sp35)) :=
  propLogic16 _ _ fact441 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact489 : Countable (sp35) :=
  propLogic6 _ _ fact442 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact490 : ¬(FirstCountableTopology (sp35)) :=
  propLogic16 _ _ fact51 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact491 : ¬(SecondCountableTopology (sp35)) :=
  propLogic16 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact492 : ¬(BaireSpace (sp35)) :=
  propLogic16 _ _ fact443 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact493 : T0Space (sp35) :=
  propLogic6 _ _ fact56 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact494 : ¬(TopologyByExample.TDSpace (sp70)) :=
  propLogic14 _ _ _ Shared02.fact406 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact495 : ¬(T1Space (sp70)) :=
  propLogic14 _ _ _ Shared02.fact408 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact496 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic14 _ _ _ Shared02.fact402 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact497 : ¬(T2Space (sp70)) :=
  propLogic14 _ _ _ Shared02.fact409 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact498 : TopologyByExample.DSpace (sp70) :=
  propLogic20 _ _ _ Shared01.fact966 Shared02.fact399 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact499 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic14 _ _ _ Shared02.fact401 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact500 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic14 _ _ _ Shared02.fact405 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact501 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic14 _ _ _ Shared02.fact388 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact502 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic19 _ _ _ Shared01.fact970 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact503 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic14 _ _ _ Shared02.fact392 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact504 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic14 _ _ _ Shared02.fact391 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact505 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic14 _ _ _ Shared02.fact396 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact506 : ¬(CompactSpace (sp70)) :=
  propLogic14 _ _ _ Shared02.fact395 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact507 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic14 _ _ _ Shared02.fact397 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact508 : ¬(PrespectralSpace (sp70)) :=
  propLogic14 _ _ _ Shared02.fact398 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact509 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic20 _ _ _ Shared01.fact955 Shared02.fact394 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact510 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic14 _ _ _ Shared02.fact403 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact511 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic14 _ _ _ Shared02.fact411 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact512 : ¬(Finite (sp70)) :=
  propLogic14 _ _ _ Shared02.fact400 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact513 : Countable (sp70) :=
  propLogic20 _ _ _ Shared03.fact1 Shared02.fact389 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact514 : ¬(FirstCountableTopology (sp70)) :=
  propLogic14 _ _ _ Shared02.fact387 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact515 : ¬(SecondCountableTopology (sp70)) :=
  propLogic14 _ _ _ Shared02.fact390 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact516 : ¬(BaireSpace (sp70)) :=
  propLogic14 _ _ _ Shared02.fact393 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact517 : T0Space (sp70) :=
  propLogic20 _ _ _ Shared01.fact971 Shared02.fact407 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact518 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic13 _ _ _ Shared02.fact406 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact519 : ¬(T1Space (sp57)) :=
  propLogic13 _ _ _ Shared02.fact408 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact520 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic13 _ _ _ Shared02.fact402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact521 : ¬(T2Space (sp57)) :=
  propLogic13 _ _ _ Shared02.fact409 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact522 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic21 _ _ _ Shared03.fact138 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact523 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic13 _ _ _ Shared02.fact401 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact524 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic13 _ _ _ Shared02.fact405 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact525 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic13 _ _ _ Shared02.fact388 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact526 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic48 _ _ _ Shared02.fact404 Shared03.fact1166 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact527 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic13 _ _ _ Shared02.fact392 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact528 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic13 _ _ _ Shared02.fact391 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact529 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic13 _ _ _ Shared02.fact396 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact530 : ¬(CompactSpace (sp57)) :=
  propLogic13 _ _ _ Shared02.fact395 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact531 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic13 _ _ _ Shared02.fact397 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact532 : ¬(PrespectralSpace (sp57)) :=
  propLogic13 _ _ _ Shared02.fact398 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact533 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic48 _ _ _ Shared02.fact394 Shared03.fact1202 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact534 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic13 _ _ _ Shared02.fact403 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact535 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic13 _ _ _ Shared02.fact411 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact536 : ¬(Finite (sp57)) :=
  propLogic13 _ _ _ Shared02.fact400 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact537 : Countable (sp57) :=
  propLogic48 _ _ _ Shared02.fact389 Shared03.fact133 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact538 : ¬(FirstCountableTopology (sp57)) :=
  propLogic13 _ _ _ Shared02.fact387 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact539 : ¬(SecondCountableTopology (sp57)) :=
  propLogic13 _ _ _ Shared02.fact390 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact540 : ¬(BaireSpace (sp57)) :=
  propLogic13 _ _ _ Shared02.fact393 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact541 : T0Space (sp57) :=
  propLogic48 _ _ _ Shared02.fact407 Shared03.fact188 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact542 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic16 _ _ fact494 («conditional_rule.open-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition543 : Nonempty ℚ := by
  have h1180 : Nonempty ℚ := inferInstance
  exact h1180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition544 : Nonempty (sp70) := by
  have h1181 : Nonempty ℚ := condition543
  let : Nonempty ℚ := h1181
  have h1179 : Nonempty (sp70) := inferInstance
  exact h1179
private theorem fact545 : ¬(T1Space (sp55)) :=
  have _h1182 : Nonempty (sp70) := condition544
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp70)))
private theorem fact546 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1185 : Nonempty (sp70) := condition544
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp70)))
private theorem fact547 : ¬(T2Space (sp55)) :=
  have _h1188 : Nonempty (sp70) := condition544
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp70)))
private theorem fact548 : TopologyByExample.DSpace (sp55) :=
  propLogic6 _ _ fact498 («conditional_rule.open-extension-d-space» (X := (sp70)))
private theorem fact549 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic16 _ _ fact499 («conditional_rule.open-extension-well-filtered» (X := (sp70)))
private theorem fact550 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic16 _ _ fact500 («conditional_rule.open-extension-sober» (X := (sp70)))
private theorem fact551 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic16 _ _ fact501 («conditional_rule.open-extension-alexandrov» (X := (sp70)))
private theorem fact552 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic16 _ _ fact502 («conditional_rule.open-extension-scott» (X := (sp70)))
private theorem fact553 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic16 _ _ fact503 («conditional_rule.open-extension-b-space» (X := (sp70)))
private theorem fact554 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic16 _ _ fact504 («conditional_rule.open-extension-c-space» (X := (sp70)))
private theorem fact555 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic16 _ _ fact505 («conditional_rule.open-extension-core-compact» (X := (sp70)))
private theorem fact556 : CompactSpace (sp55) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp70)))
private theorem fact557 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic16 _ _ fact507 («conditional_rule.open-extension-locally-compact» (X := (sp70)))
private theorem fact558 : ¬(PrespectralSpace (sp55)) :=
  propLogic16 _ _ fact508 («conditional_rule.open-extension-compact-open-basis» (X := (sp70)))
private theorem fact559 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic6 _ _ fact509 («conditional_rule.open-extension-coherent» (X := (sp70)))
private theorem fact560 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic16 _ _ fact510 («conditional_rule.open-extension-noetherian» (X := (sp70)))
private theorem fact561 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1217 : Nonempty (sp70) := condition544
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact562 : ¬(Finite (sp55)) :=
  propLogic16 _ _ fact512 («conditional_rule.open-extension-finite» (X := (sp70)))
private theorem fact563 : Countable (sp55) :=
  propLogic6 _ _ fact513 («conditional_rule.open-extension-countable» (X := (sp70)))
private theorem fact564 : ¬(FirstCountableTopology (sp55)) :=
  propLogic16 _ _ fact514 («conditional_rule.open-extension-first-countable» (X := (sp70)))
private theorem fact565 : ¬(SecondCountableTopology (sp55)) :=
  propLogic16 _ _ fact515 («conditional_rule.open-extension-second-countable» (X := (sp70)))
private theorem fact566 : ¬(BaireSpace (sp55)) :=
  propLogic16 _ _ fact516 («conditional_rule.open-extension-baire» (X := (sp70)))
private theorem fact567 : T0Space (sp55) :=
  propLogic6 _ _ fact517 («conditional_rule.open-extension-t0» (X := (sp70)))
private theorem fact568 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic16 _ _ fact518 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition569 : Nonempty (sp57) := by
  have h1235 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1235
  have h1234 : Nonempty (sp57) := inferInstance
  exact h1234
private theorem fact570 : ¬(T1Space (sp34)) :=
  have _h1236 : Nonempty (sp57) := condition569
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact571 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h1239 : Nonempty (sp57) := condition569
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact572 : ¬(T2Space (sp34)) :=
  have _h1242 : Nonempty (sp57) := condition569
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact573 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic16 _ _ fact522 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact574 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic16 _ _ fact523 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact575 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic16 _ _ fact524 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact576 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic16 _ _ fact525 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact577 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic6 _ _ fact526 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact578 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic16 _ _ fact527 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact579 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic16 _ _ fact528 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact580 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic16 _ _ fact529 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact581 : CompactSpace (sp34) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact582 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic16 _ _ fact531 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact583 : ¬(PrespectralSpace (sp34)) :=
  propLogic16 _ _ fact532 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact584 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic6 _ _ fact533 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact585 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic16 _ _ fact534 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact586 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h1271 : Nonempty (sp57) := condition569
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact587 : ¬(Finite (sp34)) :=
  propLogic16 _ _ fact536 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact588 : Countable (sp34) :=
  propLogic6 _ _ fact537 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact589 : ¬(FirstCountableTopology (sp34)) :=
  propLogic16 _ _ fact538 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact590 : ¬(SecondCountableTopology (sp34)) :=
  propLogic16 _ _ fact539 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact591 : ¬(BaireSpace (sp34)) :=
  propLogic16 _ _ fact540 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact592 : T0Space (sp34) :=
  propLogic6 _ _ fact541 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact593 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic16 _ _ Shared02.fact406 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact594 : ¬(T1Space (sp65)) :=
  have _h1288 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact595 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1291 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact596 : ¬(T2Space (sp65)) :=
  have _h1294 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact597 : TopologyByExample.DSpace (sp65) :=
  propLogic6 _ _ Shared02.fact399 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact598 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic16 _ _ Shared02.fact401 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact599 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic16 _ _ Shared02.fact405 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact600 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic16 _ _ Shared02.fact388 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact601 : TopologyByExample.ScottTopologySpace (sp65) :=
  propLogic6 _ _ Shared02.fact404 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact602 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic16 _ _ Shared02.fact392 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact603 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic16 _ _ Shared02.fact391 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact604 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic16 _ _ Shared02.fact396 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact605 : CompactSpace (sp65) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact606 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic16 _ _ Shared02.fact397 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact607 : ¬(PrespectralSpace (sp65)) :=
  propLogic16 _ _ Shared02.fact398 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact608 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic6 _ _ Shared02.fact394 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact609 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic16 _ _ Shared02.fact403 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact610 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1323 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact611 : ¬(Finite (sp65)) :=
  propLogic16 _ _ Shared02.fact400 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact612 : Countable (sp65) :=
  propLogic6 _ _ Shared02.fact389 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact613 : ¬(FirstCountableTopology (sp65)) :=
  propLogic16 _ _ Shared02.fact387 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact614 : ¬(SecondCountableTopology (sp65)) :=
  propLogic16 _ _ Shared02.fact390 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact615 : ¬(BaireSpace (sp65)) :=
  propLogic16 _ _ Shared02.fact393 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact616 : T0Space (sp65) :=
  propLogic6 _ _ Shared02.fact407 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact617 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic14 _ _ _ fact84 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact618 : ¬(T1Space (sp47)) :=
  propLogic14 _ _ _ fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact619 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic14 _ _ _ fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact620 : ¬(T2Space (sp47)) :=
  propLogic14 _ _ _ fact96 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact621 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic14 _ _ _ fact98 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact622 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic14 _ _ _ fact100 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact623 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic14 _ _ _ fact105 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact624 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic19 _ _ _ Shared03.fact299 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact625 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic19 _ _ _ Shared03.fact325 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact626 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic19 _ _ _ Shared03.fact306 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact627 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic19 _ _ _ Shared03.fact313 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact628 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic20 _ _ _ Shared03.fact317 fact121 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact629 : ¬(CompactSpace (sp47)) :=
  propLogic19 _ _ _ Shared03.fact315 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact630 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic14 _ _ _ fact126 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact631 : ¬(PrespectralSpace (sp47)) :=
  propLogic19 _ _ _ Shared03.fact305 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact632 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic14 _ _ _ fact131 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact633 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic19 _ _ _ Shared03.fact324 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact634 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic19 _ _ _ Shared03.fact304 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact635 : ¬(Finite (sp47)) :=
  propLogic19 _ _ _ Shared03.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact636 : ¬(Countable (sp47)) :=
  propLogic19 _ _ _ Shared03.fact320 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact637 : FirstCountableTopology TopologyByExample.HofmannLawsonSpace :=
  propLogic5 _ _ fact107 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact638 : FirstCountableTopology (sp62) :=
  propLogic10 _ _ _ Shared03.fact1035 fact637 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact639 : FirstCountableTopology (sp47) :=
  propLogic20 _ _ _ Shared03.fact323 fact638 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact640 : ¬(SecondCountableTopology (sp47)) :=
  propLogic19 _ _ _ Shared03.fact326 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact641 : ¬(BaireSpace (sp47)) :=
  propLogic14 _ _ _ fact148 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact642 : T0Space (sp47) :=
  propLogic20 _ _ _ Shared03.fact328 fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact643 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic16 _ _ fact617 («conditional_rule.open-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition644 : Nonempty TopologyByExample.LongRay := by
  have h1393 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition645 : Nonempty (sp47) := by
  have h1394 : Nonempty TopologyByExample.LongRay := condition644
  let : Nonempty TopologyByExample.LongRay := h1394
  have h1392 : Nonempty (sp47) := inferInstance
  exact h1392
private theorem fact646 : ¬(T1Space (sp22)) :=
  have _h1395 : Nonempty (sp47) := condition645
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact647 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h1398 : Nonempty (sp47) := condition645
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact648 : ¬(T2Space (sp22)) :=
  have _h1401 : Nonempty (sp47) := condition645
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact649 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic16 _ _ fact621 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact650 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic16 _ _ fact622 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact651 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic16 _ _ fact623 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact652 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic16 _ _ fact624 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact653 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic16 _ _ fact625 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact654 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic16 _ _ fact626 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact655 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic16 _ _ fact627 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact656 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic6 _ _ fact628 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact657 : CompactSpace (sp22) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact658 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic16 _ _ fact630 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact659 : ¬(PrespectralSpace (sp22)) :=
  propLogic16 _ _ fact631 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact660 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic16 _ _ fact632 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact661 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic16 _ _ fact633 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact662 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h1430 : Nonempty (sp47) := condition645
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact663 : ¬(Finite (sp22)) :=
  propLogic16 _ _ fact635 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact664 : ¬(Countable (sp22)) :=
  propLogic16 _ _ fact636 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact665 : FirstCountableTopology (sp22) :=
  propLogic6 _ _ fact639 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact666 : ¬(SecondCountableTopology (sp22)) :=
  propLogic16 _ _ fact640 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact667 : ¬(BaireSpace (sp22)) :=
  propLogic16 _ _ fact641 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact668 : T0Space (sp22) :=
  propLogic6 _ _ fact642 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact669 : TopologyByExample.TDSpace (sp42) :=
  propLogic49 _ _ _ Shared00.fact279 Shared02.fact890 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact670 : ¬(T1Space (sp42)) :=
  propLogic46 _ _ _ Shared02.fact893 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact671 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic46 _ _ _ Shared02.fact883 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact672 : ¬(T2Space (sp42)) :=
  propLogic46 _ _ _ Shared02.fact894 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact673 : TopologyByExample.DSpace (sp42) :=
  propLogic49 _ _ _ Shared00.fact297 Shared02.fact880 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact674 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic46 _ _ _ Shared02.fact895 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact675 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic46 _ _ _ Shared02.fact889 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact676 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic47 _ _ _ Shared00.fact278 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact677 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic47 _ _ _ Shared00.fact303 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact678 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic47 _ _ _ Shared00.fact281 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact679 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic47 _ _ _ Shared00.fact280 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact680 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic49 _ _ _ Shared00.fact296 Shared02.fact878 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact681 : CompactSpace (sp42) :=
  propLogic49 _ _ _ Shared00.fact282 Shared02.fact877 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact682 : LocallyCompactSpace (sp42) :=
  propLogic49 _ _ _ Shared00.fact295 Shared02.fact884 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact683 : ¬(PrespectralSpace (sp42)) :=
  propLogic47 _ _ _ Shared00.fact294 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact684 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic46 _ _ _ Shared02.fact876 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact685 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic47 _ _ _ Shared00.fact302 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact686 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic47 _ _ _ Shared00.fact293 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact687 : ¬(Finite (sp42)) :=
  propLogic47 _ _ _ Shared00.fact299 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact688 : ¬(Countable (sp42)) :=
  propLogic47 _ _ _ Shared00.fact276 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact689 : FirstCountableTopology (sp42) :=
  propLogic49 _ _ _ Shared00.fact300 Shared02.fact882 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact690 : ¬(SecondCountableTopology (sp42)) :=
  propLogic47 _ _ _ Shared00.fact298 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact691 : ¬(BaireSpace (sp42)) :=
  propLogic46 _ _ _ Shared02.fact874 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact692 : T0Space (sp42) :=
  propLogic49 _ _ _ Shared00.fact304 Shared02.fact891 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact693 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic14 _ _ _ fact82 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact694 : ¬(T1Space (sp67)) :=
  propLogic14 _ _ _ fact87 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact695 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic14 _ _ _ fact92 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact696 : ¬(T2Space (sp67)) :=
  propLogic14 _ _ _ fact95 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact697 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic14 _ _ _ fact86 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact698 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic14 _ _ _ fact91 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact699 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic14 _ _ _ fact104 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact700 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic14 _ _ _ fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact701 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic14 _ _ _ fact112 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact702 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic14 _ _ _ fact116 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact703 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic14 _ _ _ fact115 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact704 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic20 _ _ _ Shared03.fact317 fact102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact705 : ¬(CompactSpace (sp67)) :=
  propLogic14 _ _ _ fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact706 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic14 _ _ _ fact103 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact707 : ¬(PrespectralSpace (sp67)) :=
  propLogic14 _ _ _ fact128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact708 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic20 _ _ _ Shared03.fact314 fact317 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact709 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic14 _ _ _ fact133 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact710 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic14 _ _ _ fact137 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact711 : ¬(Finite (sp67)) :=
  propLogic14 _ _ _ fact140 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact712 : ¬(Countable (sp67)) :=
  propLogic14 _ _ _ fact108 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact713 : FirstCountableTopology (sp67) :=
  propLogic20 _ _ _ Shared03.fact323 fact637 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact714 : ¬(SecondCountableTopology (sp67)) :=
  propLogic19 _ _ _ Shared03.fact326 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact715 : ¬(BaireSpace (sp67)) :=
  propLogic14 _ _ _ fact147 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact716 : T0Space (sp67) :=
  propLogic20 _ _ _ Shared03.fact328 fact90 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact717 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic16 _ _ fact693 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition718 : Nonempty (sp67) := by
  have h1544 : Nonempty TopologyByExample.LongRay := condition644
  let : Nonempty TopologyByExample.LongRay := h1544
  have h1543 : Nonempty (sp67) := inferInstance
  exact h1543
private theorem fact719 : ¬(T1Space (sp48)) :=
  have _h1545 : Nonempty (sp67) := condition718
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact720 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h1548 : Nonempty (sp67) := condition718
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact721 : ¬(T2Space (sp48)) :=
  have _h1551 : Nonempty (sp67) := condition718
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact722 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic16 _ _ fact697 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact723 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic16 _ _ fact698 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact724 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic16 _ _ fact699 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact725 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic16 _ _ fact700 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact726 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic16 _ _ fact701 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact727 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic16 _ _ fact702 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact728 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic16 _ _ fact703 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact729 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic6 _ _ fact704 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact730 : CompactSpace (sp48) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact731 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic16 _ _ fact706 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact732 : ¬(PrespectralSpace (sp48)) :=
  propLogic16 _ _ fact707 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact733 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic6 _ _ fact708 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact734 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic16 _ _ fact709 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact735 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h1580 : Nonempty (sp67) := condition718
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact736 : ¬(Finite (sp48)) :=
  propLogic16 _ _ fact711 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact737 : ¬(Countable (sp48)) :=
  propLogic16 _ _ fact712 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact738 : FirstCountableTopology (sp48) :=
  propLogic6 _ _ fact713 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact739 : ¬(SecondCountableTopology (sp48)) :=
  propLogic16 _ _ fact714 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact740 : ¬(BaireSpace (sp48)) :=
  propLogic16 _ _ fact715 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact741 : T0Space (sp48) :=
  propLogic6 _ _ fact716 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact742 : SecondCountableTopology (sp62) :=
  propLogic10 _ _ _ Shared03.fact1034 fact107 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact743 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic16 _ _ fact84 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition744 : Nonempty (sp62) := by
  have h1600 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h1600
  have h1601 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1601
  have h1599 : Nonempty (sp62) := inferInstance
  exact h1599
private theorem fact745 : ¬(T1Space (sp44)) :=
  have _h1602 : Nonempty (sp62) := condition744
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact746 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1605 : Nonempty (sp62) := condition744
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact747 : ¬(T2Space (sp44)) :=
  have _h1608 : Nonempty (sp62) := condition744
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact748 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic16 _ _ fact98 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact749 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic16 _ _ fact100 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact750 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic16 _ _ fact105 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact751 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic16 _ _ fact110 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact752 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic16 _ _ fact113 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact753 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic16 _ _ fact117 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact754 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic16 _ _ fact119 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact755 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic6 _ _ fact121 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact756 : CompactSpace (sp44) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact757 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic16 _ _ fact126 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact758 : ¬(PrespectralSpace (sp44)) :=
  propLogic16 _ _ fact129 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact759 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic16 _ _ fact131 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact760 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic16 _ _ fact134 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact761 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1637 : Nonempty (sp62) := condition744
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact762 : ¬(Finite (sp44)) :=
  propLogic16 _ _ fact141 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact763 : ¬(Countable (sp44)) :=
  propLogic16 _ _ fact143 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact764 : FirstCountableTopology (sp44) :=
  propLogic6 _ _ fact638 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact765 : SecondCountableTopology (sp44) :=
  propLogic6 _ _ fact742 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact766 : ¬(BaireSpace (sp44)) :=
  propLogic16 _ _ fact148 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact767 : T0Space (sp44) :=
  propLogic6 _ _ fact150 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact768 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic46 _ _ _ Shared02.fact865 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact769 : ¬(T1Space (sp49)) :=
  propLogic46 _ _ _ Shared02.fact868 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact770 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic46 _ _ _ Shared02.fact860 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact771 : ¬(T2Space (sp49)) :=
  propLogic46 _ _ _ Shared02.fact869 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact772 : TopologyByExample.DSpace (sp49) :=
  propLogic49 _ _ _ Shared03.fact254 Shared02.fact855 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact773 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic46 _ _ _ Shared02.fact870 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact774 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic46 _ _ _ Shared02.fact864 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact775 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic47 _ _ _ Shared03.fact233 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact776 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic47 _ _ _ Shared03.fact261 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact777 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic47 _ _ _ Shared03.fact239 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact778 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic47 _ _ _ Shared03.fact238 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact779 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic47 _ _ _ Shared03.fact250 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact780 : ¬(CompactSpace (sp49)) :=
  propLogic47 _ _ _ Shared03.fact245 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact781 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic47 _ _ _ Shared03.fact237 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : ¬(PrespectralSpace (sp49)) :=
  propLogic47 _ _ _ Shared03.fact246 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact783 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic49 _ _ _ Shared03.fact242 Shared02.fact847 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact784 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic47 _ _ _ Shared03.fact259 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact785 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic47 _ _ _ Shared03.fact264 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact786 : ¬(Finite (sp49)) :=
  propLogic47 _ _ _ Shared03.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact787 : ¬(Countable (sp49)) :=
  propLogic47 _ _ _ Shared03.fact253 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact788 : FirstCountableTopology (sp49) :=
  propLogic49 _ _ _ Shared03.fact258 Shared02.fact859 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact789 : SecondCountableTopology (sp49) :=
  propLogic49 _ _ _ Shared03.fact257 Shared02.fact863 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact790 : ¬(BaireSpace (sp49)) :=
  propLogic46 _ _ _ Shared02.fact844 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact791 : T0Space (sp49) :=
  propLogic49 _ _ _ Shared03.fact262 Shared02.fact866 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact792 : TopologyByExample.TDSpace (sp51) :=
  propLogic48 _ _ _ Shared03.fact260 Shared00.fact401 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact793 : ¬(T1Space (sp51)) :=
  propLogic21 _ _ _ Shared00.fact404 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact794 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic21 _ _ _ Shared00.fact394 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact795 : ¬(T2Space (sp51)) :=
  propLogic21 _ _ _ Shared00.fact405 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact796 : TopologyByExample.DSpace (sp51) :=
  propLogic48 _ _ _ Shared03.fact254 Shared00.fact386 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact797 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic21 _ _ _ Shared00.fact406 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact798 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic21 _ _ _ Shared00.fact400 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact799 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic13 _ _ _ Shared03.fact233 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact800 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic13 _ _ _ Shared03.fact261 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact801 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic13 _ _ _ Shared03.fact239 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact802 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic13 _ _ _ Shared03.fact238 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact803 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic13 _ _ _ Shared03.fact250 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact804 : ¬(CompactSpace (sp51)) :=
  propLogic13 _ _ _ Shared03.fact245 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact805 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic13 _ _ _ Shared03.fact237 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact806 : ¬(PrespectralSpace (sp51)) :=
  propLogic13 _ _ _ Shared03.fact246 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact807 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic48 _ _ _ Shared03.fact242 Shared00.fact379 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact808 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic13 _ _ _ Shared03.fact259 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact809 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic13 _ _ _ Shared03.fact264 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact810 : ¬(Finite (sp51)) :=
  propLogic13 _ _ _ Shared03.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact811 : ¬(Countable (sp51)) :=
  propLogic13 _ _ _ Shared03.fact253 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact812 : FirstCountableTopology (sp51) :=
  propLogic48 _ _ _ Shared03.fact258 Shared00.fact393 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact813 : SecondCountableTopology (sp51) :=
  propLogic48 _ _ _ Shared03.fact257 Shared00.fact399 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact814 : ¬(BaireSpace (sp51)) :=
  propLogic21 _ _ _ Shared00.fact375 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact815 : T0Space (sp51) :=
  propLogic48 _ _ _ Shared03.fact262 Shared00.fact403 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact816 : TopologyByExample.TDSpace (sp69) :=
  propLogic20 _ _ _ Shared03.fact260 Shared03.fact826 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact817 : T1Space (sp69) :=
  propLogic20 _ _ _ Shared03.fact251 Shared03.fact782 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact818 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact823 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact819 : ¬(T2Space (sp69)) :=
  propLogic14 _ _ _ Shared03.fact838 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact820 : TopologyByExample.DSpace (sp69) :=
  propLogic20 _ _ _ Shared03.fact254 Shared03.fact783 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact821 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact784 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact822 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact785 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact823 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic14 _ _ _ Shared03.fact778 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact824 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact827 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact825 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact787 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact826 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact786 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact827 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic19 _ _ _ Shared03.fact250 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact828 : ¬(CompactSpace (sp69)) :=
  propLogic19 _ _ _ Shared03.fact245 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact829 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic19 _ _ _ Shared03.fact237 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact830 : ¬(PrespectralSpace (sp69)) :=
  propLogic19 _ _ _ Shared03.fact246 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact831 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic20 _ _ _ Shared03.fact242 Shared02.fact247 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact832 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic19 _ _ _ Shared03.fact259 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact833 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact843 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact834 : ¬(Finite (sp69)) :=
  propLogic14 _ _ _ Shared03.fact819 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact835 : ¬(Countable (sp69)) :=
  propLogic19 _ _ _ Shared03.fact253 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact836 : FirstCountableTopology (sp69) :=
  propLogic20 _ _ _ Shared03.fact258 Shared02.fact263 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact837 : SecondCountableTopology (sp69) :=
  propLogic20 _ _ _ Shared03.fact257 Shared03.fact841 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact838 : ¬(BaireSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact792 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact839 : T0Space (sp69) :=
  propLogic20 _ _ _ Shared03.fact262 Shared03.fact834 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact840 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic16 _ _ fact768 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition841 : Nonempty (CofiniteTopology ℕ) := by
  have h1801 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1801
  have h1800 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1801
    exact (inferInstance))
  exact h1800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition842 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1803 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1803
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition843 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h1802 : Nonempty (CofiniteTopology ℕ) := condition841
  let : Nonempty (CofiniteTopology ℕ) := h1802
  have h1804 : Nonempty TopologyByExample.NatTopScottSpace := condition842
  let : Nonempty TopologyByExample.NatTopScottSpace := h1804
  have h1799 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h1799
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition844 : Nonempty (sp49) := by
  have h1805 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition843
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1805
  have h1798 : Nonempty (sp49) := inferInstance
  exact h1798
private theorem fact845 : ¬(T1Space (sp24)) :=
  have _h1806 : Nonempty (sp49) := condition844
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact846 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h1809 : Nonempty (sp49) := condition844
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact847 : ¬(T2Space (sp24)) :=
  have _h1812 : Nonempty (sp49) := condition844
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact848 : TopologyByExample.DSpace (sp24) :=
  propLogic6 _ _ fact772 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact849 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic16 _ _ fact773 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact850 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic16 _ _ fact774 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact851 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic16 _ _ fact775 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact852 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic16 _ _ fact776 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact853 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic16 _ _ fact777 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact854 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic16 _ _ fact778 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact855 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic16 _ _ fact779 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact856 : CompactSpace (sp24) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact857 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic16 _ _ fact781 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact858 : ¬(PrespectralSpace (sp24)) :=
  propLogic16 _ _ fact782 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact859 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic6 _ _ fact783 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact860 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic16 _ _ fact784 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact861 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h1841 : Nonempty (sp49) := condition844
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact862 : ¬(Finite (sp24)) :=
  propLogic16 _ _ fact786 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact863 : ¬(Countable (sp24)) :=
  propLogic16 _ _ fact787 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact864 : FirstCountableTopology (sp24) :=
  propLogic6 _ _ fact788 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact865 : SecondCountableTopology (sp24) :=
  propLogic6 _ _ fact789 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact866 : ¬(BaireSpace (sp24)) :=
  propLogic16 _ _ fact790 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact867 : T0Space (sp24) :=
  propLogic6 _ _ fact791 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact868 : TopologyByExample.TDSpace (sp52) :=
  propLogic6 _ _ fact816 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition869 : Nonempty (sp69) := by
  have h1859 : Nonempty (CofiniteTopology ℕ) := condition841
  let : Nonempty (CofiniteTopology ℕ) := h1859
  have h1858 : Nonempty (sp69) := inferInstance
  exact h1858
private theorem fact870 : ¬(T1Space (sp52)) :=
  have _h1860 : Nonempty (sp69) := condition869
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact871 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1863 : Nonempty (sp69) := condition869
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact872 : ¬(T2Space (sp52)) :=
  have _h1866 : Nonempty (sp69) := condition869
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact873 : TopologyByExample.DSpace (sp52) :=
  propLogic6 _ _ fact820 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact874 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic16 _ _ fact821 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact875 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic16 _ _ fact822 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact876 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic16 _ _ fact823 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact877 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic16 _ _ fact824 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact878 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic16 _ _ fact825 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact879 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic16 _ _ fact826 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact880 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic16 _ _ fact827 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact881 : CompactSpace (sp52) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact882 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic16 _ _ fact829 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact883 : ¬(PrespectralSpace (sp52)) :=
  propLogic16 _ _ fact830 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact884 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic6 _ _ fact831 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact885 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic16 _ _ fact832 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact886 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1895 : Nonempty (sp69) := condition869
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact887 : ¬(Finite (sp52)) :=
  propLogic16 _ _ fact834 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact888 : ¬(Countable (sp52)) :=
  propLogic16 _ _ fact835 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact889 : FirstCountableTopology (sp52) :=
  propLogic6 _ _ fact836 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact890 : SecondCountableTopology (sp52) :=
  propLogic6 _ _ fact837 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact891 : ¬(BaireSpace (sp52)) :=
  propLogic16 _ _ fact838 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact892 : T0Space (sp52) :=
  propLogic6 _ _ fact839 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact893 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic16 _ _ fact82 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact894 : ¬(T1Space (sp64)) :=
  have _h1912 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact895 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h1915 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact896 : ¬(T2Space (sp64)) :=
  have _h1918 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact897 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic16 _ _ fact86 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact898 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic16 _ _ fact91 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact899 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic16 _ _ fact104 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact900 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic16 _ _ fact109 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact901 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic16 _ _ fact112 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact902 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic16 _ _ fact116 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact903 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic16 _ _ fact115 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact904 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic6 _ _ fact102 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact905 : CompactSpace (sp64) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact906 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic16 _ _ fact103 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact907 : ¬(PrespectralSpace (sp64)) :=
  propLogic16 _ _ fact128 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact908 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic6 _ _ fact317 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact909 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic16 _ _ fact133 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact910 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h1947 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact911 : ¬(Finite (sp64)) :=
  propLogic16 _ _ fact140 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact912 : ¬(Countable (sp64)) :=
  propLogic16 _ _ fact108 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact913 : FirstCountableTopology (sp64) :=
  propLogic6 _ _ fact637 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact914 : SecondCountableTopology (sp64) :=
  propLogic6 _ _ fact107 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact915 : ¬(BaireSpace (sp64)) :=
  propLogic16 _ _ fact147 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact916 : T0Space (sp64) :=
  propLogic6 _ _ fact90 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact917 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic16 _ _ fact2 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact918 : ¬(T1Space (sp39)) :=
  have _h1964 : Nonempty (sp63) := condition153
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact919 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h1967 : Nonempty (sp63) := condition153
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact920 : ¬(T2Space (sp39)) :=
  have _h1970 : Nonempty (sp63) := condition153
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact921 : TopologyByExample.DSpace (sp39) :=
  propLogic6 _ _ fact6 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact922 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic16 _ _ fact7 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact923 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic16 _ _ fact8 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact924 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic15 _ _ fact9 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact925 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic25 _ _ _ fact10 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact926 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic16 _ _ fact11 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact927 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic16 _ _ fact12 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact928 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic16 _ _ fact13 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact929 : ¬(CompactSpace (sp39)) :=
  propLogic16 _ _ fact14 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact930 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic16 _ _ fact15 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact931 : ¬(PrespectralSpace (sp39)) :=
  propLogic16 _ _ fact16 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact932 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic16 _ _ fact17 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact933 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic16 _ _ fact18 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact934 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h1999 : Nonempty (sp63) := condition153
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact935 : ¬(Finite (sp39)) :=
  propLogic16 _ _ fact20 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact936 : ¬(Countable (sp39)) :=
  propLogic16 _ _ fact21 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact937 : ¬(FirstCountableTopology (sp39)) :=
  propLogic16 _ _ fact22 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact938 : ¬(SecondCountableTopology (sp39)) :=
  propLogic16 _ _ fact23 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact939 : BaireSpace (sp39) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact940 : T0Space (sp39) :=
  propLogic6 _ _ fact25 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact941 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic16 _ _ fact58 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact942 : ¬(T1Space (sp18)) :=
  have _h2016 : Nonempty (sp46) := condition204
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact943 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2019 : Nonempty (sp46) := condition204
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact944 : ¬(T2Space (sp18)) :=
  have _h2022 : Nonempty (sp46) := condition204
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact945 : TopologyByExample.DSpace (sp18) :=
  propLogic6 _ _ fact62 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact946 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic16 _ _ fact63 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact947 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic16 _ _ fact64 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact948 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic15 _ _ fact65 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact949 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic124 _ _ _ fact66 fact62 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact950 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic16 _ _ fact67 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact951 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic16 _ _ fact68 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact952 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic16 _ _ fact69 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact953 : ¬(CompactSpace (sp18)) :=
  propLogic16 _ _ fact70 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact954 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic16 _ _ fact71 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact955 : ¬(PrespectralSpace (sp18)) :=
  propLogic16 _ _ fact72 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact956 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic16 _ _ fact73 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact957 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic16 _ _ fact74 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact958 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2051 : Nonempty (sp46) := condition204
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact959 : ¬(Finite (sp18)) :=
  propLogic16 _ _ fact76 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact960 : ¬(Countable (sp18)) :=
  propLogic16 _ _ fact77 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact961 : ¬(FirstCountableTopology (sp18)) :=
  propLogic16 _ _ fact78 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact962 : ¬(SecondCountableTopology (sp18)) :=
  propLogic16 _ _ fact79 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact963 : BaireSpace (sp18) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact964 : T0Space (sp18) :=
  propLogic6 _ _ fact81 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact965 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic16 _ _ fact85 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact966 : ¬(T1Space (sp10)) :=
  have _h2068 : Nonempty (sp33) := condition230
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact967 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2071 : Nonempty (sp33) := condition230
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact968 : ¬(T2Space (sp10)) :=
  have _h2074 : Nonempty (sp33) := condition230
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact969 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic16 _ _ fact99 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact970 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic16 _ _ fact101 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact971 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic16 _ _ fact106 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact972 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic15 _ _ fact111 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact973 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic25 _ _ _ fact114 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact974 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic16 _ _ fact118 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact975 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic16 _ _ fact120 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact976 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic6 _ _ fact122 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact977 : ¬(CompactSpace (sp10)) :=
  propLogic16 _ _ fact125 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact978 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic16 _ _ fact127 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact979 : ¬(PrespectralSpace (sp10)) :=
  propLogic16 _ _ fact130 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact980 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic16 _ _ fact132 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact981 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic16 _ _ fact135 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact982 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2103 : Nonempty (sp33) := condition230
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact983 : ¬(Finite (sp10)) :=
  propLogic16 _ _ fact142 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact984 : ¬(Countable (sp10)) :=
  propLogic16 _ _ fact144 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact985 : ¬(FirstCountableTopology (sp10)) :=
  propLogic16 _ _ fact145 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact986 : ¬(SecondCountableTopology (sp10)) :=
  propLogic16 _ _ fact146 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact987 : BaireSpace (sp10) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact988 : T0Space (sp10) :=
  propLogic6 _ _ fact151 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact989 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic72 _ _ fact152 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact990 : ¬(T1Space (sp16)) :=
  propLogic1 _ _ fact989 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp16)))
private theorem fact991 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic72 _ _ fact168 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact992 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic1 _ _ fact991 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp16)))
private theorem fact993 : TopologyByExample.PathPreconnectedSpace (sp16) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp45)))
private theorem fact994 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp45)) :=
  have _h2130 : Nonempty (sp63) := condition153
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact995 : ¬(TopologyByExample.ArcConnectedSpace (sp16)) :=
  propLogic22 _ _ fact994 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp45)))
private theorem fact996 : ¬(T2Space (sp16)) :=
  propLogic33 _ _ _ fact993 fact995 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp16)))
private theorem fact997 : TopologyByExample.DSpace (sp16) :=
  propLogic40 _ _ fact157 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact998 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic72 _ _ fact158 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact999 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic72 _ _ fact159 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1000 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic22 _ _ fact160 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1001 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic100 _ _ _ fact161 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1002 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic72 _ _ fact162 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1003 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic72 _ _ fact163 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1004 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic72 _ _ fact164 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1005 : CompactSpace (sp16) :=
  propLogic40 _ _ fact165 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1006 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic72 _ _ fact166 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1007 : ¬(PrespectralSpace (sp16)) :=
  propLogic72 _ _ fact167 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1008 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic72 _ _ fact169 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1009 : LocallyPathConnectedSpace (sp16) :=
  propLogic17 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp45)))
private theorem fact1010 : LocallyConnectedSpace (sp16) :=
  propLogic5 _ _ fact1009 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp16)))
private theorem fact1011 : CountablyCompactSpace (sp45) :=
  propLogic17 _ («conditional_rule.open-extension-countably-compact» (X := (sp63)))
private theorem fact1012 : CountablyCompactSpace (sp16) :=
  propLogic40 _ _ fact1011 («conditional_rule.closed-extension-countably-compact» (X := (sp45)))
private theorem fact1013 : ¬(FirstCountableTopology (sp16)) :=
  propLogic72 _ _ fact173 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1014 : ¬(PerfectlyNormalSpace (sp16)) :=
  propLogic26 _ _ _ fact1012 fact1013 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp16)))
private theorem fact1015 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic26 _ _ _ fact1010 fact1014 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp16)))
private theorem fact1016 : ¬(Finite (sp16)) :=
  propLogic72 _ _ fact171 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1017 : ¬(Countable (sp16)) :=
  propLogic72 _ _ fact172 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1018 : ¬(SecondCountableTopology (sp16)) :=
  propLogic72 _ _ fact174 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1019 : BaireSpace (sp16) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1020 : T0Space (sp16) :=
  propLogic40 _ _ fact176 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1021 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic72 _ _ fact203 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact1022 : ¬(T1Space (sp3)) :=
  propLogic1 _ _ fact1021 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1023 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic72 _ _ fact219 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1024 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic1 _ _ fact1023 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp3)))
private theorem fact1025 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact1026 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h2195 : Nonempty (sp46) := condition204
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp46)))
private theorem fact1027 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic22 _ _ fact1026 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact1028 : ¬(T2Space (sp3)) :=
  propLogic33 _ _ _ fact1025 fact1027 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1029 : TopologyByExample.DSpace (sp3) :=
  propLogic40 _ _ fact208 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1030 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic72 _ _ fact209 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1031 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic72 _ _ fact210 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1032 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic22 _ _ fact211 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1033 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic73 _ _ _ fact212 fact208 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1034 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic72 _ _ fact213 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1035 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic72 _ _ fact214 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1036 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic72 _ _ fact215 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1037 : CompactSpace (sp3) :=
  propLogic40 _ _ fact216 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1038 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic72 _ _ fact217 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1039 : ¬(PrespectralSpace (sp3)) :=
  propLogic72 _ _ fact218 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1040 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic72 _ _ fact220 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1041 : LocallyPathConnectedSpace (sp3) :=
  propLogic17 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp21)))
private theorem fact1042 : LocallyConnectedSpace (sp3) :=
  propLogic5 _ _ fact1041 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact1043 : CountablyCompactSpace (sp21) :=
  propLogic17 _ («conditional_rule.open-extension-countably-compact» (X := (sp46)))
private theorem fact1044 : CountablyCompactSpace (sp3) :=
  propLogic40 _ _ fact1043 («conditional_rule.closed-extension-countably-compact» (X := (sp21)))
private theorem fact1045 : ¬(FirstCountableTopology (sp3)) :=
  propLogic72 _ _ fact224 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1046 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic26 _ _ _ fact1044 fact1045 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact1047 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic26 _ _ _ fact1042 fact1046 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact1048 : ¬(Finite (sp3)) :=
  propLogic72 _ _ fact222 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1049 : ¬(Countable (sp3)) :=
  propLogic72 _ _ fact223 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1050 : ¬(SecondCountableTopology (sp3)) :=
  propLogic72 _ _ fact225 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1051 : BaireSpace (sp3) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1052 : T0Space (sp3) :=
  propLogic40 _ _ fact227 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1053 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic72 _ _ fact228 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1054 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic72 _ _ fact234 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1055 : ¬(T1Space (sp1)) :=
  propLogic1 _ _ fact1054 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1056 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic72 _ _ fact245 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1057 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic1 _ _ fact1056 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1058 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact1059 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2262 : Nonempty (sp33) := condition230
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp33)))
private theorem fact1060 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic22 _ _ fact1059 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact1061 : ¬(T2Space (sp1)) :=
  propLogic33 _ _ _ fact1058 fact1060 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1062 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic72 _ _ fact235 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1063 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic72 _ _ fact236 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1064 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic22 _ _ fact237 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1065 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic100 _ _ _ fact238 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1066 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic72 _ _ fact239 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1067 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic72 _ _ fact240 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1068 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic40 _ _ fact241 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1069 : CompactSpace (sp1) :=
  propLogic40 _ _ fact242 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1070 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic72 _ _ fact243 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1071 : ¬(PrespectralSpace (sp1)) :=
  propLogic72 _ _ fact244 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1072 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic72 _ _ fact246 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1073 : LocallyPathConnectedSpace (sp1) :=
  propLogic17 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp14)))
private theorem fact1074 : LocallyConnectedSpace (sp1) :=
  propLogic5 _ _ fact1073 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1075 : CountablyCompactSpace (sp14) :=
  propLogic17 _ («conditional_rule.open-extension-countably-compact» (X := (sp33)))
private theorem fact1076 : CountablyCompactSpace (sp1) :=
  propLogic40 _ _ fact1075 («conditional_rule.closed-extension-countably-compact» (X := (sp14)))
private theorem fact1077 : ¬(FirstCountableTopology (sp1)) :=
  propLogic72 _ _ fact250 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1078 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic26 _ _ _ fact1076 fact1077 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact1079 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic26 _ _ _ fact1074 fact1078 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact1080 : ¬(Finite (sp1)) :=
  propLogic72 _ _ fact248 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1081 : ¬(Countable (sp1)) :=
  propLogic72 _ _ fact249 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1082 : ¬(SecondCountableTopology (sp1)) :=
  propLogic72 _ _ fact251 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1083 : BaireSpace (sp1) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1084 : T0Space (sp1) :=
  propLogic40 _ _ fact253 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1085 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic16 _ _ fact278 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact1086 : ¬(T1Space (sp13)) :=
  have _h2315 : Nonempty (sp37) := condition355
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1087 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2318 : Nonempty (sp37) := condition355
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1088 : ¬(T2Space (sp13)) :=
  have _h2321 : Nonempty (sp37) := condition355
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1089 : TopologyByExample.DSpace (sp13) :=
  propLogic6 _ _ fact282 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1090 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic16 _ _ fact283 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1091 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic16 _ _ fact284 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1092 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic15 _ _ fact285 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1093 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic124 _ _ _ fact286 fact282 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1094 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic16 _ _ fact287 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1095 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic16 _ _ fact288 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1096 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic16 _ _ fact289 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1097 : ¬(CompactSpace (sp13)) :=
  propLogic16 _ _ fact290 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1098 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic16 _ _ fact291 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1099 : ¬(PrespectralSpace (sp13)) :=
  propLogic16 _ _ fact292 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1100 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic6 _ _ fact293 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1101 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic16 _ _ fact294 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1102 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2350 : Nonempty (sp37) := condition355
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1103 : ¬(Finite (sp13)) :=
  propLogic16 _ _ fact296 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1104 : ¬(Countable (sp13)) :=
  propLogic16 _ _ fact297 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1105 : ¬(FirstCountableTopology (sp13)) :=
  propLogic16 _ _ fact298 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1106 : ¬(SecondCountableTopology (sp13)) :=
  propLogic16 _ _ fact299 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1107 : BaireSpace (sp13) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1108 : T0Space (sp13) :=
  propLogic6 _ _ fact301 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1109 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic16 _ _ fact302 («conditional_rule.closed-extension-t-d» (X := (sp59)))
private theorem fact1110 : ¬(T1Space (sp31)) :=
  have _h2367 : Nonempty (sp59) := condition380
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact1111 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2370 : Nonempty (sp59) := condition380
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact1112 : ¬(T2Space (sp31)) :=
  have _h2373 : Nonempty (sp59) := condition380
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact1113 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic16 _ _ fact306 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact1114 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic16 _ _ fact307 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact1115 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic16 _ _ fact308 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact1116 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic15 _ _ fact309 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact1117 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic25 _ _ _ fact310 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact1118 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic16 _ _ fact311 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact1119 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic16 _ _ fact312 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact1120 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic6 _ _ fact313 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact1121 : ¬(CompactSpace (sp31)) :=
  propLogic16 _ _ fact314 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact1122 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic16 _ _ fact315 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact1123 : ¬(PrespectralSpace (sp31)) :=
  propLogic16 _ _ fact316 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact1124 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic6 _ _ fact318 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact1125 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic16 _ _ fact319 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact1126 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2402 : Nonempty (sp59) := condition380
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1127 : ¬(Finite (sp31)) :=
  propLogic16 _ _ fact321 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact1128 : ¬(Countable (sp31)) :=
  propLogic16 _ _ fact322 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact1129 : ¬(FirstCountableTopology (sp31)) :=
  propLogic16 _ _ fact323 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact1130 : ¬(SecondCountableTopology (sp31)) :=
  propLogic16 _ _ fact324 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact1131 : BaireSpace (sp31) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact1132 : T0Space (sp31) :=
  propLogic6 _ _ fact326 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact1133 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic72 _ _ fact352 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact1134 : ¬(T1Space (sp2)) :=
  propLogic1 _ _ fact1133 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1135 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic72 _ _ fact360 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1136 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic3 _ _ fact1135 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1137 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp17)))
private theorem fact1138 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp17)) :=
  have _h2429 : Nonempty (sp37) := condition355
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp37)))
private theorem fact1139 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic22 _ _ fact1138 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp17)))
private theorem fact1140 : ¬(T2Space (sp2)) :=
  propLogic33 _ _ _ fact1137 fact1139 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1141 : TopologyByExample.DSpace (sp2) :=
  propLogic40 _ _ fact359 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1142 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic72 _ _ fact361 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1143 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic22 _ _ fact362 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1144 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic73 _ _ _ fact363 fact359 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1145 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic72 _ _ fact364 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1146 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic72 _ _ fact365 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1147 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic72 _ _ fact366 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1148 : CompactSpace (sp2) :=
  propLogic40 _ _ fact367 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1149 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic72 _ _ fact368 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1150 : ¬(PrespectralSpace (sp2)) :=
  propLogic72 _ _ fact369 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1151 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic40 _ _ fact370 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1152 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic72 _ _ fact371 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1153 : LocallyPathConnectedSpace (sp2) :=
  propLogic17 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp17)))
private theorem fact1154 : LocallyConnectedSpace (sp2) :=
  propLogic5 _ _ fact1153 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact1155 : CountablyCompactSpace (sp17) :=
  propLogic17 _ («conditional_rule.open-extension-countably-compact» (X := (sp37)))
private theorem fact1156 : CountablyCompactSpace (sp2) :=
  propLogic40 _ _ fact1155 («conditional_rule.closed-extension-countably-compact» (X := (sp17)))
private theorem fact1157 : ¬(FirstCountableTopology (sp2)) :=
  propLogic72 _ _ fact375 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1158 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic26 _ _ _ fact1156 fact1157 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp2)))
private theorem fact1159 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic26 _ _ _ fact1154 fact1158 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp2)))
private theorem fact1160 : ¬(Finite (sp2)) :=
  propLogic72 _ _ fact373 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1161 : ¬(Countable (sp2)) :=
  propLogic72 _ _ fact374 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1162 : ¬(SecondCountableTopology (sp2)) :=
  propLogic72 _ _ fact376 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1163 : BaireSpace (sp2) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1164 : T0Space (sp2) :=
  propLogic40 _ _ fact378 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1165 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic72 _ _ fact379 («conditional_rule.closed-extension-t-d» (X := (sp36)))
private theorem fact1166 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic72 _ _ fact384 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1167 : ¬(T1Space (sp12)) :=
  propLogic1 _ _ fact1166 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp12)))
private theorem fact1168 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic72 _ _ fact385 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1169 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic3 _ _ fact1168 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp12)))
private theorem fact1170 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp36)))
private theorem fact1171 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp36)) :=
  have _h2496 : Nonempty (sp59) := condition380
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp59)))
private theorem fact1172 : ¬(TopologyByExample.ArcConnectedSpace (sp12)) :=
  propLogic22 _ _ fact1171 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp36)))
private theorem fact1173 : ¬(T2Space (sp12)) :=
  propLogic33 _ _ _ fact1170 fact1172 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp12)))
private theorem fact1174 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic72 _ _ fact386 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1175 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic22 _ _ fact387 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1176 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic100 _ _ _ fact388 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1177 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic72 _ _ fact389 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1178 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic72 _ _ fact390 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1179 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic40 _ _ fact391 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1180 : CompactSpace (sp12) :=
  propLogic40 _ _ fact392 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1181 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic72 _ _ fact393 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1182 : ¬(PrespectralSpace (sp12)) :=
  propLogic72 _ _ fact394 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1183 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic40 _ _ fact395 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1184 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic72 _ _ fact396 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1185 : LocallyPathConnectedSpace (sp12) :=
  propLogic17 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp36)))
private theorem fact1186 : LocallyConnectedSpace (sp12) :=
  propLogic5 _ _ fact1185 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp12)))
private theorem fact1187 : CountablyCompactSpace (sp36) :=
  propLogic17 _ («conditional_rule.open-extension-countably-compact» (X := (sp59)))
private theorem fact1188 : CountablyCompactSpace (sp12) :=
  propLogic40 _ _ fact1187 («conditional_rule.closed-extension-countably-compact» (X := (sp36)))
private theorem fact1189 : ¬(FirstCountableTopology (sp12)) :=
  propLogic72 _ _ fact400 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1190 : ¬(PerfectlyNormalSpace (sp12)) :=
  propLogic26 _ _ _ fact1188 fact1189 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp12)))
private theorem fact1191 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic26 _ _ _ fact1186 fact1190 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp12)))
private theorem fact1192 : ¬(Finite (sp12)) :=
  propLogic72 _ _ fact398 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1193 : ¬(Countable (sp12)) :=
  propLogic72 _ _ fact399 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1194 : ¬(SecondCountableTopology (sp12)) :=
  propLogic72 _ _ fact401 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1195 : BaireSpace (sp12) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1196 : T0Space (sp12) :=
  propLogic40 _ _ fact403 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1197 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact79 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1198 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic46 _ _ _ fact1197 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1199 : ¬(T1Space (sp6)) :=
  propLogic47 _ _ _ Shared03.fact1002 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1200 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic47 _ _ _ Shared02.fact738 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1201 : ¬(T2Space (sp6)) :=
  propLogic47 _ _ _ Shared02.fact748 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1202 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic19 _ _ _ Shared03.fact947 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1203 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic46 _ _ _ fact1202 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1204 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact84 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1205 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic46 _ _ _ fact1204 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1206 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact77 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1207 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic46 _ _ _ fact1206 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1208 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic14 _ _ _ Shared01.fact46 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1209 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic46 _ _ _ fact1208 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1210 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic20 _ _ _ Shared03.fact1245 Shared01.fact73 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1211 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic49 _ _ _ Shared02.fact743 fact1210 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1212 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact51 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1213 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic46 _ _ _ fact1212 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1214 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact53 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1215 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic46 _ _ _ fact1214 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1216 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact62 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1217 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic46 _ _ _ fact1216 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1218 : ¬(CompactSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact57 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1219 : ¬(CompactSpace (sp6)) :=
  propLogic46 _ _ _ fact1218 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1220 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact68 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1221 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic46 _ _ _ fact1220 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1222 : ¬(PrespectralSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact61 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1223 : ¬(PrespectralSpace (sp6)) :=
  propLogic46 _ _ _ fact1222 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1224 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic47 _ _ _ Shared03.fact972 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1225 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic47 _ _ _ Shared03.fact989 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1226 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic47 _ _ _ Shared02.fact750 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1227 : ¬(Finite (sp6)) :=
  propLogic47 _ _ _ Shared02.fact736 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1228 : Countable (sp61) :=
  propLogic40 _ _ Shared02.fact389 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1229 : Countable (sp26) :=
  propLogic20 _ _ _ Shared03.fact953 fact1228 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1230 : Countable (sp6) :=
  propLogic49 _ _ _ Shared03.fact981 fact1229 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1231 : ¬(FirstCountableTopology (sp26)) :=
  propLogic14 _ _ _ Shared01.fact65 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1232 : ¬(FirstCountableTopology (sp6)) :=
  propLogic46 _ _ _ fact1231 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1233 : ¬(SecondCountableTopology (sp26)) :=
  propLogic14 _ _ _ Shared01.fact74 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1234 : ¬(SecondCountableTopology (sp6)) :=
  propLogic46 _ _ _ fact1233 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1235 : BaireSpace (sp26) :=
  propLogic20 _ _ _ Shared03.fact943 Shared01.fact52 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1236 : BaireSpace (sp6) :=
  propLogic49 _ _ _ Shared03.fact1317 fact1235 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1237 : T0Space (sp26) :=
  propLogic20 _ _ _ Shared03.fact956 Shared01.fact81 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1238 : T0Space (sp6) :=
  propLogic49 _ _ _ Shared03.fact995 fact1237 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1239 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic16 _ _ fact428 («conditional_rule.closed-extension-t-d» (X := (sp58)))
private theorem fact1240 : ¬(T1Space (sp30)) :=
  have _h2633 : Nonempty (sp58) := condition470
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1241 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h2636 : Nonempty (sp58) := condition470
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1242 : ¬(T2Space (sp30)) :=
  have _h2639 : Nonempty (sp58) := condition470
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1243 : TopologyByExample.DSpace (sp30) :=
  propLogic6 _ _ fact432 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1244 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic16 _ _ fact433 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1245 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic16 _ _ fact434 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1246 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic15 _ _ fact435 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1247 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic124 _ _ _ fact34 fact432 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1248 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic16 _ _ fact436 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1249 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic16 _ _ fact37 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1250 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic16 _ _ fact39 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1251 : ¬(CompactSpace (sp30)) :=
  propLogic16 _ _ fact437 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1252 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic16 _ _ fact42 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1253 : ¬(PrespectralSpace (sp30)) :=
  propLogic16 _ _ fact438 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1254 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic16 _ _ fact45 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1255 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic16 _ _ fact439 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1256 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h2668 : Nonempty (sp58) := condition470
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1257 : ¬(Finite (sp30)) :=
  propLogic16 _ _ fact441 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1258 : Countable (sp30) :=
  propLogic6 _ _ fact442 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1259 : ¬(FirstCountableTopology (sp30)) :=
  propLogic16 _ _ fact51 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1260 : ¬(SecondCountableTopology (sp30)) :=
  propLogic16 _ _ fact53 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1261 : BaireSpace (sp30) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1262 : T0Space (sp30) :=
  propLogic6 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1263 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic16 _ _ fact1198 («conditional_rule.open-extension-t-d» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1264 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2686 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1265 : Nonempty (sp6) := by
  have h2687 : Nonempty TopologyByExample.PosetTwoZeros := condition1264
  let : Nonempty TopologyByExample.PosetTwoZeros := h2687
  have h2685 : Nonempty (sp6) := inferInstance
  exact h2685
private theorem fact1266 : ¬(T1Space (sp0)) :=
  have _h2688 : Nonempty (sp6) := condition1265
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp6)))
private theorem fact1267 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2691 : Nonempty (sp6) := condition1265
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp6)))
private theorem fact1268 : ¬(T2Space (sp0)) :=
  have _h2694 : Nonempty (sp6) := condition1265
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp6)))
private theorem fact1269 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic16 _ _ fact1203 («conditional_rule.open-extension-d-space» (X := (sp6)))
private theorem fact1270 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic16 _ _ fact1205 («conditional_rule.open-extension-well-filtered» (X := (sp6)))
private theorem fact1271 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic16 _ _ fact1207 («conditional_rule.open-extension-sober» (X := (sp6)))
private theorem fact1272 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic16 _ _ fact1209 («conditional_rule.open-extension-alexandrov» (X := (sp6)))
private theorem fact1273 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic6 _ _ fact1211 («conditional_rule.open-extension-scott» (X := (sp6)))
private theorem fact1274 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic16 _ _ fact1213 («conditional_rule.open-extension-b-space» (X := (sp6)))
private theorem fact1275 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic16 _ _ fact1215 («conditional_rule.open-extension-c-space» (X := (sp6)))
private theorem fact1276 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic16 _ _ fact1217 («conditional_rule.open-extension-core-compact» (X := (sp6)))
private theorem fact1277 : CompactSpace (sp0) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp6)))
private theorem fact1278 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic16 _ _ fact1221 («conditional_rule.open-extension-locally-compact» (X := (sp6)))
private theorem fact1279 : ¬(PrespectralSpace (sp0)) :=
  propLogic16 _ _ fact1223 («conditional_rule.open-extension-compact-open-basis» (X := (sp6)))
private theorem fact1280 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic16 _ _ fact1224 («conditional_rule.open-extension-coherent» (X := (sp6)))
private theorem fact1281 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic16 _ _ fact1225 («conditional_rule.open-extension-noetherian» (X := (sp6)))
private theorem fact1282 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2723 : Nonempty (sp6) := condition1265
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp6)))
private theorem fact1283 : ¬(Finite (sp0)) :=
  propLogic16 _ _ fact1227 («conditional_rule.open-extension-finite» (X := (sp6)))
private theorem fact1284 : Countable (sp0) :=
  propLogic6 _ _ fact1230 («conditional_rule.open-extension-countable» (X := (sp6)))
private theorem fact1285 : ¬(FirstCountableTopology (sp0)) :=
  propLogic16 _ _ fact1232 («conditional_rule.open-extension-first-countable» (X := (sp6)))
private theorem fact1286 : ¬(SecondCountableTopology (sp0)) :=
  propLogic16 _ _ fact1234 («conditional_rule.open-extension-second-countable» (X := (sp6)))
private theorem fact1287 : BaireSpace (sp0) :=
  propLogic6 _ _ fact1236 («conditional_rule.open-extension-baire» (X := (sp6)))
private theorem fact1288 : T0Space (sp0) :=
  propLogic6 _ _ fact1238 («conditional_rule.open-extension-t0» (X := (sp6)))
private theorem fact1289 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic72 _ _ fact469 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1290 : ¬(T1Space (sp11)) :=
  propLogic1 _ _ fact1289 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1291 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic72 _ _ fact485 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1292 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic1 _ _ fact1291 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp11)))
private theorem fact1293 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1294 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have _h2750 : Nonempty (sp58) := condition470
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp58)))
private theorem fact1295 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic22 _ _ fact1294 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1296 : ¬(T2Space (sp11)) :=
  propLogic33 _ _ _ fact1293 fact1295 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1297 : TopologyByExample.DSpace (sp11) :=
  propLogic40 _ _ fact474 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1298 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic72 _ _ fact475 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1299 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic72 _ _ fact476 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1300 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic22 _ _ fact477 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1301 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic73 _ _ _ fact478 fact474 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1302 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic72 _ _ fact479 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1303 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic72 _ _ fact480 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1304 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic72 _ _ fact481 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1305 : CompactSpace (sp11) :=
  propLogic40 _ _ fact482 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1306 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic72 _ _ fact483 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1307 : ¬(PrespectralSpace (sp11)) :=
  propLogic72 _ _ fact484 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1308 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic72 _ _ fact486 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1309 : LocallyPathConnectedSpace (sp11) :=
  propLogic17 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp35)))
private theorem fact1310 : LocallyConnectedSpace (sp11) :=
  propLogic5 _ _ fact1309 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1311 : CountablyCompactSpace (sp35) :=
  propLogic17 _ («conditional_rule.open-extension-countably-compact» (X := (sp58)))
private theorem fact1312 : CountablyCompactSpace (sp11) :=
  propLogic40 _ _ fact1311 («conditional_rule.closed-extension-countably-compact» (X := (sp35)))
private theorem fact1313 : ¬(FirstCountableTopology (sp11)) :=
  propLogic72 _ _ fact490 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1314 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic26 _ _ _ fact1312 fact1313 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact1315 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic26 _ _ _ fact1310 fact1314 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact1316 : ¬(Finite (sp11)) :=
  propLogic72 _ _ fact488 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1317 : Countable (sp11) :=
  propLogic40 _ _ fact489 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1318 : ¬(SecondCountableTopology (sp11)) :=
  propLogic72 _ _ fact491 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1319 : BaireSpace (sp11) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1320 : T0Space (sp11) :=
  propLogic40 _ _ fact493 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1321 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic16 _ _ fact494 («conditional_rule.closed-extension-t-d» (X := (sp70)))
private theorem fact1322 : ¬(T1Space (sp54)) :=
  have _h2805 : Nonempty (sp70) := condition544
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact1323 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2808 : Nonempty (sp70) := condition544
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact1324 : ¬(T2Space (sp54)) :=
  have _h2811 : Nonempty (sp70) := condition544
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact1325 : TopologyByExample.DSpace (sp54) :=
  propLogic6 _ _ fact498 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact1326 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic16 _ _ fact499 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact1327 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic16 _ _ fact500 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact1328 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic15 _ _ fact501 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact1329 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic25 _ _ _ fact502 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact1330 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic16 _ _ fact503 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact1331 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic16 _ _ fact504 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact1332 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic16 _ _ fact505 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact1333 : ¬(CompactSpace (sp54)) :=
  propLogic16 _ _ fact506 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact1334 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic16 _ _ fact507 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact1335 : ¬(PrespectralSpace (sp54)) :=
  propLogic16 _ _ fact508 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact1336 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic6 _ _ fact509 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact1337 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic16 _ _ fact510 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact1338 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2840 : Nonempty (sp70) := condition544
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1339 : ¬(Finite (sp54)) :=
  propLogic16 _ _ fact512 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact1340 : Countable (sp54) :=
  propLogic6 _ _ fact513 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact1341 : ¬(FirstCountableTopology (sp54)) :=
  propLogic16 _ _ fact514 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact1342 : ¬(SecondCountableTopology (sp54)) :=
  propLogic16 _ _ fact515 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact1343 : BaireSpace (sp54) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact1344 : T0Space (sp54) :=
  propLogic6 _ _ fact517 («conditional_rule.closed-extension-t0» (X := (sp70)))
private theorem fact1345 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
private theorem fact1346 : T2Space TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1345 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1347 : T1Space TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1346 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1348 : TopologyByExample.TDSpace TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1347 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1349 : TopologyByExample.TDSpace (sp66) :=
  propLogic48 _ _ _ Shared02.fact54 fact1348 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1350 : T1Space (sp66) :=
  propLogic48 _ _ _ Shared02.fact53 fact1347 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1351 : TopologyByExample.KCSpace TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1346 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1352 : TopologyByExample.KCSpace (sp66) :=
  propLogic48 _ _ _ Shared02.fact39 fact1351 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1353 : T2Space (sp66) :=
  propLogic48 _ _ _ Shared02.fact38 fact1346 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1354 : TopologyByExample.DSpace TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1347 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1355 : TopologyByExample.DSpace (sp66) :=
  propLogic48 _ _ _ Shared02.fact50 fact1354 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1356 : TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1351 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1357 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic48 _ _ _ Shared02.fact49 fact1356 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1358 : TopologyByExample.SoberSpace TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1346 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1359 : TopologyByExample.SoberSpace (sp66) :=
  propLogic48 _ _ _ Shared02.fact47 fact1358 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1360 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic13 _ _ _ Shared02.fact28 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1361 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic13 _ _ _ Shared02.fact55 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1362 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic13 _ _ _ Shared02.fact32 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1363 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic13 _ _ _ Shared02.fact31 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1364 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic13 _ _ _ Shared02.fact48 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1365 : ¬(CompactSpace (sp66)) :=
  propLogic13 _ _ _ Shared02.fact44 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1366 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic13 _ _ _ Shared02.fact45 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1367 : ¬(PrespectralSpace (sp66)) :=
  propLogic13 _ _ _ Shared02.fact46 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1368 : TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1351 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1369 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic48 _ _ _ Shared02.fact40 fact1368 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1370 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic13 _ _ _ Shared02.fact52 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1371 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
private theorem fact1372 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1371 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1373 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1372 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1374 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1373 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1375 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic21 _ _ _ fact1374 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1376 : ¬(Finite (sp66)) :=
  propLogic13 _ _ _ Shared02.fact51 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1377 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
private theorem fact1378 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
private theorem fact1379 : Countable TopologyByExample.IrregularLattice :=
  propLogic10 _ _ _ fact1377 fact1378 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1380 : Countable (sp66) :=
  propLogic48 _ _ _ Shared02.fact29 fact1379 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1381 : ¬(FirstCountableTopology (sp66)) :=
  propLogic13 _ _ _ Shared02.fact27 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1382 : ¬(SecondCountableTopology (sp66)) :=
  propLogic13 _ _ _ Shared02.fact30 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1383 : BaireSpace TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1378 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1384 : BaireSpace (sp66) :=
  propLogic48 _ _ _ Shared02.fact34 fact1383 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1385 : T0Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1378 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1386 : T0Space (sp66) :=
  propLogic48 _ _ _ Shared02.fact36 fact1385 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1387 : ¬(T1Space (sp26)) :=
  propLogic14 _ _ _ Shared01.fact82 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1388 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1389 : ¬(T2Space (sp26)) :=
  propLogic14 _ _ _ Shared01.fact83 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1390 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic20 _ _ _ Shared02.fact1151 Shared01.fact55 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1391 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact70 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1392 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact85 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1393 : ¬(Finite (sp26)) :=
  propLogic14 _ _ _ Shared01.fact64 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1394 : TopologyByExample.DSpace (sp61) :=
  propLogic40 _ _ Shared02.fact399 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1395 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic72 _ _ fact542 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1396 : ¬(T1Space (sp27)) :=
  propLogic1 _ _ fact1395 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp27)))
private theorem fact1397 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic72 _ _ fact549 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1398 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic3 _ _ fact1397 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp27)))
private theorem fact1399 : TopologyByExample.PathPreconnectedSpace (sp27) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp55)))
private theorem fact1400 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp55)) :=
  have _h2959 : Nonempty (sp70) := condition544
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp70)))
private theorem fact1401 : ¬(TopologyByExample.ArcConnectedSpace (sp27)) :=
  propLogic22 _ _ fact1400 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp55)))
private theorem fact1402 : ¬(T2Space (sp27)) :=
  propLogic33 _ _ _ fact1399 fact1401 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp27)))
private theorem fact1403 : TopologyByExample.DSpace (sp27) :=
  propLogic40 _ _ fact548 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1404 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic72 _ _ fact550 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1405 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic22 _ _ fact551 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1406 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic100 _ _ _ fact552 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1407 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic72 _ _ fact553 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1408 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic72 _ _ fact554 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1409 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic72 _ _ fact555 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1410 : CompactSpace (sp27) :=
  propLogic40 _ _ fact556 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1411 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic72 _ _ fact557 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1412 : ¬(PrespectralSpace (sp27)) :=
  propLogic72 _ _ fact558 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1413 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic40 _ _ fact559 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1414 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic72 _ _ fact560 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1415 : LocallyPathConnectedSpace (sp27) :=
  propLogic17 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp55)))
private theorem fact1416 : LocallyConnectedSpace (sp27) :=
  propLogic5 _ _ fact1415 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp27)))
private theorem fact1417 : CountablyCompactSpace (sp55) :=
  propLogic17 _ («conditional_rule.open-extension-countably-compact» (X := (sp70)))
private theorem fact1418 : CountablyCompactSpace (sp27) :=
  propLogic40 _ _ fact1417 («conditional_rule.closed-extension-countably-compact» (X := (sp55)))
private theorem fact1419 : ¬(FirstCountableTopology (sp27)) :=
  propLogic72 _ _ fact564 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1420 : ¬(PerfectlyNormalSpace (sp27)) :=
  propLogic26 _ _ _ fact1418 fact1419 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp27)))
private theorem fact1421 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic26 _ _ _ fact1416 fact1420 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp27)))
private theorem fact1422 : ¬(Finite (sp27)) :=
  propLogic72 _ _ fact562 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1423 : Countable (sp27) :=
  propLogic40 _ _ fact563 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1424 : ¬(SecondCountableTopology (sp27)) :=
  propLogic72 _ _ fact565 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1425 : BaireSpace (sp27) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1426 : T0Space (sp27) :=
  propLogic40 _ _ fact567 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1427 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic16 _ _ fact1197 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1428 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h3015 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h3015
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1429 : Nonempty (sp26) := by
  have h3016 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1428
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3016
  have h3014 : Nonempty (sp26) := inferInstance
  exact h3014
private theorem fact1430 : ¬(T1Space (sp7)) :=
  have _h3017 : Nonempty (sp26) := condition1429
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact1431 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h3020 : Nonempty (sp26) := condition1429
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact1432 : ¬(T2Space (sp7)) :=
  have _h3023 : Nonempty (sp26) := condition1429
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact1433 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic16 _ _ fact1202 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact1434 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic16 _ _ fact1204 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact1435 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic16 _ _ fact1206 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact1436 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic16 _ _ fact1208 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact1437 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic6 _ _ fact1210 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact1438 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic16 _ _ fact1212 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact1439 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic16 _ _ fact1214 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact1440 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic16 _ _ fact1216 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact1441 : CompactSpace (sp7) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact1442 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic16 _ _ fact1220 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact1443 : ¬(PrespectralSpace (sp7)) :=
  propLogic16 _ _ fact1222 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact1444 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic6 _ _ fact1390 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact1445 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic16 _ _ fact1391 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact1446 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h3052 : Nonempty (sp26) := condition1429
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact1447 : ¬(Finite (sp7)) :=
  propLogic16 _ _ fact1393 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact1448 : Countable (sp7) :=
  propLogic6 _ _ fact1229 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact1449 : ¬(FirstCountableTopology (sp7)) :=
  propLogic16 _ _ fact1231 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact1450 : ¬(SecondCountableTopology (sp7)) :=
  propLogic16 _ _ fact1233 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact1451 : BaireSpace (sp7) :=
  propLogic6 _ _ fact1235 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact1452 : T0Space (sp7) :=
  propLogic6 _ _ fact1237 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact1453 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic72 _ _ fact593 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1454 : ¬(T1Space (sp41)) :=
  propLogic1 _ _ fact1453 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp41)))
private theorem fact1455 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic72 _ _ fact598 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1456 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic3 _ _ fact1455 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp41)))
private theorem fact1457 : TopologyByExample.PathPreconnectedSpace (sp41) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp65)))
private theorem fact1458 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp65)) :=
  have _h3079 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1459 : ¬(TopologyByExample.ArcConnectedSpace (sp41)) :=
  propLogic22 _ _ fact1458 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp65)))
private theorem fact1460 : ¬(T2Space (sp41)) :=
  propLogic33 _ _ _ fact1457 fact1459 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp41)))
private theorem fact1461 : TopologyByExample.DSpace (sp41) :=
  propLogic40 _ _ fact597 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1462 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic72 _ _ fact599 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1463 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic22 _ _ fact600 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1464 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic73 _ _ _ fact601 fact597 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1465 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic72 _ _ fact602 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1466 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic72 _ _ fact603 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1467 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic72 _ _ fact604 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1468 : CompactSpace (sp41) :=
  propLogic40 _ _ fact605 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1469 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic72 _ _ fact606 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1470 : ¬(PrespectralSpace (sp41)) :=
  propLogic72 _ _ fact607 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1471 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic40 _ _ fact608 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1472 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic72 _ _ fact609 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1473 : LocallyPathConnectedSpace (sp41) :=
  propLogic17 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp65)))
private theorem fact1474 : LocallyConnectedSpace (sp41) :=
  propLogic5 _ _ fact1473 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp41)))
private theorem fact1475 : CountablyCompactSpace (sp65) :=
  propLogic17 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1476 : CountablyCompactSpace (sp41) :=
  propLogic40 _ _ fact1475 («conditional_rule.closed-extension-countably-compact» (X := (sp65)))
private theorem fact1477 : ¬(FirstCountableTopology (sp41)) :=
  propLogic72 _ _ fact613 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1478 : ¬(PerfectlyNormalSpace (sp41)) :=
  propLogic26 _ _ _ fact1476 fact1477 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp41)))
private theorem fact1479 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic26 _ _ _ fact1474 fact1478 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp41)))
private theorem fact1480 : ¬(Finite (sp41)) :=
  propLogic72 _ _ fact611 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1481 : Countable (sp41) :=
  propLogic40 _ _ fact612 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1482 : ¬(SecondCountableTopology (sp41)) :=
  propLogic72 _ _ fact614 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1483 : BaireSpace (sp41) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1484 : T0Space (sp41) :=
  propLogic40 _ _ fact616 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1485 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic16 _ _ fact617 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1486 : ¬(T1Space (sp19)) :=
  have _h3134 : Nonempty (sp47) := condition645
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1487 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h3137 : Nonempty (sp47) := condition645
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1488 : ¬(T2Space (sp19)) :=
  have _h3140 : Nonempty (sp47) := condition645
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1489 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic16 _ _ fact621 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1490 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic16 _ _ fact622 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1491 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic16 _ _ fact623 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1492 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic15 _ _ fact624 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1493 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic25 _ _ _ fact625 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1494 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic16 _ _ fact626 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1495 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic16 _ _ fact627 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1496 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic6 _ _ fact628 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1497 : ¬(CompactSpace (sp19)) :=
  propLogic16 _ _ fact629 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1498 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic16 _ _ fact630 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1499 : ¬(PrespectralSpace (sp19)) :=
  propLogic16 _ _ fact631 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1500 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic16 _ _ fact632 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1501 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic16 _ _ fact633 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1502 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h3169 : Nonempty (sp47) := condition645
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1503 : ¬(Finite (sp19)) :=
  propLogic16 _ _ fact635 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1504 : ¬(Countable (sp19)) :=
  propLogic16 _ _ fact636 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1505 : FirstCountableTopology (sp19) :=
  propLogic6 _ _ fact639 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1506 : ¬(SecondCountableTopology (sp19)) :=
  propLogic16 _ _ fact640 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1507 : BaireSpace (sp19) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1508 : T0Space (sp19) :=
  propLogic6 _ _ fact642 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1509 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic72 _ _ fact643 («conditional_rule.closed-extension-t-d» (X := (sp22)))
private theorem fact1510 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic72 _ _ fact649 («conditional_rule.closed-extension-d-space» (X := (sp22)))
private theorem fact1511 : ¬(T1Space (sp4)) :=
  propLogic1 _ _ fact1510 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp4)))
private theorem fact1512 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic72 _ _ fact660 («conditional_rule.closed-extension-coherent» (X := (sp22)))
private theorem fact1513 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic1 _ _ fact1512 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact1514 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp22)))
private theorem fact1515 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp22)) :=
  have _h3198 : Nonempty (sp47) := condition645
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp47)))
private theorem fact1516 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic22 _ _ fact1515 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp22)))
private theorem fact1517 : ¬(T2Space (sp4)) :=
  propLogic33 _ _ _ fact1514 fact1516 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1518 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic72 _ _ fact650 («conditional_rule.closed-extension-well-filtered» (X := (sp22)))
private theorem fact1519 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic72 _ _ fact651 («conditional_rule.closed-extension-sober» (X := (sp22)))
private theorem fact1520 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic22 _ _ fact652 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp22)))
private theorem fact1521 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic100 _ _ _ fact653 («conditional_rule.closed-extension-scott» (X := (sp22)))
private theorem fact1522 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic72 _ _ fact654 («conditional_rule.closed-extension-b-space» (X := (sp22)))
private theorem fact1523 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic72 _ _ fact655 («conditional_rule.closed-extension-c-space» (X := (sp22)))
private theorem fact1524 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic40 _ _ fact656 («conditional_rule.closed-extension-core-compact» (X := (sp22)))
private theorem fact1525 : CompactSpace (sp4) :=
  propLogic40 _ _ fact657 («conditional_rule.closed-extension-compact» (X := (sp22)))
private theorem fact1526 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic72 _ _ fact658 («conditional_rule.closed-extension-locally-compact» (X := (sp22)))
private theorem fact1527 : ¬(PrespectralSpace (sp4)) :=
  propLogic72 _ _ fact659 («conditional_rule.closed-extension-compact-open-basis» (X := (sp22)))
private theorem fact1528 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic72 _ _ fact661 («conditional_rule.closed-extension-noetherian» (X := (sp22)))
private theorem fact1529 : PreconnectedSpace (sp4) :=
  propLogic5 _ _ fact1514 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1530 : ¬(SecondCountableTopology (sp4)) :=
  propLogic72 _ _ fact666 («conditional_rule.closed-extension-second-countable» (X := (sp22)))
private theorem fact1531 : ¬(IndiscreteTopology (sp4)) :=
  propLogic3 _ _ fact1530 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp4)))
private theorem fact1532 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic26 _ _ _ fact1529 fact1531 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1533 : ¬(Finite (sp4)) :=
  propLogic72 _ _ fact663 («conditional_rule.closed-extension-finite» (X := (sp22)))
private theorem fact1534 : ¬(Countable (sp4)) :=
  propLogic72 _ _ fact664 («conditional_rule.closed-extension-countable» (X := (sp22)))
private theorem fact1535 : FirstCountableTopology (sp4) :=
  propLogic40 _ _ fact665 («conditional_rule.closed-extension-first-countable» (X := (sp22)))
private theorem fact1536 : BaireSpace (sp4) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp22)))
private theorem fact1537 : T0Space (sp4) :=
  propLogic40 _ _ fact668 («conditional_rule.closed-extension-t0» (X := (sp22)))
private theorem fact1538 : TopologyByExample.TDSpace (sp53) :=
  propLogic9 _ _ _ Shared00.fact279 Shared03.fact404 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1539 : Nonempty TopologyByExample.Helly.Space := by
  have h3245 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h3245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1540 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h3247 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h3247
private theorem fact1541 : ¬(T1Space (sp53)) :=
  have _h3246 : Nonempty TopologyByExample.Helly.Space := condition1539
  have _h3248 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1540
  propLogic21 _ _ _ Shared03.fact405 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1542 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h3251 : Nonempty TopologyByExample.Helly.Space := condition1539
  have _h3252 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1540
  propLogic53 _ _ _ Shared03.fact400 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1543 : ¬(T2Space (sp53)) :=
  have _h3255 : Nonempty TopologyByExample.Helly.Space := condition1539
  have _h3256 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1540
  propLogic21 _ _ _ Shared03.fact406 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1544 : TopologyByExample.DSpace (sp53) :=
  propLogic9 _ _ _ Shared00.fact297 Shared03.fact397 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1545 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic9 _ _ _ Shared00.fact305 Shared03.fact408 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1546 : TopologyByExample.SoberSpace (sp53) :=
  propLogic9 _ _ _ Shared00.fact301 Shared03.fact403 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1547 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h3265 : Nonempty TopologyByExample.Helly.Space := condition1539
  have _h3266 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1540
  propLogic13 _ _ _ Shared00.fact278 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1548 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h3269 : Nonempty TopologyByExample.Helly.Space := condition1539
  have _h3270 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1540
  propLogic24 _ _ _ _ _ Shared00.fact303 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1549 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h3273 : Nonempty TopologyByExample.Helly.Space := condition1539
  have _h3274 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1540
  propLogic13 _ _ _ Shared00.fact281 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1550 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h3277 : Nonempty TopologyByExample.Helly.Space := condition1539
  have _h3278 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1540
  propLogic13 _ _ _ Shared00.fact280 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1551 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic9 _ _ _ Shared00.fact296 Shared03.fact116 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1552 : CompactSpace (sp53) :=
  propLogic9 _ _ _ Shared00.fact282 Shared03.fact395 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1553 : LocallyCompactSpace (sp53) :=
  propLogic9 _ _ _ Shared00.fact295 Shared03.fact115 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1554 : ¬(PrespectralSpace (sp53)) :=
  have _h3287 : Nonempty TopologyByExample.Helly.Space := condition1539
  have _h3288 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1540
  propLogic13 _ _ _ Shared00.fact294 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1555 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h3291 : Nonempty TopologyByExample.Helly.Space := condition1539
  have _h3292 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1540
  propLogic52 _ _ _ _ _ Shared03.fact93 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1556 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h3295 : Nonempty TopologyByExample.Helly.Space := condition1539
  have _h3296 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1540
  propLogic13 _ _ _ Shared00.fact302 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1557 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h3299 : Nonempty TopologyByExample.Helly.Space := condition1539
  have _h3300 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1540
  propLogic13 _ _ _ Shared00.fact293 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1558 : ¬(Finite (sp53)) :=
  have _h3303 : Nonempty TopologyByExample.Helly.Space := condition1539
  have _h3304 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1540
  propLogic13 _ _ _ Shared00.fact299 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1559 : ¬(Countable (sp53)) :=
  have _h3307 : Nonempty TopologyByExample.Helly.Space := condition1539
  have _h3308 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1540
  propLogic13 _ _ _ Shared00.fact276 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1560 : FirstCountableTopology (sp53) :=
  propLogic9 _ _ _ Shared00.fact300 Shared03.fact399 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1561 : ¬(SecondCountableTopology (sp53)) :=
  have _h3313 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1540
  propLogic22 _ _ Shared00.fact298 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1562 : BaireSpace (sp53) :=
  have _h3316 : Nonempty TopologyByExample.Helly.Space := condition1539
  have _h3317 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1540
  propLogic51 _ _ _ _ _ _ _ Shared00.fact286 Shared03.fact115 Shared03.fact408 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1563 : T0Space (sp53) :=
  propLogic9 _ _ _ Shared00.fact304 Shared03.fact184 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1564 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic16 _ _ fact693 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact1565 : ¬(T1Space (sp43)) :=
  have _h3324 : Nonempty (sp67) := condition718
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1566 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h3327 : Nonempty (sp67) := condition718
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1567 : ¬(T2Space (sp43)) :=
  have _h3330 : Nonempty (sp67) := condition718
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1568 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic16 _ _ fact697 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1569 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic16 _ _ fact698 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1570 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic16 _ _ fact699 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1571 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic15 _ _ fact700 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1572 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic25 _ _ _ fact701 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1573 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic16 _ _ fact702 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1574 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic16 _ _ fact703 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1575 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic6 _ _ fact704 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1576 : ¬(CompactSpace (sp43)) :=
  propLogic16 _ _ fact705 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1577 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic16 _ _ fact706 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1578 : ¬(PrespectralSpace (sp43)) :=
  propLogic16 _ _ fact707 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1579 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic6 _ _ fact708 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1580 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic16 _ _ fact709 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1581 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h3359 : Nonempty (sp67) := condition718
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1582 : ¬(Finite (sp43)) :=
  propLogic16 _ _ fact711 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1583 : ¬(Countable (sp43)) :=
  propLogic16 _ _ fact712 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1584 : FirstCountableTopology (sp43) :=
  propLogic6 _ _ fact713 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1585 : ¬(SecondCountableTopology (sp43)) :=
  propLogic16 _ _ fact714 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1586 : BaireSpace (sp43) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1587 : T0Space (sp43) :=
  propLogic6 _ _ fact716 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1588 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic72 _ _ fact717 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact1589 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic72 _ _ fact722 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1590 : ¬(T1Space (sp20)) :=
  propLogic1 _ _ fact1589 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp20)))
private theorem fact1591 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic72 _ _ fact723 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1592 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic3 _ _ fact1591 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp20)))
private theorem fact1593 : TopologyByExample.PathPreconnectedSpace (sp20) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp48)))
private theorem fact1594 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp48)) :=
  have _h3388 : Nonempty (sp67) := condition718
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp67)))
private theorem fact1595 : ¬(TopologyByExample.ArcConnectedSpace (sp20)) :=
  propLogic22 _ _ fact1594 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp48)))
private theorem fact1596 : ¬(T2Space (sp20)) :=
  propLogic33 _ _ _ fact1593 fact1595 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp20)))
private theorem fact1597 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic72 _ _ fact724 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1598 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic22 _ _ fact725 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1599 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic100 _ _ _ fact726 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1600 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic72 _ _ fact727 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1601 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic72 _ _ fact728 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1602 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic40 _ _ fact729 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1603 : CompactSpace (sp20) :=
  propLogic40 _ _ fact730 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1604 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic72 _ _ fact731 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1605 : ¬(PrespectralSpace (sp20)) :=
  propLogic72 _ _ fact732 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1606 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic40 _ _ fact733 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1607 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic72 _ _ fact734 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1608 : PreconnectedSpace (sp20) :=
  propLogic5 _ _ fact1593 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp20)))
private theorem fact1609 : ¬(SecondCountableTopology (sp20)) :=
  propLogic72 _ _ fact739 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1610 : ¬(IndiscreteTopology (sp20)) :=
  propLogic3 _ _ fact1609 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp20)))
private theorem fact1611 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic26 _ _ _ fact1608 fact1610 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp20)))
private theorem fact1612 : ¬(Finite (sp20)) :=
  propLogic72 _ _ fact736 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1613 : ¬(Countable (sp20)) :=
  propLogic72 _ _ fact737 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1614 : FirstCountableTopology (sp20) :=
  propLogic40 _ _ fact738 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1615 : BaireSpace (sp20) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1616 : T0Space (sp20) :=
  propLogic40 _ _ fact741 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1617 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic16 _ _ fact84 («conditional_rule.closed-extension-t-d» (X := (sp62)))
private theorem fact1618 : ¬(T1Space (sp38)) :=
  have _h3435 : Nonempty (sp62) := condition744
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp62)))
private theorem fact1619 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h3438 : Nonempty (sp62) := condition744
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp62)))
private theorem fact1620 : ¬(T2Space (sp38)) :=
  have _h3441 : Nonempty (sp62) := condition744
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp62)))
private theorem fact1621 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic16 _ _ fact98 («conditional_rule.closed-extension-d-space» (X := (sp62)))
private theorem fact1622 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic16 _ _ fact100 («conditional_rule.closed-extension-well-filtered» (X := (sp62)))
private theorem fact1623 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic16 _ _ fact105 («conditional_rule.closed-extension-sober» (X := (sp62)))
private theorem fact1624 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic15 _ _ fact110 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp62)))
private theorem fact1625 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic25 _ _ _ fact113 («conditional_rule.closed-extension-scott» (X := (sp62)))
private theorem fact1626 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic16 _ _ fact117 («conditional_rule.closed-extension-b-space» (X := (sp62)))
private theorem fact1627 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic16 _ _ fact119 («conditional_rule.closed-extension-c-space» (X := (sp62)))
private theorem fact1628 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic6 _ _ fact121 («conditional_rule.closed-extension-core-compact» (X := (sp62)))
private theorem fact1629 : ¬(CompactSpace (sp38)) :=
  propLogic16 _ _ fact124 («conditional_rule.closed-extension-compact» (X := (sp62)))
private theorem fact1630 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic16 _ _ fact126 («conditional_rule.closed-extension-locally-compact» (X := (sp62)))
private theorem fact1631 : ¬(PrespectralSpace (sp38)) :=
  propLogic16 _ _ fact129 («conditional_rule.closed-extension-compact-open-basis» (X := (sp62)))
private theorem fact1632 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic16 _ _ fact131 («conditional_rule.closed-extension-coherent» (X := (sp62)))
private theorem fact1633 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic16 _ _ fact134 («conditional_rule.closed-extension-noetherian» (X := (sp62)))
private theorem fact1634 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h3470 : Nonempty (sp62) := condition744
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact1635 : ¬(Finite (sp38)) :=
  propLogic16 _ _ fact141 («conditional_rule.closed-extension-finite» (X := (sp62)))
private theorem fact1636 : ¬(Countable (sp38)) :=
  propLogic16 _ _ fact143 («conditional_rule.closed-extension-countable» (X := (sp62)))
private theorem fact1637 : FirstCountableTopology (sp38) :=
  propLogic6 _ _ fact638 («conditional_rule.closed-extension-first-countable» (X := (sp62)))
private theorem fact1638 : SecondCountableTopology (sp38) :=
  propLogic6 _ _ fact742 («conditional_rule.closed-extension-second-countable» (X := (sp62)))
private theorem fact1639 : BaireSpace (sp38) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp62)))
private theorem fact1640 : T0Space (sp38) :=
  propLogic6 _ _ fact150 («conditional_rule.closed-extension-t0» (X := (sp62)))
private theorem fact1641 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic72 _ _ fact743 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1642 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic72 _ _ fact748 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1643 : ¬(T1Space (sp15)) :=
  propLogic1 _ _ fact1642 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp15)))
private theorem fact1644 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic72 _ _ fact759 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1645 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic1 _ _ fact1644 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp15)))
private theorem fact1646 : TopologyByExample.PathPreconnectedSpace (sp15) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1647 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h3499 : Nonempty (sp62) := condition744
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp62)))
private theorem fact1648 : ¬(TopologyByExample.ArcConnectedSpace (sp15)) :=
  propLogic22 _ _ fact1647 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1649 : ¬(T2Space (sp15)) :=
  propLogic33 _ _ _ fact1646 fact1648 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp15)))
private theorem fact1650 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic72 _ _ fact749 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1651 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic72 _ _ fact750 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1652 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic22 _ _ fact751 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1653 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic100 _ _ _ fact752 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1654 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic72 _ _ fact753 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1655 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic72 _ _ fact754 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1656 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic40 _ _ fact755 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1657 : CompactSpace (sp15) :=
  propLogic40 _ _ fact756 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1658 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic72 _ _ fact757 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1659 : ¬(PrespectralSpace (sp15)) :=
  propLogic72 _ _ fact758 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1660 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic72 _ _ fact760 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1661 : PreconnectedSpace (sp15) :=
  propLogic5 _ _ fact1646 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp15)))
private theorem fact1662 : ¬(IndiscreteTopology (sp15)) :=
  propLogic3 _ _ fact1660 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp15)))
private theorem fact1663 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic26 _ _ _ fact1661 fact1662 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp15)))
private theorem fact1664 : ¬(Finite (sp15)) :=
  propLogic72 _ _ fact762 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1665 : ¬(Countable (sp15)) :=
  propLogic72 _ _ fact763 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1666 : FirstCountableTopology (sp15) :=
  propLogic40 _ _ fact764 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1667 : SecondCountableTopology (sp15) :=
  propLogic40 _ _ fact765 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1668 : BaireSpace (sp15) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1669 : T0Space (sp15) :=
  propLogic40 _ _ fact767 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1670 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic16 _ _ fact768 («conditional_rule.closed-extension-t-d» (X := (sp49)))
private theorem fact1671 : ¬(T1Space (sp23)) :=
  have _h3546 : Nonempty (sp49) := condition844
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1672 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h3549 : Nonempty (sp49) := condition844
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1673 : ¬(T2Space (sp23)) :=
  have _h3552 : Nonempty (sp49) := condition844
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1674 : TopologyByExample.DSpace (sp23) :=
  propLogic6 _ _ fact772 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1675 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic16 _ _ fact773 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1676 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic16 _ _ fact774 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1677 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic15 _ _ fact775 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1678 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic25 _ _ _ fact776 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1679 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic16 _ _ fact777 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1680 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic16 _ _ fact778 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1681 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic16 _ _ fact779 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1682 : ¬(CompactSpace (sp23)) :=
  propLogic16 _ _ fact780 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1683 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic16 _ _ fact781 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1684 : ¬(PrespectralSpace (sp23)) :=
  propLogic16 _ _ fact782 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1685 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic6 _ _ fact783 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1686 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic16 _ _ fact784 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1687 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h3581 : Nonempty (sp49) := condition844
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1688 : ¬(Finite (sp23)) :=
  propLogic16 _ _ fact786 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1689 : ¬(Countable (sp23)) :=
  propLogic16 _ _ fact787 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1690 : FirstCountableTopology (sp23) :=
  propLogic6 _ _ fact788 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1691 : SecondCountableTopology (sp23) :=
  propLogic6 _ _ fact789 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1692 : BaireSpace (sp23) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1693 : T0Space (sp23) :=
  propLogic6 _ _ fact791 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1694 : TopologyByExample.TDSpace (sp50) :=
  propLogic6 _ _ fact816 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1695 : ¬(T1Space (sp50)) :=
  have _h3598 : Nonempty (sp69) := condition869
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1696 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3601 : Nonempty (sp69) := condition869
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1697 : ¬(T2Space (sp50)) :=
  have _h3604 : Nonempty (sp69) := condition869
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1698 : TopologyByExample.DSpace (sp50) :=
  propLogic6 _ _ fact820 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1699 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic16 _ _ fact821 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1700 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic16 _ _ fact822 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1701 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic15 _ _ fact823 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1702 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic25 _ _ _ fact824 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1703 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic16 _ _ fact825 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1704 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic16 _ _ fact826 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1705 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic16 _ _ fact827 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1706 : ¬(CompactSpace (sp50)) :=
  propLogic16 _ _ fact828 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1707 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic16 _ _ fact829 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1708 : ¬(PrespectralSpace (sp50)) :=
  propLogic16 _ _ fact830 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1709 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic6 _ _ fact831 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1710 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic16 _ _ fact832 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1711 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3633 : Nonempty (sp69) := condition869
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1712 : ¬(Finite (sp50)) :=
  propLogic16 _ _ fact834 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1713 : ¬(Countable (sp50)) :=
  propLogic16 _ _ fact835 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1714 : FirstCountableTopology (sp50) :=
  propLogic6 _ _ fact836 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1715 : SecondCountableTopology (sp50) :=
  propLogic6 _ _ fact837 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1716 : BaireSpace (sp50) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1717 : T0Space (sp50) :=
  propLogic6 _ _ fact839 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1718 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic72 _ _ fact82 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1719 : ¬(T1Space (sp60)) :=
  have _h3650 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1720 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3653 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1721 : ¬(T2Space (sp60)) :=
  have _h3656 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1722 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic72 _ _ fact86 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1723 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic72 _ _ fact91 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1724 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic72 _ _ fact104 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1725 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic22 _ _ fact109 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1726 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic100 _ _ _ fact112 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1727 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic72 _ _ fact116 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1728 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic72 _ _ fact115 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1729 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic40 _ _ fact102 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1730 : ¬(CompactSpace (sp60)) :=
  propLogic72 _ _ fact123 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1731 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic72 _ _ fact103 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1732 : ¬(PrespectralSpace (sp60)) :=
  propLogic72 _ _ fact128 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1733 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic40 _ _ fact317 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1734 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic72 _ _ fact133 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1735 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3685 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1736 : ¬(Finite (sp60)) :=
  propLogic72 _ _ fact140 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1737 : ¬(Countable (sp60)) :=
  propLogic72 _ _ fact108 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1738 : FirstCountableTopology (sp60) :=
  propLogic40 _ _ fact637 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1739 : SecondCountableTopology (sp60) :=
  propLogic40 _ _ fact107 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1740 : BaireSpace (sp60) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1741 : T0Space (sp60) :=
  propLogic40 _ _ fact90 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1742 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic72 _ _ fact840 («conditional_rule.closed-extension-t-d» (X := (sp24)))
private theorem fact1743 : ¬(T1Space (sp5)) :=
  propLogic1 _ _ fact1742 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp5)))
private theorem fact1744 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic72 _ _ fact849 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact1745 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic3 _ _ fact1744 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp5)))
private theorem fact1746 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp24)))
private theorem fact1747 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp24)) :=
  have _h3712 : Nonempty (sp49) := condition844
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp49)))
private theorem fact1748 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic22 _ _ fact1747 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp24)))
private theorem fact1749 : ¬(T2Space (sp5)) :=
  propLogic33 _ _ _ fact1746 fact1748 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1750 : TopologyByExample.DSpace (sp5) :=
  propLogic40 _ _ fact848 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact1751 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic72 _ _ fact850 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact1752 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic22 _ _ fact851 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact1753 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic100 _ _ _ fact852 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact1754 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic72 _ _ fact853 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact1755 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic72 _ _ fact854 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact1756 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic72 _ _ fact855 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact1757 : CompactSpace (sp5) :=
  propLogic40 _ _ fact856 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact1758 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic72 _ _ fact857 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact1759 : ¬(PrespectralSpace (sp5)) :=
  propLogic72 _ _ fact858 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact1760 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic40 _ _ fact859 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact1761 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic72 _ _ fact860 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact1762 : PreconnectedSpace (sp5) :=
  propLogic5 _ _ fact1746 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp5)))
private theorem fact1763 : ¬(IndiscreteTopology (sp5)) :=
  propLogic3 _ _ fact1761 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp5)))
private theorem fact1764 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic26 _ _ _ fact1762 fact1763 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp5)))
private theorem fact1765 : ¬(Finite (sp5)) :=
  propLogic72 _ _ fact862 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact1766 : ¬(Countable (sp5)) :=
  propLogic72 _ _ fact863 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact1767 : FirstCountableTopology (sp5) :=
  propLogic40 _ _ fact864 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact1768 : SecondCountableTopology (sp5) :=
  propLogic40 _ _ fact865 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact1769 : BaireSpace (sp5) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact1770 : T0Space (sp5) :=
  propLogic40 _ _ fact867 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact1771 : TopologyByExample.TDSpace (sp25) :=
  propLogic40 _ _ fact868 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1772 : TopologyByExample.PathPreconnectedSpace (sp25) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp52)))
private theorem fact1773 : PreconnectedSpace (sp25) :=
  propLogic5 _ _ fact1772 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp25)))
private theorem fact1774 : TopologyByExample.HasIsolatedPoint (sp25) :=
  propLogic17 _ («conditional_rule.closed-extension-isolated-point» (X := (sp52)))
private theorem fact1775 : PreconnectedSpace (sp52) :=
  propLogic17 _ («conditional_rule.open-extension-connected» (X := (sp69)))
private theorem fact1776 : ¬(TotallyDisconnectedSpace (sp69)) :=
  propLogic14 _ _ _ Shared02.fact269 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1777 : ¬(TopologyByExample.HasDispersionPoint (sp52)) :=
  propLogic120 _ _ fact1776 («conditional_rule.open-extension-dispersion-point» (X := (sp69)))
private theorem fact1778 : ¬(CompletelyNormalSpace (sp69)) :=
  propLogic14 _ _ _ Shared02.fact254 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1779 : ¬(CompletelyNormalSpace (sp52)) :=
  propLogic16 _ _ fact1778 («conditional_rule.open-extension-completely-normal» (X := (sp69)))
private theorem fact1780 : ¬(TopologyByExample.BiconnectedSpace (sp52)) :=
  propLogic122 _ _ _ _ fact870 fact1777 fact1779 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp52)) (h1 := h1) (h3 := h3))
private theorem fact1781 : ¬(TopologyByExample.BiconnectedSpace (sp25)) :=
  propLogic123 _ _ _ fact1775 fact1780 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp52)))
private theorem fact1782 : ¬(Subsingleton (sp25)) :=
  propLogic1 _ _ fact1781 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp25)))
private theorem fact1783 : ¬(T1Space (sp25)) :=
  propLogic62 _ _ _ _ fact1773 fact1774 fact1782 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp25)))
private theorem fact1784 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic72 _ _ fact874 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1785 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic3 _ _ fact1784 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp25)))
private theorem fact1786 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp52)) :=
  have _h3791 : Nonempty (sp69) := condition869
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp69)))
private theorem fact1787 : ¬(TopologyByExample.ArcConnectedSpace (sp25)) :=
  propLogic22 _ _ fact1786 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp52)))
private theorem fact1788 : ¬(T2Space (sp25)) :=
  propLogic33 _ _ _ fact1772 fact1787 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp25)))
private theorem fact1789 : TopologyByExample.DSpace (sp25) :=
  propLogic40 _ _ fact873 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1790 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic72 _ _ fact875 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1791 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic22 _ _ fact876 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1792 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic100 _ _ _ fact877 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1793 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic72 _ _ fact878 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1794 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic72 _ _ fact879 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1795 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic72 _ _ fact880 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1796 : CompactSpace (sp25) :=
  propLogic40 _ _ fact881 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1797 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic72 _ _ fact882 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1798 : ¬(PrespectralSpace (sp25)) :=
  propLogic72 _ _ fact883 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1799 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic40 _ _ fact884 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1800 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic72 _ _ fact885 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1801 : ¬(IndiscreteTopology (sp25)) :=
  propLogic3 _ _ fact1800 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp25)))
private theorem fact1802 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic26 _ _ _ fact1773 fact1801 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp25)))
private theorem fact1803 : ¬(Finite (sp25)) :=
  propLogic72 _ _ fact887 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1804 : ¬(Countable (sp25)) :=
  propLogic72 _ _ fact888 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1805 : FirstCountableTopology (sp25) :=
  propLogic40 _ _ fact889 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1806 : SecondCountableTopology (sp25) :=
  propLogic40 _ _ fact890 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1807 : BaireSpace (sp25) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1808 : T0Space (sp25) :=
  propLogic40 _ _ fact892 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1809 : TopologyByExample.TDSpace (sp68) :=
  propLogic6 _ _ Shared03.fact260 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact1810 : TopologyByExample.UltraconnectedSpace (sp68) :=
  propLogic17 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.KTopology)))
private theorem fact1811 : ¬(LocallyPathConnectedSpace (sp68)) :=
  propLogic16 _ _ Shared03.fact232 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1812 : ¬(IndiscreteTopology (sp68)) :=
  propLogic3 _ _ fact1811 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp68)))
private theorem fact1813 : ¬(R0Space (sp68)) :=
  propLogic7 _ _ _ fact1810 fact1812 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (sp68)))
private theorem fact1814 : ¬(T1Space (sp68)) :=
  propLogic1 _ _ fact1813 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp68)))
private theorem fact1815 : FirstCountableTopology (sp68) :=
  propLogic6 _ _ Shared03.fact258 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1816 : WeaklyLocallyCompactSpace (sp68) :=
  propLogic17 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1817 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact1818 : ¬(TopologyByExample.SemiregularSpace (sp68)) :=
  propLogic15 _ _ fact1817 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact1819 : ¬(RegularSpace (sp68)) :=
  propLogic3 _ _ fact1818 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp68)))
private theorem fact1820 : ¬(T2Space (sp68)) :=
  propLogic98 _ _ _ fact1816 fact1819 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp68)))
private theorem fact1821 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp68)) :=
  propLogic26 _ _ _ fact1815 fact1820 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp68)))
private theorem fact1822 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic3 _ _ fact1821 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp68)))
private theorem fact1823 : TopologyByExample.DSpace (sp68) :=
  propLogic6 _ _ Shared03.fact254 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact1824 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic6 _ _ Shared03.fact263 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1825 : TopologyByExample.SoberSpace (sp68) :=
  propLogic6 _ _ Shared03.fact249 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact1826 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic16 _ _ Shared03.fact233 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact1827 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic16 _ _ Shared03.fact261 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact1828 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic16 _ _ Shared03.fact239 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact1829 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic16 _ _ Shared03.fact238 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact1830 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic16 _ _ Shared03.fact250 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1831 : CompactSpace (sp68) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1832 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic16 _ _ Shared03.fact237 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1833 : ¬(PrespectralSpace (sp68)) :=
  propLogic16 _ _ Shared03.fact246 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact1834 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic6 _ _ Shared03.fact242 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact1835 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic16 _ _ Shared03.fact259 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact1836 : PreconnectedSpace (sp68) :=
  propLogic17 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1837 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic26 _ _ _ fact1836 fact1812 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp68)))
private theorem fact1838 : ¬(Finite (sp68)) :=
  propLogic16 _ _ Shared03.fact256 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact1839 : ¬(Countable (sp68)) :=
  propLogic16 _ _ Shared03.fact253 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1840 : SecondCountableTopology (sp68) :=
  propLogic6 _ _ Shared03.fact257 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1841 : BaireSpace (sp68) :=
  propLogic6 _ _ Shared03.fact240 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact1842 : T0Space (sp68) :=
  propLogic6 _ _ Shared03.fact262 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact1843 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic72 _ _ fact893 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1844 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic72 _ _ fact897 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1845 : ¬(T1Space (sp40)) :=
  propLogic1 _ _ fact1844 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp40)))
private theorem fact1846 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic72 _ _ fact898 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1847 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic3 _ _ fact1846 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp40)))
private theorem fact1848 : TopologyByExample.PathPreconnectedSpace (sp40) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp64)))
private theorem fact1849 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp64)) :=
  have _h3916 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1850 : ¬(TopologyByExample.ArcConnectedSpace (sp40)) :=
  propLogic22 _ _ fact1849 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp64)))
private theorem fact1851 : ¬(T2Space (sp40)) :=
  propLogic33 _ _ _ fact1848 fact1850 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp40)))
private theorem fact1852 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic72 _ _ fact899 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1853 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic22 _ _ fact900 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1854 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic100 _ _ _ fact901 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1855 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic72 _ _ fact902 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1856 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic72 _ _ fact903 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1857 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic40 _ _ fact904 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1858 : CompactSpace (sp40) :=
  propLogic40 _ _ fact905 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1859 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic72 _ _ fact906 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1860 : ¬(PrespectralSpace (sp40)) :=
  propLogic72 _ _ fact907 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1861 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic40 _ _ fact908 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1862 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic72 _ _ fact909 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1863 : PreconnectedSpace (sp40) :=
  propLogic5 _ _ fact1848 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp40)))
private theorem fact1864 : ¬(IndiscreteTopology (sp40)) :=
  propLogic3 _ _ fact1862 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp40)))
private theorem fact1865 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic26 _ _ _ fact1863 fact1864 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp40)))
private theorem fact1866 : ¬(Finite (sp40)) :=
  propLogic72 _ _ fact911 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1867 : ¬(Countable (sp40)) :=
  propLogic72 _ _ fact912 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1868 : FirstCountableTopology (sp40) :=
  propLogic40 _ _ fact913 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1869 : SecondCountableTopology (sp40) :=
  propLogic40 _ _ fact914 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1870 : BaireSpace (sp40) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1871 : T0Space (sp40) :=
  propLogic40 _ _ fact916 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1872 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1377 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1873 : ¬(TopologyByExample.PSpace TopologyByExample.IrregularLattice) :=
  propLogic125 _ _ _ _ fact1346 fact1872 fact1372 (fun _ _ _ ↦ «conditional_rule.p-space-lindelof-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1874 : ¬(AlexandrovDiscrete TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1873 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1875 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ _ fact1348 fact1874 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1876 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic28 _ _ _ fact1346 fact1372 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1877 : ¬(LocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1876 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1878 : ¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1877 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1879 : ¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1878 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1880 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic35 _ _ _ fact1358 fact1877 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1881 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
private theorem fact1882 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1881 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1883 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1882 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1884 : ¬(PrespectralSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact1877 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1885 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1883 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1886 : ¬(Finite TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1883 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1887 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic5 _ _ fact1377 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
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
theorem witness181 : (¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T1Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T2Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(Finite TopologyByExample.JohnstoneDcpoSpace)) ∧ (Countable TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace)) := ⟨Shared02.fact406, Shared02.fact408, Shared02.fact402, Shared02.fact409, Shared02.fact399, Shared02.fact401, Shared02.fact405, Shared02.fact388, Shared02.fact404, Shared02.fact392, Shared02.fact391, Shared02.fact396, Shared02.fact395, Shared02.fact397, Shared02.fact398, Shared02.fact394, Shared02.fact403, Shared02.fact411, Shared02.fact400, Shared02.fact389, Shared02.fact387, Shared02.fact390, Shared02.fact393⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow (TopologyByExample.JohnstoneDcpoSpace) = (fun i ↦ (557328 : Nat).testBit i.val) :=
  Core.mk_realises 557328 (dec_false Shared02.fact406) (dec_false Shared02.fact408) (dec_false Shared02.fact402) (dec_false Shared02.fact409) (dec_true Shared02.fact399) (dec_false Shared02.fact401) (dec_false Shared02.fact405) (dec_false Shared02.fact388) (dec_true Shared02.fact404) (dec_false Shared02.fact392) (dec_false Shared02.fact391) (dec_false Shared02.fact396) (dec_false Shared02.fact395) (dec_false Shared02.fact397) (dec_false Shared02.fact398) (dec_true Shared02.fact394) (dec_false Shared02.fact403) (dec_false Shared02.fact411) (dec_false Shared02.fact400) (dec_true Shared02.fact389) (dec_false Shared02.fact387) (dec_false Shared02.fact390) (dec_false Shared02.fact393)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JohnstoneDcpoSpace), inferInstance, Shared02.fact407, realises181⟩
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
-- 00000000000100000000110: product(telophase, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness331 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact84, fact88, fact93, fact96, fact98, fact100, fact105, fact110, fact113, fact117, fact119, fact121, fact124, fact126, fact129, fact131, fact134, fact138, fact141, fact143, fact638, fact742, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises331 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  Core.mk_realises 3147776 (dec_false fact84) (dec_false fact88) (dec_false fact93) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_false fact105) (dec_false fact110) (dec_false fact113) (dec_false fact117) (dec_false fact119) (dec_true fact121) (dec_false fact124) (dec_false fact126) (dec_false fact129) (dec_false fact131) (dec_false fact134) (dec_false fact138) (dec_false fact141) (dec_false fact143) (dec_true fact638) (dec_true fact742) (dec_false fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow331 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact150, realises331⟩
-- 00000000000110000000110: open-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness338 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact743, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises338 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  Core.mk_realises 3151872 (dec_false fact743) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_true fact755) (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_true fact764) (dec_true fact765) (dec_false fact766)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow338 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact767, realises338⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_true fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_true fact789) (dec_false fact790)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact791, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_true fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_true fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_true fact813) (dec_false fact814)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact815, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true fact816) (dec_true fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_true fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_true fact836) (dec_true fact837) (dec_false fact838)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, fact839, realises375⟩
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
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact840, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact840) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_true fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856) (dec_false fact857) (dec_false fact858) (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864) (dec_true fact865) (dec_false fact866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact867, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact868, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact868) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_true fact881) (dec_false fact882) (dec_false fact883) (dec_true fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889) (dec_true fact890) (dec_false fact891)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact892, realises383⟩
-- 00000000000110010000110: open-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness386 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises386 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  Core.mk_realises 3184640 (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_true fact904) (dec_true fact905) (dec_false fact906) (dec_false fact907) (dec_true fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_true fact914) (dec_false fact915)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow386 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact916, realises386⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_true fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_true fact939)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact940, realises501⟩
-- 00001000100000000000001: closed-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness511 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises511 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  Core.mk_realises 4194576 (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_true fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_true fact963)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow511 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact964, realises511⟩
-- 00000000000100000000001: closed-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness512 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises512 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  Core.mk_realises 4196352 (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_true fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_true fact987)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow512 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact988, realises512⟩
-- 00001000000010000000001: closed-extension(open-extension(product(telophase, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness515 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact989, fact990, fact992, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact991, fact1008, fact1015, fact1016, fact1017, fact1013, fact1018, fact1019⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises515 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  Core.mk_realises 4198416 (dec_false fact989) (dec_false fact990) (dec_false fact992) (dec_false fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_true fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact991) (dec_false fact1008) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1013) (dec_false fact1018) (dec_true fact1019)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow515 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1020, realises515⟩
-- 00001000100010000000001: closed-extension(open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness524 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact1021, fact1022, fact1024, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1023, fact1040, fact1047, fact1048, fact1049, fact1045, fact1050, fact1051⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises524 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  Core.mk_realises 4198672 (dec_false fact1021) (dec_false fact1022) (dec_false fact1024) (dec_false fact1028) (dec_true fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1023) (dec_false fact1040) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1045) (dec_false fact1050) (dec_true fact1051)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow524 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact1052, realises524⟩
-- 00000000000110000000001: closed-extension(open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness525 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1053, fact1055, fact1057, fact1061, fact1054, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1056, fact1072, fact1079, fact1080, fact1081, fact1077, fact1082, fact1083⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises525 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  Core.mk_realises 4200448 (dec_false fact1053) (dec_false fact1055) (dec_false fact1057) (dec_false fact1061) (dec_false fact1054) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068) (dec_true fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1056) (dec_false fact1072) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1077) (dec_false fact1082) (dec_true fact1083)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow525 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1084, realises525⟩
-- 00001000100000010000001: closed-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness593 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises593 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  Core.mk_realises 4227344 (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_true fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_true fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_true fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_true fact1107)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow593 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1108, realises593⟩
-- 00000000000100010000001: closed-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness594 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises594 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  Core.mk_realises 4229120 (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_true fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_true fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow594 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1132, realises594⟩
-- 00001000100010010000001: closed-extension(open-extension(sum(either-or, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness607 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1133, fact1134, fact1136, fact1140, fact1141, fact1135, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1159, fact1160, fact1161, fact1157, fact1162, fact1163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises607 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  Core.mk_realises 4231440 (dec_false fact1133) (dec_false fact1134) (dec_false fact1136) (dec_false fact1140) (dec_true fact1141) (dec_false fact1135) (dec_false fact1142) (dec_false fact1143) (dec_true fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148) (dec_false fact1149) (dec_false fact1150) (dec_true fact1151) (dec_false fact1152) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1157) (dec_false fact1162) (dec_true fact1163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow607 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1164, realises607⟩
-- 00000000000110010000001: closed-extension(open-extension(sum(spec-reals, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness608 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1165, fact1167, fact1169, fact1173, fact1166, fact1168, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1191, fact1192, fact1193, fact1189, fact1194, fact1195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises608 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  Core.mk_realises 4233216 (dec_false fact1165) (dec_false fact1167) (dec_false fact1169) (dec_false fact1173) (dec_false fact1166) (dec_false fact1168) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_true fact1179) (dec_true fact1180) (dec_false fact1181) (dec_false fact1182) (dec_true fact1183) (dec_false fact1184) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1189) (dec_false fact1194) (dec_true fact1195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow608 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1196, realises608⟩
-- 00000000100000000001001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness682 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1198, fact1199, fact1200, fact1201, fact1203, fact1205, fact1207, fact1209, fact1211, fact1213, fact1215, fact1217, fact1219, fact1221, fact1223, fact1224, fact1225, fact1226, fact1227, fact1230, fact1232, fact1234, fact1236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises682 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  Core.mk_realises 4718848 (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1203) (dec_false fact1205) (dec_false fact1207) (dec_false fact1209) (dec_true fact1211) (dec_false fact1213) (dec_false fact1215) (dec_false fact1217) (dec_false fact1219) (dec_false fact1221) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1230) (dec_false fact1232) (dec_false fact1234) (dec_true fact1236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow682 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1238, realises682⟩
-- 00001000100000000001001: closed-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness683 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises683 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  Core.mk_realises 4718864 (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_true fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_true fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_true fact1261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow683 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact1262, realises683⟩
-- 00000000100010000001001: open-extension(sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness693 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact1263, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises693 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  Core.mk_realises 4722944 (dec_false fact1263) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_true fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow693 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact1288, realises693⟩
-- 00001000100010000001001: closed-extension(open-extension(sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness694 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact1289, fact1290, fact1292, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1291, fact1308, fact1315, fact1316, fact1317, fact1313, fact1318, fact1319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises694 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  Core.mk_realises 4722960 (dec_false fact1289) (dec_false fact1290) (dec_false fact1292) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_true fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1291) (dec_false fact1308) (dec_false fact1315) (dec_false fact1316) (dec_true fact1317) (dec_false fact1313) (dec_false fact1318) (dec_true fact1319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow694 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact1320, realises694⟩
-- 00001000000000010001001: closed-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness705 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises705 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  Core.mk_realises 4751376 (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_true fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_true fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact1343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow705 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1344, realises705⟩
-- 11111110000000010001001: sum(arens-space, irregular-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness713 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) := ⟨fact1349, fact1350, fact1352, fact1353, fact1355, fact1357, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1369, fact1370, fact1375, fact1376, fact1380, fact1381, fact1382, fact1384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises713 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)) = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  Core.mk_realises 4751487 (dec_true fact1349) (dec_true fact1350) (dec_true fact1352) (dec_true fact1353) (dec_true fact1355) (dec_true fact1357) (dec_true fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1369) (dec_false fact1370) (dec_false fact1375) (dec_false fact1376) (dec_true fact1380) (dec_false fact1381) (dec_false fact1382) (dec_true fact1384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow713 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)), inferInstance, fact1386, realises713⟩
-- 00000000100000010001001: sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness714 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1197, fact1387, fact1388, fact1389, fact1202, fact1204, fact1206, fact1208, fact1210, fact1212, fact1214, fact1216, fact1218, fact1220, fact1222, fact1390, fact1391, fact1392, fact1393, fact1229, fact1231, fact1233, fact1235⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises714 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  Core.mk_realises 4751616 (dec_false fact1197) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1202) (dec_false fact1204) (dec_false fact1206) (dec_false fact1208) (dec_true fact1210) (dec_false fact1212) (dec_false fact1214) (dec_false fact1216) (dec_false fact1218) (dec_false fact1220) (dec_false fact1222) (dec_true fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_true fact1229) (dec_false fact1231) (dec_false fact1233) (dec_true fact1235)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow714 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1237, realises714⟩
-- 00001000100000010001001: closed-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness715 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) := ⟨Shared01.fact79, Shared01.fact82, Shared01.fact67, Shared01.fact83, fact1394, Shared01.fact84, Shared01.fact77, Shared01.fact46, Shared01.fact73, Shared01.fact51, Shared01.fact53, Shared01.fact62, Shared01.fact57, Shared01.fact68, Shared01.fact61, Shared01.fact55, Shared01.fact70, Shared01.fact85, Shared01.fact64, fact1228, Shared01.fact65, Shared01.fact74, Shared01.fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises715 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  Core.mk_realises 4751632 (dec_false Shared01.fact79) (dec_false Shared01.fact82) (dec_false Shared01.fact67) (dec_false Shared01.fact83) (dec_true fact1394) (dec_false Shared01.fact84) (dec_false Shared01.fact77) (dec_false Shared01.fact46) (dec_true Shared01.fact73) (dec_false Shared01.fact51) (dec_false Shared01.fact53) (dec_false Shared01.fact62) (dec_false Shared01.fact57) (dec_false Shared01.fact68) (dec_false Shared01.fact61) (dec_true Shared01.fact55) (dec_false Shared01.fact70) (dec_false Shared01.fact85) (dec_false Shared01.fact64) (dec_true fact1228) (dec_false Shared01.fact65) (dec_false Shared01.fact74) (dec_true Shared01.fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow715 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared01.fact81, realises715⟩
-- 00001000000010010001001: closed-extension(open-extension(sum(rationals, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness718 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1395, fact1396, fact1398, fact1402, fact1403, fact1397, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1421, fact1422, fact1423, fact1419, fact1424, fact1425⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises718 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  Core.mk_realises 4755472 (dec_false fact1395) (dec_false fact1396) (dec_false fact1398) (dec_false fact1402) (dec_true fact1403) (dec_false fact1397) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_true fact1410) (dec_false fact1411) (dec_false fact1412) (dec_true fact1413) (dec_false fact1414) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_false fact1419) (dec_false fact1424) (dec_true fact1425)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow718 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1426, realises718⟩
-- 00000000100010010001001: open-extension(sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness726 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1427, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises726 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  Core.mk_realises 4755712 (dec_false fact1427) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_false fact1442) (dec_false fact1443) (dec_true fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_false fact1449) (dec_false fact1450) (dec_true fact1451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow726 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1452, realises726⟩
-- 00001000100010010001001: closed-extension(open-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness727 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1453, fact1454, fact1456, fact1460, fact1461, fact1455, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1479, fact1480, fact1481, fact1477, fact1482, fact1483⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises727 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  Core.mk_realises 4755728 (dec_false fact1453) (dec_false fact1454) (dec_false fact1456) (dec_false fact1460) (dec_true fact1461) (dec_false fact1455) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_true fact1468) (dec_false fact1469) (dec_false fact1470) (dec_true fact1471) (dec_false fact1472) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_false fact1477) (dec_false fact1482) (dec_true fact1483)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow727 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1484, realises727⟩
-- 00000000000100000000101: closed-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness748 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises748 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  Core.mk_realises 5244928 (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_true fact1505) (dec_false fact1506) (dec_true fact1507)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow748 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1508, realises748⟩
-- 00000000000110000000101: closed-extension(open-extension(sum(long-ray, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness755 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1509, fact1511, fact1513, fact1517, fact1510, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1512, fact1528, fact1532, fact1533, fact1534, fact1535, fact1530, fact1536⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises755 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  Core.mk_realises 5249024 (dec_false fact1509) (dec_false fact1511) (dec_false fact1513) (dec_false fact1517) (dec_false fact1510) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_true fact1524) (dec_true fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1512) (dec_false fact1528) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_true fact1535) (dec_false fact1530) (dec_true fact1536)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow755 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1537, realises755⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1538, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1538) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_true fact1551) (dec_true fact1552) (dec_true fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1560) (dec_false fact1561) (dec_true fact1562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1563, realises773⟩
-- 00000000000100010000101: closed-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness817 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises817 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  Core.mk_realises 5277696 (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_true fact1584) (dec_false fact1585) (dec_true fact1586)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow817 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1587, realises817⟩
-- 00000000000110010000101: closed-extension(open-extension(sum(long-ray, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness824 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1588, fact1590, fact1592, fact1596, fact1589, fact1591, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1611, fact1612, fact1613, fact1614, fact1609, fact1615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises824 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  Core.mk_realises 5281792 (dec_false fact1588) (dec_false fact1590) (dec_false fact1592) (dec_false fact1596) (dec_false fact1589) (dec_false fact1591) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_true fact1602) (dec_true fact1603) (dec_false fact1604) (dec_false fact1605) (dec_true fact1606) (dec_false fact1607) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_true fact1614) (dec_false fact1609) (dec_true fact1615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow824 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1616, realises824⟩
-- 00000000000100000000111: closed-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness895 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises895 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  Core.mk_realises 7342080 (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_true fact1637) (dec_true fact1638) (dec_true fact1639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow895 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1640, realises895⟩
-- 00000000000110000000111: closed-extension(open-extension(product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness902 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1641, fact1643, fact1645, fact1649, fact1642, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1644, fact1660, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises902 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  Core.mk_realises 7346176 (dec_false fact1641) (dec_false fact1643) (dec_false fact1645) (dec_false fact1649) (dec_false fact1642) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_true fact1656) (dec_true fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1644) (dec_false fact1660) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_true fact1666) (dec_true fact1667) (dec_true fact1668)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow902 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1669, realises902⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_true fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_true fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_true fact1690) (dec_true fact1691) (dec_true fact1692)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1693, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_true fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_true fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_true fact1714) (dec_true fact1715) (dec_true fact1716)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1717, realises954⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨Shared03.fact260, Shared03.fact251, Shared03.fact241, Shared03.fact234, Shared03.fact254, Shared03.fact263, Shared03.fact249, Shared03.fact233, Shared03.fact261, Shared03.fact239, Shared03.fact238, Shared03.fact250, Shared03.fact245, Shared03.fact237, Shared03.fact246, Shared03.fact242, Shared03.fact259, Shared03.fact264, Shared03.fact256, Shared03.fact253, Shared03.fact258, Shared03.fact257, Shared03.fact240⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true Shared03.fact260) (dec_true Shared03.fact251) (dec_true Shared03.fact241) (dec_true Shared03.fact234) (dec_true Shared03.fact254) (dec_true Shared03.fact263) (dec_true Shared03.fact249) (dec_false Shared03.fact233) (dec_false Shared03.fact261) (dec_false Shared03.fact239) (dec_false Shared03.fact238) (dec_false Shared03.fact250) (dec_false Shared03.fact245) (dec_false Shared03.fact237) (dec_false Shared03.fact246) (dec_true Shared03.fact242) (dec_false Shared03.fact259) (dec_false Shared03.fact264) (dec_false Shared03.fact256) (dec_false Shared03.fact253) (dec_true Shared03.fact258) (dec_true Shared03.fact257) (dec_true Shared03.fact240)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, Shared03.fact262, realises957⟩
-- 00000000000100010000111: closed-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness958 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) := ⟨fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises958 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  Core.mk_realises 7374848 (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_true fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_true fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_true fact1738) (dec_true fact1739) (dec_true fact1740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow958 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact1741, realises958⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1742, fact1743, fact1745, fact1749, fact1750, fact1744, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1742) (dec_false fact1743) (dec_false fact1745) (dec_false fact1749) (dec_true fact1750) (dec_false fact1744) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_true fact1757) (dec_false fact1758) (dec_false fact1759) (dec_true fact1760) (dec_false fact1761) (dec_false fact1764) (dec_false fact1765) (dec_false fact1766) (dec_true fact1767) (dec_true fact1768) (dec_true fact1769)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1770, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1771, fact1783, fact1785, fact1788, fact1789, fact1784, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1771) (dec_false fact1783) (dec_false fact1785) (dec_false fact1788) (dec_true fact1789) (dec_false fact1784) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_true fact1796) (dec_false fact1797) (dec_false fact1798) (dec_true fact1799) (dec_false fact1800) (dec_false fact1802) (dec_false fact1803) (dec_false fact1804) (dec_true fact1805) (dec_true fact1806) (dec_true fact1807)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1808, realises962⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact1809, fact1814, fact1822, fact1820, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1837, fact1838, fact1839, fact1815, fact1840, fact1841⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact1809) (dec_false fact1814) (dec_false fact1822) (dec_false fact1820) (dec_true fact1823) (dec_true fact1824) (dec_true fact1825) (dec_false fact1826) (dec_false fact1827) (dec_false fact1828) (dec_false fact1829) (dec_false fact1830) (dec_true fact1831) (dec_false fact1832) (dec_false fact1833) (dec_true fact1834) (dec_false fact1835) (dec_false fact1837) (dec_false fact1838) (dec_false fact1839) (dec_true fact1815) (dec_true fact1840) (dec_true fact1841)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact1842, realises964⟩
-- 00000000000110010000111: closed-extension(open-extension(hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness965 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1843, fact1845, fact1847, fact1851, fact1844, fact1846, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1861, fact1862, fact1865, fact1866, fact1867, fact1868, fact1869, fact1870⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises965 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  Core.mk_realises 7378944 (dec_false fact1843) (dec_false fact1845) (dec_false fact1847) (dec_false fact1851) (dec_false fact1844) (dec_false fact1846) (dec_false fact1852) (dec_false fact1853) (dec_false fact1854) (dec_false fact1855) (dec_false fact1856) (dec_true fact1857) (dec_true fact1858) (dec_false fact1859) (dec_false fact1860) (dec_true fact1861) (dec_false fact1862) (dec_false fact1865) (dec_false fact1866) (dec_false fact1867) (dec_true fact1868) (dec_true fact1869) (dec_true fact1870)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow965 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1871, realises965⟩
-- 11111110000000010001111: irregular-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1064 : (TopologyByExample.TDSpace TopologyByExample.IrregularLattice) ∧ (T1Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.KCSpace TopologyByExample.IrregularLattice) ∧ (T2Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.DSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.SoberSpace TopologyByExample.IrregularLattice) ∧ (¬(AlexandrovDiscrete TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(CompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(LocallyCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(PrespectralSpace TopologyByExample.IrregularLattice)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice)) ∧ (¬(Finite TopologyByExample.IrregularLattice)) ∧ (Countable TopologyByExample.IrregularLattice) ∧ (FirstCountableTopology TopologyByExample.IrregularLattice) ∧ (SecondCountableTopology TopologyByExample.IrregularLattice) ∧ (BaireSpace TopologyByExample.IrregularLattice) := ⟨fact1348, fact1347, fact1351, fact1346, fact1354, fact1356, fact1358, fact1874, fact1875, fact1879, fact1878, fact1880, fact1883, fact1877, fact1884, fact1368, fact1885, fact1374, fact1886, fact1379, fact1887, fact1377, fact1383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1064 : Core.studyRow (TopologyByExample.IrregularLattice) = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  Core.mk_realises 7897215 (dec_true fact1348) (dec_true fact1347) (dec_true fact1351) (dec_true fact1346) (dec_true fact1354) (dec_true fact1356) (dec_true fact1358) (dec_false fact1874) (dec_false fact1875) (dec_false fact1879) (dec_false fact1878) (dec_false fact1880) (dec_false fact1883) (dec_false fact1877) (dec_false fact1884) (dec_true fact1368) (dec_false fact1885) (dec_false fact1374) (dec_false fact1886) (dec_true fact1379) (dec_true fact1887) (dec_true fact1377) (dec_true fact1383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1064 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IrregularLattice), inferInstance, fact1385, realises1064⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
