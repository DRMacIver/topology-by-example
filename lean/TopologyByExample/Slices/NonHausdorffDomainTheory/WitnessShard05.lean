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
public import TopologyByExample.Spaces.KhalimskyLine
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
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp24 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp26 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp27 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp29 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp30 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp31 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp34 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp38 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp39 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp40 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp41 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp42 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp45 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp46 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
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
  propLogic29 _ _ _ Shared01.fact275 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(T1Space (sp63)) :=
  have _h8 : Nonempty TopologyByExample.Telophase := condition0
  have _h9 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact277 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h12 : Nonempty TopologyByExample.Telophase := condition0
  have _h13 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic51 _ _ _ Shared01.fact271 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(T2Space (sp63)) :=
  have _h16 : Nonempty TopologyByExample.Telophase := condition0
  have _h17 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact278 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : TopologyByExample.DSpace (sp63) :=
  propLogic41 _ _ _ Shared01.fact1209 Shared01.fact268 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  have _h22 : Nonempty TopologyByExample.Telophase := condition0
  have _h23 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic52 _ _ _ _ _ Shared01.fact270 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  have _h26 : Nonempty TopologyByExample.Telophase := condition0
  have _h27 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact274 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h30 : Nonempty TopologyByExample.Telophase := condition0
  have _h31 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact257 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h34 : Nonempty TopologyByExample.Telophase := condition0
  have _h35 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic66 _ _ _ _ _ Shared01.fact810 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h38 : Nonempty TopologyByExample.Telophase := condition0
  have _h39 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact261 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h42 : Nonempty TopologyByExample.Telophase := condition0
  have _h43 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact260 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  have _h46 : Nonempty TopologyByExample.Telophase := condition0
  have _h47 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact265 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact14 : ¬(CompactSpace (sp63)) :=
  have _h50 : Nonempty TopologyByExample.Telophase := condition0
  have _h51 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact264 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact15 : ¬(LocallyCompactSpace (sp63)) :=
  have _h54 : Nonempty TopologyByExample.Telophase := condition0
  have _h55 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic51 _ _ _ Shared01.fact266 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact16 : ¬(PrespectralSpace (sp63)) :=
  have _h58 : Nonempty TopologyByExample.Telophase := condition0
  have _h59 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact267 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h62 : Nonempty TopologyByExample.Telophase := condition0
  have _h63 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic50 _ _ _ _ _ Shared03.fact943 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact18 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h66 : Nonempty TopologyByExample.Telophase := condition0
  have _h67 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact272 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h70 : Nonempty TopologyByExample.Telophase := condition0
  have _h71 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact280 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact20 : ¬(Finite (sp63)) :=
  have _h74 : Nonempty TopologyByExample.Telophase := condition0
  have _h75 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact269 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact21 : ¬(Countable (sp63)) :=
  have _h78 : Nonempty TopologyByExample.Telophase := condition0
  have _h79 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic33 _ _ _ Shared01.fact799 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact22 : ¬(FirstCountableTopology (sp63)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition0
  propLogic12 _ _ Shared01.fact256 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : ¬(SecondCountableTopology (sp63)) :=
  have _h85 : Nonempty TopologyByExample.Telophase := condition0
  propLogic12 _ _ Shared01.fact259 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(BaireSpace (sp63)) :=
  have _h88 : Nonempty TopologyByExample.Telophase := condition0
  have _h89 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic88 _ _ _ _ _ _ _ Shared01.fact262 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact25 : T0Space (sp63) :=
  propLogic41 _ _ _ Shared03.fact965 Shared01.fact276 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact26 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic26 _ _ _ Shared03.fact1032 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact27 : ¬(T1Space (sp29)) :=
  propLogic26 _ _ _ Shared03.fact1033 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic26 _ _ _ Shared03.fact1030 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact29 : ¬(T2Space (sp29)) :=
  propLogic26 _ _ _ Shared03.fact1034 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact30 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic26 _ _ _ Shared03.fact528 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic26 _ _ _ Shared03.fact565 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic26 _ _ _ Shared03.fact566 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact33 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic26 _ _ _ Shared03.fact1021 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact34 : TopologyByExample.ScottTopologySpace (sp58) :=
  propLogic53 _ _ _ Shared01.fact273 Shared02.fact1091 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact35 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic35 _ _ _ Shared03.fact552 fact34 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact36 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic26 _ _ _ Shared03.fact1023 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact37 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic28 _ _ _ Shared01.fact260 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact38 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic30 _ _ _ fact37 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact39 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic28 _ _ _ Shared01.fact265 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact40 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic30 _ _ _ fact39 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact41 : ¬(CompactSpace (sp29)) :=
  propLogic26 _ _ _ Shared03.fact1026 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact42 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic28 _ _ _ Shared01.fact266 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact43 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic30 _ _ _ fact42 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact44 : ¬(PrespectralSpace (sp29)) :=
  propLogic26 _ _ _ Shared03.fact1022 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact45 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic37 _ _ _ Shared03.fact840 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact46 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic30 _ _ _ fact45 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact47 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic26 _ _ _ Shared03.fact1031 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact48 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic26 _ _ _ Shared03.fact1035 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact49 : ¬(Finite (sp29)) :=
  propLogic26 _ _ _ Shared03.fact1029 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact50 : ¬(Countable (sp29)) :=
  propLogic26 _ _ _ Shared03.fact1020 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact51 : ¬(FirstCountableTopology (sp58)) :=
  propLogic28 _ _ _ Shared01.fact256 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact52 : ¬(FirstCountableTopology (sp29)) :=
  propLogic30 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact53 : ¬(SecondCountableTopology (sp58)) :=
  propLogic28 _ _ _ Shared01.fact259 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact54 : ¬(SecondCountableTopology (sp29)) :=
  propLogic30 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact55 : ¬(BaireSpace (sp29)) :=
  propLogic26 _ _ _ Shared03.fact1024 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact56 : T0Space (sp58) :=
  propLogic53 _ _ _ Shared01.fact276 Shared03.fact863 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact57 : T0Space (sp29) :=
  propLogic35 _ _ _ Shared03.fact564 fact56 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact58 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic33 _ _ _ Shared01.fact275 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact59 : ¬(T1Space (sp45)) :=
  propLogic33 _ _ _ Shared01.fact277 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact60 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic33 _ _ _ Shared01.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact61 : ¬(T2Space (sp45)) :=
  propLogic33 _ _ _ Shared01.fact278 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact62 : TopologyByExample.DSpace (sp45) :=
  propLogic34 _ _ _ Shared01.fact268 Shared02.fact752 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic33 _ _ _ Shared01.fact270 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact64 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic33 _ _ _ Shared01.fact274 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact65 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic33 _ _ _ Shared01.fact257 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact66 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic34 _ _ _ Shared01.fact273 Shared02.fact762 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic33 _ _ _ Shared01.fact261 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact68 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic33 _ _ _ Shared01.fact260 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact69 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic33 _ _ _ Shared01.fact265 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact70 : ¬(CompactSpace (sp45)) :=
  propLogic33 _ _ _ Shared01.fact264 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact71 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic33 _ _ _ Shared01.fact266 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact72 : ¬(PrespectralSpace (sp45)) :=
  propLogic33 _ _ _ Shared01.fact267 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact73 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic29 _ _ _ Shared02.fact736 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic33 _ _ _ Shared01.fact272 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic33 _ _ _ Shared01.fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact76 : ¬(Finite (sp45)) :=
  propLogic33 _ _ _ Shared01.fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact77 : ¬(Countable (sp45)) :=
  propLogic29 _ _ _ Shared02.fact748 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact78 : ¬(FirstCountableTopology (sp45)) :=
  propLogic33 _ _ _ Shared01.fact256 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact79 : ¬(SecondCountableTopology (sp45)) :=
  propLogic33 _ _ _ Shared01.fact259 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact80 : ¬(BaireSpace (sp45)) :=
  propLogic33 _ _ _ Shared01.fact262 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact81 : T0Space (sp45) :=
  propLogic34 _ _ _ Shared01.fact276 Shared02.fact771 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact82 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact963 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h210 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h210
private theorem fact84 : ¬(T1Space (sp62)) :=
  have _h209 : Nonempty TopologyByExample.Telophase := condition0
  have _h211 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact358 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact85 : ¬(T1Space (sp34)) :=
  propLogic29 _ _ _ fact84 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h216 : Nonempty TopologyByExample.Telophase := condition0
  have _h217 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic51 _ _ _ Shared00.fact353 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact87 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic29 _ _ _ fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact88 : ¬(T2Space (sp62)) :=
  have _h222 : Nonempty TopologyByExample.Telophase := condition0
  have _h223 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact359 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact89 : ¬(T2Space (sp34)) :=
  propLogic29 _ _ _ fact88 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact90 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact952 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact969 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact92 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact961 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact93 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h234 : Nonempty TopologyByExample.Telophase := condition0
  have _h235 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact340 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact94 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic29 _ _ _ fact93 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact95 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h240 : Nonempty TopologyByExample.Telophase := condition0
  have _h241 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic52 _ _ _ _ _ Shared00.fact355 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact96 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic29 _ _ _ fact95 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact97 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h246 : Nonempty TopologyByExample.Telophase := condition0
  have _h247 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact343 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact98 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic29 _ _ _ fact97 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact99 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h252 : Nonempty TopologyByExample.Telophase := condition0
  have _h253 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact342 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact100 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic29 _ _ _ fact99 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact101 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic34 _ _ _ Shared03.fact772 Shared03.fact950 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact102 : ¬(CompactSpace (sp62)) :=
  have _h260 : Nonempty TopologyByExample.Telophase := condition0
  have _h261 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact346 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact103 : ¬(CompactSpace (sp34)) :=
  propLogic29 _ _ _ fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact104 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact959 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact105 : ¬(PrespectralSpace (sp62)) :=
  have _h268 : Nonempty TopologyByExample.Telophase := condition0
  have _h269 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact347 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact106 : ¬(PrespectralSpace (sp34)) :=
  propLogic29 _ _ _ fact105 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact107 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact946 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact108 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h276 : Nonempty TopologyByExample.Telophase := condition0
  have _h277 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact354 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact109 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic29 _ _ _ fact108 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact110 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h282 : Nonempty TopologyByExample.Telophase := condition0
  have _h283 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact361 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact111 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic29 _ _ _ fact110 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact112 : ¬(Finite (sp62)) :=
  have _h288 : Nonempty TopologyByExample.Telophase := condition0
  have _h289 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact350 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact113 : ¬(Finite (sp34)) :=
  propLogic29 _ _ _ fact112 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact114 : ¬(Countable (sp62)) :=
  have _h294 : Nonempty TopologyByExample.Telophase := condition0
  have _h295 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact339 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact115 : ¬(Countable (sp34)) :=
  propLogic29 _ _ _ fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact116 : ¬(FirstCountableTopology (sp34)) :=
  propLogic33 _ _ _ Shared03.fact1036 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact117 : ¬(SecondCountableTopology (sp34)) :=
  propLogic33 _ _ _ Shared03.fact1046 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact118 : ¬(BaireSpace (sp62)) :=
  have _h304 : Nonempty TopologyByExample.Telophase := condition0
  have _h305 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic88 _ _ _ _ _ _ _ Shared00.fact344 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact119 : ¬(BaireSpace (sp34)) :=
  propLogic29 _ _ _ fact118 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact120 : T0Space (sp34) :=
  propLogic34 _ _ _ Shared03.fact778 Shared03.fact967 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact121 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic31 _ _ fact2 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nonempty (sp63) := by
  have h314 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h314
  have h315 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h315
  have h313 : Nonempty (sp63) := inferInstance
  exact h313
private theorem fact123 : ¬(T1Space (sp44)) :=
  have _h316 : Nonempty (sp63) := condition122
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact124 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h319 : Nonempty (sp63) := condition122
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact125 : ¬(T2Space (sp44)) :=
  have _h322 : Nonempty (sp63) := condition122
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact126 : TopologyByExample.DSpace (sp44) :=
  propLogic36 _ _ fact6 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact127 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic31 _ _ fact7 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact128 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic31 _ _ fact8 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact129 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic31 _ _ fact9 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact130 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic31 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact131 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic31 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact132 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic31 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact133 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic31 _ _ fact13 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact134 : CompactSpace (sp44) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact135 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic31 _ _ fact15 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact136 : ¬(PrespectralSpace (sp44)) :=
  propLogic31 _ _ fact16 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact137 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic31 _ _ fact17 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic31 _ _ fact18 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h351 : Nonempty (sp63) := condition122
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact140 : ¬(Finite (sp44)) :=
  propLogic31 _ _ fact20 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact141 : ¬(Countable (sp44)) :=
  propLogic31 _ _ fact21 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact142 : ¬(FirstCountableTopology (sp44)) :=
  propLogic31 _ _ fact22 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact143 : ¬(SecondCountableTopology (sp44)) :=
  propLogic31 _ _ fact23 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact144 : ¬(BaireSpace (sp44)) :=
  propLogic31 _ _ fact24 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact145 : T0Space (sp44) :=
  propLogic36 _ _ fact25 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact146 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic31 _ _ fact26 («conditional_rule.open-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition147 : Nonempty TopologyByExample.RealScottSpace := by
  have h369 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition148 : Nonempty (sp29) := by
  have h370 : Nonempty TopologyByExample.RealScottSpace := condition147
  let : Nonempty TopologyByExample.RealScottSpace := h370
  have h368 : Nonempty (sp29) := inferInstance
  exact h368
private theorem fact149 : ¬(T1Space (sp8)) :=
  have _h371 : Nonempty (sp29) := condition148
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact150 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h374 : Nonempty (sp29) := condition148
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact151 : ¬(T2Space (sp8)) :=
  have _h377 : Nonempty (sp29) := condition148
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact152 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic31 _ _ fact30 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact153 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic31 _ _ fact31 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact154 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic31 _ _ fact32 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact155 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic31 _ _ fact33 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact156 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic36 _ _ fact35 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact157 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic31 _ _ fact36 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact158 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic31 _ _ fact38 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact159 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic31 _ _ fact40 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact160 : CompactSpace (sp8) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact161 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic31 _ _ fact43 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact162 : ¬(PrespectralSpace (sp8)) :=
  propLogic31 _ _ fact44 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact163 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic31 _ _ fact46 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact164 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic31 _ _ fact47 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact165 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h406 : Nonempty (sp29) := condition148
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact166 : ¬(Finite (sp8)) :=
  propLogic31 _ _ fact49 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact167 : ¬(Countable (sp8)) :=
  propLogic31 _ _ fact50 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact168 : ¬(FirstCountableTopology (sp8)) :=
  propLogic31 _ _ fact52 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact169 : ¬(SecondCountableTopology (sp8)) :=
  propLogic31 _ _ fact54 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact170 : ¬(BaireSpace (sp8)) :=
  propLogic31 _ _ fact55 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact171 : T0Space (sp8) :=
  propLogic36 _ _ fact57 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact172 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic31 _ _ fact58 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition173 : Nonempty (sp45) := by
  have h424 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h424
  have h423 : Nonempty (sp45) := inferInstance
  exact h423
private theorem fact174 : ¬(T1Space (sp20)) :=
  have _h425 : Nonempty (sp45) := condition173
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact175 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h428 : Nonempty (sp45) := condition173
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact176 : ¬(T2Space (sp20)) :=
  have _h431 : Nonempty (sp45) := condition173
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact177 : TopologyByExample.DSpace (sp20) :=
  propLogic36 _ _ fact62 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact178 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic31 _ _ fact63 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact179 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic31 _ _ fact64 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact180 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic31 _ _ fact65 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact181 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic36 _ _ fact66 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact182 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic31 _ _ fact67 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact183 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic31 _ _ fact68 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact184 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic31 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact185 : CompactSpace (sp20) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact186 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic31 _ _ fact71 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact187 : ¬(PrespectralSpace (sp20)) :=
  propLogic31 _ _ fact72 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact188 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic31 _ _ fact73 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact189 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic31 _ _ fact74 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact190 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h460 : Nonempty (sp45) := condition173
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact191 : ¬(Finite (sp20)) :=
  propLogic31 _ _ fact76 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact192 : ¬(Countable (sp20)) :=
  propLogic31 _ _ fact77 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact193 : ¬(FirstCountableTopology (sp20)) :=
  propLogic31 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact194 : ¬(SecondCountableTopology (sp20)) :=
  propLogic31 _ _ fact79 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact195 : ¬(BaireSpace (sp20)) :=
  propLogic31 _ _ fact80 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact196 : T0Space (sp20) :=
  propLogic36 _ _ fact81 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact197 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic31 _ _ fact82 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition198 : Nonempty TopologyByExample.SpecRealSpace := by
  have h478 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition199 : Nonempty (sp34) := by
  have h479 : Nonempty TopologyByExample.SpecRealSpace := condition198
  let : Nonempty TopologyByExample.SpecRealSpace := h479
  have h477 : Nonempty (sp34) := inferInstance
  exact h477
private theorem fact200 : ¬(T1Space (sp14)) :=
  have _h480 : Nonempty (sp34) := condition199
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact201 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h483 : Nonempty (sp34) := condition199
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact202 : ¬(T2Space (sp14)) :=
  have _h486 : Nonempty (sp34) := condition199
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact203 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic31 _ _ fact90 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact204 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic31 _ _ fact91 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact205 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic31 _ _ fact92 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact206 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic31 _ _ fact94 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact207 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic31 _ _ fact96 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact208 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic31 _ _ fact98 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact209 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic31 _ _ fact100 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact210 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic36 _ _ fact101 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact211 : CompactSpace (sp14) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact212 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic31 _ _ fact104 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact213 : ¬(PrespectralSpace (sp14)) :=
  propLogic31 _ _ fact106 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact214 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic31 _ _ fact107 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact215 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic31 _ _ fact109 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h515 : Nonempty (sp34) := condition199
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact217 : ¬(Finite (sp14)) :=
  propLogic31 _ _ fact113 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact218 : ¬(Countable (sp14)) :=
  propLogic31 _ _ fact115 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact219 : ¬(FirstCountableTopology (sp14)) :=
  propLogic31 _ _ fact116 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact220 : ¬(SecondCountableTopology (sp14)) :=
  propLogic31 _ _ fact117 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact221 : ¬(BaireSpace (sp14)) :=
  propLogic31 _ _ fact119 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact222 : T0Space (sp14) :=
  propLogic36 _ _ fact120 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact223 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic29 _ _ _ Shared01.fact275 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact224 : ¬(T1Space (sp56)) :=
  propLogic29 _ _ _ Shared01.fact277 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact225 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic29 _ _ _ Shared01.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact226 : ¬(T2Space (sp56)) :=
  propLogic29 _ _ _ Shared01.fact278 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact227 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic33 _ _ _ Shared03.fact528 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact228 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic29 _ _ _ Shared01.fact270 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact229 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic29 _ _ _ Shared01.fact274 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact230 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic29 _ _ _ Shared01.fact257 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact231 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic34 _ _ _ Shared03.fact552 Shared01.fact273 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact232 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic29 _ _ _ Shared01.fact261 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact233 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic29 _ _ _ Shared01.fact260 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact234 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic29 _ _ _ Shared01.fact265 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact235 : ¬(CompactSpace (sp56)) :=
  propLogic29 _ _ _ Shared01.fact264 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact236 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic29 _ _ _ Shared01.fact266 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact237 : ¬(PrespectralSpace (sp56)) :=
  propLogic29 _ _ _ Shared01.fact267 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact238 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic34 _ _ _ Shared03.fact521 Shared01.fact263 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact239 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic29 _ _ _ Shared01.fact272 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact240 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic29 _ _ _ Shared01.fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact241 : ¬(Finite (sp56)) :=
  propLogic29 _ _ _ Shared01.fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact242 : ¬(Countable (sp56)) :=
  propLogic33 _ _ _ Shared03.fact1020 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact243 : ¬(FirstCountableTopology (sp56)) :=
  propLogic29 _ _ _ Shared01.fact256 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact244 : ¬(SecondCountableTopology (sp56)) :=
  propLogic29 _ _ _ Shared01.fact259 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact245 : ¬(BaireSpace (sp56)) :=
  propLogic29 _ _ _ Shared01.fact262 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact246 : T0Space (sp56) :=
  propLogic34 _ _ _ Shared03.fact564 Shared01.fact276 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact247 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic29 _ _ _ Shared01.fact275 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact248 : ¬(T1Space (sp38)) :=
  propLogic33 _ _ _ Shared02.fact194 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact249 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic33 _ _ _ Shared02.fact178 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact250 : ¬(T2Space (sp38)) :=
  propLogic33 _ _ _ Shared02.fact196 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact251 : TopologyByExample.DSpace (sp38) :=
  propLogic34 _ _ _ Shared03.fact822 Shared01.fact268 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact252 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic29 _ _ _ Shared01.fact270 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact253 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic29 _ _ _ Shared01.fact274 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact254 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic29 _ _ _ Shared01.fact257 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact255 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic34 _ _ _ Shared03.fact551 Shared01.fact273 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact256 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic29 _ _ _ Shared01.fact261 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact257 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic29 _ _ _ Shared01.fact260 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact258 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic29 _ _ _ Shared01.fact265 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact259 : ¬(CompactSpace (sp38)) :=
  propLogic29 _ _ _ Shared01.fact264 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact260 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic29 _ _ _ Shared01.fact266 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact261 : ¬(PrespectralSpace (sp38)) :=
  propLogic29 _ _ _ Shared01.fact267 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact262 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic34 _ _ _ Shared03.fact520 Shared01.fact263 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact263 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic33 _ _ _ Shared02.fact170 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact264 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic33 _ _ _ Shared02.fact207 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact265 : ¬(Finite (sp38)) :=
  propLogic33 _ _ _ Shared02.fact171 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact266 : ¬(Countable (sp38)) :=
  propLogic33 _ _ _ Shared02.fact168 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact267 : ¬(FirstCountableTopology (sp38)) :=
  propLogic29 _ _ _ Shared01.fact256 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact268 : ¬(SecondCountableTopology (sp38)) :=
  propLogic33 _ _ _ Shared03.fact561 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact269 : ¬(BaireSpace (sp38)) :=
  propLogic29 _ _ _ Shared01.fact262 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact270 : T0Space (sp38) :=
  propLogic34 _ _ _ Shared03.fact574 Shared01.fact276 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact271 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact962 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact272 : ¬(T1Space (sp59)) :=
  propLogic29 _ _ _ Shared00.fact358 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact273 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic29 _ _ _ Shared00.fact353 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact274 : ¬(T2Space (sp59)) :=
  propLogic29 _ _ _ Shared00.fact359 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact275 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact951 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact276 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact968 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact277 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact960 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact278 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic29 _ _ _ Shared00.fact340 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact279 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic29 _ _ _ Shared00.fact355 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact280 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic29 _ _ _ Shared00.fact343 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact281 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic29 _ _ _ Shared00.fact342 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact282 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic34 _ _ _ Shared03.fact772 Shared03.fact949 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact283 : ¬(CompactSpace (sp59)) :=
  propLogic29 _ _ _ Shared00.fact346 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact284 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact958 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact285 : ¬(PrespectralSpace (sp59)) :=
  propLogic29 _ _ _ Shared00.fact347 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact286 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic34 _ _ _ Shared03.fact1041 Shared00.fact345 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact287 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic29 _ _ _ Shared00.fact354 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact288 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic29 _ _ _ Shared00.fact361 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact289 : ¬(Finite (sp59)) :=
  propLogic29 _ _ _ Shared00.fact350 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact290 : ¬(Countable (sp59)) :=
  propLogic29 _ _ _ Shared00.fact339 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact291 : ¬(FirstCountableTopology (sp59)) :=
  propLogic33 _ _ _ Shared03.fact1036 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact292 : ¬(SecondCountableTopology (sp59)) :=
  propLogic33 _ _ _ Shared03.fact1046 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact293 : ¬(BaireSpace (sp59)) :=
  propLogic29 _ _ _ Shared00.fact344 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact294 : T0Space (sp59) :=
  propLogic34 _ _ _ Shared03.fact778 Shared03.fact966 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact295 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic31 _ _ fact223 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition296 : Nonempty (sp56) := by
  have h677 : Nonempty TopologyByExample.RealScottSpace := condition147
  let : Nonempty TopologyByExample.RealScottSpace := h677
  have h676 : Nonempty (sp56) := inferInstance
  exact h676
private theorem fact297 : ¬(T1Space (sp33)) :=
  have _h678 : Nonempty (sp56) := condition296
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact298 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h681 : Nonempty (sp56) := condition296
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact299 : ¬(T2Space (sp33)) :=
  have _h684 : Nonempty (sp56) := condition296
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact300 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic31 _ _ fact227 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact301 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic31 _ _ fact228 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact302 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic31 _ _ fact229 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact303 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic31 _ _ fact230 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact304 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic36 _ _ fact231 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact305 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic31 _ _ fact232 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact306 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic31 _ _ fact233 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact307 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic31 _ _ fact234 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact308 : CompactSpace (sp33) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact309 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic31 _ _ fact236 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact310 : ¬(PrespectralSpace (sp33)) :=
  propLogic31 _ _ fact237 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact311 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic36 _ _ fact238 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact312 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic31 _ _ fact239 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact313 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h713 : Nonempty (sp56) := condition296
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact314 : ¬(Finite (sp33)) :=
  propLogic31 _ _ fact241 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact315 : ¬(Countable (sp33)) :=
  propLogic31 _ _ fact242 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact316 : ¬(FirstCountableTopology (sp33)) :=
  propLogic31 _ _ fact243 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact317 : ¬(SecondCountableTopology (sp33)) :=
  propLogic31 _ _ fact244 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact318 : ¬(BaireSpace (sp33)) :=
  propLogic31 _ _ fact245 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact319 : T0Space (sp33) :=
  propLogic36 _ _ fact246 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact320 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic31 _ _ fact247 («conditional_rule.open-extension-t-d» (X := (sp38)))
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
private theorem condition323 : Nonempty (sp38) := by
  have h734 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition322
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h734
  have h730 : Nonempty (sp38) := inferInstance
  exact h730
private theorem fact324 : ¬(T1Space (sp17)) :=
  have _h735 : Nonempty (sp38) := condition323
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact325 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h738 : Nonempty (sp38) := condition323
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact326 : ¬(T2Space (sp17)) :=
  have _h741 : Nonempty (sp38) := condition323
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact327 : TopologyByExample.DSpace (sp17) :=
  propLogic36 _ _ fact251 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact328 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic31 _ _ fact252 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact329 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic31 _ _ fact253 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact330 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic31 _ _ fact254 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact331 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic36 _ _ fact255 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact332 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic31 _ _ fact256 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact333 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic31 _ _ fact257 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact334 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic31 _ _ fact258 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact335 : CompactSpace (sp17) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact336 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic31 _ _ fact260 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact337 : ¬(PrespectralSpace (sp17)) :=
  propLogic31 _ _ fact261 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact338 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic36 _ _ fact262 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact339 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic31 _ _ fact263 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact340 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h770 : Nonempty (sp38) := condition323
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact341 : ¬(Finite (sp17)) :=
  propLogic31 _ _ fact265 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact342 : ¬(Countable (sp17)) :=
  propLogic31 _ _ fact266 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact343 : ¬(FirstCountableTopology (sp17)) :=
  propLogic31 _ _ fact267 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact344 : ¬(SecondCountableTopology (sp17)) :=
  propLogic31 _ _ fact268 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact345 : ¬(BaireSpace (sp17)) :=
  propLogic31 _ _ fact269 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact346 : T0Space (sp17) :=
  propLogic36 _ _ fact270 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact347 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic31 _ _ fact271 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition348 : Nonempty (sp59) := by
  have h788 : Nonempty TopologyByExample.SpecRealSpace := condition198
  let : Nonempty TopologyByExample.SpecRealSpace := h788
  have h787 : Nonempty (sp59) := inferInstance
  exact h787
private theorem fact349 : ¬(T1Space (sp37)) :=
  have _h789 : Nonempty (sp59) := condition348
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact350 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h792 : Nonempty (sp59) := condition348
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact351 : ¬(T2Space (sp37)) :=
  have _h795 : Nonempty (sp59) := condition348
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact352 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic31 _ _ fact275 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact353 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic31 _ _ fact276 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact354 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic31 _ _ fact277 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact355 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic31 _ _ fact278 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact356 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic31 _ _ fact279 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact357 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic31 _ _ fact280 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact358 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic31 _ _ fact281 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact359 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic36 _ _ fact282 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact360 : CompactSpace (sp37) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact361 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic31 _ _ fact284 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact362 : ¬(PrespectralSpace (sp37)) :=
  propLogic31 _ _ fact285 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact363 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic36 _ _ fact286 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact364 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic31 _ _ fact287 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact365 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h824 : Nonempty (sp59) := condition348
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact366 : ¬(Finite (sp37)) :=
  propLogic31 _ _ fact289 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact367 : ¬(Countable (sp37)) :=
  propLogic31 _ _ fact290 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact368 : ¬(FirstCountableTopology (sp37)) :=
  propLogic31 _ _ fact291 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact369 : ¬(SecondCountableTopology (sp37)) :=
  propLogic31 _ _ fact292 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact370 : ¬(BaireSpace (sp37)) :=
  propLogic31 _ _ fact293 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact371 : T0Space (sp37) :=
  propLogic36 _ _ fact294 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact372 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic33 _ _ _ Shared01.fact275 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact373 : ¬(T1Space (sp30)) :=
  propLogic33 _ _ _ Shared01.fact277 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact374 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic33 _ _ _ Shared01.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact375 : ¬(T2Space (sp30)) :=
  propLogic33 _ _ _ Shared01.fact278 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact376 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic29 _ _ _ Shared01.fact1106 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact377 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic33 _ _ _ Shared01.fact270 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact378 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic33 _ _ _ Shared01.fact274 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact379 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic33 _ _ _ Shared01.fact257 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact380 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic34 _ _ _ Shared01.fact273 Shared01.fact1107 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact381 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic33 _ _ _ Shared01.fact261 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact382 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic33 _ _ _ Shared01.fact260 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact383 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic33 _ _ _ Shared01.fact265 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact384 : ¬(CompactSpace (sp30)) :=
  propLogic33 _ _ _ Shared01.fact264 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact385 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic33 _ _ _ Shared01.fact266 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact386 : ¬(PrespectralSpace (sp30)) :=
  propLogic33 _ _ _ Shared01.fact267 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact387 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic29 _ _ _ Shared01.fact1104 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact388 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic33 _ _ _ Shared01.fact272 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact389 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic33 _ _ _ Shared01.fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact390 : ¬(Finite (sp30)) :=
  propLogic33 _ _ _ Shared01.fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact391 : Countable (sp30) :=
  propLogic34 _ _ _ Shared01.fact258 Shared01.fact1105 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact392 : ¬(FirstCountableTopology (sp30)) :=
  propLogic33 _ _ _ Shared01.fact256 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact393 : ¬(SecondCountableTopology (sp30)) :=
  propLogic33 _ _ _ Shared01.fact259 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact394 : ¬(BaireSpace (sp30)) :=
  propLogic33 _ _ _ Shared01.fact262 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact395 : T0Space (sp30) :=
  propLogic34 _ _ _ Shared01.fact276 Shared01.fact1108 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact396 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic28 _ _ _ Shared01.fact275 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact397 : ¬(T1Space (sp58)) :=
  propLogic28 _ _ _ Shared01.fact277 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact398 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic28 _ _ _ Shared01.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact399 : ¬(T2Space (sp58)) :=
  propLogic28 _ _ _ Shared01.fact278 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact400 : TopologyByExample.DSpace (sp58) :=
  propLogic53 _ _ _ Shared01.fact268 Shared03.fact851 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact401 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic28 _ _ _ Shared01.fact270 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact402 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic28 _ _ _ Shared01.fact274 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact403 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic28 _ _ _ Shared01.fact257 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact404 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic28 _ _ _ Shared01.fact261 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact405 : ¬(CompactSpace (sp58)) :=
  propLogic28 _ _ _ Shared01.fact264 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact406 : ¬(PrespectralSpace (sp58)) :=
  propLogic28 _ _ _ Shared01.fact267 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact407 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic28 _ _ _ Shared01.fact272 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact408 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic28 _ _ _ Shared01.fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact409 : ¬(Finite (sp58)) :=
  propLogic28 _ _ _ Shared01.fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact410 : Countable (sp58) :=
  propLogic53 _ _ _ Shared01.fact258 Shared03.fact849 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact411 : ¬(BaireSpace (sp58)) :=
  propLogic28 _ _ _ Shared01.fact262 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact412 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic31 _ _ fact372 («conditional_rule.open-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition413 : Nonempty (sp30) := by
  have h922 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h922
  have h921 : Nonempty (sp30) := inferInstance
  exact h921
private theorem fact414 : ¬(T1Space (sp9)) :=
  have _h923 : Nonempty (sp30) := condition413
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp30)))
private theorem fact415 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h926 : Nonempty (sp30) := condition413
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp30)))
private theorem fact416 : ¬(T2Space (sp9)) :=
  have _h929 : Nonempty (sp30) := condition413
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp30)))
private theorem fact417 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic31 _ _ fact376 («conditional_rule.open-extension-d-space» (X := (sp30)))
private theorem fact418 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic31 _ _ fact377 («conditional_rule.open-extension-well-filtered» (X := (sp30)))
private theorem fact419 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic31 _ _ fact378 («conditional_rule.open-extension-sober» (X := (sp30)))
private theorem fact420 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic31 _ _ fact379 («conditional_rule.open-extension-alexandrov» (X := (sp30)))
private theorem fact421 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic36 _ _ fact380 («conditional_rule.open-extension-scott» (X := (sp30)))
private theorem fact422 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic31 _ _ fact381 («conditional_rule.open-extension-b-space» (X := (sp30)))
private theorem fact423 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic31 _ _ fact382 («conditional_rule.open-extension-c-space» (X := (sp30)))
private theorem fact424 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic31 _ _ fact383 («conditional_rule.open-extension-core-compact» (X := (sp30)))
private theorem fact425 : CompactSpace (sp9) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp30)))
private theorem fact426 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic31 _ _ fact385 («conditional_rule.open-extension-locally-compact» (X := (sp30)))
private theorem fact427 : ¬(PrespectralSpace (sp9)) :=
  propLogic31 _ _ fact386 («conditional_rule.open-extension-compact-open-basis» (X := (sp30)))
private theorem fact428 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic31 _ _ fact387 («conditional_rule.open-extension-coherent» (X := (sp30)))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic31 _ _ fact388 («conditional_rule.open-extension-noetherian» (X := (sp30)))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h958 : Nonempty (sp30) := condition413
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact431 : ¬(Finite (sp9)) :=
  propLogic31 _ _ fact390 («conditional_rule.open-extension-finite» (X := (sp30)))
private theorem fact432 : Countable (sp9) :=
  propLogic36 _ _ fact391 («conditional_rule.open-extension-countable» (X := (sp30)))
private theorem fact433 : ¬(FirstCountableTopology (sp9)) :=
  propLogic31 _ _ fact392 («conditional_rule.open-extension-first-countable» (X := (sp30)))
private theorem fact434 : ¬(SecondCountableTopology (sp9)) :=
  propLogic31 _ _ fact393 («conditional_rule.open-extension-second-countable» (X := (sp30)))
private theorem fact435 : ¬(BaireSpace (sp9)) :=
  propLogic31 _ _ fact394 («conditional_rule.open-extension-baire» (X := (sp30)))
private theorem fact436 : T0Space (sp9) :=
  propLogic36 _ _ fact395 («conditional_rule.open-extension-t0» (X := (sp30)))
private theorem fact437 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic31 _ _ fact396 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition438 : Nonempty (sp58) := by
  have h976 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h976
  have h975 : Nonempty (sp58) := inferInstance
  exact h975
private theorem fact439 : ¬(T1Space (sp36)) :=
  have _h977 : Nonempty (sp58) := condition438
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact440 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h980 : Nonempty (sp58) := condition438
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact441 : ¬(T2Space (sp36)) :=
  have _h983 : Nonempty (sp58) := condition438
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact442 : TopologyByExample.DSpace (sp36) :=
  propLogic36 _ _ fact400 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact443 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic31 _ _ fact401 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact444 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic31 _ _ fact402 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact445 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic31 _ _ fact403 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact446 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic36 _ _ fact34 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact447 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic31 _ _ fact404 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact448 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic31 _ _ fact37 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact449 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic31 _ _ fact39 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact450 : CompactSpace (sp36) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact451 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic31 _ _ fact42 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact452 : ¬(PrespectralSpace (sp36)) :=
  propLogic31 _ _ fact406 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact453 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic31 _ _ fact45 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact454 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic31 _ _ fact407 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact455 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h1012 : Nonempty (sp58) := condition438
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact456 : ¬(Finite (sp36)) :=
  propLogic31 _ _ fact409 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact457 : Countable (sp36) :=
  propLogic36 _ _ fact410 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact458 : ¬(FirstCountableTopology (sp36)) :=
  propLogic31 _ _ fact51 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact459 : ¬(SecondCountableTopology (sp36)) :=
  propLogic31 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact460 : ¬(BaireSpace (sp36)) :=
  propLogic31 _ _ fact411 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact461 : T0Space (sp36) :=
  propLogic36 _ _ fact56 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact462 : ¬(TopologyByExample.TDSpace (sp70)) :=
  propLogic29 _ _ _ Shared01.fact275 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact463 : ¬(T1Space (sp70)) :=
  propLogic29 _ _ _ Shared01.fact277 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact464 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic29 _ _ _ Shared01.fact271 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact465 : ¬(T2Space (sp70)) :=
  propLogic29 _ _ _ Shared01.fact278 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact466 : TopologyByExample.DSpace (sp70) :=
  propLogic34 _ _ _ Shared03.fact1225 Shared01.fact268 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact467 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic29 _ _ _ Shared01.fact270 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact468 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic29 _ _ _ Shared01.fact274 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact469 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic29 _ _ _ Shared01.fact257 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact470 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic33 _ _ _ Shared02.fact875 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact471 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic29 _ _ _ Shared01.fact261 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact472 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic29 _ _ _ Shared01.fact260 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact473 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic29 _ _ _ Shared01.fact265 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact474 : ¬(CompactSpace (sp70)) :=
  propLogic29 _ _ _ Shared01.fact264 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact475 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic29 _ _ _ Shared01.fact266 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact476 : ¬(PrespectralSpace (sp70)) :=
  propLogic29 _ _ _ Shared01.fact267 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact477 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic34 _ _ _ Shared02.fact860 Shared01.fact263 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact478 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic29 _ _ _ Shared01.fact272 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact479 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic29 _ _ _ Shared01.fact280 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact480 : ¬(Finite (sp70)) :=
  propLogic29 _ _ _ Shared01.fact269 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact481 : Countable (sp70) :=
  propLogic34 _ _ _ Shared03.fact71 Shared01.fact258 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact482 : ¬(FirstCountableTopology (sp70)) :=
  propLogic29 _ _ _ Shared01.fact256 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact483 : ¬(SecondCountableTopology (sp70)) :=
  propLogic29 _ _ _ Shared01.fact259 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact484 : ¬(BaireSpace (sp70)) :=
  propLogic29 _ _ _ Shared01.fact262 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact485 : T0Space (sp70) :=
  propLogic34 _ _ _ Shared03.fact1236 Shared01.fact276 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact486 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact275 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact487 : ¬(T1Space (sp57)) :=
  propLogic28 _ _ _ Shared01.fact277 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact488 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact489 : ¬(T2Space (sp57)) :=
  propLogic28 _ _ _ Shared01.fact278 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact490 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic37 _ _ _ Shared03.fact270 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact491 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact270 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact492 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact274 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact493 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic28 _ _ _ Shared01.fact257 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact494 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic53 _ _ _ Shared01.fact273 Shared02.fact909 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact495 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact261 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact496 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact260 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact497 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact265 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact498 : ¬(CompactSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact264 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact499 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact266 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact500 : ¬(PrespectralSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact267 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact501 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic53 _ _ _ Shared01.fact263 Shared01.fact287 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact502 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact272 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact503 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact504 : ¬(Finite (sp57)) :=
  propLogic28 _ _ _ Shared01.fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact505 : Countable (sp57) :=
  propLogic53 _ _ _ Shared01.fact258 Shared03.fact265 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact506 : ¬(FirstCountableTopology (sp57)) :=
  propLogic28 _ _ _ Shared01.fact256 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact507 : ¬(SecondCountableTopology (sp57)) :=
  propLogic28 _ _ _ Shared01.fact259 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact508 : ¬(BaireSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact262 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact509 : T0Space (sp57) :=
  propLogic53 _ _ _ Shared01.fact276 Shared03.fact308 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact510 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic31 _ _ fact462 («conditional_rule.open-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition511 : Nonempty ℚ := by
  have h1126 : Nonempty ℚ := inferInstance
  exact h1126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition512 : Nonempty (sp70) := by
  have h1127 : Nonempty ℚ := condition511
  let : Nonempty ℚ := h1127
  have h1125 : Nonempty (sp70) := inferInstance
  exact h1125
private theorem fact513 : ¬(T1Space (sp55)) :=
  have _h1128 : Nonempty (sp70) := condition512
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp70)))
private theorem fact514 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1131 : Nonempty (sp70) := condition512
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp70)))
private theorem fact515 : ¬(T2Space (sp55)) :=
  have _h1134 : Nonempty (sp70) := condition512
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp70)))
private theorem fact516 : TopologyByExample.DSpace (sp55) :=
  propLogic36 _ _ fact466 («conditional_rule.open-extension-d-space» (X := (sp70)))
private theorem fact517 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic31 _ _ fact467 («conditional_rule.open-extension-well-filtered» (X := (sp70)))
private theorem fact518 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic31 _ _ fact468 («conditional_rule.open-extension-sober» (X := (sp70)))
private theorem fact519 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic31 _ _ fact469 («conditional_rule.open-extension-alexandrov» (X := (sp70)))
private theorem fact520 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic31 _ _ fact470 («conditional_rule.open-extension-scott» (X := (sp70)))
private theorem fact521 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic31 _ _ fact471 («conditional_rule.open-extension-b-space» (X := (sp70)))
private theorem fact522 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic31 _ _ fact472 («conditional_rule.open-extension-c-space» (X := (sp70)))
private theorem fact523 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic31 _ _ fact473 («conditional_rule.open-extension-core-compact» (X := (sp70)))
private theorem fact524 : CompactSpace (sp55) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp70)))
private theorem fact525 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic31 _ _ fact475 («conditional_rule.open-extension-locally-compact» (X := (sp70)))
private theorem fact526 : ¬(PrespectralSpace (sp55)) :=
  propLogic31 _ _ fact476 («conditional_rule.open-extension-compact-open-basis» (X := (sp70)))
private theorem fact527 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic36 _ _ fact477 («conditional_rule.open-extension-coherent» (X := (sp70)))
private theorem fact528 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic31 _ _ fact478 («conditional_rule.open-extension-noetherian» (X := (sp70)))
private theorem fact529 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1163 : Nonempty (sp70) := condition512
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact530 : ¬(Finite (sp55)) :=
  propLogic31 _ _ fact480 («conditional_rule.open-extension-finite» (X := (sp70)))
private theorem fact531 : Countable (sp55) :=
  propLogic36 _ _ fact481 («conditional_rule.open-extension-countable» (X := (sp70)))
private theorem fact532 : ¬(FirstCountableTopology (sp55)) :=
  propLogic31 _ _ fact482 («conditional_rule.open-extension-first-countable» (X := (sp70)))
private theorem fact533 : ¬(SecondCountableTopology (sp55)) :=
  propLogic31 _ _ fact483 («conditional_rule.open-extension-second-countable» (X := (sp70)))
private theorem fact534 : ¬(BaireSpace (sp55)) :=
  propLogic31 _ _ fact484 («conditional_rule.open-extension-baire» (X := (sp70)))
private theorem fact535 : T0Space (sp55) :=
  propLogic36 _ _ fact485 («conditional_rule.open-extension-t0» (X := (sp70)))
private theorem fact536 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic31 _ _ fact486 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition537 : Nonempty (sp57) := by
  have h1181 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1181
  have h1180 : Nonempty (sp57) := inferInstance
  exact h1180
private theorem fact538 : ¬(T1Space (sp35)) :=
  have _h1182 : Nonempty (sp57) := condition537
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact539 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1185 : Nonempty (sp57) := condition537
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact540 : ¬(T2Space (sp35)) :=
  have _h1188 : Nonempty (sp57) := condition537
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact541 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic31 _ _ fact490 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact542 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic31 _ _ fact491 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact543 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic31 _ _ fact492 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact544 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic31 _ _ fact493 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact545 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic36 _ _ fact494 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact546 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic31 _ _ fact495 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact547 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic31 _ _ fact496 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact548 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic31 _ _ fact497 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact549 : CompactSpace (sp35) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact550 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic31 _ _ fact499 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact551 : ¬(PrespectralSpace (sp35)) :=
  propLogic31 _ _ fact500 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact552 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic36 _ _ fact501 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact553 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic31 _ _ fact502 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact554 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1217 : Nonempty (sp57) := condition537
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact555 : ¬(Finite (sp35)) :=
  propLogic31 _ _ fact504 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact556 : Countable (sp35) :=
  propLogic36 _ _ fact505 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact557 : ¬(FirstCountableTopology (sp35)) :=
  propLogic31 _ _ fact506 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact558 : ¬(SecondCountableTopology (sp35)) :=
  propLogic31 _ _ fact507 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact559 : ¬(BaireSpace (sp35)) :=
  propLogic31 _ _ fact508 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact560 : T0Space (sp35) :=
  propLogic36 _ _ fact509 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact561 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic31 _ _ Shared01.fact275 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact562 : ¬(T1Space (sp64)) :=
  have _h1234 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact563 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h1237 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact564 : ¬(T2Space (sp64)) :=
  have _h1240 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact565 : TopologyByExample.DSpace (sp64) :=
  propLogic36 _ _ Shared01.fact268 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact566 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic31 _ _ Shared01.fact270 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact567 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic31 _ _ Shared01.fact274 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact568 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic31 _ _ Shared01.fact257 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact569 : TopologyByExample.ScottTopologySpace (sp64) :=
  propLogic36 _ _ Shared01.fact273 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact570 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic31 _ _ Shared01.fact261 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact571 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic31 _ _ Shared01.fact260 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact572 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic31 _ _ Shared01.fact265 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact573 : CompactSpace (sp64) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact574 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic31 _ _ Shared01.fact266 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact575 : ¬(PrespectralSpace (sp64)) :=
  propLogic31 _ _ Shared01.fact267 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact576 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic36 _ _ Shared01.fact263 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact577 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic31 _ _ Shared01.fact272 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact578 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h1269 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact579 : ¬(Finite (sp64)) :=
  propLogic31 _ _ Shared01.fact269 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact580 : Countable (sp64) :=
  propLogic36 _ _ Shared01.fact258 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact581 : ¬(FirstCountableTopology (sp64)) :=
  propLogic31 _ _ Shared01.fact256 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact582 : ¬(SecondCountableTopology (sp64)) :=
  propLogic31 _ _ Shared01.fact259 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact583 : ¬(BaireSpace (sp64)) :=
  propLogic31 _ _ Shared01.fact262 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact584 : T0Space (sp64) :=
  propLogic36 _ _ Shared01.fact276 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact585 : ¬(T1Space (sp47)) :=
  propLogic29 _ _ _ fact84 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact586 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic29 _ _ _ fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact587 : ¬(T2Space (sp47)) :=
  propLogic29 _ _ _ fact88 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact588 : ¬(CompactSpace (sp47)) :=
  propLogic33 _ _ _ Shared03.fact420 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact589 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic33 _ _ _ Shared03.fact414 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
private theorem fact590 : ¬(BaireSpace (sp47)) :=
  propLogic29 _ _ _ fact118 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition591 : Nonempty TopologyByExample.LongRay := by
  have h1297 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition592 : Nonempty (sp47) := by
  have h1298 : Nonempty TopologyByExample.LongRay := condition591
  let : Nonempty TopologyByExample.LongRay := h1298
  have h1296 : Nonempty (sp47) := inferInstance
  exact h1296
private theorem fact593 : ¬(T1Space (sp22)) :=
  have _h1299 : Nonempty (sp47) := condition592
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact594 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h1302 : Nonempty (sp47) := condition592
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact595 : ¬(T2Space (sp22)) :=
  have _h1305 : Nonempty (sp47) := condition592
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact596 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h1308 : Nonempty (sp47) := condition592
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact597 : ¬(BaireSpace (sp22)) :=
  propLogic31 _ _ fact590 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact598 : SecondCountableTopology (sp62) :=
  propLogic41 _ _ _ Shared03.fact953 Shared03.fact955 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact599 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic31 _ _ Shared03.fact963 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition600 : Nonempty (sp62) := by
  have h1318 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h1318
  have h1319 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1319
  have h1317 : Nonempty (sp62) := inferInstance
  exact h1317
private theorem fact601 : ¬(T1Space (sp43)) :=
  have _h1320 : Nonempty (sp62) := condition600
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact602 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h1323 : Nonempty (sp62) := condition600
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact603 : ¬(T2Space (sp43)) :=
  have _h1326 : Nonempty (sp62) := condition600
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact604 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic31 _ _ Shared03.fact952 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact605 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic31 _ _ Shared03.fact969 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact606 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic31 _ _ Shared03.fact961 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact607 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic31 _ _ fact93 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact608 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic31 _ _ fact95 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact609 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic31 _ _ fact97 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact610 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic31 _ _ fact99 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact611 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic36 _ _ Shared03.fact950 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact612 : CompactSpace (sp43) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact613 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic31 _ _ Shared03.fact959 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact614 : ¬(PrespectralSpace (sp43)) :=
  propLogic31 _ _ fact105 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact615 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic31 _ _ Shared03.fact946 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact616 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic31 _ _ fact108 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact617 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h1355 : Nonempty (sp62) := condition600
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact618 : ¬(Finite (sp43)) :=
  propLogic31 _ _ fact112 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact619 : ¬(Countable (sp43)) :=
  propLogic31 _ _ fact114 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact620 : FirstCountableTopology (sp43) :=
  propLogic36 _ _ Shared03.fact957 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact621 : SecondCountableTopology (sp43) :=
  propLogic36 _ _ fact598 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact622 : ¬(BaireSpace (sp43)) :=
  propLogic31 _ _ fact118 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact623 : T0Space (sp43) :=
  propLogic36 _ _ Shared03.fact967 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact624 : T2Space TopologyByExample.KTopology := TopologyByExample.KTopology.instT2Space
private theorem fact625 : T1Space TopologyByExample.KTopology :=
  propLogic1 _ _ fact624 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KTopology)))
private theorem fact626 : TopologyByExample.TDSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact625 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact627 : TopologyByExample.TDSpace (sp67) :=
  propLogic53 _ _ _ fact626 Shared03.fact667 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact628 : ¬(T1Space (sp67)) :=
  propLogic37 _ _ _ Shared03.fact1012 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact629 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic37 _ _ _ Shared03.fact999 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact630 : ¬(T2Space (sp67)) :=
  propLogic37 _ _ _ Shared03.fact1014 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact631 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic37 _ _ _ Shared03.fact270 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact632 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic37 _ _ _ Shared03.fact1006 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact633 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic37 _ _ _ Shared03.fact1007 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact634 : ¬(LocallyConnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_locallyConnectedSpace
private theorem fact635 : ¬(LocallyPathConnectedSpace TopologyByExample.KTopology) :=
  propLogic13 _ _ fact634 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KTopology)))
private theorem fact636 : ¬(AlexandrovDiscrete TopologyByExample.KTopology) :=
  propLogic2 _ _ fact635 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact637 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic28 _ _ _ fact636 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact638 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology) :=
  propLogic7 _ _ _ fact626 fact636 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact639 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic28 _ _ _ fact638 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact640 : ¬(RegularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_regularSpace
private theorem fact641 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic45 _ _ _ fact624 fact640 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact642 : ¬(LocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact641 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact643 : ¬(TopologyByExample.CSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact642 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact644 : ¬(TopologyByExample.BSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact643 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact645 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic28 _ _ _ fact644 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact646 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic28 _ _ _ fact643 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact647 : TopologyByExample.SoberSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact624 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KTopology)))
private theorem fact648 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology) :=
  propLogic25 _ _ _ fact647 fact642 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact649 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic28 _ _ _ fact648 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact650 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pseudocompactSpace
private theorem fact651 : ¬(CountablyCompactSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact650 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
private theorem fact652 : ¬(CompactSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact651 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KTopology)))
private theorem fact653 : ¬(CompactSpace (sp67)) :=
  propLogic28 _ _ _ fact652 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact654 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic28 _ _ _ fact642 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact655 : ¬(PrespectralSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact642 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact656 : ¬(PrespectralSpace (sp67)) :=
  propLogic28 _ _ _ fact655 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact657 : TopologyByExample.KCSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact624 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KTopology)))
private theorem fact658 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact657 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact659 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic53 _ _ _ fact658 Shared01.fact287 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact660 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology) :=
  propLogic13 _ _ fact652 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KTopology)))
private theorem fact661 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic28 _ _ _ fact660 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact662 : ¬(CompletelyRegularSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact640 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact663 : ¬(ZeroDimensionalSpace TopologyByExample.KTopology) :=
  propLogic13 _ _ fact662 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KTopology)))
private theorem fact664 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic28 _ _ _ fact663 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact665 : PreconnectedSpace TopologyByExample.KTopology := TopologyByExample.KTopology.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact666 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := by
  have h1446 : (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) → (PreconnectedSpace TopologyByExample.KTopology) → (LocallyConnectedSpace TopologyByExample.KTopology) := by
    clear * -
    let X : Type _ := TopologyByExample.KTopology
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KTopology := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.KTopology)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.KTopology)
  have h1445 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := propLogic63 (PreconnectedSpace TopologyByExample.KTopology) (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.KTopology) fact665 fact634 h1446
  exact h1445
private theorem fact667 : ¬(Finite TopologyByExample.KTopology) :=
  propLogic3 _ _ _ fact625 fact666 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KTopology)))
private theorem fact668 : ¬(Finite (sp67)) :=
  propLogic28 _ _ _ fact667 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact669 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
private theorem fact670 : ¬(Countable TopologyByExample.KTopology) :=
  propLogic48 _ _ _ fact625 fact669 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KTopology)))
private theorem fact671 : ¬(Countable (sp67)) :=
  propLogic28 _ _ _ fact670 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact672 : SecondCountableTopology TopologyByExample.KTopology := TopologyByExample.KTopology.instSecondCountableTopology
private theorem fact673 : FirstCountableTopology TopologyByExample.KTopology :=
  propLogic1 _ _ fact672 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact674 : FirstCountableTopology (sp67) :=
  propLogic53 _ _ _ fact673 Shared03.fact654 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact675 : SecondCountableTopology (sp67) :=
  propLogic53 _ _ _ fact672 Shared03.fact1004 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact676 : ¬(BaireSpace (sp67)) :=
  propLogic37 _ _ _ Shared03.fact627 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact677 : T0Space TopologyByExample.KTopology :=
  propLogic1 _ _ fact625 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KTopology)))
private theorem fact678 : T0Space (sp67) :=
  propLogic53 _ _ _ fact677 Shared03.fact308 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact679 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic30 _ _ _ Shared03.fact731 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact680 : ¬(T1Space (sp50)) :=
  propLogic30 _ _ _ Shared03.fact735 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact681 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic30 _ _ _ Shared03.fact724 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact682 : ¬(T2Space (sp50)) :=
  propLogic30 _ _ _ Shared03.fact737 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact683 : TopologyByExample.DSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact625 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact684 : TopologyByExample.DSpace (sp50) :=
  propLogic35 _ _ _ fact683 Shared03.fact713 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact685 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic30 _ _ _ Shared03.fact738 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact686 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic30 _ _ _ Shared03.fact730 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact687 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic26 _ _ _ fact636 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact688 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic26 _ _ _ fact638 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact689 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic26 _ _ _ fact644 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact690 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic26 _ _ _ fact643 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact691 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic26 _ _ _ fact648 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact692 : ¬(CompactSpace (sp50)) :=
  propLogic26 _ _ _ fact652 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact693 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic26 _ _ _ fact642 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact694 : ¬(PrespectralSpace (sp50)) :=
  propLogic26 _ _ _ fact655 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact695 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic35 _ _ _ fact658 Shared03.fact703 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact696 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic26 _ _ _ fact660 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact697 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic26 _ _ _ fact663 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact698 : ¬(Finite (sp50)) :=
  propLogic26 _ _ _ fact667 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact699 : ¬(Countable (sp50)) :=
  propLogic26 _ _ _ fact670 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact700 : FirstCountableTopology (sp50) :=
  propLogic35 _ _ _ fact673 Shared03.fact722 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact701 : SecondCountableTopology (sp50) :=
  propLogic35 _ _ _ fact672 Shared03.fact729 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact702 : ¬(BaireSpace (sp50)) :=
  propLogic30 _ _ _ Shared03.fact699 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact703 : T0Space (sp50) :=
  propLogic35 _ _ _ fact677 Shared03.fact733 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact704 : TopologyByExample.TDSpace (sp52) :=
  propLogic53 _ _ _ fact626 Shared00.fact474 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact705 : ¬(T1Space (sp52)) :=
  propLogic37 _ _ _ Shared00.fact477 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact706 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic37 _ _ _ Shared00.fact467 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact707 : ¬(T2Space (sp52)) :=
  propLogic37 _ _ _ Shared00.fact478 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact708 : TopologyByExample.DSpace (sp52) :=
  propLogic53 _ _ _ fact683 Shared00.fact459 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact709 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic37 _ _ _ Shared00.fact479 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact710 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic37 _ _ _ Shared00.fact473 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact711 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic28 _ _ _ fact636 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact712 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic28 _ _ _ fact638 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact713 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic28 _ _ _ fact644 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact714 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic28 _ _ _ fact643 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact715 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic28 _ _ _ fact648 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact716 : ¬(CompactSpace (sp52)) :=
  propLogic28 _ _ _ fact652 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact717 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic28 _ _ _ fact642 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact718 : ¬(PrespectralSpace (sp52)) :=
  propLogic28 _ _ _ fact655 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact719 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic53 _ _ _ fact658 Shared00.fact452 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact720 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic28 _ _ _ fact660 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact721 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic28 _ _ _ fact663 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact722 : ¬(Finite (sp52)) :=
  propLogic28 _ _ _ fact667 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact723 : ¬(Countable (sp52)) :=
  propLogic28 _ _ _ fact670 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact724 : FirstCountableTopology (sp52) :=
  propLogic53 _ _ _ fact673 Shared00.fact466 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact725 : SecondCountableTopology (sp52) :=
  propLogic53 _ _ _ fact672 Shared00.fact472 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact726 : ¬(BaireSpace (sp52)) :=
  propLogic37 _ _ _ Shared00.fact448 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact727 : T0Space (sp52) :=
  propLogic53 _ _ _ fact677 Shared00.fact476 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact728 : TopologyByExample.TDSpace (sp69) :=
  propLogic34 _ _ _ fact626 Shared03.fact726 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact729 : T1Space (sp69) :=
  propLogic34 _ _ _ fact625 Shared03.fact688 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact730 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic29 _ _ _ Shared03.fact723 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact731 : ¬(T2Space (sp69)) :=
  propLogic29 _ _ _ Shared03.fact736 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact732 : TopologyByExample.DSpace (sp69) :=
  propLogic34 _ _ _ fact683 Shared03.fact689 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact733 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic29 _ _ _ Shared03.fact690 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact734 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic29 _ _ _ Shared03.fact691 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact735 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic29 _ _ _ Shared03.fact685 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact736 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic29 _ _ _ Shared03.fact727 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact737 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic29 _ _ _ Shared03.fact693 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact738 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic29 _ _ _ Shared03.fact692 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact739 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic33 _ _ _ fact648 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact740 : ¬(CompactSpace (sp69)) :=
  propLogic33 _ _ _ fact652 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact741 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic33 _ _ _ fact642 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact742 : ¬(PrespectralSpace (sp69)) :=
  propLogic33 _ _ _ fact655 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact743 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic34 _ _ _ fact658 Shared02.fact91 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact744 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic33 _ _ _ fact660 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact745 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic29 _ _ _ Shared03.fact740 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact746 : ¬(Finite (sp69)) :=
  propLogic29 _ _ _ Shared03.fact716 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact747 : ¬(Countable (sp69)) :=
  propLogic33 _ _ _ fact670 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact748 : FirstCountableTopology (sp69) :=
  propLogic34 _ _ _ fact673 Shared03.fact719 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact749 : SecondCountableTopology (sp69) :=
  propLogic34 _ _ _ fact672 Shared03.fact718 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact750 : ¬(BaireSpace (sp69)) :=
  propLogic29 _ _ _ Shared03.fact698 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact751 : T0Space (sp69) :=
  propLogic34 _ _ _ fact677 Shared03.fact732 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact752 : TopologyByExample.TDSpace (sp49) :=
  propLogic36 _ _ fact627 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition753 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1615 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition754 : Nonempty (sp67) := by
  have h1616 : Nonempty TopologyByExample.NatUpperSpace := condition753
  let : Nonempty TopologyByExample.NatUpperSpace := h1616
  have h1614 : Nonempty (sp67) := inferInstance
  exact h1614
private theorem fact755 : ¬(T1Space (sp49)) :=
  have _h1617 : Nonempty (sp67) := condition754
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact756 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h1620 : Nonempty (sp67) := condition754
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact757 : ¬(T2Space (sp49)) :=
  have _h1623 : Nonempty (sp67) := condition754
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact758 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic31 _ _ fact631 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact759 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic31 _ _ fact632 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact760 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic31 _ _ fact633 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact761 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic31 _ _ fact637 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact762 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic31 _ _ fact639 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact763 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic31 _ _ fact645 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact764 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic31 _ _ fact646 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact765 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic31 _ _ fact649 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact766 : CompactSpace (sp49) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact767 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic31 _ _ fact654 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact768 : ¬(PrespectralSpace (sp49)) :=
  propLogic31 _ _ fact656 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact769 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic36 _ _ fact659 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact770 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic31 _ _ fact661 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact771 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h1652 : Nonempty (sp67) := condition754
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact772 : ¬(Finite (sp49)) :=
  propLogic31 _ _ fact668 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact773 : ¬(Countable (sp49)) :=
  propLogic31 _ _ fact671 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact774 : FirstCountableTopology (sp49) :=
  propLogic36 _ _ fact674 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact775 : SecondCountableTopology (sp49) :=
  propLogic36 _ _ fact675 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact776 : ¬(BaireSpace (sp49)) :=
  propLogic31 _ _ fact676 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact777 : T0Space (sp49) :=
  propLogic36 _ _ fact678 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact778 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic31 _ _ fact679 («conditional_rule.open-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition779 : Nonempty (CofiniteTopology ℕ) := by
  have h1672 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1672
  have h1671 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1672
    exact (inferInstance))
  exact h1671
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition780 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1674 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition781 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h1673 : Nonempty (CofiniteTopology ℕ) := condition779
  let : Nonempty (CofiniteTopology ℕ) := h1673
  have h1675 : Nonempty TopologyByExample.NatTopScottSpace := condition780
  let : Nonempty TopologyByExample.NatTopScottSpace := h1675
  have h1670 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h1670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition782 : Nonempty (sp50) := by
  have h1676 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition781
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1676
  have h1669 : Nonempty (sp50) := inferInstance
  exact h1669
private theorem fact783 : ¬(T1Space (sp24)) :=
  have _h1677 : Nonempty (sp50) := condition782
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact784 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h1680 : Nonempty (sp50) := condition782
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact785 : ¬(T2Space (sp24)) :=
  have _h1683 : Nonempty (sp50) := condition782
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact786 : TopologyByExample.DSpace (sp24) :=
  propLogic36 _ _ fact684 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact787 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic31 _ _ fact685 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact788 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic31 _ _ fact686 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact789 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic31 _ _ fact687 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact790 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic31 _ _ fact688 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact791 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic31 _ _ fact689 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact792 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic31 _ _ fact690 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact793 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic31 _ _ fact691 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact794 : CompactSpace (sp24) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact795 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic31 _ _ fact693 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact796 : ¬(PrespectralSpace (sp24)) :=
  propLogic31 _ _ fact694 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact797 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic36 _ _ fact695 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact798 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic31 _ _ fact696 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact799 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h1712 : Nonempty (sp50) := condition782
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact800 : ¬(Finite (sp24)) :=
  propLogic31 _ _ fact698 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact801 : ¬(Countable (sp24)) :=
  propLogic31 _ _ fact699 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact802 : FirstCountableTopology (sp24) :=
  propLogic36 _ _ fact700 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact803 : SecondCountableTopology (sp24) :=
  propLogic36 _ _ fact701 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact804 : ¬(BaireSpace (sp24)) :=
  propLogic31 _ _ fact702 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact805 : T0Space (sp24) :=
  propLogic36 _ _ fact703 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact806 : TopologyByExample.TDSpace (sp53) :=
  propLogic36 _ _ fact728 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition807 : Nonempty (sp69) := by
  have h1730 : Nonempty (CofiniteTopology ℕ) := condition779
  let : Nonempty (CofiniteTopology ℕ) := h1730
  have h1729 : Nonempty (sp69) := inferInstance
  exact h1729
private theorem fact808 : ¬(T1Space (sp53)) :=
  have _h1731 : Nonempty (sp69) := condition807
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact809 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h1734 : Nonempty (sp69) := condition807
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact810 : ¬(T2Space (sp53)) :=
  have _h1737 : Nonempty (sp69) := condition807
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact811 : TopologyByExample.DSpace (sp53) :=
  propLogic36 _ _ fact732 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact812 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic31 _ _ fact733 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact813 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic31 _ _ fact734 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact814 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic31 _ _ fact735 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact815 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic31 _ _ fact736 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact816 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic31 _ _ fact737 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact817 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic31 _ _ fact738 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact818 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic31 _ _ fact739 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact819 : CompactSpace (sp53) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact820 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic31 _ _ fact741 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact821 : ¬(PrespectralSpace (sp53)) :=
  propLogic31 _ _ fact742 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact822 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic36 _ _ fact743 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact823 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic31 _ _ fact744 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact824 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h1766 : Nonempty (sp69) := condition807
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact825 : ¬(Finite (sp53)) :=
  propLogic31 _ _ fact746 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact826 : ¬(Countable (sp53)) :=
  propLogic31 _ _ fact747 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact827 : FirstCountableTopology (sp53) :=
  propLogic36 _ _ fact748 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact828 : SecondCountableTopology (sp53) :=
  propLogic36 _ _ fact749 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact829 : ¬(BaireSpace (sp53)) :=
  propLogic31 _ _ fact750 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact830 : T0Space (sp53) :=
  propLogic36 _ _ fact751 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact831 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic31 _ _ fact2 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact832 : ¬(T1Space (sp40)) :=
  have _h1783 : Nonempty (sp63) := condition122
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact833 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h1786 : Nonempty (sp63) := condition122
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact834 : ¬(T2Space (sp40)) :=
  have _h1789 : Nonempty (sp63) := condition122
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact835 : TopologyByExample.DSpace (sp40) :=
  propLogic36 _ _ fact6 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact836 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic31 _ _ fact7 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact837 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic31 _ _ fact8 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact838 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic27 _ _ fact9 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact839 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic39 _ _ _ fact10 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact840 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic31 _ _ fact11 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact841 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic31 _ _ fact12 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact842 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic31 _ _ fact13 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact843 : ¬(CompactSpace (sp40)) :=
  propLogic31 _ _ fact14 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact844 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic31 _ _ fact15 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact845 : ¬(PrespectralSpace (sp40)) :=
  propLogic31 _ _ fact16 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact846 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic31 _ _ fact17 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact847 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic31 _ _ fact18 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact848 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h1818 : Nonempty (sp63) := condition122
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact849 : ¬(Finite (sp40)) :=
  propLogic31 _ _ fact20 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact850 : ¬(Countable (sp40)) :=
  propLogic31 _ _ fact21 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact851 : ¬(FirstCountableTopology (sp40)) :=
  propLogic31 _ _ fact22 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact852 : ¬(SecondCountableTopology (sp40)) :=
  propLogic31 _ _ fact23 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact853 : BaireSpace (sp40) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact854 : T0Space (sp40) :=
  propLogic36 _ _ fact25 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact855 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic31 _ _ fact58 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact856 : ¬(T1Space (sp18)) :=
  have _h1835 : Nonempty (sp45) := condition173
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact857 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1838 : Nonempty (sp45) := condition173
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact858 : ¬(T2Space (sp18)) :=
  have _h1841 : Nonempty (sp45) := condition173
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact859 : TopologyByExample.DSpace (sp18) :=
  propLogic36 _ _ fact62 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact860 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic31 _ _ fact63 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact861 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic31 _ _ fact64 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact862 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic27 _ _ fact65 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact863 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic118 _ _ _ fact66 fact62 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact864 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic31 _ _ fact67 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact865 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic31 _ _ fact68 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact866 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic31 _ _ fact69 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact867 : ¬(CompactSpace (sp18)) :=
  propLogic31 _ _ fact70 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact868 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic31 _ _ fact71 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact869 : ¬(PrespectralSpace (sp18)) :=
  propLogic31 _ _ fact72 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact870 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic31 _ _ fact73 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact871 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic31 _ _ fact74 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact872 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1870 : Nonempty (sp45) := condition173
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact873 : ¬(Finite (sp18)) :=
  propLogic31 _ _ fact76 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact874 : ¬(Countable (sp18)) :=
  propLogic31 _ _ fact77 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact875 : ¬(FirstCountableTopology (sp18)) :=
  propLogic31 _ _ fact78 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact876 : ¬(SecondCountableTopology (sp18)) :=
  propLogic31 _ _ fact79 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact877 : BaireSpace (sp18) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact878 : T0Space (sp18) :=
  propLogic36 _ _ fact81 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact879 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic31 _ _ fact82 («conditional_rule.closed-extension-t-d» (X := (sp34)))
private theorem fact880 : ¬(T1Space (sp10)) :=
  have _h1887 : Nonempty (sp34) := condition199
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact881 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1890 : Nonempty (sp34) := condition199
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact882 : ¬(T2Space (sp10)) :=
  have _h1893 : Nonempty (sp34) := condition199
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact883 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic31 _ _ fact90 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact884 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic31 _ _ fact91 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact885 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic31 _ _ fact92 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact886 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic27 _ _ fact94 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact887 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic39 _ _ _ fact96 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact888 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic31 _ _ fact98 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact889 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic31 _ _ fact100 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact890 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic36 _ _ fact101 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact891 : ¬(CompactSpace (sp10)) :=
  propLogic31 _ _ fact103 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact892 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic31 _ _ fact104 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact893 : ¬(PrespectralSpace (sp10)) :=
  propLogic31 _ _ fact106 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact894 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic31 _ _ fact107 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact895 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic31 _ _ fact109 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact896 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1922 : Nonempty (sp34) := condition199
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact897 : ¬(Finite (sp10)) :=
  propLogic31 _ _ fact113 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact898 : ¬(Countable (sp10)) :=
  propLogic31 _ _ fact115 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact899 : ¬(FirstCountableTopology (sp10)) :=
  propLogic31 _ _ fact116 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact900 : ¬(SecondCountableTopology (sp10)) :=
  propLogic31 _ _ fact117 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact901 : BaireSpace (sp10) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact902 : T0Space (sp10) :=
  propLogic36 _ _ fact120 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact903 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic14 _ _ fact121 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact904 : ¬(T1Space (sp16)) :=
  propLogic13 _ _ fact903 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp16)))
private theorem fact905 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic14 _ _ fact137 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact906 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic13 _ _ fact905 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp16)))
private theorem fact907 : TopologyByExample.PathPreconnectedSpace (sp16) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact908 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h1949 : Nonempty (sp63) := condition122
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact909 : ¬(TopologyByExample.ArcConnectedSpace (sp16)) :=
  propLogic12 _ _ fact908 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact910 : ¬(T2Space (sp16)) :=
  propLogic24 _ _ _ fact907 fact909 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp16)))
private theorem fact911 : TopologyByExample.DSpace (sp16) :=
  propLogic16 _ _ fact126 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact912 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic14 _ _ fact127 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact913 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic14 _ _ fact128 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact914 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic12 _ _ fact129 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact915 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic98 _ _ _ fact130 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact916 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic14 _ _ fact131 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact917 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic14 _ _ fact132 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact918 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic14 _ _ fact133 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact919 : CompactSpace (sp16) :=
  propLogic16 _ _ fact134 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact920 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic14 _ _ fact135 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact921 : ¬(PrespectralSpace (sp16)) :=
  propLogic14 _ _ fact136 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact922 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic14 _ _ fact138 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact923 : LocallyPathConnectedSpace (sp16) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp44)))
private theorem fact924 : LocallyConnectedSpace (sp16) :=
  propLogic1 _ _ fact923 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp16)))
private theorem fact925 : CountablyCompactSpace (sp44) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp63)))
private theorem fact926 : CountablyCompactSpace (sp16) :=
  propLogic16 _ _ fact925 («conditional_rule.closed-extension-countably-compact» (X := (sp44)))
private theorem fact927 : ¬(FirstCountableTopology (sp16)) :=
  propLogic14 _ _ fact142 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact928 : ¬(PerfectlyNormalSpace (sp16)) :=
  propLogic43 _ _ _ fact926 fact927 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp16)))
private theorem fact929 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic43 _ _ _ fact924 fact928 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp16)))
private theorem fact930 : ¬(Finite (sp16)) :=
  propLogic14 _ _ fact140 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact931 : ¬(Countable (sp16)) :=
  propLogic14 _ _ fact141 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact932 : ¬(SecondCountableTopology (sp16)) :=
  propLogic14 _ _ fact143 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact933 : BaireSpace (sp16) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact934 : T0Space (sp16) :=
  propLogic16 _ _ fact145 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact935 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic14 _ _ fact172 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact936 : ¬(T1Space (sp3)) :=
  propLogic13 _ _ fact935 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact937 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic14 _ _ fact188 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact938 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic13 _ _ fact937 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp3)))
private theorem fact939 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp20)))
private theorem fact940 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp20)) :=
  have _h2014 : Nonempty (sp45) := condition173
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp45)))
private theorem fact941 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic12 _ _ fact940 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp20)))
private theorem fact942 : ¬(T2Space (sp3)) :=
  propLogic24 _ _ _ fact939 fact941 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact943 : TopologyByExample.DSpace (sp3) :=
  propLogic16 _ _ fact177 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact944 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic14 _ _ fact178 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact945 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic14 _ _ fact179 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact946 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic12 _ _ fact180 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact947 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic18 _ _ _ fact181 fact177 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact948 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic14 _ _ fact182 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact949 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic14 _ _ fact183 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact950 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic14 _ _ fact184 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact951 : CompactSpace (sp3) :=
  propLogic16 _ _ fact185 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact952 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic14 _ _ fact186 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact953 : ¬(PrespectralSpace (sp3)) :=
  propLogic14 _ _ fact187 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact954 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic14 _ _ fact189 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact955 : LocallyPathConnectedSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp20)))
private theorem fact956 : LocallyConnectedSpace (sp3) :=
  propLogic1 _ _ fact955 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact957 : CountablyCompactSpace (sp20) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp45)))
private theorem fact958 : CountablyCompactSpace (sp3) :=
  propLogic16 _ _ fact957 («conditional_rule.closed-extension-countably-compact» (X := (sp20)))
private theorem fact959 : ¬(FirstCountableTopology (sp3)) :=
  propLogic14 _ _ fact193 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact960 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic43 _ _ _ fact958 fact959 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact961 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic43 _ _ _ fact956 fact960 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact962 : ¬(Finite (sp3)) :=
  propLogic14 _ _ fact191 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact963 : ¬(Countable (sp3)) :=
  propLogic14 _ _ fact192 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact964 : ¬(SecondCountableTopology (sp3)) :=
  propLogic14 _ _ fact194 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact965 : BaireSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact966 : T0Space (sp3) :=
  propLogic16 _ _ fact196 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact967 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic14 _ _ fact197 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact968 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic14 _ _ fact203 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact969 : ¬(T1Space (sp1)) :=
  propLogic13 _ _ fact968 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact970 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic14 _ _ fact214 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact971 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic13 _ _ fact970 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact972 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact973 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2081 : Nonempty (sp34) := condition199
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp34)))
private theorem fact974 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic12 _ _ fact973 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact975 : ¬(T2Space (sp1)) :=
  propLogic24 _ _ _ fact972 fact974 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact976 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic14 _ _ fact204 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact977 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic14 _ _ fact205 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact978 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic12 _ _ fact206 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact979 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic98 _ _ _ fact207 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact980 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic14 _ _ fact208 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact981 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic14 _ _ fact209 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact982 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic16 _ _ fact210 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact983 : CompactSpace (sp1) :=
  propLogic16 _ _ fact211 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact984 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic14 _ _ fact212 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact985 : ¬(PrespectralSpace (sp1)) :=
  propLogic14 _ _ fact213 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact986 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic14 _ _ fact215 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact987 : LocallyPathConnectedSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp14)))
private theorem fact988 : LocallyConnectedSpace (sp1) :=
  propLogic1 _ _ fact987 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact989 : CountablyCompactSpace (sp14) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp34)))
private theorem fact990 : CountablyCompactSpace (sp1) :=
  propLogic16 _ _ fact989 («conditional_rule.closed-extension-countably-compact» (X := (sp14)))
private theorem fact991 : ¬(FirstCountableTopology (sp1)) :=
  propLogic14 _ _ fact219 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact992 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic43 _ _ _ fact990 fact991 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact993 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic43 _ _ _ fact988 fact992 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact994 : ¬(Finite (sp1)) :=
  propLogic14 _ _ fact217 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact995 : ¬(Countable (sp1)) :=
  propLogic14 _ _ fact218 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact996 : ¬(SecondCountableTopology (sp1)) :=
  propLogic14 _ _ fact220 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact997 : BaireSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact998 : T0Space (sp1) :=
  propLogic16 _ _ fact222 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact999 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic31 _ _ fact247 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1000 : ¬(T1Space (sp13)) :=
  have _h2134 : Nonempty (sp38) := condition323
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1001 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2137 : Nonempty (sp38) := condition323
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1002 : ¬(T2Space (sp13)) :=
  have _h2140 : Nonempty (sp38) := condition323
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1003 : TopologyByExample.DSpace (sp13) :=
  propLogic36 _ _ fact251 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1004 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic31 _ _ fact252 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1005 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic31 _ _ fact253 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1006 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic27 _ _ fact254 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1007 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic118 _ _ _ fact255 fact251 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1008 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic31 _ _ fact256 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1009 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic31 _ _ fact257 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1010 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic31 _ _ fact258 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1011 : ¬(CompactSpace (sp13)) :=
  propLogic31 _ _ fact259 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1012 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic31 _ _ fact260 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1013 : ¬(PrespectralSpace (sp13)) :=
  propLogic31 _ _ fact261 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1014 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic36 _ _ fact262 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1015 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic31 _ _ fact263 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1016 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2169 : Nonempty (sp38) := condition323
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1017 : ¬(Finite (sp13)) :=
  propLogic31 _ _ fact265 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1018 : ¬(Countable (sp13)) :=
  propLogic31 _ _ fact266 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1019 : ¬(FirstCountableTopology (sp13)) :=
  propLogic31 _ _ fact267 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1020 : ¬(SecondCountableTopology (sp13)) :=
  propLogic31 _ _ fact268 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1021 : BaireSpace (sp13) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1022 : T0Space (sp13) :=
  propLogic36 _ _ fact270 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1023 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic31 _ _ fact271 («conditional_rule.closed-extension-t-d» (X := (sp59)))
private theorem fact1024 : ¬(T1Space (sp32)) :=
  have _h2186 : Nonempty (sp59) := condition348
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact1025 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2189 : Nonempty (sp59) := condition348
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact1026 : ¬(T2Space (sp32)) :=
  have _h2192 : Nonempty (sp59) := condition348
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact1027 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic31 _ _ fact275 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact1028 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic31 _ _ fact276 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact1029 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic31 _ _ fact277 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact1030 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic27 _ _ fact278 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact1031 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic39 _ _ _ fact279 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact1032 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic31 _ _ fact280 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact1033 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic31 _ _ fact281 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact1034 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic36 _ _ fact282 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact1035 : ¬(CompactSpace (sp32)) :=
  propLogic31 _ _ fact283 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact1036 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic31 _ _ fact284 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact1037 : ¬(PrespectralSpace (sp32)) :=
  propLogic31 _ _ fact285 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact1038 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic36 _ _ fact286 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact1039 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic31 _ _ fact287 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact1040 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2221 : Nonempty (sp59) := condition348
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1041 : ¬(Finite (sp32)) :=
  propLogic31 _ _ fact289 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact1042 : ¬(Countable (sp32)) :=
  propLogic31 _ _ fact290 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact1043 : ¬(FirstCountableTopology (sp32)) :=
  propLogic31 _ _ fact291 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact1044 : ¬(SecondCountableTopology (sp32)) :=
  propLogic31 _ _ fact292 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact1045 : BaireSpace (sp32) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact1046 : T0Space (sp32) :=
  propLogic36 _ _ fact294 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact1047 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic14 _ _ fact320 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact1048 : ¬(T1Space (sp2)) :=
  propLogic13 _ _ fact1047 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1049 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic14 _ _ fact328 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1050 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic2 _ _ fact1049 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1051 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp17)))
private theorem fact1052 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp17)) :=
  have _h2248 : Nonempty (sp38) := condition323
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1053 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic12 _ _ fact1052 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp17)))
private theorem fact1054 : ¬(T2Space (sp2)) :=
  propLogic24 _ _ _ fact1051 fact1053 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1055 : TopologyByExample.DSpace (sp2) :=
  propLogic16 _ _ fact327 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1056 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic14 _ _ fact329 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1057 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic12 _ _ fact330 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1058 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic18 _ _ _ fact331 fact327 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1059 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic14 _ _ fact332 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1060 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic14 _ _ fact333 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1061 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic14 _ _ fact334 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1062 : CompactSpace (sp2) :=
  propLogic16 _ _ fact335 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1063 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic14 _ _ fact336 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1064 : ¬(PrespectralSpace (sp2)) :=
  propLogic14 _ _ fact337 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1065 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic16 _ _ fact338 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1066 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic14 _ _ fact339 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1067 : LocallyPathConnectedSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp17)))
private theorem fact1068 : LocallyConnectedSpace (sp2) :=
  propLogic1 _ _ fact1067 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact1069 : CountablyCompactSpace (sp17) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp38)))
private theorem fact1070 : CountablyCompactSpace (sp2) :=
  propLogic16 _ _ fact1069 («conditional_rule.closed-extension-countably-compact» (X := (sp17)))
private theorem fact1071 : ¬(FirstCountableTopology (sp2)) :=
  propLogic14 _ _ fact343 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1072 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic43 _ _ _ fact1070 fact1071 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp2)))
private theorem fact1073 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic43 _ _ _ fact1068 fact1072 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp2)))
private theorem fact1074 : ¬(Finite (sp2)) :=
  propLogic14 _ _ fact341 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1075 : ¬(Countable (sp2)) :=
  propLogic14 _ _ fact342 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1076 : ¬(SecondCountableTopology (sp2)) :=
  propLogic14 _ _ fact344 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1077 : BaireSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1078 : T0Space (sp2) :=
  propLogic16 _ _ fact346 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1079 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic14 _ _ fact347 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact1080 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic14 _ _ fact352 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1081 : ¬(T1Space (sp12)) :=
  propLogic13 _ _ fact1080 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp12)))
private theorem fact1082 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic14 _ _ fact353 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1083 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic2 _ _ fact1082 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp12)))
private theorem fact1084 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp37)))
private theorem fact1085 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp37)) :=
  have _h2315 : Nonempty (sp59) := condition348
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp59)))
private theorem fact1086 : ¬(TopologyByExample.ArcConnectedSpace (sp12)) :=
  propLogic12 _ _ fact1085 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp37)))
private theorem fact1087 : ¬(T2Space (sp12)) :=
  propLogic24 _ _ _ fact1084 fact1086 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp12)))
private theorem fact1088 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic14 _ _ fact354 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1089 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic12 _ _ fact355 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1090 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic98 _ _ _ fact356 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1091 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic14 _ _ fact357 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1092 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic14 _ _ fact358 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1093 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic16 _ _ fact359 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1094 : CompactSpace (sp12) :=
  propLogic16 _ _ fact360 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1095 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic14 _ _ fact361 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1096 : ¬(PrespectralSpace (sp12)) :=
  propLogic14 _ _ fact362 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1097 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic16 _ _ fact363 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1098 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic14 _ _ fact364 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1099 : LocallyPathConnectedSpace (sp12) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp37)))
private theorem fact1100 : LocallyConnectedSpace (sp12) :=
  propLogic1 _ _ fact1099 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp12)))
private theorem fact1101 : CountablyCompactSpace (sp37) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp59)))
private theorem fact1102 : CountablyCompactSpace (sp12) :=
  propLogic16 _ _ fact1101 («conditional_rule.closed-extension-countably-compact» (X := (sp37)))
private theorem fact1103 : ¬(FirstCountableTopology (sp12)) :=
  propLogic14 _ _ fact368 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1104 : ¬(PerfectlyNormalSpace (sp12)) :=
  propLogic43 _ _ _ fact1102 fact1103 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp12)))
private theorem fact1105 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic43 _ _ _ fact1100 fact1104 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp12)))
private theorem fact1106 : ¬(Finite (sp12)) :=
  propLogic14 _ _ fact366 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1107 : ¬(Countable (sp12)) :=
  propLogic14 _ _ fact367 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1108 : ¬(SecondCountableTopology (sp12)) :=
  propLogic14 _ _ fact369 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1109 : BaireSpace (sp12) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1110 : T0Space (sp12) :=
  propLogic16 _ _ fact371 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1111 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact65 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1112 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic30 _ _ _ fact1111 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1113 : ¬(T1Space (sp5)) :=
  propLogic26 _ _ _ Shared03.fact870 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1114 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact757 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1115 : ¬(T2Space (sp5)) :=
  propLogic26 _ _ _ Shared02.fact778 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1116 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic33 _ _ _ Shared03.fact483 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1117 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic30 _ _ _ fact1116 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1118 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact70 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1119 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic30 _ _ _ fact1118 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1120 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact63 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1121 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic30 _ _ _ fact1120 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1122 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic29 _ _ _ Shared00.fact32 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1123 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic30 _ _ _ fact1122 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1124 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic34 _ _ _ Shared03.fact487 Shared00.fact59 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1125 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic35 _ _ _ Shared02.fact1091 fact1124 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1126 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact37 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1127 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic30 _ _ _ fact1126 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1128 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact39 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1129 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic30 _ _ _ fact1128 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1130 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact48 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1131 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic30 _ _ _ fact1130 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1132 : ¬(CompactSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact43 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1133 : ¬(CompactSpace (sp5)) :=
  propLogic30 _ _ _ fact1132 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1134 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact54 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1135 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic30 _ _ _ fact1134 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1136 : ¬(PrespectralSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact47 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1137 : ¬(PrespectralSpace (sp5)) :=
  propLogic30 _ _ _ fact1136 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1138 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic26 _ _ _ Shared03.fact840 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1139 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic26 _ _ _ Shared03.fact857 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1140 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact783 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1141 : ¬(Finite (sp5)) :=
  propLogic26 _ _ _ Shared01.fact518 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1142 : Countable (sp60) :=
  propLogic16 _ _ Shared01.fact258 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1143 : Countable (sp27) :=
  propLogic34 _ _ _ Shared03.fact482 fact1142 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1144 : Countable (sp5) :=
  propLogic35 _ _ _ Shared03.fact849 fact1143 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1145 : ¬(FirstCountableTopology (sp27)) :=
  propLogic29 _ _ _ Shared00.fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1146 : ¬(FirstCountableTopology (sp5)) :=
  propLogic30 _ _ _ fact1145 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1147 : ¬(SecondCountableTopology (sp27)) :=
  propLogic29 _ _ _ Shared00.fact60 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1148 : ¬(SecondCountableTopology (sp5)) :=
  propLogic30 _ _ _ fact1147 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1149 : BaireSpace (sp27) :=
  propLogic34 _ _ _ Shared03.fact474 Shared00.fact38 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1150 : BaireSpace (sp5) :=
  propLogic35 _ _ _ Shared03.fact877 fact1149 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1151 : T0Space (sp27) :=
  propLogic34 _ _ _ Shared03.fact489 Shared00.fact67 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1152 : T0Space (sp5) :=
  propLogic35 _ _ _ Shared03.fact863 fact1151 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp27)))
private theorem fact1153 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic31 _ _ fact396 («conditional_rule.closed-extension-t-d» (X := (sp58)))
private theorem fact1154 : ¬(T1Space (sp31)) :=
  have _h2452 : Nonempty (sp58) := condition438
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1155 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2455 : Nonempty (sp58) := condition438
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1156 : ¬(T2Space (sp31)) :=
  have _h2458 : Nonempty (sp58) := condition438
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1157 : TopologyByExample.DSpace (sp31) :=
  propLogic36 _ _ fact400 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1158 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic31 _ _ fact401 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1159 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic31 _ _ fact402 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1160 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic27 _ _ fact403 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1161 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic118 _ _ _ fact34 fact400 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1162 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic31 _ _ fact404 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1163 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic31 _ _ fact37 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1164 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic31 _ _ fact39 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1165 : ¬(CompactSpace (sp31)) :=
  propLogic31 _ _ fact405 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1166 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic31 _ _ fact42 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1167 : ¬(PrespectralSpace (sp31)) :=
  propLogic31 _ _ fact406 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1168 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic31 _ _ fact45 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1169 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic31 _ _ fact407 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1170 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2487 : Nonempty (sp58) := condition438
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1171 : ¬(Finite (sp31)) :=
  propLogic31 _ _ fact409 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1172 : Countable (sp31) :=
  propLogic36 _ _ fact410 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1173 : ¬(FirstCountableTopology (sp31)) :=
  propLogic31 _ _ fact51 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1174 : ¬(SecondCountableTopology (sp31)) :=
  propLogic31 _ _ fact53 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1175 : BaireSpace (sp31) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1176 : T0Space (sp31) :=
  propLogic36 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1177 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic31 _ _ fact1112 («conditional_rule.open-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1178 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2505 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1179 : Nonempty (sp5) := by
  have h2506 : Nonempty TopologyByExample.PosetTwoZeros := condition1178
  let : Nonempty TopologyByExample.PosetTwoZeros := h2506
  have h2504 : Nonempty (sp5) := inferInstance
  exact h2504
private theorem fact1180 : ¬(T1Space (sp0)) :=
  have _h2507 : Nonempty (sp5) := condition1179
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp5)))
private theorem fact1181 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2510 : Nonempty (sp5) := condition1179
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp5)))
private theorem fact1182 : ¬(T2Space (sp0)) :=
  have _h2513 : Nonempty (sp5) := condition1179
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp5)))
private theorem fact1183 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic31 _ _ fact1117 («conditional_rule.open-extension-d-space» (X := (sp5)))
private theorem fact1184 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic31 _ _ fact1119 («conditional_rule.open-extension-well-filtered» (X := (sp5)))
private theorem fact1185 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic31 _ _ fact1121 («conditional_rule.open-extension-sober» (X := (sp5)))
private theorem fact1186 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic31 _ _ fact1123 («conditional_rule.open-extension-alexandrov» (X := (sp5)))
private theorem fact1187 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic36 _ _ fact1125 («conditional_rule.open-extension-scott» (X := (sp5)))
private theorem fact1188 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic31 _ _ fact1127 («conditional_rule.open-extension-b-space» (X := (sp5)))
private theorem fact1189 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic31 _ _ fact1129 («conditional_rule.open-extension-c-space» (X := (sp5)))
private theorem fact1190 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic31 _ _ fact1131 («conditional_rule.open-extension-core-compact» (X := (sp5)))
private theorem fact1191 : CompactSpace (sp0) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp5)))
private theorem fact1192 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic31 _ _ fact1135 («conditional_rule.open-extension-locally-compact» (X := (sp5)))
private theorem fact1193 : ¬(PrespectralSpace (sp0)) :=
  propLogic31 _ _ fact1137 («conditional_rule.open-extension-compact-open-basis» (X := (sp5)))
private theorem fact1194 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic31 _ _ fact1138 («conditional_rule.open-extension-coherent» (X := (sp5)))
private theorem fact1195 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic31 _ _ fact1139 («conditional_rule.open-extension-noetherian» (X := (sp5)))
private theorem fact1196 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2542 : Nonempty (sp5) := condition1179
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact1197 : ¬(Finite (sp0)) :=
  propLogic31 _ _ fact1141 («conditional_rule.open-extension-finite» (X := (sp5)))
private theorem fact1198 : Countable (sp0) :=
  propLogic36 _ _ fact1144 («conditional_rule.open-extension-countable» (X := (sp5)))
private theorem fact1199 : ¬(FirstCountableTopology (sp0)) :=
  propLogic31 _ _ fact1146 («conditional_rule.open-extension-first-countable» (X := (sp5)))
private theorem fact1200 : ¬(SecondCountableTopology (sp0)) :=
  propLogic31 _ _ fact1148 («conditional_rule.open-extension-second-countable» (X := (sp5)))
private theorem fact1201 : BaireSpace (sp0) :=
  propLogic36 _ _ fact1150 («conditional_rule.open-extension-baire» (X := (sp5)))
private theorem fact1202 : T0Space (sp0) :=
  propLogic36 _ _ fact1152 («conditional_rule.open-extension-t0» (X := (sp5)))
private theorem fact1203 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic14 _ _ fact437 («conditional_rule.closed-extension-t-d» (X := (sp36)))
private theorem fact1204 : ¬(T1Space (sp11)) :=
  propLogic13 _ _ fact1203 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1205 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic14 _ _ fact453 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1206 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic13 _ _ fact1205 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp11)))
private theorem fact1207 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp36)))
private theorem fact1208 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp36)) :=
  have _h2569 : Nonempty (sp58) := condition438
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp58)))
private theorem fact1209 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic12 _ _ fact1208 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp36)))
private theorem fact1210 : ¬(T2Space (sp11)) :=
  propLogic24 _ _ _ fact1207 fact1209 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1211 : TopologyByExample.DSpace (sp11) :=
  propLogic16 _ _ fact442 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1212 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic14 _ _ fact443 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1213 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic14 _ _ fact444 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1214 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic12 _ _ fact445 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1215 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic18 _ _ _ fact446 fact442 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1216 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic14 _ _ fact447 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1217 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic14 _ _ fact448 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1218 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic14 _ _ fact449 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1219 : CompactSpace (sp11) :=
  propLogic16 _ _ fact450 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1220 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic14 _ _ fact451 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1221 : ¬(PrespectralSpace (sp11)) :=
  propLogic14 _ _ fact452 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1222 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic14 _ _ fact454 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1223 : LocallyPathConnectedSpace (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp36)))
private theorem fact1224 : LocallyConnectedSpace (sp11) :=
  propLogic1 _ _ fact1223 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1225 : CountablyCompactSpace (sp36) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp58)))
private theorem fact1226 : CountablyCompactSpace (sp11) :=
  propLogic16 _ _ fact1225 («conditional_rule.closed-extension-countably-compact» (X := (sp36)))
private theorem fact1227 : ¬(FirstCountableTopology (sp11)) :=
  propLogic14 _ _ fact458 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1228 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic43 _ _ _ fact1226 fact1227 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact1229 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic43 _ _ _ fact1224 fact1228 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact1230 : ¬(Finite (sp11)) :=
  propLogic14 _ _ fact456 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1231 : Countable (sp11) :=
  propLogic16 _ _ fact457 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1232 : ¬(SecondCountableTopology (sp11)) :=
  propLogic14 _ _ fact459 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1233 : BaireSpace (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1234 : T0Space (sp11) :=
  propLogic16 _ _ fact461 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1235 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic31 _ _ fact462 («conditional_rule.closed-extension-t-d» (X := (sp70)))
private theorem fact1236 : ¬(T1Space (sp54)) :=
  have _h2624 : Nonempty (sp70) := condition512
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact1237 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2627 : Nonempty (sp70) := condition512
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact1238 : ¬(T2Space (sp54)) :=
  have _h2630 : Nonempty (sp70) := condition512
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact1239 : TopologyByExample.DSpace (sp54) :=
  propLogic36 _ _ fact466 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact1240 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic31 _ _ fact467 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact1241 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic31 _ _ fact468 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact1242 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic27 _ _ fact469 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact1243 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic39 _ _ _ fact470 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact1244 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic31 _ _ fact471 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact1245 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic31 _ _ fact472 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact1246 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic31 _ _ fact473 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact1247 : ¬(CompactSpace (sp54)) :=
  propLogic31 _ _ fact474 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact1248 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic31 _ _ fact475 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact1249 : ¬(PrespectralSpace (sp54)) :=
  propLogic31 _ _ fact476 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact1250 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic36 _ _ fact477 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact1251 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic31 _ _ fact478 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact1252 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2659 : Nonempty (sp70) := condition512
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1253 : ¬(Finite (sp54)) :=
  propLogic31 _ _ fact480 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact1254 : Countable (sp54) :=
  propLogic36 _ _ fact481 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact1255 : ¬(FirstCountableTopology (sp54)) :=
  propLogic31 _ _ fact482 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact1256 : ¬(SecondCountableTopology (sp54)) :=
  propLogic31 _ _ fact483 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact1257 : BaireSpace (sp54) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact1258 : T0Space (sp54) :=
  propLogic36 _ _ fact485 («conditional_rule.closed-extension-t0» (X := (sp70)))
private theorem fact1259 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
private theorem fact1260 : T2Space TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1259 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1261 : T1Space TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1260 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1262 : TopologyByExample.TDSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1261 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1263 : TopologyByExample.TDSpace (sp65) :=
  propLogic53 _ _ _ Shared01.fact27 fact1262 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1264 : T1Space (sp65) :=
  propLogic53 _ _ _ Shared01.fact23 fact1261 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1265 : TopologyByExample.KCSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1260 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1266 : TopologyByExample.KCSpace (sp65) :=
  propLogic53 _ _ _ Shared01.fact13 fact1265 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1267 : T2Space (sp65) :=
  propLogic53 _ _ _ Shared01.fact12 fact1260 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1268 : TopologyByExample.DSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1261 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1269 : TopologyByExample.DSpace (sp65) :=
  propLogic53 _ _ _ Shared01.fact24 fact1268 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1270 : TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1265 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1271 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic53 _ _ _ Shared01.fact29 fact1270 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1272 : TopologyByExample.SoberSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1260 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1273 : TopologyByExample.SoberSpace (sp65) :=
  propLogic53 _ _ _ Shared01.fact21 fact1272 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1274 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic28 _ _ _ Shared01.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1275 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic28 _ _ _ Shared01.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1276 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic28 _ _ _ Shared01.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1277 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic28 _ _ _ Shared01.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1278 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic28 _ _ _ Shared01.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1279 : ¬(CompactSpace (sp65)) :=
  propLogic28 _ _ _ Shared01.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1280 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic28 _ _ _ Shared01.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1281 : ¬(PrespectralSpace (sp65)) :=
  propLogic28 _ _ _ Shared01.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1282 : TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1265 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1283 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic53 _ _ _ Shared01.fact14 fact1282 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1284 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic28 _ _ _ Shared01.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1285 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
private theorem fact1286 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1285 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1287 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1286 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1288 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic13 _ _ fact1287 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1289 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic37 _ _ _ fact1288 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1290 : ¬(Finite (sp65)) :=
  propLogic28 _ _ _ Shared01.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1291 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
private theorem fact1292 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
private theorem fact1293 : Countable TopologyByExample.IrregularLattice :=
  propLogic41 _ _ _ fact1291 fact1292 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1294 : Countable (sp65) :=
  propLogic53 _ _ _ Shared01.fact3 fact1293 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1295 : ¬(FirstCountableTopology (sp65)) :=
  propLogic28 _ _ _ Shared01.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1296 : ¬(SecondCountableTopology (sp65)) :=
  propLogic28 _ _ _ Shared01.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1297 : BaireSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1292 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1298 : BaireSpace (sp65) :=
  propLogic53 _ _ _ Shared01.fact8 fact1297 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1299 : T0Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1292 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1300 : T0Space (sp65) :=
  propLogic53 _ _ _ Shared01.fact10 fact1299 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1301 : ¬(T1Space (sp27)) :=
  propLogic29 _ _ _ Shared00.fact68 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1302 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact53 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1303 : ¬(T2Space (sp27)) :=
  propLogic29 _ _ _ Shared00.fact69 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1304 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic34 _ _ _ Shared03.fact477 Shared00.fact41 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1305 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact56 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1306 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact71 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1307 : ¬(Finite (sp27)) :=
  propLogic29 _ _ _ Shared00.fact50 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp60)))
private theorem fact1308 : TopologyByExample.DSpace (sp60) :=
  propLogic16 _ _ Shared01.fact268 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1309 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic14 _ _ fact510 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1310 : ¬(T1Space (sp28)) :=
  propLogic13 _ _ fact1309 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp28)))
private theorem fact1311 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic14 _ _ fact517 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1312 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic2 _ _ fact1311 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp28)))
private theorem fact1313 : TopologyByExample.PathPreconnectedSpace (sp28) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp55)))
private theorem fact1314 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp55)) :=
  have _h2778 : Nonempty (sp70) := condition512
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp70)))
private theorem fact1315 : ¬(TopologyByExample.ArcConnectedSpace (sp28)) :=
  propLogic12 _ _ fact1314 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp55)))
private theorem fact1316 : ¬(T2Space (sp28)) :=
  propLogic24 _ _ _ fact1313 fact1315 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp28)))
private theorem fact1317 : TopologyByExample.DSpace (sp28) :=
  propLogic16 _ _ fact516 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1318 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic14 _ _ fact518 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1319 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic12 _ _ fact519 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1320 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic98 _ _ _ fact520 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1321 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic14 _ _ fact521 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1322 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic14 _ _ fact522 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1323 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic14 _ _ fact523 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1324 : CompactSpace (sp28) :=
  propLogic16 _ _ fact524 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1325 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic14 _ _ fact525 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1326 : ¬(PrespectralSpace (sp28)) :=
  propLogic14 _ _ fact526 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1327 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic16 _ _ fact527 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1328 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic14 _ _ fact528 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1329 : LocallyPathConnectedSpace (sp28) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp55)))
private theorem fact1330 : LocallyConnectedSpace (sp28) :=
  propLogic1 _ _ fact1329 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp28)))
private theorem fact1331 : CountablyCompactSpace (sp55) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp70)))
private theorem fact1332 : CountablyCompactSpace (sp28) :=
  propLogic16 _ _ fact1331 («conditional_rule.closed-extension-countably-compact» (X := (sp55)))
private theorem fact1333 : ¬(FirstCountableTopology (sp28)) :=
  propLogic14 _ _ fact532 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1334 : ¬(PerfectlyNormalSpace (sp28)) :=
  propLogic43 _ _ _ fact1332 fact1333 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp28)))
private theorem fact1335 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic43 _ _ _ fact1330 fact1334 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp28)))
private theorem fact1336 : ¬(Finite (sp28)) :=
  propLogic14 _ _ fact530 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1337 : Countable (sp28) :=
  propLogic16 _ _ fact531 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1338 : ¬(SecondCountableTopology (sp28)) :=
  propLogic14 _ _ fact533 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1339 : BaireSpace (sp28) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1340 : T0Space (sp28) :=
  propLogic16 _ _ fact535 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1341 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic31 _ _ fact1111 («conditional_rule.open-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1342 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2834 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2834
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1343 : Nonempty (sp27) := by
  have h2835 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1342
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2835
  have h2833 : Nonempty (sp27) := inferInstance
  exact h2833
private theorem fact1344 : ¬(T1Space (sp7)) :=
  have _h2836 : Nonempty (sp27) := condition1343
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact1345 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2839 : Nonempty (sp27) := condition1343
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact1346 : ¬(T2Space (sp7)) :=
  have _h2842 : Nonempty (sp27) := condition1343
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact1347 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic31 _ _ fact1116 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact1348 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic31 _ _ fact1118 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact1349 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic31 _ _ fact1120 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact1350 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic31 _ _ fact1122 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact1351 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic36 _ _ fact1124 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact1352 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic31 _ _ fact1126 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact1353 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic31 _ _ fact1128 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact1354 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic31 _ _ fact1130 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact1355 : CompactSpace (sp7) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact1356 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic31 _ _ fact1134 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact1357 : ¬(PrespectralSpace (sp7)) :=
  propLogic31 _ _ fact1136 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact1358 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic36 _ _ fact1304 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact1359 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic31 _ _ fact1305 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact1360 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2871 : Nonempty (sp27) := condition1343
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact1361 : ¬(Finite (sp7)) :=
  propLogic31 _ _ fact1307 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact1362 : Countable (sp7) :=
  propLogic36 _ _ fact1143 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact1363 : ¬(FirstCountableTopology (sp7)) :=
  propLogic31 _ _ fact1145 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact1364 : ¬(SecondCountableTopology (sp7)) :=
  propLogic31 _ _ fact1147 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact1365 : BaireSpace (sp7) :=
  propLogic36 _ _ fact1149 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact1366 : T0Space (sp7) :=
  propLogic36 _ _ fact1151 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact1367 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic14 _ _ fact561 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1368 : ¬(T1Space (sp41)) :=
  propLogic13 _ _ fact1367 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp41)))
private theorem fact1369 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic14 _ _ fact566 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1370 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic2 _ _ fact1369 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp41)))
private theorem fact1371 : TopologyByExample.PathPreconnectedSpace (sp41) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp64)))
private theorem fact1372 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp64)) :=
  have _h2898 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1373 : ¬(TopologyByExample.ArcConnectedSpace (sp41)) :=
  propLogic12 _ _ fact1372 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp64)))
private theorem fact1374 : ¬(T2Space (sp41)) :=
  propLogic24 _ _ _ fact1371 fact1373 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp41)))
private theorem fact1375 : TopologyByExample.DSpace (sp41) :=
  propLogic16 _ _ fact565 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1376 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic14 _ _ fact567 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1377 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic12 _ _ fact568 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1378 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic18 _ _ _ fact569 fact565 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1379 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic14 _ _ fact570 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1380 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic14 _ _ fact571 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1381 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic14 _ _ fact572 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1382 : CompactSpace (sp41) :=
  propLogic16 _ _ fact573 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1383 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic14 _ _ fact574 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1384 : ¬(PrespectralSpace (sp41)) :=
  propLogic14 _ _ fact575 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1385 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic16 _ _ fact576 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1386 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic14 _ _ fact577 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1387 : LocallyPathConnectedSpace (sp41) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp64)))
private theorem fact1388 : LocallyConnectedSpace (sp41) :=
  propLogic1 _ _ fact1387 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp41)))
private theorem fact1389 : CountablyCompactSpace (sp64) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1390 : CountablyCompactSpace (sp41) :=
  propLogic16 _ _ fact1389 («conditional_rule.closed-extension-countably-compact» (X := (sp64)))
private theorem fact1391 : ¬(FirstCountableTopology (sp41)) :=
  propLogic14 _ _ fact581 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1392 : ¬(PerfectlyNormalSpace (sp41)) :=
  propLogic43 _ _ _ fact1390 fact1391 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp41)))
private theorem fact1393 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic43 _ _ _ fact1388 fact1392 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp41)))
private theorem fact1394 : ¬(Finite (sp41)) :=
  propLogic14 _ _ fact579 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1395 : Countable (sp41) :=
  propLogic16 _ _ fact580 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1396 : ¬(SecondCountableTopology (sp41)) :=
  propLogic14 _ _ fact582 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1397 : BaireSpace (sp41) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1398 : T0Space (sp41) :=
  propLogic16 _ _ fact584 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1399 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic31 _ _ Shared00.fact555 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1400 : ¬(T1Space (sp19)) :=
  have _h2953 : Nonempty (sp47) := condition592
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1401 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2956 : Nonempty (sp47) := condition592
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1402 : ¬(T2Space (sp19)) :=
  have _h2959 : Nonempty (sp47) := condition592
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1403 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic31 _ _ Shared00.fact527 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1404 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic31 _ _ Shared00.fact564 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1405 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic31 _ _ Shared00.fact552 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1406 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic27 _ _ Shared00.fact488 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1407 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic39 _ _ _ Shared00.fact546 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1408 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic31 _ _ Shared00.fact497 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1409 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic31 _ _ Shared00.fact501 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1410 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic36 _ _ Shared00.fact519 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1411 : ¬(CompactSpace (sp19)) :=
  propLogic31 _ _ fact588 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1412 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic31 _ _ Shared00.fact540 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1413 : ¬(PrespectralSpace (sp19)) :=
  propLogic31 _ _ Shared00.fact510 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1414 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic31 _ _ Shared00.fact507 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1415 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic31 _ _ Shared00.fact543 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1416 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2988 : Nonempty (sp47) := condition592
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1417 : ¬(Finite (sp19)) :=
  propLogic31 _ _ Shared00.fact531 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1418 : ¬(Countable (sp19)) :=
  propLogic31 _ _ Shared00.fact524 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1419 : FirstCountableTopology (sp19) :=
  propLogic36 _ _ Shared00.fact537 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1420 : ¬(SecondCountableTopology (sp19)) :=
  propLogic31 _ _ Shared00.fact549 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1421 : BaireSpace (sp19) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1422 : T0Space (sp19) :=
  propLogic36 _ _ Shared00.fact561 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1423 : TopologyByExample.TDSpace (sp26) :=
  propLogic34 _ _ _ fact626 Shared00.fact937 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1424 : ¬(T1Space (sp26)) :=
  propLogic29 _ _ _ Shared00.fact940 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1425 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact928 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1426 : ¬(T2Space (sp26)) :=
  propLogic29 _ _ _ Shared00.fact941 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1427 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact924 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1428 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact942 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1429 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact935 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1430 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic33 _ _ _ fact636 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1431 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic33 _ _ _ fact638 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1432 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic33 _ _ _ fact644 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1433 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic33 _ _ _ fact643 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1434 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic33 _ _ _ fact648 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1435 : ¬(CompactSpace (sp26)) :=
  propLogic33 _ _ _ fact652 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1436 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic33 _ _ _ fact642 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1437 : ¬(PrespectralSpace (sp26)) :=
  propLogic33 _ _ _ fact655 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1438 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact922 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1439 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic33 _ _ _ fact660 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1440 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic33 _ _ _ fact663 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1441 : ¬(Finite (sp26)) :=
  propLogic33 _ _ _ fact667 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1442 : ¬(Countable (sp26)) :=
  propLogic33 _ _ _ fact670 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1443 : FirstCountableTopology (sp26) :=
  propLogic34 _ _ _ fact673 Shared00.fact927 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1444 : SecondCountableTopology (sp26) :=
  propLogic34 _ _ _ fact672 Shared00.fact931 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1445 : BaireSpace TopologyByExample.KTopology := TopologyByExample.KTopology.baireSpace
private theorem fact1446 : BaireSpace (sp26) :=
  propLogic34 _ _ _ fact1445 Shared00.fact921 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1447 : T0Space (sp26) :=
  propLogic34 _ _ _ fact677 Shared00.fact938 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1448 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic29 _ _ _ Shared00.fact1034 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1449 : ¬(T1Space (sp46)) :=
  propLogic29 _ _ _ Shared00.fact1037 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1450 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic29 _ _ _ Shared00.fact1025 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1451 : ¬(T2Space (sp46)) :=
  propLogic29 _ _ _ Shared00.fact1039 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1452 : TopologyByExample.DSpace (sp46) :=
  propLogic34 _ _ _ fact683 Shared00.fact1019 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1453 : TopologyByExample.WellFilteredSpace TopologyByExample.KTopology :=
  propLogic0 _ _ fact657 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1454 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic34 _ _ _ fact1453 Shared00.fact1040 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1455 : TopologyByExample.SoberSpace (sp46) :=
  propLogic34 _ _ _ fact647 Shared00.fact1033 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1456 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic33 _ _ _ fact636 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1457 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic33 _ _ _ fact638 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1458 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic33 _ _ _ fact644 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1459 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic33 _ _ _ fact643 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1460 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic33 _ _ _ fact648 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1461 : ¬(CompactSpace (sp46)) :=
  propLogic33 _ _ _ fact652 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1462 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic33 _ _ _ fact642 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1463 : ¬(PrespectralSpace (sp46)) :=
  propLogic33 _ _ _ fact655 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1464 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic29 _ _ _ Shared00.fact1006 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1465 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic33 _ _ _ fact660 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1466 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic33 _ _ _ fact663 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1467 : ¬(Finite (sp46)) :=
  propLogic33 _ _ _ fact667 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1468 : ¬(Countable (sp46)) :=
  propLogic33 _ _ _ fact670 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1469 : FirstCountableTopology (sp46) :=
  propLogic34 _ _ _ fact673 Shared00.fact1023 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1470 : SecondCountableTopology (sp46) :=
  propLogic34 _ _ _ fact672 Shared00.fact1031 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1471 : BaireSpace (sp46) :=
  propLogic34 _ _ _ fact1445 Shared00.fact1001 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1472 : T0Space (sp46) :=
  propLogic34 _ _ _ fact677 Shared00.fact1035 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1473 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic31 _ _ Shared03.fact963 («conditional_rule.closed-extension-t-d» (X := (sp62)))
private theorem fact1474 : ¬(T1Space (sp39)) :=
  have _h3103 : Nonempty (sp62) := condition600
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp62)))
private theorem fact1475 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h3106 : Nonempty (sp62) := condition600
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp62)))
private theorem fact1476 : ¬(T2Space (sp39)) :=
  have _h3109 : Nonempty (sp62) := condition600
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp62)))
private theorem fact1477 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic31 _ _ Shared03.fact952 («conditional_rule.closed-extension-d-space» (X := (sp62)))
private theorem fact1478 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic31 _ _ Shared03.fact969 («conditional_rule.closed-extension-well-filtered» (X := (sp62)))
private theorem fact1479 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic31 _ _ Shared03.fact961 («conditional_rule.closed-extension-sober» (X := (sp62)))
private theorem fact1480 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic27 _ _ fact93 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp62)))
private theorem fact1481 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic39 _ _ _ fact95 («conditional_rule.closed-extension-scott» (X := (sp62)))
private theorem fact1482 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic31 _ _ fact97 («conditional_rule.closed-extension-b-space» (X := (sp62)))
private theorem fact1483 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic31 _ _ fact99 («conditional_rule.closed-extension-c-space» (X := (sp62)))
private theorem fact1484 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic36 _ _ Shared03.fact950 («conditional_rule.closed-extension-core-compact» (X := (sp62)))
private theorem fact1485 : ¬(CompactSpace (sp39)) :=
  propLogic31 _ _ fact102 («conditional_rule.closed-extension-compact» (X := (sp62)))
private theorem fact1486 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic31 _ _ Shared03.fact959 («conditional_rule.closed-extension-locally-compact» (X := (sp62)))
private theorem fact1487 : ¬(PrespectralSpace (sp39)) :=
  propLogic31 _ _ fact105 («conditional_rule.closed-extension-compact-open-basis» (X := (sp62)))
private theorem fact1488 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic31 _ _ Shared03.fact946 («conditional_rule.closed-extension-coherent» (X := (sp62)))
private theorem fact1489 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic31 _ _ fact108 («conditional_rule.closed-extension-noetherian» (X := (sp62)))
private theorem fact1490 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h3138 : Nonempty (sp62) := condition600
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact1491 : ¬(Finite (sp39)) :=
  propLogic31 _ _ fact112 («conditional_rule.closed-extension-finite» (X := (sp62)))
private theorem fact1492 : ¬(Countable (sp39)) :=
  propLogic31 _ _ fact114 («conditional_rule.closed-extension-countable» (X := (sp62)))
private theorem fact1493 : FirstCountableTopology (sp39) :=
  propLogic36 _ _ Shared03.fact957 («conditional_rule.closed-extension-first-countable» (X := (sp62)))
private theorem fact1494 : SecondCountableTopology (sp39) :=
  propLogic36 _ _ fact598 («conditional_rule.closed-extension-second-countable» (X := (sp62)))
private theorem fact1495 : BaireSpace (sp39) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp62)))
private theorem fact1496 : T0Space (sp39) :=
  propLogic36 _ _ Shared03.fact967 («conditional_rule.closed-extension-t0» (X := (sp62)))
private theorem fact1497 : TopologyByExample.TDSpace (sp6) :=
  propLogic36 _ _ fact1423 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1498 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h3158 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h3158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1499 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h3157 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1342
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3157
  have h3159 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1498
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3159
  have h3156 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h3156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1500 : Nonempty (sp26) := by
  have h3160 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1499
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h3160
  have h3155 : Nonempty (sp26) := inferInstance
  exact h3155
private theorem fact1501 : ¬(T1Space (sp6)) :=
  have _h3161 : Nonempty (sp26) := condition1500
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact1502 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h3164 : Nonempty (sp26) := condition1500
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact1503 : ¬(T2Space (sp6)) :=
  have _h3167 : Nonempty (sp26) := condition1500
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact1504 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic31 _ _ fact1427 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact1505 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic31 _ _ fact1428 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact1506 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic31 _ _ fact1429 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact1507 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic31 _ _ fact1430 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact1508 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic31 _ _ fact1431 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact1509 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic31 _ _ fact1432 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact1510 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic31 _ _ fact1433 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact1511 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic31 _ _ fact1434 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact1512 : CompactSpace (sp6) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact1513 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic31 _ _ fact1436 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact1514 : ¬(PrespectralSpace (sp6)) :=
  propLogic31 _ _ fact1437 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact1515 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic31 _ _ fact1438 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact1516 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic31 _ _ fact1439 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact1517 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h3196 : Nonempty (sp26) := condition1500
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact1518 : ¬(Finite (sp6)) :=
  propLogic31 _ _ fact1441 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact1519 : ¬(Countable (sp6)) :=
  propLogic31 _ _ fact1442 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact1520 : FirstCountableTopology (sp6) :=
  propLogic36 _ _ fact1443 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact1521 : SecondCountableTopology (sp6) :=
  propLogic36 _ _ fact1444 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact1522 : BaireSpace (sp6) :=
  propLogic36 _ _ fact1446 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact1523 : T0Space (sp6) :=
  propLogic36 _ _ fact1447 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact1524 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic31 _ _ fact1448 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1525 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h3215 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h3215
  have h3216 : Nonempty TopologyByExample.NatTopScottSpace := condition780
  let : Nonempty TopologyByExample.NatTopScottSpace := h3216
  have h3214 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1526 : Nonempty (sp46) := by
  have h3217 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1525
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h3217
  have h3213 : Nonempty (sp46) := inferInstance
  exact h3213
private theorem fact1527 : ¬(T1Space (sp21)) :=
  have _h3218 : Nonempty (sp46) := condition1526
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact1528 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h3221 : Nonempty (sp46) := condition1526
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact1529 : ¬(T2Space (sp21)) :=
  have _h3224 : Nonempty (sp46) := condition1526
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact1530 : TopologyByExample.DSpace (sp21) :=
  propLogic36 _ _ fact1452 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact1531 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic36 _ _ fact1454 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact1532 : TopologyByExample.SoberSpace (sp21) :=
  propLogic36 _ _ fact1455 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact1533 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic31 _ _ fact1456 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact1534 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic31 _ _ fact1457 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact1535 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic31 _ _ fact1458 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact1536 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic31 _ _ fact1459 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact1537 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic31 _ _ fact1460 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact1538 : CompactSpace (sp21) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact1539 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic31 _ _ fact1462 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact1540 : ¬(PrespectralSpace (sp21)) :=
  propLogic31 _ _ fact1463 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact1541 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic31 _ _ fact1464 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact1542 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic31 _ _ fact1465 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact1543 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h3253 : Nonempty (sp46) := condition1526
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1544 : ¬(Finite (sp21)) :=
  propLogic31 _ _ fact1467 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact1545 : ¬(Countable (sp21)) :=
  propLogic31 _ _ fact1468 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact1546 : FirstCountableTopology (sp21) :=
  propLogic36 _ _ fact1469 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact1547 : SecondCountableTopology (sp21) :=
  propLogic36 _ _ fact1470 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact1548 : BaireSpace (sp21) :=
  propLogic36 _ _ fact1471 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact1549 : T0Space (sp21) :=
  propLogic36 _ _ fact1472 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact1550 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic14 _ _ fact599 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact1551 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic14 _ _ fact604 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1552 : ¬(T1Space (sp15)) :=
  propLogic13 _ _ fact1551 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp15)))
private theorem fact1553 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic14 _ _ fact615 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1554 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic13 _ _ fact1553 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp15)))
private theorem fact1555 : TopologyByExample.PathPreconnectedSpace (sp15) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp43)))
private theorem fact1556 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp43)) :=
  have _h3282 : Nonempty (sp62) := condition600
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp62)))
private theorem fact1557 : ¬(TopologyByExample.ArcConnectedSpace (sp15)) :=
  propLogic12 _ _ fact1556 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp43)))
private theorem fact1558 : ¬(T2Space (sp15)) :=
  propLogic24 _ _ _ fact1555 fact1557 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp15)))
private theorem fact1559 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic14 _ _ fact605 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1560 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic14 _ _ fact606 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1561 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic12 _ _ fact607 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1562 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic98 _ _ _ fact608 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1563 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic14 _ _ fact609 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1564 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic14 _ _ fact610 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1565 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic16 _ _ fact611 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1566 : CompactSpace (sp15) :=
  propLogic16 _ _ fact612 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1567 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic14 _ _ fact613 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1568 : ¬(PrespectralSpace (sp15)) :=
  propLogic14 _ _ fact614 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1569 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic14 _ _ fact616 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1570 : PreconnectedSpace (sp15) :=
  propLogic1 _ _ fact1555 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp15)))
private theorem fact1571 : ¬(IndiscreteTopology (sp15)) :=
  propLogic2 _ _ fact1569 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp15)))
private theorem fact1572 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic43 _ _ _ fact1570 fact1571 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp15)))
private theorem fact1573 : ¬(Finite (sp15)) :=
  propLogic14 _ _ fact618 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1574 : ¬(Countable (sp15)) :=
  propLogic14 _ _ fact619 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1575 : FirstCountableTopology (sp15) :=
  propLogic16 _ _ fact620 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1576 : SecondCountableTopology (sp15) :=
  propLogic16 _ _ fact621 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1577 : BaireSpace (sp15) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1578 : T0Space (sp15) :=
  propLogic16 _ _ fact623 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1579 : TopologyByExample.TDSpace (sp61) :=
  propLogic53 _ _ _ fact626 Shared03.fact492 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1580 : ¬(T1Space (sp61)) :=
  propLogic37 _ _ _ Shared03.fact493 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1581 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic37 _ _ _ Shared03.fact486 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1582 : ¬(T2Space (sp61)) :=
  propLogic37 _ _ _ Shared03.fact494 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1583 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic37 _ _ _ Shared03.fact483 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1584 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic37 _ _ _ Shared03.fact490 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1585 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic37 _ _ _ Shared03.fact491 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1586 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic28 _ _ _ fact636 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1587 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic28 _ _ _ fact638 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1588 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic28 _ _ _ fact644 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1589 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic28 _ _ _ fact643 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1590 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic28 _ _ _ fact648 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1591 : ¬(CompactSpace (sp61)) :=
  propLogic28 _ _ _ fact652 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1592 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic28 _ _ _ fact642 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1593 : ¬(PrespectralSpace (sp61)) :=
  propLogic28 _ _ _ fact655 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1594 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic53 _ _ _ fact658 Shared03.fact477 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1595 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic28 _ _ _ fact660 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1596 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic28 _ _ _ fact663 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1597 : ¬(Finite (sp61)) :=
  propLogic28 _ _ _ fact667 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1598 : ¬(Countable (sp61)) :=
  propLogic28 _ _ _ fact670 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1599 : FirstCountableTopology (sp61) :=
  propLogic53 _ _ _ fact673 Shared03.fact485 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1600 : SecondCountableTopology (sp61) :=
  propLogic53 _ _ _ fact672 Shared03.fact488 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1601 : BaireSpace (sp61) :=
  propLogic53 _ _ _ fact1445 Shared03.fact474 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1602 : T0Space (sp61) :=
  propLogic53 _ _ _ fact677 Shared03.fact489 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1603 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic31 _ _ fact679 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1604 : ¬(T1Space (sp23)) :=
  have _h3377 : Nonempty (sp50) := condition782
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1605 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h3380 : Nonempty (sp50) := condition782
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1606 : ¬(T2Space (sp23)) :=
  have _h3383 : Nonempty (sp50) := condition782
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1607 : TopologyByExample.DSpace (sp23) :=
  propLogic36 _ _ fact684 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1608 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic31 _ _ fact685 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1609 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic31 _ _ fact686 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1610 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic27 _ _ fact687 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1611 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic39 _ _ _ fact688 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1612 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic31 _ _ fact689 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1613 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic31 _ _ fact690 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1614 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic31 _ _ fact691 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1615 : ¬(CompactSpace (sp23)) :=
  propLogic31 _ _ fact692 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1616 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic31 _ _ fact693 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1617 : ¬(PrespectralSpace (sp23)) :=
  propLogic31 _ _ fact694 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1618 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic36 _ _ fact695 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1619 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic31 _ _ fact696 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1620 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h3412 : Nonempty (sp50) := condition782
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1621 : ¬(Finite (sp23)) :=
  propLogic31 _ _ fact698 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1622 : ¬(Countable (sp23)) :=
  propLogic31 _ _ fact699 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1623 : FirstCountableTopology (sp23) :=
  propLogic36 _ _ fact700 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1624 : SecondCountableTopology (sp23) :=
  propLogic36 _ _ fact701 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1625 : BaireSpace (sp23) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1626 : T0Space (sp23) :=
  propLogic36 _ _ fact703 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1627 : TopologyByExample.TDSpace (sp51) :=
  propLogic36 _ _ fact728 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1628 : ¬(T1Space (sp51)) :=
  have _h3429 : Nonempty (sp69) := condition807
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1629 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h3432 : Nonempty (sp69) := condition807
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1630 : ¬(T2Space (sp51)) :=
  have _h3435 : Nonempty (sp69) := condition807
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1631 : TopologyByExample.DSpace (sp51) :=
  propLogic36 _ _ fact732 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1632 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic31 _ _ fact733 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1633 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic31 _ _ fact734 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1634 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic27 _ _ fact735 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1635 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic39 _ _ _ fact736 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1636 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic31 _ _ fact737 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1637 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic31 _ _ fact738 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1638 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic31 _ _ fact739 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1639 : ¬(CompactSpace (sp51)) :=
  propLogic31 _ _ fact740 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1640 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic31 _ _ fact741 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1641 : ¬(PrespectralSpace (sp51)) :=
  propLogic31 _ _ fact742 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1642 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic36 _ _ fact743 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1643 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic31 _ _ fact744 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1644 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h3464 : Nonempty (sp69) := condition807
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1645 : ¬(Finite (sp51)) :=
  propLogic31 _ _ fact746 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1646 : ¬(Countable (sp51)) :=
  propLogic31 _ _ fact747 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1647 : FirstCountableTopology (sp51) :=
  propLogic36 _ _ fact748 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1648 : SecondCountableTopology (sp51) :=
  propLogic36 _ _ fact749 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1649 : BaireSpace (sp51) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1650 : T0Space (sp51) :=
  propLogic36 _ _ fact751 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1651 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic37 _ _ _ Shared03.fact214 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1652 : ¬(T1Space (sp66)) :=
  propLogic37 _ _ _ Shared03.fact734 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1653 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic37 _ _ _ Shared03.fact893 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1654 : ¬(T2Space (sp66)) :=
  propLogic37 _ _ _ Shared03.fact905 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1655 : TopologyByExample.DSpace (sp66) :=
  propLogic53 _ _ _ fact683 Shared03.fact712 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1656 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic53 _ _ _ fact1453 Shared03.fact879 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1657 : TopologyByExample.SoberSpace (sp66) :=
  propLogic53 _ _ _ fact647 Shared03.fact878 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1658 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic28 _ _ _ fact636 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1659 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic28 _ _ _ fact638 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1660 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic28 _ _ _ fact644 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1661 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic28 _ _ _ fact643 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1662 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic28 _ _ _ fact648 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1663 : ¬(CompactSpace (sp66)) :=
  propLogic28 _ _ _ fact652 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1664 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic28 _ _ _ fact642 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1665 : ¬(PrespectralSpace (sp66)) :=
  propLogic28 _ _ _ fact655 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1666 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic53 _ _ _ fact658 Shared03.fact240 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1667 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic28 _ _ _ fact660 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1668 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic28 _ _ _ fact663 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1669 : ¬(Finite (sp66)) :=
  propLogic28 _ _ _ fact667 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1670 : ¬(Countable (sp66)) :=
  propLogic28 _ _ _ fact670 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1671 : FirstCountableTopology (sp66) :=
  propLogic53 _ _ _ fact673 Shared03.fact721 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1672 : SecondCountableTopology (sp66) :=
  propLogic53 _ _ _ fact672 Shared03.fact720 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1673 : BaireSpace (sp66) :=
  propLogic53 _ _ _ fact1445 Shared02.fact217 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1674 : T0Space (sp66) :=
  propLogic53 _ _ _ fact677 Shared03.fact218 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1675 : TopologyByExample.TDSpace (sp42) :=
  propLogic36 _ _ fact1579 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1676 : Nonempty (sp61) := by
  have h3530 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1342
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3530
  have h3529 : Nonempty (sp61) := inferInstance
  exact h3529
private theorem fact1677 : ¬(T1Space (sp42)) :=
  have _h3531 : Nonempty (sp61) := condition1676
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact1678 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h3534 : Nonempty (sp61) := condition1676
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact1679 : ¬(T2Space (sp42)) :=
  have _h3537 : Nonempty (sp61) := condition1676
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact1680 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic31 _ _ fact1583 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact1681 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic31 _ _ fact1584 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact1682 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic31 _ _ fact1585 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact1683 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic31 _ _ fact1586 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact1684 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic31 _ _ fact1587 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact1685 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic31 _ _ fact1588 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact1686 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic31 _ _ fact1589 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact1687 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic31 _ _ fact1590 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact1688 : CompactSpace (sp42) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact1689 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic31 _ _ fact1592 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact1690 : ¬(PrespectralSpace (sp42)) :=
  propLogic31 _ _ fact1593 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact1691 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic36 _ _ fact1594 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact1692 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic31 _ _ fact1595 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact1693 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h3566 : Nonempty (sp61) := condition1676
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1694 : ¬(Finite (sp42)) :=
  propLogic31 _ _ fact1597 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact1695 : ¬(Countable (sp42)) :=
  propLogic31 _ _ fact1598 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact1696 : FirstCountableTopology (sp42) :=
  propLogic36 _ _ fact1599 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact1697 : SecondCountableTopology (sp42) :=
  propLogic36 _ _ fact1600 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact1698 : BaireSpace (sp42) :=
  propLogic36 _ _ fact1601 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact1699 : T0Space (sp42) :=
  propLogic36 _ _ fact1602 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact1700 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic14 _ _ fact778 («conditional_rule.closed-extension-t-d» (X := (sp24)))
private theorem fact1701 : ¬(T1Space (sp4)) :=
  propLogic13 _ _ fact1700 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1702 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic14 _ _ fact787 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact1703 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic2 _ _ fact1702 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp4)))
private theorem fact1704 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp24)))
private theorem fact1705 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp24)) :=
  have _h3593 : Nonempty (sp50) := condition782
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp50)))
private theorem fact1706 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic12 _ _ fact1705 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp24)))
private theorem fact1707 : ¬(T2Space (sp4)) :=
  propLogic24 _ _ _ fact1704 fact1706 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1708 : TopologyByExample.DSpace (sp4) :=
  propLogic16 _ _ fact786 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact1709 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic14 _ _ fact788 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact1710 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic12 _ _ fact789 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact1711 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic98 _ _ _ fact790 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact1712 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic14 _ _ fact791 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact1713 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic14 _ _ fact792 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact1714 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic14 _ _ fact793 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact1715 : CompactSpace (sp4) :=
  propLogic16 _ _ fact794 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact1716 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic14 _ _ fact795 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact1717 : ¬(PrespectralSpace (sp4)) :=
  propLogic14 _ _ fact796 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact1718 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic16 _ _ fact797 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact1719 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic14 _ _ fact798 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact1720 : PreconnectedSpace (sp4) :=
  propLogic1 _ _ fact1704 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1721 : ¬(IndiscreteTopology (sp4)) :=
  propLogic2 _ _ fact1719 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp4)))
private theorem fact1722 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic43 _ _ _ fact1720 fact1721 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1723 : ¬(Finite (sp4)) :=
  propLogic14 _ _ fact800 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact1724 : ¬(Countable (sp4)) :=
  propLogic14 _ _ fact801 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact1725 : FirstCountableTopology (sp4) :=
  propLogic16 _ _ fact802 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact1726 : SecondCountableTopology (sp4) :=
  propLogic16 _ _ fact803 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact1727 : BaireSpace (sp4) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact1728 : T0Space (sp4) :=
  propLogic16 _ _ fact805 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact1729 : TopologyByExample.TDSpace (sp25) :=
  propLogic16 _ _ fact806 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact1730 : TopologyByExample.PathPreconnectedSpace (sp25) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp53)))
private theorem fact1731 : PreconnectedSpace (sp25) :=
  propLogic1 _ _ fact1730 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp25)))
private theorem fact1732 : TopologyByExample.HasIsolatedPoint (sp25) :=
  propLogic15 _ («conditional_rule.closed-extension-isolated-point» (X := (sp53)))
private theorem fact1733 : PreconnectedSpace (sp53) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (sp69)))
private theorem fact1734 : ¬(TotallyDisconnectedSpace (sp69)) :=
  propLogic29 _ _ _ Shared02.fact113 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1735 : ¬(TopologyByExample.HasDispersionPoint (sp53)) :=
  propLogic115 _ _ fact1734 («conditional_rule.open-extension-dispersion-point» (X := (sp69)))
private theorem fact1736 : ¬(CompletelyNormalSpace (sp69)) :=
  propLogic29 _ _ _ Shared02.fact98 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1737 : ¬(CompletelyNormalSpace (sp53)) :=
  propLogic31 _ _ fact1736 («conditional_rule.open-extension-completely-normal» (X := (sp69)))
private theorem fact1738 : ¬(TopologyByExample.BiconnectedSpace (sp53)) :=
  propLogic117 _ _ _ _ fact808 fact1735 fact1737 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp53)) (h1 := h1) (h3 := h3))
private theorem fact1739 : ¬(TopologyByExample.BiconnectedSpace (sp25)) :=
  propLogic77 _ _ _ fact1733 fact1738 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp53)))
private theorem fact1740 : ¬(Subsingleton (sp25)) :=
  propLogic13 _ _ fact1739 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp25)))
private theorem fact1741 : ¬(T1Space (sp25)) :=
  propLogic67 _ _ _ _ fact1731 fact1732 fact1740 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp25)))
private theorem fact1742 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic14 _ _ fact812 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1743 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic2 _ _ fact1742 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp25)))
private theorem fact1744 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp53)) :=
  have _h3672 : Nonempty (sp69) := condition807
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp69)))
private theorem fact1745 : ¬(TopologyByExample.ArcConnectedSpace (sp25)) :=
  propLogic12 _ _ fact1744 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp53)))
private theorem fact1746 : ¬(T2Space (sp25)) :=
  propLogic24 _ _ _ fact1730 fact1745 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp25)))
private theorem fact1747 : TopologyByExample.DSpace (sp25) :=
  propLogic16 _ _ fact811 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1748 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic14 _ _ fact813 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1749 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic12 _ _ fact814 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1750 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic98 _ _ _ fact815 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1751 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic14 _ _ fact816 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1752 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic14 _ _ fact817 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1753 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic14 _ _ fact818 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1754 : CompactSpace (sp25) :=
  propLogic16 _ _ fact819 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1755 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic14 _ _ fact820 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1756 : ¬(PrespectralSpace (sp25)) :=
  propLogic14 _ _ fact821 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1757 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic16 _ _ fact822 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1758 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic14 _ _ fact823 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1759 : ¬(IndiscreteTopology (sp25)) :=
  propLogic2 _ _ fact1758 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp25)))
private theorem fact1760 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic43 _ _ _ fact1731 fact1759 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp25)))
private theorem fact1761 : ¬(Finite (sp25)) :=
  propLogic14 _ _ fact825 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1762 : ¬(Countable (sp25)) :=
  propLogic14 _ _ fact826 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1763 : FirstCountableTopology (sp25) :=
  propLogic16 _ _ fact827 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1764 : SecondCountableTopology (sp25) :=
  propLogic16 _ _ fact828 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1765 : BaireSpace (sp25) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1766 : T0Space (sp25) :=
  propLogic16 _ _ fact830 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1767 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic31 _ _ fact1651 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1768 : Nonempty (sp66) := by
  have h3720 : Nonempty TopologyByExample.NatTopScottSpace := condition780
  let : Nonempty TopologyByExample.NatTopScottSpace := h3720
  have h3719 : Nonempty (sp66) := inferInstance
  exact h3719
private theorem fact1769 : ¬(T1Space (sp48)) :=
  have _h3721 : Nonempty (sp66) := condition1768
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact1770 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h3724 : Nonempty (sp66) := condition1768
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact1771 : ¬(T2Space (sp48)) :=
  have _h3727 : Nonempty (sp66) := condition1768
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact1772 : TopologyByExample.DSpace (sp48) :=
  propLogic36 _ _ fact1655 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact1773 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic36 _ _ fact1656 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact1774 : TopologyByExample.SoberSpace (sp48) :=
  propLogic36 _ _ fact1657 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact1775 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic31 _ _ fact1658 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact1776 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic31 _ _ fact1659 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact1777 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic31 _ _ fact1660 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact1778 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic31 _ _ fact1661 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact1779 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic31 _ _ fact1662 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact1780 : CompactSpace (sp48) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact1781 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic31 _ _ fact1664 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact1782 : ¬(PrespectralSpace (sp48)) :=
  propLogic31 _ _ fact1665 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact1783 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic36 _ _ fact1666 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact1784 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic31 _ _ fact1667 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact1785 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h3756 : Nonempty (sp66) := condition1768
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1786 : ¬(Finite (sp48)) :=
  propLogic31 _ _ fact1669 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact1787 : ¬(Countable (sp48)) :=
  propLogic31 _ _ fact1670 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact1788 : FirstCountableTopology (sp48) :=
  propLogic36 _ _ fact1671 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact1789 : SecondCountableTopology (sp48) :=
  propLogic36 _ _ fact1672 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact1790 : BaireSpace (sp48) :=
  propLogic36 _ _ fact1673 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact1791 : T0Space (sp48) :=
  propLogic36 _ _ fact1674 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact1792 : TopologyByExample.TDSpace (sp68) :=
  propLogic36 _ _ fact626 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact1793 : TopologyByExample.UltraconnectedSpace (sp68) :=
  propLogic15 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.KTopology)))
private theorem fact1794 : ¬(LocallyPathConnectedSpace (sp68)) :=
  propLogic31 _ _ fact635 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1795 : ¬(IndiscreteTopology (sp68)) :=
  propLogic2 _ _ fact1794 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp68)))
private theorem fact1796 : ¬(R0Space (sp68)) :=
  propLogic7 _ _ _ fact1793 fact1795 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (sp68)))
private theorem fact1797 : ¬(T1Space (sp68)) :=
  propLogic13 _ _ fact1796 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp68)))
private theorem fact1798 : FirstCountableTopology (sp68) :=
  propLogic36 _ _ fact673 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1799 : WeaklyLocallyCompactSpace (sp68) :=
  propLogic15 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1800 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact1801 : ¬(TopologyByExample.SemiregularSpace (sp68)) :=
  propLogic27 _ _ fact1800 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact1802 : ¬(RegularSpace (sp68)) :=
  propLogic2 _ _ fact1801 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp68)))
private theorem fact1803 : ¬(T2Space (sp68)) :=
  propLogic96 _ _ _ fact1799 fact1802 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp68)))
private theorem fact1804 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp68)) :=
  propLogic43 _ _ _ fact1798 fact1803 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp68)))
private theorem fact1805 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic2 _ _ fact1804 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp68)))
private theorem fact1806 : TopologyByExample.DSpace (sp68) :=
  propLogic36 _ _ fact683 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact1807 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic36 _ _ fact1453 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1808 : TopologyByExample.SoberSpace (sp68) :=
  propLogic36 _ _ fact647 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact1809 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic31 _ _ fact636 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact1810 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic31 _ _ fact638 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact1811 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic31 _ _ fact644 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact1812 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic31 _ _ fact643 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact1813 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic31 _ _ fact648 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1814 : CompactSpace (sp68) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1815 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic31 _ _ fact642 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1816 : ¬(PrespectralSpace (sp68)) :=
  propLogic31 _ _ fact655 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact1817 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic36 _ _ fact658 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact1818 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic31 _ _ fact660 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact1819 : PreconnectedSpace (sp68) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1820 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic43 _ _ _ fact1819 fact1795 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp68)))
private theorem fact1821 : ¬(Finite (sp68)) :=
  propLogic31 _ _ fact667 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact1822 : ¬(Countable (sp68)) :=
  propLogic31 _ _ fact670 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1823 : SecondCountableTopology (sp68) :=
  propLogic36 _ _ fact672 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1824 : BaireSpace (sp68) :=
  propLogic36 _ _ fact1445 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact1825 : T0Space (sp68) :=
  propLogic36 _ _ fact677 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact1826 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1291 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1827 : ¬(TopologyByExample.PSpace TopologyByExample.IrregularLattice) :=
  propLogic119 _ _ _ _ fact1260 fact1826 fact1286 (fun _ _ _ ↦ «conditional_rule.p-space-lindelof-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1828 : ¬(AlexandrovDiscrete TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1827 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1829 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ _ fact1262 fact1828 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1830 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic45 _ _ _ fact1260 fact1286 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1831 : ¬(LocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1830 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1832 : ¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1831 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1833 : ¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1832 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1834 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic25 _ _ _ fact1272 fact1831 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1835 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
private theorem fact1836 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1835 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1837 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1836 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1838 : ¬(PrespectralSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1831 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1839 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice) :=
  propLogic13 _ _ fact1837 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1840 : ¬(Finite TopologyByExample.IrregularLattice) :=
  propLogic13 _ _ fact1837 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1841 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1291 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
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
theorem witness181 : (¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T1Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T2Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(Finite TopologyByExample.JohnstoneDcpoSpace)) ∧ (Countable TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace)) := ⟨Shared01.fact275, Shared01.fact277, Shared01.fact271, Shared01.fact278, Shared01.fact268, Shared01.fact270, Shared01.fact274, Shared01.fact257, Shared01.fact273, Shared01.fact261, Shared01.fact260, Shared01.fact265, Shared01.fact264, Shared01.fact266, Shared01.fact267, Shared01.fact263, Shared01.fact272, Shared01.fact280, Shared01.fact269, Shared01.fact258, Shared01.fact256, Shared01.fact259, Shared01.fact262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow (TopologyByExample.JohnstoneDcpoSpace) = (fun i ↦ (557328 : Nat).testBit i.val) :=
  Core.mk_realises 557328 (dec_false Shared01.fact275) (dec_false Shared01.fact277) (dec_false Shared01.fact271) (dec_false Shared01.fact278) (dec_true Shared01.fact268) (dec_false Shared01.fact270) (dec_false Shared01.fact274) (dec_false Shared01.fact257) (dec_true Shared01.fact273) (dec_false Shared01.fact261) (dec_false Shared01.fact260) (dec_false Shared01.fact265) (dec_false Shared01.fact264) (dec_false Shared01.fact266) (dec_false Shared01.fact267) (dec_true Shared01.fact263) (dec_false Shared01.fact272) (dec_false Shared01.fact280) (dec_false Shared01.fact269) (dec_true Shared01.fact258) (dec_false Shared01.fact256) (dec_false Shared01.fact259) (dec_false Shared01.fact262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JohnstoneDcpoSpace), inferInstance, Shared01.fact276, realises181⟩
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
theorem witness219 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨Shared00.fact555, fact585, fact586, fact587, Shared00.fact527, Shared00.fact564, Shared00.fact552, Shared00.fact488, Shared00.fact546, Shared00.fact497, Shared00.fact501, Shared00.fact519, fact588, Shared00.fact540, Shared00.fact510, Shared00.fact507, Shared00.fact543, fact589, Shared00.fact531, Shared00.fact524, Shared00.fact537, Shared00.fact549, fact590⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises219 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  Core.mk_realises 1050624 (dec_false Shared00.fact555) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false Shared00.fact527) (dec_false Shared00.fact564) (dec_false Shared00.fact552) (dec_false Shared00.fact488) (dec_false Shared00.fact546) (dec_false Shared00.fact497) (dec_false Shared00.fact501) (dec_true Shared00.fact519) (dec_false fact588) (dec_false Shared00.fact540) (dec_false Shared00.fact510) (dec_false Shared00.fact507) (dec_false Shared00.fact543) (dec_false fact589) (dec_false Shared00.fact531) (dec_false Shared00.fact524) (dec_true Shared00.fact537) (dec_false Shared00.fact549) (dec_false fact590)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, Shared00.fact561, realises219⟩
-- 00000000000110000000100: open-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness226 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨Shared00.fact556, fact593, fact594, fact595, Shared00.fact528, Shared00.fact565, Shared00.fact553, Shared00.fact489, Shared00.fact547, Shared00.fact498, Shared00.fact502, Shared00.fact520, Shared00.fact509, Shared00.fact541, Shared00.fact511, Shared00.fact508, Shared00.fact544, fact596, Shared00.fact532, Shared00.fact525, Shared00.fact538, Shared00.fact550, fact597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises226 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  Core.mk_realises 1054720 (dec_false Shared00.fact556) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false Shared00.fact528) (dec_false Shared00.fact565) (dec_false Shared00.fact553) (dec_false Shared00.fact489) (dec_false Shared00.fact547) (dec_false Shared00.fact498) (dec_false Shared00.fact502) (dec_true Shared00.fact520) (dec_true Shared00.fact509) (dec_false Shared00.fact541) (dec_false Shared00.fact511) (dec_false Shared00.fact508) (dec_false Shared00.fact544) (dec_false fact596) (dec_false Shared00.fact532) (dec_false Shared00.fact525) (dec_true Shared00.fact538) (dec_false Shared00.fact550) (dec_false fact597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, Shared00.fact562, realises226⟩
-- 00000000000100000000110: product(telophase, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness331 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨Shared03.fact963, fact84, fact86, fact88, Shared03.fact952, Shared03.fact969, Shared03.fact961, fact93, fact95, fact97, fact99, Shared03.fact950, fact102, Shared03.fact959, fact105, Shared03.fact946, fact108, fact110, fact112, fact114, Shared03.fact957, fact598, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises331 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  Core.mk_realises 3147776 (dec_false Shared03.fact963) (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false Shared03.fact952) (dec_false Shared03.fact969) (dec_false Shared03.fact961) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_true Shared03.fact950) (dec_false fact102) (dec_false Shared03.fact959) (dec_false fact105) (dec_false Shared03.fact946) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_true Shared03.fact957) (dec_true fact598) (dec_false fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow331 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)), inferInstance, Shared03.fact967, realises331⟩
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
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact637, fact639, fact645, fact646, fact649, fact653, fact654, fact656, fact659, fact661, fact664, fact668, fact671, fact674, fact675, fact676⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact637) (dec_false fact639) (dec_false fact645) (dec_false fact646) (dec_false fact649) (dec_false fact653) (dec_false fact654) (dec_false fact656) (dec_true fact659) (dec_false fact661) (dec_false fact664) (dec_false fact668) (dec_false fact671) (dec_true fact674) (dec_true fact675) (dec_false fact676)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact678, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact679, fact680, fact681, fact682, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_true fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_true fact700) (dec_true fact701) (dec_false fact702)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact703, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_true fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_true fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_true fact724) (dec_true fact725) (dec_false fact726)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact727, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731) (dec_true fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_true fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_true fact748) (dec_true fact749) (dec_false fact750)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, fact751, realises375⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact752, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact752) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766) (dec_false fact767) (dec_false fact768) (dec_true fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_true fact774) (dec_true fact775) (dec_false fact776)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact777, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact778, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact778) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_true fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_true fact794) (dec_false fact795) (dec_false fact796) (dec_true fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_true fact802) (dec_true fact803) (dec_false fact804)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact805, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact806, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact806) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_true fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_true fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_true fact827) (dec_true fact828) (dec_false fact829)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact830, realises383⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_true fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_true fact853)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact854, realises501⟩
-- 00001000100000000000001: closed-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness511 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises511 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  Core.mk_realises 4194576 (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_true fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow511 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact878, realises511⟩
-- 00000000000100000000001: closed-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness512 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises512 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  Core.mk_realises 4196352 (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_true fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow512 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact902, realises512⟩
-- 00001000000010000000001: closed-extension(open-extension(product(telophase, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness515 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact903, fact904, fact906, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact905, fact922, fact929, fact930, fact931, fact927, fact932, fact933⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises515 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  Core.mk_realises 4198416 (dec_false fact903) (dec_false fact904) (dec_false fact906) (dec_false fact910) (dec_true fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_true fact919) (dec_false fact920) (dec_false fact921) (dec_false fact905) (dec_false fact922) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact927) (dec_false fact932) (dec_true fact933)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow515 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact934, realises515⟩
-- 00001000100010000000001: closed-extension(open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness524 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact935, fact936, fact938, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact937, fact954, fact961, fact962, fact963, fact959, fact964, fact965⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises524 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  Core.mk_realises 4198672 (dec_false fact935) (dec_false fact936) (dec_false fact938) (dec_false fact942) (dec_true fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_true fact951) (dec_false fact952) (dec_false fact953) (dec_false fact937) (dec_false fact954) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact959) (dec_false fact964) (dec_true fact965)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow524 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact966, realises524⟩
-- 00000000000110000000001: closed-extension(open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness525 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact967, fact969, fact971, fact975, fact968, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact970, fact986, fact993, fact994, fact995, fact991, fact996, fact997⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises525 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  Core.mk_realises 4200448 (dec_false fact967) (dec_false fact969) (dec_false fact971) (dec_false fact975) (dec_false fact968) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_true fact982) (dec_true fact983) (dec_false fact984) (dec_false fact985) (dec_false fact970) (dec_false fact986) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact991) (dec_false fact996) (dec_true fact997)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow525 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact998, realises525⟩
-- 00001000100000010000001: closed-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness593 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises593 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  Core.mk_realises 4227344 (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_true fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_true fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_true fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_true fact1021)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow593 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1022, realises593⟩
-- 00000000000100010000001: closed-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness594 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises594 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  Core.mk_realises 4229120 (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_true fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_true fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_true fact1045)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow594 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1046, realises594⟩
-- 00001000100010010000001: closed-extension(open-extension(sum(either-or, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness607 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1047, fact1048, fact1050, fact1054, fact1055, fact1049, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1073, fact1074, fact1075, fact1071, fact1076, fact1077⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises607 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  Core.mk_realises 4231440 (dec_false fact1047) (dec_false fact1048) (dec_false fact1050) (dec_false fact1054) (dec_true fact1055) (dec_false fact1049) (dec_false fact1056) (dec_false fact1057) (dec_true fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_true fact1062) (dec_false fact1063) (dec_false fact1064) (dec_true fact1065) (dec_false fact1066) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1071) (dec_false fact1076) (dec_true fact1077)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow607 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1078, realises607⟩
-- 00000000000110010000001: closed-extension(open-extension(sum(spec-reals, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness608 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1079, fact1081, fact1083, fact1087, fact1080, fact1082, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1105, fact1106, fact1107, fact1103, fact1108, fact1109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises608 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  Core.mk_realises 4233216 (dec_false fact1079) (dec_false fact1081) (dec_false fact1083) (dec_false fact1087) (dec_false fact1080) (dec_false fact1082) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_true fact1093) (dec_true fact1094) (dec_false fact1095) (dec_false fact1096) (dec_true fact1097) (dec_false fact1098) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1103) (dec_false fact1108) (dec_true fact1109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow608 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1110, realises608⟩
-- 00000000100000000001001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness682 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1112, fact1113, fact1114, fact1115, fact1117, fact1119, fact1121, fact1123, fact1125, fact1127, fact1129, fact1131, fact1133, fact1135, fact1137, fact1138, fact1139, fact1140, fact1141, fact1144, fact1146, fact1148, fact1150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises682 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  Core.mk_realises 4718848 (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1117) (dec_false fact1119) (dec_false fact1121) (dec_false fact1123) (dec_true fact1125) (dec_false fact1127) (dec_false fact1129) (dec_false fact1131) (dec_false fact1133) (dec_false fact1135) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1144) (dec_false fact1146) (dec_false fact1148) (dec_true fact1150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow682 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1152, realises682⟩
-- 00001000100000000001001: closed-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness683 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises683 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  Core.mk_realises 4718864 (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_true fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_true fact1172) (dec_false fact1173) (dec_false fact1174) (dec_true fact1175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow683 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact1176, realises683⟩
-- 00000000100010000001001: open-extension(sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness693 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact1177, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises693 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  Core.mk_realises 4722944 (dec_false fact1177) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_true fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow693 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact1202, realises693⟩
-- 00001000100010000001001: closed-extension(open-extension(sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness694 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact1203, fact1204, fact1206, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1205, fact1222, fact1229, fact1230, fact1231, fact1227, fact1232, fact1233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises694 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  Core.mk_realises 4722960 (dec_false fact1203) (dec_false fact1204) (dec_false fact1206) (dec_false fact1210) (dec_true fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_true fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_true fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1205) (dec_false fact1222) (dec_false fact1229) (dec_false fact1230) (dec_true fact1231) (dec_false fact1227) (dec_false fact1232) (dec_true fact1233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow694 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact1234, realises694⟩
-- 00001000000000010001001: closed-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness705 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises705 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  Core.mk_realises 4751376 (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_true fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_true fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact1257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow705 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1258, realises705⟩
-- 11111110000000010001001: sum(arens-space, irregular-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness713 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) := ⟨fact1263, fact1264, fact1266, fact1267, fact1269, fact1271, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1283, fact1284, fact1289, fact1290, fact1294, fact1295, fact1296, fact1298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises713 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)) = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  Core.mk_realises 4751487 (dec_true fact1263) (dec_true fact1264) (dec_true fact1266) (dec_true fact1267) (dec_true fact1269) (dec_true fact1271) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_true fact1283) (dec_false fact1284) (dec_false fact1289) (dec_false fact1290) (dec_true fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow713 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)), inferInstance, fact1300, realises713⟩
-- 00000000100000010001001: sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness714 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1111, fact1301, fact1302, fact1303, fact1116, fact1118, fact1120, fact1122, fact1124, fact1126, fact1128, fact1130, fact1132, fact1134, fact1136, fact1304, fact1305, fact1306, fact1307, fact1143, fact1145, fact1147, fact1149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises714 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  Core.mk_realises 4751616 (dec_false fact1111) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1116) (dec_false fact1118) (dec_false fact1120) (dec_false fact1122) (dec_true fact1124) (dec_false fact1126) (dec_false fact1128) (dec_false fact1130) (dec_false fact1132) (dec_false fact1134) (dec_false fact1136) (dec_true fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_true fact1143) (dec_false fact1145) (dec_false fact1147) (dec_true fact1149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow714 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1151, realises714⟩
-- 00001000100000010001001: closed-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness715 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) := ⟨Shared00.fact65, Shared00.fact68, Shared00.fact53, Shared00.fact69, fact1308, Shared00.fact70, Shared00.fact63, Shared00.fact32, Shared00.fact59, Shared00.fact37, Shared00.fact39, Shared00.fact48, Shared00.fact43, Shared00.fact54, Shared00.fact47, Shared00.fact41, Shared00.fact56, Shared00.fact71, Shared00.fact50, fact1142, Shared00.fact51, Shared00.fact60, Shared00.fact38⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises715 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  Core.mk_realises 4751632 (dec_false Shared00.fact65) (dec_false Shared00.fact68) (dec_false Shared00.fact53) (dec_false Shared00.fact69) (dec_true fact1308) (dec_false Shared00.fact70) (dec_false Shared00.fact63) (dec_false Shared00.fact32) (dec_true Shared00.fact59) (dec_false Shared00.fact37) (dec_false Shared00.fact39) (dec_false Shared00.fact48) (dec_false Shared00.fact43) (dec_false Shared00.fact54) (dec_false Shared00.fact47) (dec_true Shared00.fact41) (dec_false Shared00.fact56) (dec_false Shared00.fact71) (dec_false Shared00.fact50) (dec_true fact1142) (dec_false Shared00.fact51) (dec_false Shared00.fact60) (dec_true Shared00.fact38)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow715 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared00.fact67, realises715⟩
-- 00001000000010010001001: closed-extension(open-extension(sum(rationals, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness718 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1309, fact1310, fact1312, fact1316, fact1317, fact1311, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1335, fact1336, fact1337, fact1333, fact1338, fact1339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises718 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  Core.mk_realises 4755472 (dec_false fact1309) (dec_false fact1310) (dec_false fact1312) (dec_false fact1316) (dec_true fact1317) (dec_false fact1311) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_true fact1324) (dec_false fact1325) (dec_false fact1326) (dec_true fact1327) (dec_false fact1328) (dec_false fact1335) (dec_false fact1336) (dec_true fact1337) (dec_false fact1333) (dec_false fact1338) (dec_true fact1339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow718 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1340, realises718⟩
-- 00000000100010010001001: open-extension(sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness726 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1341, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises726 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  Core.mk_realises 4755712 (dec_false fact1341) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_true fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_true fact1355) (dec_false fact1356) (dec_false fact1357) (dec_true fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_true fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow726 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1366, realises726⟩
-- 00001000100010010001001: closed-extension(open-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness727 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1367, fact1368, fact1370, fact1374, fact1375, fact1369, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1393, fact1394, fact1395, fact1391, fact1396, fact1397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises727 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  Core.mk_realises 4755728 (dec_false fact1367) (dec_false fact1368) (dec_false fact1370) (dec_false fact1374) (dec_true fact1375) (dec_false fact1369) (dec_false fact1376) (dec_false fact1377) (dec_true fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_true fact1382) (dec_false fact1383) (dec_false fact1384) (dec_true fact1385) (dec_false fact1386) (dec_false fact1393) (dec_false fact1394) (dec_true fact1395) (dec_false fact1391) (dec_false fact1396) (dec_true fact1397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow727 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1398, realises727⟩
-- 00000000000100000000101: closed-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness748 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises748 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  Core.mk_realises 5244928 (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_true fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_true fact1419) (dec_false fact1420) (dec_true fact1421)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow748 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1422, realises748⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_true fact1443) (dec_true fact1444) (dec_true fact1446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1447, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1448, fact1449, fact1450, fact1451, fact1452, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_true fact1452) (dec_true fact1454) (dec_true fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_true fact1470) (dec_true fact1471)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1472, realises892⟩
-- 00000000000100000000111: closed-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness895 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises895 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  Core.mk_realises 7342080 (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_true fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1493) (dec_true fact1494) (dec_true fact1495)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow895 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1496, realises895⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1497, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1497) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_true fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_true fact1521) (dec_true fact1522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1523, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1524, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1524) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_true fact1530) (dec_true fact1531) (dec_true fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_true fact1546) (dec_true fact1547) (dec_true fact1548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1549, realises900⟩
-- 00000000000110000000111: closed-extension(open-extension(product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness902 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1550, fact1552, fact1554, fact1558, fact1551, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1553, fact1569, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises902 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  Core.mk_realises 7346176 (dec_false fact1550) (dec_false fact1552) (dec_false fact1554) (dec_false fact1558) (dec_false fact1551) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_true fact1565) (dec_true fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1553) (dec_false fact1569) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1575) (dec_true fact1576) (dec_true fact1577)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow902 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1578, realises902⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_true fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_true fact1599) (dec_true fact1600) (dec_true fact1601)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1602, realises952⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_true fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_true fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_true fact1623) (dec_true fact1624) (dec_true fact1625)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1626, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_true fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_true fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_true fact1647) (dec_true fact1648) (dec_true fact1649)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1650, realises954⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_true fact1655) (dec_true fact1656) (dec_true fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_true fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_true fact1671) (dec_true fact1672) (dec_true fact1673)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1674, realises955⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨fact626, fact625, fact657, fact624, fact683, fact1453, fact647, fact636, fact638, fact644, fact643, fact648, fact652, fact642, fact655, fact658, fact660, fact663, fact667, fact670, fact673, fact672, fact1445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true fact626) (dec_true fact625) (dec_true fact657) (dec_true fact624) (dec_true fact683) (dec_true fact1453) (dec_true fact647) (dec_false fact636) (dec_false fact638) (dec_false fact644) (dec_false fact643) (dec_false fact648) (dec_false fact652) (dec_false fact642) (dec_false fact655) (dec_true fact658) (dec_false fact660) (dec_false fact663) (dec_false fact667) (dec_false fact670) (dec_true fact673) (dec_true fact672) (dec_true fact1445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, fact677, realises957⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1675, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1675) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_true fact1688) (dec_false fact1689) (dec_false fact1690) (dec_true fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_true fact1696) (dec_true fact1697) (dec_true fact1698)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1699, realises960⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1700, fact1701, fact1703, fact1707, fact1708, fact1702, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1700) (dec_false fact1701) (dec_false fact1703) (dec_false fact1707) (dec_true fact1708) (dec_false fact1702) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_true fact1715) (dec_false fact1716) (dec_false fact1717) (dec_true fact1718) (dec_false fact1719) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_true fact1725) (dec_true fact1726) (dec_true fact1727)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1728, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1729, fact1741, fact1743, fact1746, fact1747, fact1742, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1729) (dec_false fact1741) (dec_false fact1743) (dec_false fact1746) (dec_true fact1747) (dec_false fact1742) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_true fact1754) (dec_false fact1755) (dec_false fact1756) (dec_true fact1757) (dec_false fact1758) (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_true fact1763) (dec_true fact1764) (dec_true fact1765)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1766, realises962⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1767, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1767) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_true fact1772) (dec_true fact1773) (dec_true fact1774) (dec_false fact1775) (dec_false fact1776) (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_true fact1780) (dec_false fact1781) (dec_false fact1782) (dec_true fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_false fact1787) (dec_true fact1788) (dec_true fact1789) (dec_true fact1790)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1791, realises963⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact1792, fact1797, fact1805, fact1803, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1820, fact1821, fact1822, fact1798, fact1823, fact1824⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact1792) (dec_false fact1797) (dec_false fact1805) (dec_false fact1803) (dec_true fact1806) (dec_true fact1807) (dec_true fact1808) (dec_false fact1809) (dec_false fact1810) (dec_false fact1811) (dec_false fact1812) (dec_false fact1813) (dec_true fact1814) (dec_false fact1815) (dec_false fact1816) (dec_true fact1817) (dec_false fact1818) (dec_false fact1820) (dec_false fact1821) (dec_false fact1822) (dec_true fact1798) (dec_true fact1823) (dec_true fact1824)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact1825, realises964⟩
-- 11111110000000010001111: irregular-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1064 : (TopologyByExample.TDSpace TopologyByExample.IrregularLattice) ∧ (T1Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.KCSpace TopologyByExample.IrregularLattice) ∧ (T2Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.DSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.SoberSpace TopologyByExample.IrregularLattice) ∧ (¬(AlexandrovDiscrete TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(CompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(LocallyCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(PrespectralSpace TopologyByExample.IrregularLattice)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice)) ∧ (¬(Finite TopologyByExample.IrregularLattice)) ∧ (Countable TopologyByExample.IrregularLattice) ∧ (FirstCountableTopology TopologyByExample.IrregularLattice) ∧ (SecondCountableTopology TopologyByExample.IrregularLattice) ∧ (BaireSpace TopologyByExample.IrregularLattice) := ⟨fact1262, fact1261, fact1265, fact1260, fact1268, fact1270, fact1272, fact1828, fact1829, fact1833, fact1832, fact1834, fact1837, fact1831, fact1838, fact1282, fact1839, fact1288, fact1840, fact1293, fact1841, fact1291, fact1297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1064 : Core.studyRow (TopologyByExample.IrregularLattice) = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  Core.mk_realises 7897215 (dec_true fact1262) (dec_true fact1261) (dec_true fact1265) (dec_true fact1260) (dec_true fact1268) (dec_true fact1270) (dec_true fact1272) (dec_false fact1828) (dec_false fact1829) (dec_false fact1833) (dec_false fact1832) (dec_false fact1834) (dec_false fact1837) (dec_false fact1831) (dec_false fact1838) (dec_true fact1282) (dec_false fact1839) (dec_false fact1288) (dec_false fact1840) (dec_true fact1293) (dec_true fact1841) (dec_true fact1291) (dec_true fact1297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1064 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IrregularLattice), inferInstance, fact1299, realises1064⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared03.fact371, Shared03.fact373, Shared03.fact363, Shared03.fact374, Shared03.fact357, Shared03.fact375, Shared03.fact369, Shared03.fact254, Shared03.fact367, Shared03.fact351, Shared03.fact354, Shared03.fact256, Shared03.fact250, Shared03.fact255, Shared03.fact355, Shared03.fact241, Shared03.fact288, Shared03.fact362, Shared03.fact358, Shared03.fact264, Shared03.fact359, Shared03.fact368, Shared03.fact352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared03.fact371) (dec_false Shared03.fact373) (dec_false Shared03.fact363) (dec_false Shared03.fact374) (dec_true Shared03.fact357) (dec_true Shared03.fact375) (dec_true Shared03.fact369) (dec_true Shared03.fact254) (dec_true Shared03.fact367) (dec_true Shared03.fact351) (dec_true Shared03.fact354) (dec_true Shared03.fact256) (dec_false Shared03.fact250) (dec_true Shared03.fact255) (dec_true Shared03.fact355) (dec_true Shared03.fact241) (dec_false Shared03.fact288) (dec_false Shared03.fact362) (dec_false Shared03.fact358) (dec_true Shared03.fact264) (dec_true Shared03.fact359) (dec_true Shared03.fact368) (dec_true Shared03.fact352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact307, realises1084⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
