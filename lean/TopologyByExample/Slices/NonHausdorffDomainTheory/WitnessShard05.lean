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
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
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
private noncomputable abbrev sp45 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp46 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))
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
private noncomputable abbrev sp60 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp61 := (TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp62 := (TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp63 := TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp64 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)
private noncomputable abbrev sp65 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp66 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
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
private theorem fact2 : ¬(TopologyByExample.TDSpace (sp62)) :=
  have _h3 : Nonempty TopologyByExample.Telophase := condition0
  have _h5 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact275 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(T1Space (sp62)) :=
  have _h8 : Nonempty TopologyByExample.Telophase := condition0
  have _h9 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact277 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h12 : Nonempty TopologyByExample.Telophase := condition0
  have _h13 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic62 _ _ _ Shared01.fact271 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(T2Space (sp62)) :=
  have _h16 : Nonempty TopologyByExample.Telophase := condition0
  have _h17 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact278 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : TopologyByExample.DSpace (sp62) :=
  propLogic41 _ _ _ Shared03.fact1070 Shared01.fact268 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  have _h22 : Nonempty TopologyByExample.Telophase := condition0
  have _h23 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic87 _ _ _ _ _ Shared01.fact270 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  have _h26 : Nonempty TopologyByExample.Telophase := condition0
  have _h27 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact274 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h30 : Nonempty TopologyByExample.Telophase := condition0
  have _h31 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact257 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h34 : Nonempty TopologyByExample.Telophase := condition0
  have _h35 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic63 _ _ _ _ _ Shared01.fact782 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h38 : Nonempty TopologyByExample.Telophase := condition0
  have _h39 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact261 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h42 : Nonempty TopologyByExample.Telophase := condition0
  have _h43 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact260 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  have _h46 : Nonempty TopologyByExample.Telophase := condition0
  have _h47 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact265 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact14 : ¬(CompactSpace (sp62)) :=
  have _h50 : Nonempty TopologyByExample.Telophase := condition0
  have _h51 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact264 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact15 : ¬(LocallyCompactSpace (sp62)) :=
  have _h54 : Nonempty TopologyByExample.Telophase := condition0
  have _h55 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic62 _ _ _ Shared01.fact266 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact16 : ¬(PrespectralSpace (sp62)) :=
  have _h58 : Nonempty TopologyByExample.Telophase := condition0
  have _h59 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact267 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h62 : Nonempty TopologyByExample.Telophase := condition0
  have _h63 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic65 _ _ _ _ _ Shared03.fact569 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact18 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h66 : Nonempty TopologyByExample.Telophase := condition0
  have _h67 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact272 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h70 : Nonempty TopologyByExample.Telophase := condition0
  have _h71 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact280 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact20 : ¬(Finite (sp62)) :=
  have _h74 : Nonempty TopologyByExample.Telophase := condition0
  have _h75 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic29 _ _ _ Shared01.fact269 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact21 : ¬(Countable (sp62)) :=
  have _h78 : Nonempty TopologyByExample.Telophase := condition0
  have _h79 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic33 _ _ _ Shared01.fact773 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact22 : ¬(FirstCountableTopology (sp62)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition0
  propLogic12 _ _ Shared01.fact256 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : ¬(SecondCountableTopology (sp62)) :=
  have _h85 : Nonempty TopologyByExample.Telophase := condition0
  propLogic12 _ _ Shared01.fact259 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(BaireSpace (sp62)) :=
  have _h88 : Nonempty TopologyByExample.Telophase := condition0
  have _h89 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic88 _ _ _ _ _ _ _ Shared01.fact262 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact25 : T0Space (sp62) :=
  propLogic41 _ _ _ Shared03.fact618 Shared01.fact276 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact26 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact1165 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact27 : ¬(T1Space (sp28)) :=
  propLogic26 _ _ _ Shared03.fact1166 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact1163 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact29 : ¬(T2Space (sp28)) :=
  propLogic26 _ _ _ Shared03.fact1167 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact30 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact509 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact546 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact547 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact33 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic26 _ _ _ Shared03.fact1154 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact34 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic50 _ _ _ Shared01.fact273 Shared03.fact1268 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact35 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic35 _ _ _ Shared03.fact533 fact34 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact36 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact1156 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact37 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact260 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact38 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic30 _ _ _ fact37 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact39 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact265 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact40 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic30 _ _ _ fact39 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact41 : ¬(CompactSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact1159 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact42 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact266 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact43 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic30 _ _ _ fact42 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact44 : ¬(PrespectralSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact1155 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact45 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic37 _ _ _ Shared03.fact627 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact46 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic30 _ _ _ fact45 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact47 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact1164 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact48 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact1168 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact49 : ¬(Finite (sp28)) :=
  propLogic26 _ _ _ Shared03.fact1162 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact50 : ¬(Countable (sp28)) :=
  propLogic26 _ _ _ Shared03.fact1153 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact51 : ¬(FirstCountableTopology (sp57)) :=
  propLogic28 _ _ _ Shared01.fact256 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact52 : ¬(FirstCountableTopology (sp28)) :=
  propLogic30 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact53 : ¬(SecondCountableTopology (sp57)) :=
  propLogic28 _ _ _ Shared01.fact259 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact54 : ¬(SecondCountableTopology (sp28)) :=
  propLogic30 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact55 : ¬(BaireSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact1157 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact56 : T0Space (sp57) :=
  propLogic50 _ _ _ Shared01.fact276 Shared03.fact673 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact57 : T0Space (sp28) :=
  propLogic35 _ _ _ Shared03.fact545 fact56 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact58 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic33 _ _ _ Shared01.fact275 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact59 : ¬(T1Space (sp44)) :=
  propLogic33 _ _ _ Shared01.fact277 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact60 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic33 _ _ _ Shared01.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact61 : ¬(T2Space (sp44)) :=
  propLogic33 _ _ _ Shared01.fact278 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact62 : TopologyByExample.DSpace (sp44) :=
  propLogic34 _ _ _ Shared01.fact268 Shared03.fact658 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic33 _ _ _ Shared01.fact270 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact64 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic33 _ _ _ Shared01.fact274 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact65 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic33 _ _ _ Shared01.fact257 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact66 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic34 _ _ _ Shared01.fact273 Shared03.fact659 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic33 _ _ _ Shared01.fact261 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact68 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic33 _ _ _ Shared01.fact260 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact69 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic33 _ _ _ Shared01.fact265 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact70 : ¬(CompactSpace (sp44)) :=
  propLogic33 _ _ _ Shared01.fact264 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact71 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic33 _ _ _ Shared01.fact266 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact72 : ¬(PrespectralSpace (sp44)) :=
  propLogic33 _ _ _ Shared01.fact267 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact73 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic29 _ _ _ Shared03.fact630 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic33 _ _ _ Shared01.fact272 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic33 _ _ _ Shared01.fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact76 : ¬(Finite (sp44)) :=
  propLogic33 _ _ _ Shared01.fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact77 : ¬(Countable (sp44)) :=
  propLogic29 _ _ _ Shared02.fact805 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact78 : ¬(FirstCountableTopology (sp44)) :=
  propLogic33 _ _ _ Shared01.fact256 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact79 : ¬(SecondCountableTopology (sp44)) :=
  propLogic33 _ _ _ Shared01.fact259 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact80 : ¬(BaireSpace (sp44)) :=
  propLogic33 _ _ _ Shared01.fact262 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact81 : T0Space (sp44) :=
  propLogic34 _ _ _ Shared01.fact276 Shared03.fact675 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact82 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic29 _ _ _ Shared03.fact614 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h210 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h210
private theorem fact84 : ¬(T1Space (sp61)) :=
  have _h209 : Nonempty TopologyByExample.Telophase := condition0
  have _h211 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact358 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact85 : ¬(T1Space (sp33)) :=
  propLogic29 _ _ _ fact84 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h216 : Nonempty TopologyByExample.Telophase := condition0
  have _h217 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic62 _ _ _ Shared00.fact353 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact87 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic29 _ _ _ fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact88 : ¬(T2Space (sp61)) :=
  have _h222 : Nonempty TopologyByExample.Telophase := condition0
  have _h223 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact359 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact89 : ¬(T2Space (sp33)) :=
  propLogic29 _ _ _ fact88 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact90 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic29 _ _ _ Shared03.fact587 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic29 _ _ _ Shared03.fact624 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact92 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic29 _ _ _ Shared03.fact610 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact93 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h234 : Nonempty TopologyByExample.Telophase := condition0
  have _h235 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact340 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact94 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic29 _ _ _ fact93 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact95 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h240 : Nonempty TopologyByExample.Telophase := condition0
  have _h241 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic87 _ _ _ _ _ Shared00.fact355 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact96 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic29 _ _ _ fact95 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact97 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h246 : Nonempty TopologyByExample.Telophase := condition0
  have _h247 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact343 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact98 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic29 _ _ _ fact97 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact99 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h252 : Nonempty TopologyByExample.Telophase := condition0
  have _h253 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact342 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact100 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic29 _ _ _ fact99 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact101 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic34 _ _ _ Shared03.fact895 Shared03.fact581 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact102 : ¬(CompactSpace (sp61)) :=
  have _h260 : Nonempty TopologyByExample.Telophase := condition0
  have _h261 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact346 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact103 : ¬(CompactSpace (sp33)) :=
  propLogic29 _ _ _ fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact104 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic29 _ _ _ Shared03.fact600 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact105 : ¬(PrespectralSpace (sp61)) :=
  have _h268 : Nonempty TopologyByExample.Telophase := condition0
  have _h269 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact347 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact106 : ¬(PrespectralSpace (sp33)) :=
  propLogic29 _ _ _ fact105 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact107 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic29 _ _ _ Shared03.fact572 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact108 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h276 : Nonempty TopologyByExample.Telophase := condition0
  have _h277 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact354 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact109 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic29 _ _ _ fact108 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact110 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h282 : Nonempty TopologyByExample.Telophase := condition0
  have _h283 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact361 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact111 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic29 _ _ _ fact110 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact112 : ¬(Finite (sp61)) :=
  have _h288 : Nonempty TopologyByExample.Telophase := condition0
  have _h289 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact350 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact113 : ¬(Finite (sp33)) :=
  propLogic29 _ _ _ fact112 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact114 : ¬(Countable (sp61)) :=
  have _h294 : Nonempty TopologyByExample.Telophase := condition0
  have _h295 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic29 _ _ _ Shared00.fact339 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact115 : ¬(Countable (sp33)) :=
  propLogic29 _ _ _ fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact116 : ¬(FirstCountableTopology (sp33)) :=
  propLogic33 _ _ _ Shared03.fact1169 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact117 : ¬(SecondCountableTopology (sp33)) :=
  propLogic33 _ _ _ Shared03.fact1176 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact118 : ¬(BaireSpace (sp61)) :=
  have _h304 : Nonempty TopologyByExample.Telophase := condition0
  have _h305 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic88 _ _ _ _ _ _ _ Shared00.fact344 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact119 : ¬(BaireSpace (sp33)) :=
  propLogic29 _ _ _ fact118 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact120 : T0Space (sp33) :=
  propLogic34 _ _ _ Shared03.fact901 Shared03.fact620 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp61)))
private theorem fact121 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic31 _ _ fact2 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nonempty (sp62) := by
  have h314 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h314
  have h315 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h315
  have h313 : Nonempty (sp62) := inferInstance
  exact h313
private theorem fact123 : ¬(T1Space (sp43)) :=
  have _h316 : Nonempty (sp62) := condition122
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact124 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h319 : Nonempty (sp62) := condition122
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact125 : ¬(T2Space (sp43)) :=
  have _h322 : Nonempty (sp62) := condition122
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact126 : TopologyByExample.DSpace (sp43) :=
  propLogic36 _ _ fact6 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact127 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic31 _ _ fact7 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact128 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic31 _ _ fact8 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact129 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic31 _ _ fact9 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact130 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic31 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact131 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic31 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact132 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic31 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact133 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic31 _ _ fact13 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact134 : CompactSpace (sp43) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact135 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic31 _ _ fact15 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact136 : ¬(PrespectralSpace (sp43)) :=
  propLogic31 _ _ fact16 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact137 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic31 _ _ fact17 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic31 _ _ fact18 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h351 : Nonempty (sp62) := condition122
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact140 : ¬(Finite (sp43)) :=
  propLogic31 _ _ fact20 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact141 : ¬(Countable (sp43)) :=
  propLogic31 _ _ fact21 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact142 : ¬(FirstCountableTopology (sp43)) :=
  propLogic31 _ _ fact22 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact143 : ¬(SecondCountableTopology (sp43)) :=
  propLogic31 _ _ fact23 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact144 : ¬(BaireSpace (sp43)) :=
  propLogic31 _ _ fact24 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact145 : T0Space (sp43) :=
  propLogic36 _ _ fact25 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact146 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic31 _ _ fact26 («conditional_rule.open-extension-t-d» (X := (sp28)))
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
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact150 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h374 : Nonempty (sp28) := condition148
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact151 : ¬(T2Space (sp8)) :=
  have _h377 : Nonempty (sp28) := condition148
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact152 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic31 _ _ fact30 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact153 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic31 _ _ fact31 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact154 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic31 _ _ fact32 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact155 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic31 _ _ fact33 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact156 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic36 _ _ fact35 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact157 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic31 _ _ fact36 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact158 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic31 _ _ fact38 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact159 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic31 _ _ fact40 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact160 : CompactSpace (sp8) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact161 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic31 _ _ fact43 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact162 : ¬(PrespectralSpace (sp8)) :=
  propLogic31 _ _ fact44 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact163 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic31 _ _ fact46 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact164 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic31 _ _ fact47 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact165 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h406 : Nonempty (sp28) := condition148
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact166 : ¬(Finite (sp8)) :=
  propLogic31 _ _ fact49 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact167 : ¬(Countable (sp8)) :=
  propLogic31 _ _ fact50 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact168 : ¬(FirstCountableTopology (sp8)) :=
  propLogic31 _ _ fact52 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact169 : ¬(SecondCountableTopology (sp8)) :=
  propLogic31 _ _ fact54 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact170 : ¬(BaireSpace (sp8)) :=
  propLogic31 _ _ fact55 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact171 : T0Space (sp8) :=
  propLogic36 _ _ fact57 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact172 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic31 _ _ fact58 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition173 : Nonempty (sp44) := by
  have h424 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h424
  have h423 : Nonempty (sp44) := inferInstance
  exact h423
private theorem fact174 : ¬(T1Space (sp19)) :=
  have _h425 : Nonempty (sp44) := condition173
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact175 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h428 : Nonempty (sp44) := condition173
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact176 : ¬(T2Space (sp19)) :=
  have _h431 : Nonempty (sp44) := condition173
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact177 : TopologyByExample.DSpace (sp19) :=
  propLogic36 _ _ fact62 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact178 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic31 _ _ fact63 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact179 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic31 _ _ fact64 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact180 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic31 _ _ fact65 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact181 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic36 _ _ fact66 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact182 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic31 _ _ fact67 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact183 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic31 _ _ fact68 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact184 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic31 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact185 : CompactSpace (sp19) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact186 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic31 _ _ fact71 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact187 : ¬(PrespectralSpace (sp19)) :=
  propLogic31 _ _ fact72 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact188 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic31 _ _ fact73 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact189 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic31 _ _ fact74 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact190 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h460 : Nonempty (sp44) := condition173
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact191 : ¬(Finite (sp19)) :=
  propLogic31 _ _ fact76 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact192 : ¬(Countable (sp19)) :=
  propLogic31 _ _ fact77 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact193 : ¬(FirstCountableTopology (sp19)) :=
  propLogic31 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact194 : ¬(SecondCountableTopology (sp19)) :=
  propLogic31 _ _ fact79 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact195 : ¬(BaireSpace (sp19)) :=
  propLogic31 _ _ fact80 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact196 : T0Space (sp19) :=
  propLogic36 _ _ fact81 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact197 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic31 _ _ fact82 («conditional_rule.open-extension-t-d» (X := (sp33)))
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
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact201 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h483 : Nonempty (sp33) := condition199
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact202 : ¬(T2Space (sp14)) :=
  have _h486 : Nonempty (sp33) := condition199
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact203 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic31 _ _ fact90 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact204 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic31 _ _ fact91 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact205 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic31 _ _ fact92 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact206 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic31 _ _ fact94 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact207 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic31 _ _ fact96 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact208 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic31 _ _ fact98 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact209 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic31 _ _ fact100 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact210 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic36 _ _ fact101 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact211 : CompactSpace (sp14) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact212 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic31 _ _ fact104 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact213 : ¬(PrespectralSpace (sp14)) :=
  propLogic31 _ _ fact106 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact214 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic31 _ _ fact107 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact215 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic31 _ _ fact109 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h515 : Nonempty (sp33) := condition199
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact217 : ¬(Finite (sp14)) :=
  propLogic31 _ _ fact113 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact218 : ¬(Countable (sp14)) :=
  propLogic31 _ _ fact115 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact219 : ¬(FirstCountableTopology (sp14)) :=
  propLogic31 _ _ fact116 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact220 : ¬(SecondCountableTopology (sp14)) :=
  propLogic31 _ _ fact117 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact221 : ¬(BaireSpace (sp14)) :=
  propLogic31 _ _ fact119 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact222 : T0Space (sp14) :=
  propLogic36 _ _ fact120 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact223 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic29 _ _ _ Shared01.fact275 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact224 : ¬(T1Space (sp55)) :=
  propLogic29 _ _ _ Shared01.fact277 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact225 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic29 _ _ _ Shared01.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact226 : ¬(T2Space (sp55)) :=
  propLogic29 _ _ _ Shared01.fact278 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact227 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic33 _ _ _ Shared03.fact509 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact228 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic29 _ _ _ Shared01.fact270 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact229 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic29 _ _ _ Shared01.fact274 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact230 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic29 _ _ _ Shared01.fact257 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact231 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic34 _ _ _ Shared03.fact533 Shared01.fact273 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact232 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic29 _ _ _ Shared01.fact261 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact233 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic29 _ _ _ Shared01.fact260 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact234 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic29 _ _ _ Shared01.fact265 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact235 : ¬(CompactSpace (sp55)) :=
  propLogic29 _ _ _ Shared01.fact264 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact236 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic29 _ _ _ Shared01.fact266 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact237 : ¬(PrespectralSpace (sp55)) :=
  propLogic29 _ _ _ Shared01.fact267 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact238 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic34 _ _ _ Shared03.fact502 Shared01.fact263 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact239 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic29 _ _ _ Shared01.fact272 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact240 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic29 _ _ _ Shared01.fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact241 : ¬(Finite (sp55)) :=
  propLogic29 _ _ _ Shared01.fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact242 : ¬(Countable (sp55)) :=
  propLogic33 _ _ _ Shared03.fact1153 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact243 : ¬(FirstCountableTopology (sp55)) :=
  propLogic29 _ _ _ Shared01.fact256 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact244 : ¬(SecondCountableTopology (sp55)) :=
  propLogic29 _ _ _ Shared01.fact259 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact245 : ¬(BaireSpace (sp55)) :=
  propLogic29 _ _ _ Shared01.fact262 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact246 : T0Space (sp55) :=
  propLogic34 _ _ _ Shared03.fact545 Shared01.fact276 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact247 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic29 _ _ _ Shared01.fact275 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact248 : ¬(T1Space (sp37)) :=
  propLogic33 _ _ _ Shared02.fact213 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact249 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic33 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact250 : ¬(T2Space (sp37)) :=
  propLogic33 _ _ _ Shared02.fact215 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact251 : TopologyByExample.DSpace (sp37) :=
  propLogic34 _ _ _ Shared02.fact188 Shared01.fact268 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact252 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic29 _ _ _ Shared01.fact270 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact253 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic29 _ _ _ Shared01.fact274 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact254 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic29 _ _ _ Shared01.fact257 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact255 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic34 _ _ _ Shared03.fact532 Shared01.fact273 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact256 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic29 _ _ _ Shared01.fact261 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact257 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic29 _ _ _ Shared01.fact260 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact258 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic29 _ _ _ Shared01.fact265 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact259 : ¬(CompactSpace (sp37)) :=
  propLogic29 _ _ _ Shared01.fact264 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact260 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic29 _ _ _ Shared01.fact266 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact261 : ¬(PrespectralSpace (sp37)) :=
  propLogic29 _ _ _ Shared01.fact267 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact262 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic34 _ _ _ Shared03.fact501 Shared01.fact263 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact263 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic33 _ _ _ Shared02.fact189 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact264 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic33 _ _ _ Shared02.fact226 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact265 : ¬(Finite (sp37)) :=
  propLogic33 _ _ _ Shared02.fact190 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact266 : ¬(Countable (sp37)) :=
  propLogic33 _ _ _ Shared02.fact187 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact267 : ¬(FirstCountableTopology (sp37)) :=
  propLogic29 _ _ _ Shared01.fact256 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact268 : ¬(SecondCountableTopology (sp37)) :=
  propLogic33 _ _ _ Shared03.fact542 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact269 : ¬(BaireSpace (sp37)) :=
  propLogic29 _ _ _ Shared01.fact262 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact270 : T0Space (sp37) :=
  propLogic34 _ _ _ Shared03.fact555 Shared01.fact276 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact271 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic29 _ _ _ Shared03.fact613 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact272 : ¬(T1Space (sp58)) :=
  propLogic29 _ _ _ Shared00.fact358 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact273 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic29 _ _ _ Shared00.fact353 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact274 : ¬(T2Space (sp58)) :=
  propLogic29 _ _ _ Shared00.fact359 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact275 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic29 _ _ _ Shared03.fact586 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact276 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic29 _ _ _ Shared03.fact623 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact277 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic29 _ _ _ Shared03.fact609 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact278 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic29 _ _ _ Shared00.fact340 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact279 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic29 _ _ _ Shared00.fact355 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact280 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic29 _ _ _ Shared00.fact343 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact281 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic29 _ _ _ Shared00.fact342 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact282 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic34 _ _ _ Shared03.fact895 Shared03.fact580 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact283 : ¬(CompactSpace (sp58)) :=
  propLogic29 _ _ _ Shared00.fact346 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact284 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic29 _ _ _ Shared03.fact599 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact285 : ¬(PrespectralSpace (sp58)) :=
  propLogic29 _ _ _ Shared00.fact347 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact286 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic34 _ _ _ Shared03.fact1174 Shared00.fact345 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact287 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic29 _ _ _ Shared00.fact354 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact288 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic29 _ _ _ Shared00.fact361 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact289 : ¬(Finite (sp58)) :=
  propLogic29 _ _ _ Shared00.fact350 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact290 : ¬(Countable (sp58)) :=
  propLogic29 _ _ _ Shared00.fact339 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact291 : ¬(FirstCountableTopology (sp58)) :=
  propLogic33 _ _ _ Shared03.fact1169 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact292 : ¬(SecondCountableTopology (sp58)) :=
  propLogic33 _ _ _ Shared03.fact1176 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact293 : ¬(BaireSpace (sp58)) :=
  propLogic29 _ _ _ Shared00.fact344 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact294 : T0Space (sp58) :=
  propLogic34 _ _ _ Shared03.fact901 Shared03.fact619 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact295 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic31 _ _ fact223 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition296 : Nonempty (sp55) := by
  have h677 : Nonempty TopologyByExample.RealScottSpace := condition147
  let : Nonempty TopologyByExample.RealScottSpace := h677
  have h676 : Nonempty (sp55) := inferInstance
  exact h676
private theorem fact297 : ¬(T1Space (sp32)) :=
  have _h678 : Nonempty (sp55) := condition296
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact298 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h681 : Nonempty (sp55) := condition296
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact299 : ¬(T2Space (sp32)) :=
  have _h684 : Nonempty (sp55) := condition296
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact300 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic31 _ _ fact227 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact301 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic31 _ _ fact228 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact302 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic31 _ _ fact229 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact303 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic31 _ _ fact230 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact304 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic36 _ _ fact231 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact305 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic31 _ _ fact232 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact306 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic31 _ _ fact233 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact307 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic31 _ _ fact234 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact308 : CompactSpace (sp32) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact309 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic31 _ _ fact236 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact310 : ¬(PrespectralSpace (sp32)) :=
  propLogic31 _ _ fact237 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact311 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic36 _ _ fact238 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact312 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic31 _ _ fact239 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact313 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h713 : Nonempty (sp55) := condition296
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact314 : ¬(Finite (sp32)) :=
  propLogic31 _ _ fact241 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact315 : ¬(Countable (sp32)) :=
  propLogic31 _ _ fact242 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact316 : ¬(FirstCountableTopology (sp32)) :=
  propLogic31 _ _ fact243 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact317 : ¬(SecondCountableTopology (sp32)) :=
  propLogic31 _ _ fact244 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact318 : ¬(BaireSpace (sp32)) :=
  propLogic31 _ _ fact245 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact319 : T0Space (sp32) :=
  propLogic36 _ _ fact246 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact320 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic31 _ _ fact247 («conditional_rule.open-extension-t-d» (X := (sp37)))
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
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact325 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h738 : Nonempty (sp37) := condition323
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact326 : ¬(T2Space (sp17)) :=
  have _h741 : Nonempty (sp37) := condition323
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact327 : TopologyByExample.DSpace (sp17) :=
  propLogic36 _ _ fact251 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact328 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic31 _ _ fact252 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact329 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic31 _ _ fact253 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact330 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic31 _ _ fact254 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact331 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic36 _ _ fact255 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact332 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic31 _ _ fact256 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact333 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic31 _ _ fact257 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact334 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic31 _ _ fact258 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact335 : CompactSpace (sp17) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact336 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic31 _ _ fact260 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact337 : ¬(PrespectralSpace (sp17)) :=
  propLogic31 _ _ fact261 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact338 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic36 _ _ fact262 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact339 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic31 _ _ fact263 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact340 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h770 : Nonempty (sp37) := condition323
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact341 : ¬(Finite (sp17)) :=
  propLogic31 _ _ fact265 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact342 : ¬(Countable (sp17)) :=
  propLogic31 _ _ fact266 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact343 : ¬(FirstCountableTopology (sp17)) :=
  propLogic31 _ _ fact267 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact344 : ¬(SecondCountableTopology (sp17)) :=
  propLogic31 _ _ fact268 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact345 : ¬(BaireSpace (sp17)) :=
  propLogic31 _ _ fact269 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact346 : T0Space (sp17) :=
  propLogic36 _ _ fact270 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact347 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic31 _ _ fact271 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition348 : Nonempty (sp58) := by
  have h788 : Nonempty TopologyByExample.SpecRealSpace := condition198
  let : Nonempty TopologyByExample.SpecRealSpace := h788
  have h787 : Nonempty (sp58) := inferInstance
  exact h787
private theorem fact349 : ¬(T1Space (sp36)) :=
  have _h789 : Nonempty (sp58) := condition348
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact350 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h792 : Nonempty (sp58) := condition348
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact351 : ¬(T2Space (sp36)) :=
  have _h795 : Nonempty (sp58) := condition348
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact352 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic31 _ _ fact275 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact353 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic31 _ _ fact276 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact354 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic31 _ _ fact277 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact355 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic31 _ _ fact278 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact356 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic31 _ _ fact279 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact357 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic31 _ _ fact280 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact358 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic31 _ _ fact281 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact359 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic36 _ _ fact282 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact360 : CompactSpace (sp36) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact361 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic31 _ _ fact284 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact362 : ¬(PrespectralSpace (sp36)) :=
  propLogic31 _ _ fact285 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact363 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic36 _ _ fact286 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact364 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic31 _ _ fact287 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact365 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h824 : Nonempty (sp58) := condition348
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact366 : ¬(Finite (sp36)) :=
  propLogic31 _ _ fact289 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact367 : ¬(Countable (sp36)) :=
  propLogic31 _ _ fact290 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact368 : ¬(FirstCountableTopology (sp36)) :=
  propLogic31 _ _ fact291 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact369 : ¬(SecondCountableTopology (sp36)) :=
  propLogic31 _ _ fact292 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact370 : ¬(BaireSpace (sp36)) :=
  propLogic31 _ _ fact293 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact371 : T0Space (sp36) :=
  propLogic36 _ _ fact294 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact372 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic33 _ _ _ Shared01.fact275 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact373 : ¬(T1Space (sp29)) :=
  propLogic33 _ _ _ Shared01.fact277 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact374 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic33 _ _ _ Shared01.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact375 : ¬(T2Space (sp29)) :=
  propLogic33 _ _ _ Shared01.fact278 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact376 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic29 _ _ _ Shared03.fact1267 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact377 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic33 _ _ _ Shared01.fact270 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact378 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic33 _ _ _ Shared01.fact274 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact379 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic33 _ _ _ Shared01.fact257 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact380 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic34 _ _ _ Shared01.fact273 Shared03.fact1270 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact381 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic33 _ _ _ Shared01.fact261 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact382 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic33 _ _ _ Shared01.fact260 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact383 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic33 _ _ _ Shared01.fact265 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact384 : ¬(CompactSpace (sp29)) :=
  propLogic33 _ _ _ Shared01.fact264 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact385 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic33 _ _ _ Shared01.fact266 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact386 : ¬(PrespectralSpace (sp29)) :=
  propLogic33 _ _ _ Shared01.fact267 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact387 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic29 _ _ _ Shared03.fact1265 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact388 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic33 _ _ _ Shared01.fact272 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact389 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic33 _ _ _ Shared01.fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact390 : ¬(Finite (sp29)) :=
  propLogic33 _ _ _ Shared01.fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact391 : Countable (sp29) :=
  propLogic34 _ _ _ Shared01.fact258 Shared03.fact1266 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact392 : ¬(FirstCountableTopology (sp29)) :=
  propLogic33 _ _ _ Shared01.fact256 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact393 : ¬(SecondCountableTopology (sp29)) :=
  propLogic33 _ _ _ Shared01.fact259 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact394 : ¬(BaireSpace (sp29)) :=
  propLogic33 _ _ _ Shared01.fact262 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact395 : T0Space (sp29) :=
  propLogic34 _ _ _ Shared01.fact276 Shared03.fact1271 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact396 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact275 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact397 : ¬(T1Space (sp57)) :=
  propLogic28 _ _ _ Shared01.fact277 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact398 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact399 : ¬(T2Space (sp57)) :=
  propLogic28 _ _ _ Shared01.fact278 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact400 : TopologyByExample.DSpace (sp57) :=
  propLogic50 _ _ _ Shared01.fact268 Shared03.fact654 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact401 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact270 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact402 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact274 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact403 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic28 _ _ _ Shared01.fact257 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact404 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact261 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact405 : ¬(CompactSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact264 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact406 : ¬(PrespectralSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact267 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact407 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact272 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact408 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact409 : ¬(Finite (sp57)) :=
  propLogic28 _ _ _ Shared01.fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact410 : Countable (sp57) :=
  propLogic50 _ _ _ Shared01.fact258 Shared03.fact1010 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact411 : ¬(BaireSpace (sp57)) :=
  propLogic28 _ _ _ Shared01.fact262 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact412 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic31 _ _ fact372 («conditional_rule.open-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition413 : Nonempty (sp29) := by
  have h922 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h922
  have h921 : Nonempty (sp29) := inferInstance
  exact h921
private theorem fact414 : ¬(T1Space (sp9)) :=
  have _h923 : Nonempty (sp29) := condition413
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact415 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h926 : Nonempty (sp29) := condition413
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact416 : ¬(T2Space (sp9)) :=
  have _h929 : Nonempty (sp29) := condition413
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact417 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic31 _ _ fact376 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact418 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic31 _ _ fact377 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact419 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic31 _ _ fact378 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact420 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic31 _ _ fact379 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact421 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic36 _ _ fact380 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact422 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic31 _ _ fact381 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact423 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic31 _ _ fact382 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact424 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic31 _ _ fact383 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact425 : CompactSpace (sp9) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact426 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic31 _ _ fact385 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact427 : ¬(PrespectralSpace (sp9)) :=
  propLogic31 _ _ fact386 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact428 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic31 _ _ fact387 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic31 _ _ fact388 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h958 : Nonempty (sp29) := condition413
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact431 : ¬(Finite (sp9)) :=
  propLogic31 _ _ fact390 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact432 : Countable (sp9) :=
  propLogic36 _ _ fact391 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact433 : ¬(FirstCountableTopology (sp9)) :=
  propLogic31 _ _ fact392 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact434 : ¬(SecondCountableTopology (sp9)) :=
  propLogic31 _ _ fact393 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact435 : ¬(BaireSpace (sp9)) :=
  propLogic31 _ _ fact394 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact436 : T0Space (sp9) :=
  propLogic36 _ _ fact395 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact437 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic31 _ _ fact396 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition438 : Nonempty (sp57) := by
  have h976 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h976
  have h975 : Nonempty (sp57) := inferInstance
  exact h975
private theorem fact439 : ¬(T1Space (sp35)) :=
  have _h977 : Nonempty (sp57) := condition438
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact440 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h980 : Nonempty (sp57) := condition438
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact441 : ¬(T2Space (sp35)) :=
  have _h983 : Nonempty (sp57) := condition438
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact442 : TopologyByExample.DSpace (sp35) :=
  propLogic36 _ _ fact400 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact443 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic31 _ _ fact401 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact444 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic31 _ _ fact402 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact445 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic31 _ _ fact403 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact446 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic36 _ _ fact34 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact447 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic31 _ _ fact404 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact448 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic31 _ _ fact37 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact449 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic31 _ _ fact39 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact450 : CompactSpace (sp35) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact451 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic31 _ _ fact42 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact452 : ¬(PrespectralSpace (sp35)) :=
  propLogic31 _ _ fact406 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact453 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic31 _ _ fact45 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact454 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic31 _ _ fact407 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact455 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1012 : Nonempty (sp57) := condition438
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact456 : ¬(Finite (sp35)) :=
  propLogic31 _ _ fact409 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact457 : Countable (sp35) :=
  propLogic36 _ _ fact410 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact458 : ¬(FirstCountableTopology (sp35)) :=
  propLogic31 _ _ fact51 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact459 : ¬(SecondCountableTopology (sp35)) :=
  propLogic31 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact460 : ¬(BaireSpace (sp35)) :=
  propLogic31 _ _ fact411 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact461 : T0Space (sp35) :=
  propLogic36 _ _ fact56 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact462 : ¬(TopologyByExample.TDSpace (sp69)) :=
  propLogic29 _ _ _ Shared01.fact275 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact463 : ¬(T1Space (sp69)) :=
  propLogic29 _ _ _ Shared01.fact277 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact464 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic29 _ _ _ Shared01.fact271 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact465 : ¬(T2Space (sp69)) :=
  propLogic29 _ _ _ Shared01.fact278 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact466 : TopologyByExample.DSpace (sp69) :=
  propLogic34 _ _ _ Shared02.fact894 Shared01.fact268 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact467 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic29 _ _ _ Shared01.fact270 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact468 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic29 _ _ _ Shared01.fact274 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact469 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic29 _ _ _ Shared01.fact257 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact470 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic33 _ _ _ Shared02.fact927 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact471 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic29 _ _ _ Shared01.fact261 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact472 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic29 _ _ _ Shared01.fact260 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact473 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic29 _ _ _ Shared01.fact265 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact474 : ¬(CompactSpace (sp69)) :=
  propLogic29 _ _ _ Shared01.fact264 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact475 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic29 _ _ _ Shared01.fact266 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact476 : ¬(PrespectralSpace (sp69)) :=
  propLogic29 _ _ _ Shared01.fact267 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact477 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic34 _ _ _ Shared02.fact916 Shared01.fact263 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact478 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic29 _ _ _ Shared01.fact272 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact479 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic29 _ _ _ Shared01.fact280 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact480 : ¬(Finite (sp69)) :=
  propLogic29 _ _ _ Shared01.fact269 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact481 : Countable (sp69) :=
  propLogic34 _ _ _ Shared03.fact52 Shared01.fact258 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact482 : ¬(FirstCountableTopology (sp69)) :=
  propLogic29 _ _ _ Shared01.fact256 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact483 : ¬(SecondCountableTopology (sp69)) :=
  propLogic29 _ _ _ Shared01.fact259 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact484 : ¬(BaireSpace (sp69)) :=
  propLogic29 _ _ _ Shared01.fact262 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact485 : T0Space (sp69) :=
  propLogic34 _ _ _ Shared02.fact903 Shared01.fact276 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact486 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic28 _ _ _ Shared01.fact275 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact487 : ¬(T1Space (sp56)) :=
  propLogic28 _ _ _ Shared01.fact277 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact488 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic28 _ _ _ Shared01.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact489 : ¬(T2Space (sp56)) :=
  propLogic28 _ _ _ Shared01.fact278 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact490 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic37 _ _ _ Shared03.fact251 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact491 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic28 _ _ _ Shared01.fact270 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact492 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic28 _ _ _ Shared01.fact274 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact493 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic28 _ _ _ Shared01.fact257 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact494 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic50 _ _ _ Shared01.fact273 Shared03.fact1269 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact495 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic28 _ _ _ Shared01.fact261 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact496 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic28 _ _ _ Shared01.fact260 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact497 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic28 _ _ _ Shared01.fact265 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact498 : ¬(CompactSpace (sp56)) :=
  propLogic28 _ _ _ Shared01.fact264 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact499 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic28 _ _ _ Shared01.fact266 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact500 : ¬(PrespectralSpace (sp56)) :=
  propLogic28 _ _ _ Shared01.fact267 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact501 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic50 _ _ _ Shared01.fact263 Shared01.fact287 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact502 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic28 _ _ _ Shared01.fact272 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact503 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic28 _ _ _ Shared01.fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact504 : ¬(Finite (sp56)) :=
  propLogic28 _ _ _ Shared01.fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact505 : Countable (sp56) :=
  propLogic50 _ _ _ Shared01.fact258 Shared03.fact246 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact506 : ¬(FirstCountableTopology (sp56)) :=
  propLogic28 _ _ _ Shared01.fact256 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact507 : ¬(SecondCountableTopology (sp56)) :=
  propLogic28 _ _ _ Shared01.fact259 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact508 : ¬(BaireSpace (sp56)) :=
  propLogic28 _ _ _ Shared01.fact262 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact509 : T0Space (sp56) :=
  propLogic50 _ _ _ Shared01.fact276 Shared03.fact289 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact510 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic31 _ _ fact462 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition511 : Nonempty ℚ := by
  have h1126 : Nonempty ℚ := inferInstance
  exact h1126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition512 : Nonempty (sp69) := by
  have h1127 : Nonempty ℚ := condition511
  let : Nonempty ℚ := h1127
  have h1125 : Nonempty (sp69) := inferInstance
  exact h1125
private theorem fact513 : ¬(T1Space (sp54)) :=
  have _h1128 : Nonempty (sp69) := condition512
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact514 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1131 : Nonempty (sp69) := condition512
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact515 : ¬(T2Space (sp54)) :=
  have _h1134 : Nonempty (sp69) := condition512
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact516 : TopologyByExample.DSpace (sp54) :=
  propLogic36 _ _ fact466 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact517 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic31 _ _ fact467 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact518 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic31 _ _ fact468 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact519 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic31 _ _ fact469 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact520 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic31 _ _ fact470 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact521 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic31 _ _ fact471 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact522 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic31 _ _ fact472 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact523 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic31 _ _ fact473 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact524 : CompactSpace (sp54) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact525 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic31 _ _ fact475 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact526 : ¬(PrespectralSpace (sp54)) :=
  propLogic31 _ _ fact476 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact527 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic36 _ _ fact477 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact528 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic31 _ _ fact478 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact529 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1163 : Nonempty (sp69) := condition512
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact530 : ¬(Finite (sp54)) :=
  propLogic31 _ _ fact480 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact531 : Countable (sp54) :=
  propLogic36 _ _ fact481 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact532 : ¬(FirstCountableTopology (sp54)) :=
  propLogic31 _ _ fact482 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact533 : ¬(SecondCountableTopology (sp54)) :=
  propLogic31 _ _ fact483 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact534 : ¬(BaireSpace (sp54)) :=
  propLogic31 _ _ fact484 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact535 : T0Space (sp54) :=
  propLogic36 _ _ fact485 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact536 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic31 _ _ fact486 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition537 : Nonempty (sp56) := by
  have h1181 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1181
  have h1180 : Nonempty (sp56) := inferInstance
  exact h1180
private theorem fact538 : ¬(T1Space (sp34)) :=
  have _h1182 : Nonempty (sp56) := condition537
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact539 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h1185 : Nonempty (sp56) := condition537
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact540 : ¬(T2Space (sp34)) :=
  have _h1188 : Nonempty (sp56) := condition537
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact541 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic31 _ _ fact490 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact542 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic31 _ _ fact491 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact543 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic31 _ _ fact492 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact544 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic31 _ _ fact493 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact545 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic36 _ _ fact494 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact546 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic31 _ _ fact495 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact547 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic31 _ _ fact496 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact548 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic31 _ _ fact497 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact549 : CompactSpace (sp34) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact550 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic31 _ _ fact499 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact551 : ¬(PrespectralSpace (sp34)) :=
  propLogic31 _ _ fact500 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact552 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic36 _ _ fact501 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact553 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic31 _ _ fact502 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact554 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h1217 : Nonempty (sp56) := condition537
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact555 : ¬(Finite (sp34)) :=
  propLogic31 _ _ fact504 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact556 : Countable (sp34) :=
  propLogic36 _ _ fact505 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact557 : ¬(FirstCountableTopology (sp34)) :=
  propLogic31 _ _ fact506 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact558 : ¬(SecondCountableTopology (sp34)) :=
  propLogic31 _ _ fact507 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact559 : ¬(BaireSpace (sp34)) :=
  propLogic31 _ _ fact508 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact560 : T0Space (sp34) :=
  propLogic36 _ _ fact509 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact561 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic31 _ _ Shared01.fact275 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact562 : ¬(T1Space (sp63)) :=
  have _h1234 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact563 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1237 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact564 : ¬(T2Space (sp63)) :=
  have _h1240 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact565 : TopologyByExample.DSpace (sp63) :=
  propLogic36 _ _ Shared01.fact268 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact566 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic31 _ _ Shared01.fact270 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact567 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic31 _ _ Shared01.fact274 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact568 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic31 _ _ Shared01.fact257 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact569 : TopologyByExample.ScottTopologySpace (sp63) :=
  propLogic36 _ _ Shared01.fact273 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact570 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic31 _ _ Shared01.fact261 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact571 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic31 _ _ Shared01.fact260 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact572 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic31 _ _ Shared01.fact265 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact573 : CompactSpace (sp63) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact574 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic31 _ _ Shared01.fact266 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact575 : ¬(PrespectralSpace (sp63)) :=
  propLogic31 _ _ Shared01.fact267 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact576 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic36 _ _ Shared01.fact263 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact577 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic31 _ _ Shared01.fact272 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact578 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1269 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact579 : ¬(Finite (sp63)) :=
  propLogic31 _ _ Shared01.fact269 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact580 : Countable (sp63) :=
  propLogic36 _ _ Shared01.fact258 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact581 : ¬(FirstCountableTopology (sp63)) :=
  propLogic31 _ _ Shared01.fact256 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact582 : ¬(SecondCountableTopology (sp63)) :=
  propLogic31 _ _ Shared01.fact259 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact583 : ¬(BaireSpace (sp63)) :=
  propLogic31 _ _ Shared01.fact262 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact584 : T0Space (sp63) :=
  propLogic36 _ _ Shared01.fact276 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact585 : ¬(T1Space (sp46)) :=
  propLogic29 _ _ _ fact84 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (sp61)))
private theorem fact586 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic29 _ _ _ fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (sp61)))
private theorem fact587 : ¬(T2Space (sp46)) :=
  propLogic29 _ _ _ fact88 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (sp61)))
private theorem fact588 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic33 _ _ _ Shared03.fact395 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (sp61)))
private theorem fact589 : ¬(BaireSpace (sp46)) :=
  propLogic29 _ _ _ fact118 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition590 : Nonempty TopologyByExample.LongRay := by
  have h1295 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition591 : Nonempty (sp46) := by
  have h1296 : Nonempty TopologyByExample.LongRay := condition590
  let : Nonempty TopologyByExample.LongRay := h1296
  have h1294 : Nonempty (sp46) := inferInstance
  exact h1294
private theorem fact592 : ¬(T1Space (sp21)) :=
  have _h1297 : Nonempty (sp46) := condition591
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact593 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1300 : Nonempty (sp46) := condition591
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact594 : ¬(T2Space (sp21)) :=
  have _h1303 : Nonempty (sp46) := condition591
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact595 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1306 : Nonempty (sp46) := condition591
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact596 : ¬(BaireSpace (sp21)) :=
  propLogic31 _ _ fact589 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact597 : SecondCountableTopology (sp61) :=
  propLogic41 _ _ _ Shared03.fact592 Shared03.fact594 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact598 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic31 _ _ Shared03.fact614 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition599 : Nonempty (sp61) := by
  have h1316 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h1316
  have h1317 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1317
  have h1315 : Nonempty (sp61) := inferInstance
  exact h1315
private theorem fact600 : ¬(T1Space (sp42)) :=
  have _h1318 : Nonempty (sp61) := condition599
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact601 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h1321 : Nonempty (sp61) := condition599
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact602 : ¬(T2Space (sp42)) :=
  have _h1324 : Nonempty (sp61) := condition599
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact603 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic31 _ _ Shared03.fact587 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact604 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic31 _ _ Shared03.fact624 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact605 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic31 _ _ Shared03.fact610 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact606 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic31 _ _ fact93 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact607 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic31 _ _ fact95 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact608 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic31 _ _ fact97 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact609 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic31 _ _ fact99 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact610 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic36 _ _ Shared03.fact581 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact611 : CompactSpace (sp42) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact612 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic31 _ _ Shared03.fact600 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact613 : ¬(PrespectralSpace (sp42)) :=
  propLogic31 _ _ fact105 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact614 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic31 _ _ Shared03.fact572 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact615 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic31 _ _ fact108 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact616 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h1353 : Nonempty (sp61) := condition599
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact617 : ¬(Finite (sp42)) :=
  propLogic31 _ _ fact112 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact618 : ¬(Countable (sp42)) :=
  propLogic31 _ _ fact114 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact619 : FirstCountableTopology (sp42) :=
  propLogic36 _ _ Shared03.fact596 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact620 : SecondCountableTopology (sp42) :=
  propLogic36 _ _ fact597 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact621 : ¬(BaireSpace (sp42)) :=
  propLogic31 _ _ fact118 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact622 : T0Space (sp42) :=
  propLogic36 _ _ Shared03.fact620 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact623 : T2Space TopologyByExample.KTopology := TopologyByExample.KTopology.instT2Space
private theorem fact624 : T1Space TopologyByExample.KTopology :=
  propLogic1 _ _ fact623 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KTopology)))
private theorem fact625 : TopologyByExample.TDSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact624 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact626 : TopologyByExample.TDSpace (sp66) :=
  propLogic50 _ _ _ fact625 Shared03.fact793 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact627 : ¬(T1Space (sp66)) :=
  propLogic37 _ _ _ Shared03.fact1145 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact628 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic37 _ _ _ Shared03.fact1134 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact629 : ¬(T2Space (sp66)) :=
  propLogic37 _ _ _ Shared03.fact1147 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact630 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic37 _ _ _ Shared03.fact251 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact631 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic37 _ _ _ Shared03.fact1140 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact632 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic37 _ _ _ Shared03.fact1141 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact633 : ¬(LocallyConnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_locallyConnectedSpace
private theorem fact634 : ¬(LocallyPathConnectedSpace TopologyByExample.KTopology) :=
  propLogic13 _ _ fact633 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KTopology)))
private theorem fact635 : ¬(AlexandrovDiscrete TopologyByExample.KTopology) :=
  propLogic2 _ _ fact634 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact636 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic28 _ _ _ fact635 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact637 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology) :=
  propLogic7 _ _ _ fact625 fact635 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact638 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic28 _ _ _ fact637 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact639 : ¬(RegularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_regularSpace
private theorem fact640 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic45 _ _ _ fact623 fact639 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact641 : ¬(LocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact640 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact642 : ¬(TopologyByExample.CSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact641 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact643 : ¬(TopologyByExample.BSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact642 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact644 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic28 _ _ _ fact643 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact645 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic28 _ _ _ fact642 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact646 : TopologyByExample.SoberSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact623 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KTopology)))
private theorem fact647 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology) :=
  propLogic25 _ _ _ fact646 fact641 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact648 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic28 _ _ _ fact647 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact649 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pseudocompactSpace
private theorem fact650 : ¬(CountablyCompactSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact649 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
private theorem fact651 : ¬(CompactSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact650 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KTopology)))
private theorem fact652 : ¬(CompactSpace (sp66)) :=
  propLogic28 _ _ _ fact651 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact653 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic28 _ _ _ fact641 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact654 : ¬(PrespectralSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact641 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact655 : ¬(PrespectralSpace (sp66)) :=
  propLogic28 _ _ _ fact654 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact656 : TopologyByExample.KCSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact623 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KTopology)))
private theorem fact657 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact656 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact658 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic50 _ _ _ fact657 Shared01.fact287 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact659 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology) :=
  propLogic13 _ _ fact651 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KTopology)))
private theorem fact660 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic28 _ _ _ fact659 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact661 : ¬(CompletelyRegularSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact639 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact662 : ¬(ZeroDimensionalSpace TopologyByExample.KTopology) :=
  propLogic13 _ _ fact661 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KTopology)))
private theorem fact663 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic28 _ _ _ fact662 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact664 : PreconnectedSpace TopologyByExample.KTopology := TopologyByExample.KTopology.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact665 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := by
  have h1444 : (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) → (PreconnectedSpace TopologyByExample.KTopology) → (LocallyConnectedSpace TopologyByExample.KTopology) := by
    clear * -
    let X : Type _ := TopologyByExample.KTopology
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KTopology := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.KTopology)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.KTopology)
  have h1443 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := propLogic58 (PreconnectedSpace TopologyByExample.KTopology) (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.KTopology) fact664 fact633 h1444
  exact h1443
private theorem fact666 : ¬(Finite TopologyByExample.KTopology) :=
  propLogic3 _ _ _ fact624 fact665 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KTopology)))
private theorem fact667 : ¬(Finite (sp66)) :=
  propLogic28 _ _ _ fact666 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact668 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
private theorem fact669 : ¬(Countable TopologyByExample.KTopology) :=
  propLogic48 _ _ _ fact624 fact668 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KTopology)))
private theorem fact670 : ¬(Countable (sp66)) :=
  propLogic28 _ _ _ fact669 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact671 : SecondCountableTopology TopologyByExample.KTopology := TopologyByExample.KTopology.instSecondCountableTopology
private theorem fact672 : FirstCountableTopology TopologyByExample.KTopology :=
  propLogic1 _ _ fact671 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact673 : FirstCountableTopology (sp66) :=
  propLogic50 _ _ _ fact672 Shared03.fact780 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact674 : SecondCountableTopology (sp66) :=
  propLogic50 _ _ _ fact671 Shared03.fact1138 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact675 : ¬(BaireSpace (sp66)) :=
  propLogic37 _ _ _ Shared03.fact753 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact676 : T0Space TopologyByExample.KTopology :=
  propLogic1 _ _ fact624 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KTopology)))
private theorem fact677 : T0Space (sp66) :=
  propLogic50 _ _ _ fact676 Shared03.fact289 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact678 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic30 _ _ _ Shared03.fact854 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact679 : ¬(T1Space (sp49)) :=
  propLogic30 _ _ _ Shared03.fact858 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact680 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic30 _ _ _ Shared03.fact847 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact681 : ¬(T2Space (sp49)) :=
  propLogic30 _ _ _ Shared03.fact860 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact682 : TopologyByExample.DSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact624 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact683 : TopologyByExample.DSpace (sp49) :=
  propLogic35 _ _ _ fact682 Shared03.fact838 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact684 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic30 _ _ _ Shared03.fact861 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact685 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic30 _ _ _ Shared03.fact853 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact686 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic26 _ _ _ fact635 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact687 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic26 _ _ _ fact637 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact688 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic26 _ _ _ fact643 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact689 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic26 _ _ _ fact642 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact690 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic26 _ _ _ fact647 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact691 : ¬(CompactSpace (sp49)) :=
  propLogic26 _ _ _ fact651 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact692 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic26 _ _ _ fact641 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact693 : ¬(PrespectralSpace (sp49)) :=
  propLogic26 _ _ _ fact654 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact694 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic35 _ _ _ fact657 Shared03.fact829 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact695 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic26 _ _ _ fact659 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact696 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic26 _ _ _ fact662 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact697 : ¬(Finite (sp49)) :=
  propLogic26 _ _ _ fact666 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact698 : ¬(Countable (sp49)) :=
  propLogic26 _ _ _ fact669 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact699 : FirstCountableTopology (sp49) :=
  propLogic35 _ _ _ fact672 Shared03.fact845 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact700 : SecondCountableTopology (sp49) :=
  propLogic35 _ _ _ fact671 Shared03.fact852 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact701 : ¬(BaireSpace (sp49)) :=
  propLogic30 _ _ _ Shared03.fact825 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact702 : T0Space (sp49) :=
  propLogic35 _ _ _ fact676 Shared03.fact856 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact703 : TopologyByExample.TDSpace (sp51) :=
  propLogic50 _ _ _ fact625 Shared00.fact474 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact704 : ¬(T1Space (sp51)) :=
  propLogic37 _ _ _ Shared00.fact477 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact705 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic37 _ _ _ Shared00.fact467 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact706 : ¬(T2Space (sp51)) :=
  propLogic37 _ _ _ Shared00.fact478 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact707 : TopologyByExample.DSpace (sp51) :=
  propLogic50 _ _ _ fact682 Shared00.fact459 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact708 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic37 _ _ _ Shared00.fact479 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact709 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic37 _ _ _ Shared00.fact473 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact710 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic28 _ _ _ fact635 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact711 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic28 _ _ _ fact637 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact712 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic28 _ _ _ fact643 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact713 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic28 _ _ _ fact642 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact714 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic28 _ _ _ fact647 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact715 : ¬(CompactSpace (sp51)) :=
  propLogic28 _ _ _ fact651 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact716 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic28 _ _ _ fact641 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact717 : ¬(PrespectralSpace (sp51)) :=
  propLogic28 _ _ _ fact654 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact718 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic50 _ _ _ fact657 Shared00.fact452 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact719 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic28 _ _ _ fact659 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact720 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic28 _ _ _ fact662 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact721 : ¬(Finite (sp51)) :=
  propLogic28 _ _ _ fact666 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact722 : ¬(Countable (sp51)) :=
  propLogic28 _ _ _ fact669 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact723 : FirstCountableTopology (sp51) :=
  propLogic50 _ _ _ fact672 Shared00.fact466 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact724 : SecondCountableTopology (sp51) :=
  propLogic50 _ _ _ fact671 Shared00.fact472 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact725 : ¬(BaireSpace (sp51)) :=
  propLogic37 _ _ _ Shared00.fact448 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact726 : T0Space (sp51) :=
  propLogic50 _ _ _ fact676 Shared00.fact476 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact727 : TopologyByExample.TDSpace (sp68) :=
  propLogic34 _ _ _ fact625 Shared03.fact849 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact728 : T1Space (sp68) :=
  propLogic34 _ _ _ fact624 Shared03.fact814 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact729 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact846 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact730 : ¬(T2Space (sp68)) :=
  propLogic29 _ _ _ Shared03.fact859 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact731 : TopologyByExample.DSpace (sp68) :=
  propLogic34 _ _ _ fact682 Shared03.fact815 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact732 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact816 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact733 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact817 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact734 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic29 _ _ _ Shared03.fact811 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact735 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact850 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact736 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact819 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact737 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact818 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact738 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic33 _ _ _ fact647 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact739 : ¬(CompactSpace (sp68)) :=
  propLogic33 _ _ _ fact651 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact740 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic33 _ _ _ fact641 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact741 : ¬(PrespectralSpace (sp68)) :=
  propLogic33 _ _ _ fact654 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact742 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic34 _ _ _ fact657 Shared02.fact110 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact743 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic33 _ _ _ fact659 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact744 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact863 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact745 : ¬(Finite (sp68)) :=
  propLogic29 _ _ _ Shared03.fact841 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact746 : ¬(Countable (sp68)) :=
  propLogic33 _ _ _ fact669 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact747 : FirstCountableTopology (sp68) :=
  propLogic34 _ _ _ fact672 Shared03.fact844 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact748 : SecondCountableTopology (sp68) :=
  propLogic34 _ _ _ fact671 Shared03.fact843 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact749 : ¬(BaireSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact824 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact750 : T0Space (sp68) :=
  propLogic34 _ _ _ fact676 Shared03.fact855 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact751 : TopologyByExample.TDSpace (sp48) :=
  propLogic36 _ _ fact626 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition752 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1613 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition753 : Nonempty (sp66) := by
  have h1614 : Nonempty TopologyByExample.NatUpperSpace := condition752
  let : Nonempty TopologyByExample.NatUpperSpace := h1614
  have h1612 : Nonempty (sp66) := inferInstance
  exact h1612
private theorem fact754 : ¬(T1Space (sp48)) :=
  have _h1615 : Nonempty (sp66) := condition753
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact755 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h1618 : Nonempty (sp66) := condition753
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact756 : ¬(T2Space (sp48)) :=
  have _h1621 : Nonempty (sp66) := condition753
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact757 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic31 _ _ fact630 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact758 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic31 _ _ fact631 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact759 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic31 _ _ fact632 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact760 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic31 _ _ fact636 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact761 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic31 _ _ fact638 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact762 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic31 _ _ fact644 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact763 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic31 _ _ fact645 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact764 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic31 _ _ fact648 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact765 : CompactSpace (sp48) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact766 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic31 _ _ fact653 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact767 : ¬(PrespectralSpace (sp48)) :=
  propLogic31 _ _ fact655 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact768 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic36 _ _ fact658 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact769 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic31 _ _ fact660 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact770 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h1650 : Nonempty (sp66) := condition753
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact771 : ¬(Finite (sp48)) :=
  propLogic31 _ _ fact667 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact772 : ¬(Countable (sp48)) :=
  propLogic31 _ _ fact670 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact773 : FirstCountableTopology (sp48) :=
  propLogic36 _ _ fact673 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact774 : SecondCountableTopology (sp48) :=
  propLogic36 _ _ fact674 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact775 : ¬(BaireSpace (sp48)) :=
  propLogic31 _ _ fact675 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact776 : T0Space (sp48) :=
  propLogic36 _ _ fact677 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact777 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic31 _ _ fact678 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition778 : Nonempty (CofiniteTopology ℕ) := by
  have h1670 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1670
  have h1669 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1670
    exact (inferInstance))
  exact h1669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition779 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1672 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition780 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h1671 : Nonempty (CofiniteTopology ℕ) := condition778
  let : Nonempty (CofiniteTopology ℕ) := h1671
  have h1673 : Nonempty TopologyByExample.NatTopScottSpace := condition779
  let : Nonempty TopologyByExample.NatTopScottSpace := h1673
  have h1668 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h1668
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition781 : Nonempty (sp49) := by
  have h1674 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition780
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1674
  have h1667 : Nonempty (sp49) := inferInstance
  exact h1667
private theorem fact782 : ¬(T1Space (sp23)) :=
  have _h1675 : Nonempty (sp49) := condition781
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact783 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h1678 : Nonempty (sp49) := condition781
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact784 : ¬(T2Space (sp23)) :=
  have _h1681 : Nonempty (sp49) := condition781
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact785 : TopologyByExample.DSpace (sp23) :=
  propLogic36 _ _ fact683 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact786 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic31 _ _ fact684 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact787 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic31 _ _ fact685 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact788 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic31 _ _ fact686 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact789 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic31 _ _ fact687 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact790 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic31 _ _ fact688 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact791 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic31 _ _ fact689 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact792 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic31 _ _ fact690 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact793 : CompactSpace (sp23) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact794 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic31 _ _ fact692 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact795 : ¬(PrespectralSpace (sp23)) :=
  propLogic31 _ _ fact693 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact796 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic36 _ _ fact694 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact797 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic31 _ _ fact695 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact798 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h1710 : Nonempty (sp49) := condition781
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact799 : ¬(Finite (sp23)) :=
  propLogic31 _ _ fact697 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact800 : ¬(Countable (sp23)) :=
  propLogic31 _ _ fact698 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact801 : FirstCountableTopology (sp23) :=
  propLogic36 _ _ fact699 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact802 : SecondCountableTopology (sp23) :=
  propLogic36 _ _ fact700 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact803 : ¬(BaireSpace (sp23)) :=
  propLogic31 _ _ fact701 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact804 : T0Space (sp23) :=
  propLogic36 _ _ fact702 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact805 : TopologyByExample.TDSpace (sp52) :=
  propLogic36 _ _ fact727 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition806 : Nonempty (sp68) := by
  have h1728 : Nonempty (CofiniteTopology ℕ) := condition778
  let : Nonempty (CofiniteTopology ℕ) := h1728
  have h1727 : Nonempty (sp68) := inferInstance
  exact h1727
private theorem fact807 : ¬(T1Space (sp52)) :=
  have _h1729 : Nonempty (sp68) := condition806
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact808 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1732 : Nonempty (sp68) := condition806
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact809 : ¬(T2Space (sp52)) :=
  have _h1735 : Nonempty (sp68) := condition806
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact810 : TopologyByExample.DSpace (sp52) :=
  propLogic36 _ _ fact731 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact811 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic31 _ _ fact732 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact812 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic31 _ _ fact733 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact813 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic31 _ _ fact734 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact814 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic31 _ _ fact735 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact815 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic31 _ _ fact736 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact816 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic31 _ _ fact737 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact817 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic31 _ _ fact738 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact818 : CompactSpace (sp52) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact819 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic31 _ _ fact740 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact820 : ¬(PrespectralSpace (sp52)) :=
  propLogic31 _ _ fact741 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact821 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic36 _ _ fact742 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact822 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic31 _ _ fact743 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact823 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1764 : Nonempty (sp68) := condition806
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact824 : ¬(Finite (sp52)) :=
  propLogic31 _ _ fact745 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact825 : ¬(Countable (sp52)) :=
  propLogic31 _ _ fact746 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact826 : FirstCountableTopology (sp52) :=
  propLogic36 _ _ fact747 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact827 : SecondCountableTopology (sp52) :=
  propLogic36 _ _ fact748 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact828 : ¬(BaireSpace (sp52)) :=
  propLogic31 _ _ fact749 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact829 : T0Space (sp52) :=
  propLogic36 _ _ fact750 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact830 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic31 _ _ fact2 («conditional_rule.closed-extension-t-d» (X := (sp62)))
private theorem fact831 : ¬(T1Space (sp39)) :=
  have _h1781 : Nonempty (sp62) := condition122
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp62)))
private theorem fact832 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h1784 : Nonempty (sp62) := condition122
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp62)))
private theorem fact833 : ¬(T2Space (sp39)) :=
  have _h1787 : Nonempty (sp62) := condition122
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp62)))
private theorem fact834 : TopologyByExample.DSpace (sp39) :=
  propLogic36 _ _ fact6 («conditional_rule.closed-extension-d-space» (X := (sp62)))
private theorem fact835 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic31 _ _ fact7 («conditional_rule.closed-extension-well-filtered» (X := (sp62)))
private theorem fact836 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic31 _ _ fact8 («conditional_rule.closed-extension-sober» (X := (sp62)))
private theorem fact837 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic27 _ _ fact9 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp62)))
private theorem fact838 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic39 _ _ _ fact10 («conditional_rule.closed-extension-scott» (X := (sp62)))
private theorem fact839 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic31 _ _ fact11 («conditional_rule.closed-extension-b-space» (X := (sp62)))
private theorem fact840 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic31 _ _ fact12 («conditional_rule.closed-extension-c-space» (X := (sp62)))
private theorem fact841 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic31 _ _ fact13 («conditional_rule.closed-extension-core-compact» (X := (sp62)))
private theorem fact842 : ¬(CompactSpace (sp39)) :=
  propLogic31 _ _ fact14 («conditional_rule.closed-extension-compact» (X := (sp62)))
private theorem fact843 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic31 _ _ fact15 («conditional_rule.closed-extension-locally-compact» (X := (sp62)))
private theorem fact844 : ¬(PrespectralSpace (sp39)) :=
  propLogic31 _ _ fact16 («conditional_rule.closed-extension-compact-open-basis» (X := (sp62)))
private theorem fact845 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic31 _ _ fact17 («conditional_rule.closed-extension-coherent» (X := (sp62)))
private theorem fact846 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic31 _ _ fact18 («conditional_rule.closed-extension-noetherian» (X := (sp62)))
private theorem fact847 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h1816 : Nonempty (sp62) := condition122
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact848 : ¬(Finite (sp39)) :=
  propLogic31 _ _ fact20 («conditional_rule.closed-extension-finite» (X := (sp62)))
private theorem fact849 : ¬(Countable (sp39)) :=
  propLogic31 _ _ fact21 («conditional_rule.closed-extension-countable» (X := (sp62)))
private theorem fact850 : ¬(FirstCountableTopology (sp39)) :=
  propLogic31 _ _ fact22 («conditional_rule.closed-extension-first-countable» (X := (sp62)))
private theorem fact851 : ¬(SecondCountableTopology (sp39)) :=
  propLogic31 _ _ fact23 («conditional_rule.closed-extension-second-countable» (X := (sp62)))
private theorem fact852 : BaireSpace (sp39) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp62)))
private theorem fact853 : T0Space (sp39) :=
  propLogic36 _ _ fact25 («conditional_rule.closed-extension-t0» (X := (sp62)))
private theorem fact854 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic31 _ _ fact58 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact855 : ¬(T1Space (sp18)) :=
  have _h1833 : Nonempty (sp44) := condition173
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact856 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1836 : Nonempty (sp44) := condition173
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact857 : ¬(T2Space (sp18)) :=
  have _h1839 : Nonempty (sp44) := condition173
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact858 : TopologyByExample.DSpace (sp18) :=
  propLogic36 _ _ fact62 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact859 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic31 _ _ fact63 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact860 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic31 _ _ fact64 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact861 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic27 _ _ fact65 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact862 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic118 _ _ _ fact66 fact62 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact863 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic31 _ _ fact67 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact864 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic31 _ _ fact68 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact865 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic31 _ _ fact69 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact866 : ¬(CompactSpace (sp18)) :=
  propLogic31 _ _ fact70 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact867 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic31 _ _ fact71 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact868 : ¬(PrespectralSpace (sp18)) :=
  propLogic31 _ _ fact72 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact869 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic31 _ _ fact73 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact870 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic31 _ _ fact74 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact871 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1868 : Nonempty (sp44) := condition173
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact872 : ¬(Finite (sp18)) :=
  propLogic31 _ _ fact76 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact873 : ¬(Countable (sp18)) :=
  propLogic31 _ _ fact77 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact874 : ¬(FirstCountableTopology (sp18)) :=
  propLogic31 _ _ fact78 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact875 : ¬(SecondCountableTopology (sp18)) :=
  propLogic31 _ _ fact79 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact876 : BaireSpace (sp18) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact877 : T0Space (sp18) :=
  propLogic36 _ _ fact81 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact878 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic31 _ _ fact82 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact879 : ¬(T1Space (sp10)) :=
  have _h1885 : Nonempty (sp33) := condition199
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact880 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1888 : Nonempty (sp33) := condition199
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact881 : ¬(T2Space (sp10)) :=
  have _h1891 : Nonempty (sp33) := condition199
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact882 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic31 _ _ fact90 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact883 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic31 _ _ fact91 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact884 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic31 _ _ fact92 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact885 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic27 _ _ fact94 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact886 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic39 _ _ _ fact96 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact887 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic31 _ _ fact98 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact888 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic31 _ _ fact100 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact889 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic36 _ _ fact101 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact890 : ¬(CompactSpace (sp10)) :=
  propLogic31 _ _ fact103 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact891 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic31 _ _ fact104 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact892 : ¬(PrespectralSpace (sp10)) :=
  propLogic31 _ _ fact106 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact893 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic31 _ _ fact107 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact894 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic31 _ _ fact109 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact895 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1920 : Nonempty (sp33) := condition199
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact896 : ¬(Finite (sp10)) :=
  propLogic31 _ _ fact113 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact897 : ¬(Countable (sp10)) :=
  propLogic31 _ _ fact115 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact898 : ¬(FirstCountableTopology (sp10)) :=
  propLogic31 _ _ fact116 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact899 : ¬(SecondCountableTopology (sp10)) :=
  propLogic31 _ _ fact117 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact900 : BaireSpace (sp10) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact901 : T0Space (sp10) :=
  propLogic36 _ _ fact120 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact902 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic14 _ _ fact121 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact903 : ¬(T1Space (sp16)) :=
  propLogic13 _ _ fact902 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp16)))
private theorem fact904 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic14 _ _ fact137 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact905 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic13 _ _ fact904 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp16)))
private theorem fact906 : TopologyByExample.PathPreconnectedSpace (sp16) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp43)))
private theorem fact907 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp43)) :=
  have _h1947 : Nonempty (sp62) := condition122
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp62)))
private theorem fact908 : ¬(TopologyByExample.ArcConnectedSpace (sp16)) :=
  propLogic12 _ _ fact907 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp43)))
private theorem fact909 : ¬(T2Space (sp16)) :=
  propLogic24 _ _ _ fact906 fact908 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp16)))
private theorem fact910 : TopologyByExample.DSpace (sp16) :=
  propLogic16 _ _ fact126 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact911 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic14 _ _ fact127 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact912 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic14 _ _ fact128 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact913 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic12 _ _ fact129 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact914 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic97 _ _ _ fact130 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact915 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic14 _ _ fact131 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact916 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic14 _ _ fact132 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact917 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic14 _ _ fact133 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact918 : CompactSpace (sp16) :=
  propLogic16 _ _ fact134 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact919 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic14 _ _ fact135 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact920 : ¬(PrespectralSpace (sp16)) :=
  propLogic14 _ _ fact136 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact921 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic14 _ _ fact138 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact922 : LocallyPathConnectedSpace (sp16) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp43)))
private theorem fact923 : LocallyConnectedSpace (sp16) :=
  propLogic1 _ _ fact922 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp16)))
private theorem fact924 : CountablyCompactSpace (sp43) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp62)))
private theorem fact925 : CountablyCompactSpace (sp16) :=
  propLogic16 _ _ fact924 («conditional_rule.closed-extension-countably-compact» (X := (sp43)))
private theorem fact926 : ¬(FirstCountableTopology (sp16)) :=
  propLogic14 _ _ fact142 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact927 : ¬(PerfectlyNormalSpace (sp16)) :=
  propLogic43 _ _ _ fact925 fact926 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp16)))
private theorem fact928 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic43 _ _ _ fact923 fact927 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp16)))
private theorem fact929 : ¬(Finite (sp16)) :=
  propLogic14 _ _ fact140 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact930 : ¬(Countable (sp16)) :=
  propLogic14 _ _ fact141 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact931 : ¬(SecondCountableTopology (sp16)) :=
  propLogic14 _ _ fact143 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact932 : BaireSpace (sp16) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact933 : T0Space (sp16) :=
  propLogic16 _ _ fact145 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact934 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic14 _ _ fact172 («conditional_rule.closed-extension-t-d» (X := (sp19)))
private theorem fact935 : ¬(T1Space (sp3)) :=
  propLogic13 _ _ fact934 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact936 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic14 _ _ fact188 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact937 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic13 _ _ fact936 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp3)))
private theorem fact938 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp19)))
private theorem fact939 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp19)) :=
  have _h2012 : Nonempty (sp44) := condition173
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp44)))
private theorem fact940 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic12 _ _ fact939 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp19)))
private theorem fact941 : ¬(T2Space (sp3)) :=
  propLogic24 _ _ _ fact938 fact940 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact942 : TopologyByExample.DSpace (sp3) :=
  propLogic16 _ _ fact177 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact943 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic14 _ _ fact178 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact944 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic14 _ _ fact179 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact945 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic12 _ _ fact180 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact946 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic18 _ _ _ fact181 fact177 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact947 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic14 _ _ fact182 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact948 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic14 _ _ fact183 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact949 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic14 _ _ fact184 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact950 : CompactSpace (sp3) :=
  propLogic16 _ _ fact185 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact951 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic14 _ _ fact186 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact952 : ¬(PrespectralSpace (sp3)) :=
  propLogic14 _ _ fact187 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact953 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic14 _ _ fact189 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact954 : LocallyPathConnectedSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp19)))
private theorem fact955 : LocallyConnectedSpace (sp3) :=
  propLogic1 _ _ fact954 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact956 : CountablyCompactSpace (sp19) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp44)))
private theorem fact957 : CountablyCompactSpace (sp3) :=
  propLogic16 _ _ fact956 («conditional_rule.closed-extension-countably-compact» (X := (sp19)))
private theorem fact958 : ¬(FirstCountableTopology (sp3)) :=
  propLogic14 _ _ fact193 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact959 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic43 _ _ _ fact957 fact958 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact960 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic43 _ _ _ fact955 fact959 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact961 : ¬(Finite (sp3)) :=
  propLogic14 _ _ fact191 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact962 : ¬(Countable (sp3)) :=
  propLogic14 _ _ fact192 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact963 : ¬(SecondCountableTopology (sp3)) :=
  propLogic14 _ _ fact194 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact964 : BaireSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact965 : T0Space (sp3) :=
  propLogic16 _ _ fact196 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact966 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic14 _ _ fact197 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact967 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic14 _ _ fact203 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact968 : ¬(T1Space (sp1)) :=
  propLogic13 _ _ fact967 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact969 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic14 _ _ fact214 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact970 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic13 _ _ fact969 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact971 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact972 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2079 : Nonempty (sp33) := condition199
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp33)))
private theorem fact973 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic12 _ _ fact972 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact974 : ¬(T2Space (sp1)) :=
  propLogic24 _ _ _ fact971 fact973 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact975 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic14 _ _ fact204 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact976 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic14 _ _ fact205 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact977 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic12 _ _ fact206 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact978 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic97 _ _ _ fact207 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact979 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic14 _ _ fact208 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact980 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic14 _ _ fact209 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact981 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic16 _ _ fact210 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact982 : CompactSpace (sp1) :=
  propLogic16 _ _ fact211 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact983 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic14 _ _ fact212 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact984 : ¬(PrespectralSpace (sp1)) :=
  propLogic14 _ _ fact213 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact985 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic14 _ _ fact215 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact986 : LocallyPathConnectedSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp14)))
private theorem fact987 : LocallyConnectedSpace (sp1) :=
  propLogic1 _ _ fact986 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact988 : CountablyCompactSpace (sp14) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp33)))
private theorem fact989 : CountablyCompactSpace (sp1) :=
  propLogic16 _ _ fact988 («conditional_rule.closed-extension-countably-compact» (X := (sp14)))
private theorem fact990 : ¬(FirstCountableTopology (sp1)) :=
  propLogic14 _ _ fact219 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact991 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic43 _ _ _ fact989 fact990 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact992 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic43 _ _ _ fact987 fact991 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact993 : ¬(Finite (sp1)) :=
  propLogic14 _ _ fact217 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact994 : ¬(Countable (sp1)) :=
  propLogic14 _ _ fact218 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact995 : ¬(SecondCountableTopology (sp1)) :=
  propLogic14 _ _ fact220 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact996 : BaireSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact997 : T0Space (sp1) :=
  propLogic16 _ _ fact222 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact998 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic31 _ _ fact247 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact999 : ¬(T1Space (sp13)) :=
  have _h2132 : Nonempty (sp37) := condition323
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1000 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2135 : Nonempty (sp37) := condition323
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1001 : ¬(T2Space (sp13)) :=
  have _h2138 : Nonempty (sp37) := condition323
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1002 : TopologyByExample.DSpace (sp13) :=
  propLogic36 _ _ fact251 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1003 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic31 _ _ fact252 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1004 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic31 _ _ fact253 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1005 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic27 _ _ fact254 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1006 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic118 _ _ _ fact255 fact251 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1007 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic31 _ _ fact256 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1008 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic31 _ _ fact257 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1009 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic31 _ _ fact258 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1010 : ¬(CompactSpace (sp13)) :=
  propLogic31 _ _ fact259 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1011 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic31 _ _ fact260 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1012 : ¬(PrespectralSpace (sp13)) :=
  propLogic31 _ _ fact261 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1013 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic36 _ _ fact262 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1014 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic31 _ _ fact263 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1015 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2167 : Nonempty (sp37) := condition323
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1016 : ¬(Finite (sp13)) :=
  propLogic31 _ _ fact265 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1017 : ¬(Countable (sp13)) :=
  propLogic31 _ _ fact266 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1018 : ¬(FirstCountableTopology (sp13)) :=
  propLogic31 _ _ fact267 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1019 : ¬(SecondCountableTopology (sp13)) :=
  propLogic31 _ _ fact268 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1020 : BaireSpace (sp13) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1021 : T0Space (sp13) :=
  propLogic36 _ _ fact270 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1022 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic31 _ _ fact271 («conditional_rule.closed-extension-t-d» (X := (sp58)))
private theorem fact1023 : ¬(T1Space (sp31)) :=
  have _h2184 : Nonempty (sp58) := condition348
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1024 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2187 : Nonempty (sp58) := condition348
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1025 : ¬(T2Space (sp31)) :=
  have _h2190 : Nonempty (sp58) := condition348
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1026 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic31 _ _ fact275 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1027 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic31 _ _ fact276 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1028 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic31 _ _ fact277 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1029 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic27 _ _ fact278 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1030 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic39 _ _ _ fact279 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1031 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic31 _ _ fact280 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1032 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic31 _ _ fact281 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1033 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic36 _ _ fact282 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1034 : ¬(CompactSpace (sp31)) :=
  propLogic31 _ _ fact283 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1035 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic31 _ _ fact284 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1036 : ¬(PrespectralSpace (sp31)) :=
  propLogic31 _ _ fact285 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1037 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic36 _ _ fact286 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1038 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic31 _ _ fact287 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1039 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2219 : Nonempty (sp58) := condition348
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1040 : ¬(Finite (sp31)) :=
  propLogic31 _ _ fact289 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1041 : ¬(Countable (sp31)) :=
  propLogic31 _ _ fact290 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1042 : ¬(FirstCountableTopology (sp31)) :=
  propLogic31 _ _ fact291 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1043 : ¬(SecondCountableTopology (sp31)) :=
  propLogic31 _ _ fact292 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1044 : BaireSpace (sp31) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1045 : T0Space (sp31) :=
  propLogic36 _ _ fact294 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1046 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic14 _ _ fact320 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact1047 : ¬(T1Space (sp2)) :=
  propLogic13 _ _ fact1046 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1048 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic14 _ _ fact328 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1049 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic2 _ _ fact1048 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1050 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp17)))
private theorem fact1051 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp17)) :=
  have _h2246 : Nonempty (sp37) := condition323
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp37)))
private theorem fact1052 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic12 _ _ fact1051 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp17)))
private theorem fact1053 : ¬(T2Space (sp2)) :=
  propLogic24 _ _ _ fact1050 fact1052 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1054 : TopologyByExample.DSpace (sp2) :=
  propLogic16 _ _ fact327 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1055 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic14 _ _ fact329 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1056 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic12 _ _ fact330 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1057 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic18 _ _ _ fact331 fact327 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1058 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic14 _ _ fact332 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1059 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic14 _ _ fact333 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1060 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic14 _ _ fact334 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1061 : CompactSpace (sp2) :=
  propLogic16 _ _ fact335 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1062 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic14 _ _ fact336 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1063 : ¬(PrespectralSpace (sp2)) :=
  propLogic14 _ _ fact337 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1064 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic16 _ _ fact338 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1065 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic14 _ _ fact339 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1066 : LocallyPathConnectedSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp17)))
private theorem fact1067 : LocallyConnectedSpace (sp2) :=
  propLogic1 _ _ fact1066 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact1068 : CountablyCompactSpace (sp17) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp37)))
private theorem fact1069 : CountablyCompactSpace (sp2) :=
  propLogic16 _ _ fact1068 («conditional_rule.closed-extension-countably-compact» (X := (sp17)))
private theorem fact1070 : ¬(FirstCountableTopology (sp2)) :=
  propLogic14 _ _ fact343 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1071 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic43 _ _ _ fact1069 fact1070 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp2)))
private theorem fact1072 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic43 _ _ _ fact1067 fact1071 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp2)))
private theorem fact1073 : ¬(Finite (sp2)) :=
  propLogic14 _ _ fact341 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1074 : ¬(Countable (sp2)) :=
  propLogic14 _ _ fact342 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1075 : ¬(SecondCountableTopology (sp2)) :=
  propLogic14 _ _ fact344 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1076 : BaireSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1077 : T0Space (sp2) :=
  propLogic16 _ _ fact346 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1078 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic14 _ _ fact347 («conditional_rule.closed-extension-t-d» (X := (sp36)))
private theorem fact1079 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic14 _ _ fact352 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1080 : ¬(T1Space (sp12)) :=
  propLogic13 _ _ fact1079 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp12)))
private theorem fact1081 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic14 _ _ fact353 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1082 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic2 _ _ fact1081 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp12)))
private theorem fact1083 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp36)))
private theorem fact1084 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp36)) :=
  have _h2313 : Nonempty (sp58) := condition348
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp58)))
private theorem fact1085 : ¬(TopologyByExample.ArcConnectedSpace (sp12)) :=
  propLogic12 _ _ fact1084 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp36)))
private theorem fact1086 : ¬(T2Space (sp12)) :=
  propLogic24 _ _ _ fact1083 fact1085 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp12)))
private theorem fact1087 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic14 _ _ fact354 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1088 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic12 _ _ fact355 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1089 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic97 _ _ _ fact356 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1090 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic14 _ _ fact357 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1091 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic14 _ _ fact358 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1092 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic16 _ _ fact359 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1093 : CompactSpace (sp12) :=
  propLogic16 _ _ fact360 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1094 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic14 _ _ fact361 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1095 : ¬(PrespectralSpace (sp12)) :=
  propLogic14 _ _ fact362 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1096 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic16 _ _ fact363 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1097 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic14 _ _ fact364 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1098 : LocallyPathConnectedSpace (sp12) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp36)))
private theorem fact1099 : LocallyConnectedSpace (sp12) :=
  propLogic1 _ _ fact1098 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp12)))
private theorem fact1100 : CountablyCompactSpace (sp36) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp58)))
private theorem fact1101 : CountablyCompactSpace (sp12) :=
  propLogic16 _ _ fact1100 («conditional_rule.closed-extension-countably-compact» (X := (sp36)))
private theorem fact1102 : ¬(FirstCountableTopology (sp12)) :=
  propLogic14 _ _ fact368 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1103 : ¬(PerfectlyNormalSpace (sp12)) :=
  propLogic43 _ _ _ fact1101 fact1102 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp12)))
private theorem fact1104 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic43 _ _ _ fact1099 fact1103 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp12)))
private theorem fact1105 : ¬(Finite (sp12)) :=
  propLogic14 _ _ fact366 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1106 : ¬(Countable (sp12)) :=
  propLogic14 _ _ fact367 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1107 : ¬(SecondCountableTopology (sp12)) :=
  propLogic14 _ _ fact369 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1108 : BaireSpace (sp12) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1109 : T0Space (sp12) :=
  propLogic16 _ _ fact371 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1110 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact65 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1111 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic30 _ _ _ fact1110 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1112 : ¬(T1Space (sp5)) :=
  propLogic26 _ _ _ Shared03.fact1028 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1113 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact812 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1114 : ¬(T2Space (sp5)) :=
  propLogic26 _ _ _ Shared02.fact831 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1115 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic33 _ _ _ Shared03.fact464 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1116 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic30 _ _ _ fact1115 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1117 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact70 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1118 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic30 _ _ _ fact1117 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1119 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact63 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1120 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic30 _ _ _ fact1119 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1121 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic29 _ _ _ Shared00.fact32 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1122 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic30 _ _ _ fact1121 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1123 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic34 _ _ _ Shared03.fact468 Shared00.fact59 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1124 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic35 _ _ _ Shared03.fact1268 fact1123 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1125 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact37 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1126 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic30 _ _ _ fact1125 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1127 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact39 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1128 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic30 _ _ _ fact1127 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1129 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact48 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1130 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic30 _ _ _ fact1129 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1131 : ¬(CompactSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact43 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1132 : ¬(CompactSpace (sp5)) :=
  propLogic30 _ _ _ fact1131 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1133 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact54 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1134 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic30 _ _ _ fact1133 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1135 : ¬(PrespectralSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact47 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1136 : ¬(PrespectralSpace (sp5)) :=
  propLogic30 _ _ _ fact1135 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1137 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic26 _ _ _ Shared03.fact627 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1138 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic26 _ _ _ Shared03.fact1017 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1139 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact836 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1140 : ¬(Finite (sp5)) :=
  propLogic26 _ _ _ Shared01.fact492 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1141 : Countable (sp59) :=
  propLogic16 _ _ Shared01.fact258 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1142 : Countable (sp26) :=
  propLogic34 _ _ _ Shared03.fact463 fact1141 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1143 : Countable (sp5) :=
  propLogic35 _ _ _ Shared03.fact1010 fact1142 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1144 : ¬(FirstCountableTopology (sp26)) :=
  propLogic29 _ _ _ Shared00.fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1145 : ¬(FirstCountableTopology (sp5)) :=
  propLogic30 _ _ _ fact1144 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1146 : ¬(SecondCountableTopology (sp26)) :=
  propLogic29 _ _ _ Shared00.fact60 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1147 : ¬(SecondCountableTopology (sp5)) :=
  propLogic30 _ _ _ fact1146 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1148 : BaireSpace (sp26) :=
  propLogic34 _ _ _ Shared03.fact455 Shared00.fact38 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1149 : BaireSpace (sp5) :=
  propLogic35 _ _ _ Shared03.fact1035 fact1148 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1150 : T0Space (sp26) :=
  propLogic34 _ _ _ Shared03.fact470 Shared00.fact67 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1151 : T0Space (sp5) :=
  propLogic35 _ _ _ Shared03.fact673 fact1150 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1152 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic31 _ _ fact396 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact1153 : ¬(T1Space (sp30)) :=
  have _h2450 : Nonempty (sp57) := condition438
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp57)))
private theorem fact1154 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h2453 : Nonempty (sp57) := condition438
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp57)))
private theorem fact1155 : ¬(T2Space (sp30)) :=
  have _h2456 : Nonempty (sp57) := condition438
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp57)))
private theorem fact1156 : TopologyByExample.DSpace (sp30) :=
  propLogic36 _ _ fact400 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1157 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic31 _ _ fact401 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1158 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic31 _ _ fact402 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1159 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic27 _ _ fact403 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1160 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic118 _ _ _ fact34 fact400 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1161 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic31 _ _ fact404 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1162 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic31 _ _ fact37 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1163 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic31 _ _ fact39 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1164 : ¬(CompactSpace (sp30)) :=
  propLogic31 _ _ fact405 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1165 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic31 _ _ fact42 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1166 : ¬(PrespectralSpace (sp30)) :=
  propLogic31 _ _ fact406 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1167 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic31 _ _ fact45 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1168 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic31 _ _ fact407 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1169 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h2485 : Nonempty (sp57) := condition438
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1170 : ¬(Finite (sp30)) :=
  propLogic31 _ _ fact409 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1171 : Countable (sp30) :=
  propLogic36 _ _ fact410 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1172 : ¬(FirstCountableTopology (sp30)) :=
  propLogic31 _ _ fact51 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1173 : ¬(SecondCountableTopology (sp30)) :=
  propLogic31 _ _ fact53 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1174 : BaireSpace (sp30) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1175 : T0Space (sp30) :=
  propLogic36 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact1176 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic31 _ _ fact1111 («conditional_rule.open-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1177 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2503 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1178 : Nonempty (sp5) := by
  have h2504 : Nonempty TopologyByExample.PosetTwoZeros := condition1177
  let : Nonempty TopologyByExample.PosetTwoZeros := h2504
  have h2502 : Nonempty (sp5) := inferInstance
  exact h2502
private theorem fact1179 : ¬(T1Space (sp0)) :=
  have _h2505 : Nonempty (sp5) := condition1178
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp5)))
private theorem fact1180 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2508 : Nonempty (sp5) := condition1178
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp5)))
private theorem fact1181 : ¬(T2Space (sp0)) :=
  have _h2511 : Nonempty (sp5) := condition1178
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp5)))
private theorem fact1182 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic31 _ _ fact1116 («conditional_rule.open-extension-d-space» (X := (sp5)))
private theorem fact1183 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic31 _ _ fact1118 («conditional_rule.open-extension-well-filtered» (X := (sp5)))
private theorem fact1184 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic31 _ _ fact1120 («conditional_rule.open-extension-sober» (X := (sp5)))
private theorem fact1185 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic31 _ _ fact1122 («conditional_rule.open-extension-alexandrov» (X := (sp5)))
private theorem fact1186 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic36 _ _ fact1124 («conditional_rule.open-extension-scott» (X := (sp5)))
private theorem fact1187 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic31 _ _ fact1126 («conditional_rule.open-extension-b-space» (X := (sp5)))
private theorem fact1188 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic31 _ _ fact1128 («conditional_rule.open-extension-c-space» (X := (sp5)))
private theorem fact1189 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic31 _ _ fact1130 («conditional_rule.open-extension-core-compact» (X := (sp5)))
private theorem fact1190 : CompactSpace (sp0) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp5)))
private theorem fact1191 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic31 _ _ fact1134 («conditional_rule.open-extension-locally-compact» (X := (sp5)))
private theorem fact1192 : ¬(PrespectralSpace (sp0)) :=
  propLogic31 _ _ fact1136 («conditional_rule.open-extension-compact-open-basis» (X := (sp5)))
private theorem fact1193 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic31 _ _ fact1137 («conditional_rule.open-extension-coherent» (X := (sp5)))
private theorem fact1194 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic31 _ _ fact1138 («conditional_rule.open-extension-noetherian» (X := (sp5)))
private theorem fact1195 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2540 : Nonempty (sp5) := condition1178
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact1196 : ¬(Finite (sp0)) :=
  propLogic31 _ _ fact1140 («conditional_rule.open-extension-finite» (X := (sp5)))
private theorem fact1197 : Countable (sp0) :=
  propLogic36 _ _ fact1143 («conditional_rule.open-extension-countable» (X := (sp5)))
private theorem fact1198 : ¬(FirstCountableTopology (sp0)) :=
  propLogic31 _ _ fact1145 («conditional_rule.open-extension-first-countable» (X := (sp5)))
private theorem fact1199 : ¬(SecondCountableTopology (sp0)) :=
  propLogic31 _ _ fact1147 («conditional_rule.open-extension-second-countable» (X := (sp5)))
private theorem fact1200 : BaireSpace (sp0) :=
  propLogic36 _ _ fact1149 («conditional_rule.open-extension-baire» (X := (sp5)))
private theorem fact1201 : T0Space (sp0) :=
  propLogic36 _ _ fact1151 («conditional_rule.open-extension-t0» (X := (sp5)))
private theorem fact1202 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic14 _ _ fact437 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1203 : ¬(T1Space (sp11)) :=
  propLogic13 _ _ fact1202 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1204 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic14 _ _ fact453 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1205 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic13 _ _ fact1204 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp11)))
private theorem fact1206 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1207 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have _h2567 : Nonempty (sp57) := condition438
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp57)))
private theorem fact1208 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic12 _ _ fact1207 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1209 : ¬(T2Space (sp11)) :=
  propLogic24 _ _ _ fact1206 fact1208 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1210 : TopologyByExample.DSpace (sp11) :=
  propLogic16 _ _ fact442 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1211 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic14 _ _ fact443 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1212 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic14 _ _ fact444 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1213 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic12 _ _ fact445 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1214 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic18 _ _ _ fact446 fact442 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1215 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic14 _ _ fact447 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1216 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic14 _ _ fact448 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1217 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic14 _ _ fact449 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1218 : CompactSpace (sp11) :=
  propLogic16 _ _ fact450 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1219 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic14 _ _ fact451 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1220 : ¬(PrespectralSpace (sp11)) :=
  propLogic14 _ _ fact452 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1221 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic14 _ _ fact454 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1222 : LocallyPathConnectedSpace (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp35)))
private theorem fact1223 : LocallyConnectedSpace (sp11) :=
  propLogic1 _ _ fact1222 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1224 : CountablyCompactSpace (sp35) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp57)))
private theorem fact1225 : CountablyCompactSpace (sp11) :=
  propLogic16 _ _ fact1224 («conditional_rule.closed-extension-countably-compact» (X := (sp35)))
private theorem fact1226 : ¬(FirstCountableTopology (sp11)) :=
  propLogic14 _ _ fact458 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1227 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic43 _ _ _ fact1225 fact1226 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact1228 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic43 _ _ _ fact1223 fact1227 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact1229 : ¬(Finite (sp11)) :=
  propLogic14 _ _ fact456 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1230 : Countable (sp11) :=
  propLogic16 _ _ fact457 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1231 : ¬(SecondCountableTopology (sp11)) :=
  propLogic14 _ _ fact459 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1232 : BaireSpace (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1233 : T0Space (sp11) :=
  propLogic16 _ _ fact461 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1234 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic31 _ _ fact462 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1235 : ¬(T1Space (sp53)) :=
  have _h2622 : Nonempty (sp69) := condition512
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1236 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h2625 : Nonempty (sp69) := condition512
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1237 : ¬(T2Space (sp53)) :=
  have _h2628 : Nonempty (sp69) := condition512
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1238 : TopologyByExample.DSpace (sp53) :=
  propLogic36 _ _ fact466 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1239 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic31 _ _ fact467 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1240 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic31 _ _ fact468 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1241 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic27 _ _ fact469 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1242 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic39 _ _ _ fact470 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1243 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic31 _ _ fact471 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1244 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic31 _ _ fact472 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1245 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic31 _ _ fact473 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1246 : ¬(CompactSpace (sp53)) :=
  propLogic31 _ _ fact474 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1247 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic31 _ _ fact475 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1248 : ¬(PrespectralSpace (sp53)) :=
  propLogic31 _ _ fact476 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1249 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic36 _ _ fact477 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1250 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic31 _ _ fact478 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1251 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h2657 : Nonempty (sp69) := condition512
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1252 : ¬(Finite (sp53)) :=
  propLogic31 _ _ fact480 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1253 : Countable (sp53) :=
  propLogic36 _ _ fact481 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1254 : ¬(FirstCountableTopology (sp53)) :=
  propLogic31 _ _ fact482 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1255 : ¬(SecondCountableTopology (sp53)) :=
  propLogic31 _ _ fact483 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1256 : BaireSpace (sp53) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1257 : T0Space (sp53) :=
  propLogic36 _ _ fact485 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1258 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
private theorem fact1259 : T2Space TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1258 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1260 : T1Space TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1259 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1261 : TopologyByExample.TDSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1260 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1262 : TopologyByExample.TDSpace (sp64) :=
  propLogic50 _ _ _ Shared01.fact27 fact1261 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1263 : T1Space (sp64) :=
  propLogic50 _ _ _ Shared01.fact23 fact1260 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1264 : TopologyByExample.KCSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1259 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1265 : TopologyByExample.KCSpace (sp64) :=
  propLogic50 _ _ _ Shared01.fact13 fact1264 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1266 : T2Space (sp64) :=
  propLogic50 _ _ _ Shared01.fact12 fact1259 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1267 : TopologyByExample.DSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1260 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1268 : TopologyByExample.DSpace (sp64) :=
  propLogic50 _ _ _ Shared01.fact24 fact1267 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1269 : TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1264 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1270 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic50 _ _ _ Shared01.fact29 fact1269 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1271 : TopologyByExample.SoberSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1259 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1272 : TopologyByExample.SoberSpace (sp64) :=
  propLogic50 _ _ _ Shared01.fact21 fact1271 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1273 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic28 _ _ _ Shared01.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1274 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic28 _ _ _ Shared01.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1275 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic28 _ _ _ Shared01.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1276 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic28 _ _ _ Shared01.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1277 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic28 _ _ _ Shared01.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1278 : ¬(CompactSpace (sp64)) :=
  propLogic28 _ _ _ Shared01.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1279 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic28 _ _ _ Shared01.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1280 : ¬(PrespectralSpace (sp64)) :=
  propLogic28 _ _ _ Shared01.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1281 : TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1264 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1282 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic50 _ _ _ Shared01.fact14 fact1281 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1283 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic28 _ _ _ Shared01.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1284 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
private theorem fact1285 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1284 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1286 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1285 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1287 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic13 _ _ fact1286 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1288 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic37 _ _ _ fact1287 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1289 : ¬(Finite (sp64)) :=
  propLogic28 _ _ _ Shared01.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1290 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
private theorem fact1291 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
private theorem fact1292 : Countable TopologyByExample.IrregularLattice :=
  propLogic41 _ _ _ fact1290 fact1291 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1293 : Countable (sp64) :=
  propLogic50 _ _ _ Shared01.fact3 fact1292 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1294 : ¬(FirstCountableTopology (sp64)) :=
  propLogic28 _ _ _ Shared01.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1295 : ¬(SecondCountableTopology (sp64)) :=
  propLogic28 _ _ _ Shared01.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1296 : BaireSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1291 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1297 : BaireSpace (sp64) :=
  propLogic50 _ _ _ Shared01.fact8 fact1296 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1298 : T0Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1291 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1299 : T0Space (sp64) :=
  propLogic50 _ _ _ Shared01.fact10 fact1298 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1300 : ¬(T1Space (sp26)) :=
  propLogic29 _ _ _ Shared00.fact68 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1301 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact53 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1302 : ¬(T2Space (sp26)) :=
  propLogic29 _ _ _ Shared00.fact69 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1303 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic34 _ _ _ Shared03.fact458 Shared00.fact41 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1304 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact56 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1305 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact71 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1306 : ¬(Finite (sp26)) :=
  propLogic29 _ _ _ Shared00.fact50 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1307 : TopologyByExample.DSpace (sp59) :=
  propLogic16 _ _ Shared01.fact268 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1308 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic14 _ _ fact510 («conditional_rule.closed-extension-t-d» (X := (sp54)))
private theorem fact1309 : ¬(T1Space (sp27)) :=
  propLogic13 _ _ fact1308 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp27)))
private theorem fact1310 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic14 _ _ fact517 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1311 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic2 _ _ fact1310 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp27)))
private theorem fact1312 : TopologyByExample.PathPreconnectedSpace (sp27) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp54)))
private theorem fact1313 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp54)) :=
  have _h2776 : Nonempty (sp69) := condition512
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp69)))
private theorem fact1314 : ¬(TopologyByExample.ArcConnectedSpace (sp27)) :=
  propLogic12 _ _ fact1313 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp54)))
private theorem fact1315 : ¬(T2Space (sp27)) :=
  propLogic24 _ _ _ fact1312 fact1314 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp27)))
private theorem fact1316 : TopologyByExample.DSpace (sp27) :=
  propLogic16 _ _ fact516 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1317 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic14 _ _ fact518 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1318 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic12 _ _ fact519 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1319 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic97 _ _ _ fact520 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1320 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic14 _ _ fact521 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1321 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic14 _ _ fact522 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1322 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic14 _ _ fact523 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1323 : CompactSpace (sp27) :=
  propLogic16 _ _ fact524 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1324 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic14 _ _ fact525 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1325 : ¬(PrespectralSpace (sp27)) :=
  propLogic14 _ _ fact526 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1326 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic16 _ _ fact527 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1327 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic14 _ _ fact528 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1328 : LocallyPathConnectedSpace (sp27) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp54)))
private theorem fact1329 : LocallyConnectedSpace (sp27) :=
  propLogic1 _ _ fact1328 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp27)))
private theorem fact1330 : CountablyCompactSpace (sp54) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp69)))
private theorem fact1331 : CountablyCompactSpace (sp27) :=
  propLogic16 _ _ fact1330 («conditional_rule.closed-extension-countably-compact» (X := (sp54)))
private theorem fact1332 : ¬(FirstCountableTopology (sp27)) :=
  propLogic14 _ _ fact532 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1333 : ¬(PerfectlyNormalSpace (sp27)) :=
  propLogic43 _ _ _ fact1331 fact1332 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp27)))
private theorem fact1334 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic43 _ _ _ fact1329 fact1333 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp27)))
private theorem fact1335 : ¬(Finite (sp27)) :=
  propLogic14 _ _ fact530 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1336 : Countable (sp27) :=
  propLogic16 _ _ fact531 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1337 : ¬(SecondCountableTopology (sp27)) :=
  propLogic14 _ _ fact533 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1338 : BaireSpace (sp27) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1339 : T0Space (sp27) :=
  propLogic16 _ _ fact535 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1340 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic31 _ _ fact1110 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1341 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2832 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2832
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1342 : Nonempty (sp26) := by
  have h2833 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1341
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2833
  have h2831 : Nonempty (sp26) := inferInstance
  exact h2831
private theorem fact1343 : ¬(T1Space (sp7)) :=
  have _h2834 : Nonempty (sp26) := condition1342
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact1344 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2837 : Nonempty (sp26) := condition1342
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact1345 : ¬(T2Space (sp7)) :=
  have _h2840 : Nonempty (sp26) := condition1342
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact1346 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic31 _ _ fact1115 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact1347 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic31 _ _ fact1117 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact1348 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic31 _ _ fact1119 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact1349 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic31 _ _ fact1121 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact1350 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic36 _ _ fact1123 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact1351 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic31 _ _ fact1125 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact1352 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic31 _ _ fact1127 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact1353 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic31 _ _ fact1129 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact1354 : CompactSpace (sp7) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact1355 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic31 _ _ fact1133 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact1356 : ¬(PrespectralSpace (sp7)) :=
  propLogic31 _ _ fact1135 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact1357 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic36 _ _ fact1303 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact1358 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic31 _ _ fact1304 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact1359 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2869 : Nonempty (sp26) := condition1342
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact1360 : ¬(Finite (sp7)) :=
  propLogic31 _ _ fact1306 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact1361 : Countable (sp7) :=
  propLogic36 _ _ fact1142 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact1362 : ¬(FirstCountableTopology (sp7)) :=
  propLogic31 _ _ fact1144 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact1363 : ¬(SecondCountableTopology (sp7)) :=
  propLogic31 _ _ fact1146 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact1364 : BaireSpace (sp7) :=
  propLogic36 _ _ fact1148 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact1365 : T0Space (sp7) :=
  propLogic36 _ _ fact1150 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact1366 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic14 _ _ fact561 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1367 : ¬(T1Space (sp40)) :=
  propLogic13 _ _ fact1366 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp40)))
private theorem fact1368 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic14 _ _ fact566 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1369 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic2 _ _ fact1368 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp40)))
private theorem fact1370 : TopologyByExample.PathPreconnectedSpace (sp40) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp63)))
private theorem fact1371 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp63)) :=
  have _h2896 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1372 : ¬(TopologyByExample.ArcConnectedSpace (sp40)) :=
  propLogic12 _ _ fact1371 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp63)))
private theorem fact1373 : ¬(T2Space (sp40)) :=
  propLogic24 _ _ _ fact1370 fact1372 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp40)))
private theorem fact1374 : TopologyByExample.DSpace (sp40) :=
  propLogic16 _ _ fact565 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1375 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic14 _ _ fact567 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1376 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic12 _ _ fact568 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1377 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic18 _ _ _ fact569 fact565 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1378 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic14 _ _ fact570 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1379 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic14 _ _ fact571 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1380 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic14 _ _ fact572 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1381 : CompactSpace (sp40) :=
  propLogic16 _ _ fact573 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1382 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic14 _ _ fact574 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1383 : ¬(PrespectralSpace (sp40)) :=
  propLogic14 _ _ fact575 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1384 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic16 _ _ fact576 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1385 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic14 _ _ fact577 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1386 : LocallyPathConnectedSpace (sp40) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp63)))
private theorem fact1387 : LocallyConnectedSpace (sp40) :=
  propLogic1 _ _ fact1386 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp40)))
private theorem fact1388 : CountablyCompactSpace (sp63) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1389 : CountablyCompactSpace (sp40) :=
  propLogic16 _ _ fact1388 («conditional_rule.closed-extension-countably-compact» (X := (sp63)))
private theorem fact1390 : ¬(FirstCountableTopology (sp40)) :=
  propLogic14 _ _ fact581 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1391 : ¬(PerfectlyNormalSpace (sp40)) :=
  propLogic43 _ _ _ fact1389 fact1390 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp40)))
private theorem fact1392 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic43 _ _ _ fact1387 fact1391 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp40)))
private theorem fact1393 : ¬(Finite (sp40)) :=
  propLogic14 _ _ fact579 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1394 : Countable (sp40) :=
  propLogic16 _ _ fact580 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1395 : ¬(SecondCountableTopology (sp40)) :=
  propLogic14 _ _ fact582 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1396 : BaireSpace (sp40) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1397 : T0Space (sp40) :=
  propLogic16 _ _ fact584 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1398 : TopologyByExample.TDSpace (sp25) :=
  propLogic34 _ _ _ fact625 Shared02.fact731 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1399 : ¬(T1Space (sp25)) :=
  propLogic29 _ _ _ Shared02.fact734 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1400 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic29 _ _ _ Shared02.fact722 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1401 : ¬(T2Space (sp25)) :=
  propLogic29 _ _ _ Shared02.fact735 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1402 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic29 _ _ _ Shared02.fact718 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1403 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic29 _ _ _ Shared02.fact736 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1404 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic29 _ _ _ Shared02.fact729 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1405 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic33 _ _ _ fact635 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1406 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic33 _ _ _ fact637 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1407 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic33 _ _ _ fact643 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1408 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic33 _ _ _ fact642 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1409 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic33 _ _ _ fact647 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1410 : ¬(CompactSpace (sp25)) :=
  propLogic33 _ _ _ fact651 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1411 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic33 _ _ _ fact641 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1412 : ¬(PrespectralSpace (sp25)) :=
  propLogic33 _ _ _ fact654 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1413 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic29 _ _ _ Shared02.fact716 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1414 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic33 _ _ _ fact659 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1415 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic33 _ _ _ fact662 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1416 : ¬(Finite (sp25)) :=
  propLogic33 _ _ _ fact666 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1417 : ¬(Countable (sp25)) :=
  propLogic33 _ _ _ fact669 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1418 : FirstCountableTopology (sp25) :=
  propLogic34 _ _ _ fact672 Shared02.fact721 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1419 : SecondCountableTopology (sp25) :=
  propLogic34 _ _ _ fact671 Shared02.fact725 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1420 : BaireSpace TopologyByExample.KTopology := TopologyByExample.KTopology.baireSpace
private theorem fact1421 : BaireSpace (sp25) :=
  propLogic34 _ _ _ fact1420 Shared02.fact715 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1422 : T0Space (sp25) :=
  propLogic34 _ _ _ fact676 Shared02.fact732 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1423 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic29 _ _ _ Shared00.fact886 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1424 : ¬(T1Space (sp45)) :=
  propLogic29 _ _ _ Shared00.fact890 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1425 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic29 _ _ _ Shared00.fact877 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1426 : ¬(T2Space (sp45)) :=
  propLogic29 _ _ _ Shared00.fact892 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1427 : TopologyByExample.DSpace (sp45) :=
  propLogic34 _ _ _ fact682 Shared00.fact869 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1428 : TopologyByExample.WellFilteredSpace TopologyByExample.KTopology :=
  propLogic0 _ _ fact656 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1429 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic34 _ _ _ fact1428 Shared00.fact893 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1430 : TopologyByExample.SoberSpace (sp45) :=
  propLogic34 _ _ _ fact646 Shared00.fact885 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1431 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic33 _ _ _ fact635 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1432 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic33 _ _ _ fact637 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1433 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic33 _ _ _ fact643 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1434 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic33 _ _ _ fact642 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1435 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic33 _ _ _ fact647 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1436 : ¬(CompactSpace (sp45)) :=
  propLogic33 _ _ _ fact651 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1437 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic33 _ _ _ fact641 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1438 : ¬(PrespectralSpace (sp45)) :=
  propLogic33 _ _ _ fact654 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1439 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic29 _ _ _ Shared00.fact854 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1440 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic33 _ _ _ fact659 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1441 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic33 _ _ _ fact662 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1442 : ¬(Finite (sp45)) :=
  propLogic33 _ _ _ fact666 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1443 : ¬(Countable (sp45)) :=
  propLogic33 _ _ _ fact669 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1444 : FirstCountableTopology (sp45) :=
  propLogic34 _ _ _ fact672 Shared00.fact875 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1445 : SecondCountableTopology (sp45) :=
  propLogic34 _ _ _ fact671 Shared00.fact883 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1446 : BaireSpace (sp45) :=
  propLogic34 _ _ _ fact1420 Shared00.fact847 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1447 : T0Space (sp45) :=
  propLogic34 _ _ _ fact676 Shared00.fact888 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1448 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic31 _ _ Shared03.fact614 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1449 : ¬(T1Space (sp38)) :=
  have _h3049 : Nonempty (sp61) := condition599
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1450 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h3052 : Nonempty (sp61) := condition599
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1451 : ¬(T2Space (sp38)) :=
  have _h3055 : Nonempty (sp61) := condition599
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1452 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic31 _ _ Shared03.fact587 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1453 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic31 _ _ Shared03.fact624 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1454 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic31 _ _ Shared03.fact610 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1455 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic27 _ _ fact93 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1456 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic39 _ _ _ fact95 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1457 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic31 _ _ fact97 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1458 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic31 _ _ fact99 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1459 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic36 _ _ Shared03.fact581 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1460 : ¬(CompactSpace (sp38)) :=
  propLogic31 _ _ fact102 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1461 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic31 _ _ Shared03.fact600 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1462 : ¬(PrespectralSpace (sp38)) :=
  propLogic31 _ _ fact105 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1463 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic31 _ _ Shared03.fact572 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1464 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic31 _ _ fact108 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1465 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h3084 : Nonempty (sp61) := condition599
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1466 : ¬(Finite (sp38)) :=
  propLogic31 _ _ fact112 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1467 : ¬(Countable (sp38)) :=
  propLogic31 _ _ fact114 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1468 : FirstCountableTopology (sp38) :=
  propLogic36 _ _ Shared03.fact596 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1469 : SecondCountableTopology (sp38) :=
  propLogic36 _ _ fact597 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1470 : BaireSpace (sp38) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1471 : T0Space (sp38) :=
  propLogic36 _ _ Shared03.fact620 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1472 : TopologyByExample.TDSpace (sp6) :=
  propLogic36 _ _ fact1398 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1473 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h3104 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h3104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1474 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h3103 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1341
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3103
  have h3105 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1473
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3105
  have h3102 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h3102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1475 : Nonempty (sp25) := by
  have h3106 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1474
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h3106
  have h3101 : Nonempty (sp25) := inferInstance
  exact h3101
private theorem fact1476 : ¬(T1Space (sp6)) :=
  have _h3107 : Nonempty (sp25) := condition1475
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact1477 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h3110 : Nonempty (sp25) := condition1475
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact1478 : ¬(T2Space (sp6)) :=
  have _h3113 : Nonempty (sp25) := condition1475
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact1479 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic31 _ _ fact1402 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact1480 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic31 _ _ fact1403 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact1481 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic31 _ _ fact1404 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact1482 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic31 _ _ fact1405 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact1483 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic31 _ _ fact1406 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact1484 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic31 _ _ fact1407 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact1485 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic31 _ _ fact1408 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact1486 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic31 _ _ fact1409 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact1487 : CompactSpace (sp6) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact1488 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic31 _ _ fact1411 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact1489 : ¬(PrespectralSpace (sp6)) :=
  propLogic31 _ _ fact1412 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact1490 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic31 _ _ fact1413 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact1491 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic31 _ _ fact1414 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact1492 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h3142 : Nonempty (sp25) := condition1475
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1493 : ¬(Finite (sp6)) :=
  propLogic31 _ _ fact1416 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact1494 : ¬(Countable (sp6)) :=
  propLogic31 _ _ fact1417 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact1495 : FirstCountableTopology (sp6) :=
  propLogic36 _ _ fact1418 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact1496 : SecondCountableTopology (sp6) :=
  propLogic36 _ _ fact1419 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact1497 : BaireSpace (sp6) :=
  propLogic36 _ _ fact1421 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact1498 : T0Space (sp6) :=
  propLogic36 _ _ fact1422 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact1499 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic31 _ _ fact1423 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1500 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h3161 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h3161
  have h3162 : Nonempty TopologyByExample.NatTopScottSpace := condition779
  let : Nonempty TopologyByExample.NatTopScottSpace := h3162
  have h3160 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1501 : Nonempty (sp45) := by
  have h3163 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1500
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h3163
  have h3159 : Nonempty (sp45) := inferInstance
  exact h3159
private theorem fact1502 : ¬(T1Space (sp20)) :=
  have _h3164 : Nonempty (sp45) := condition1501
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact1503 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h3167 : Nonempty (sp45) := condition1501
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact1504 : ¬(T2Space (sp20)) :=
  have _h3170 : Nonempty (sp45) := condition1501
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact1505 : TopologyByExample.DSpace (sp20) :=
  propLogic36 _ _ fact1427 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact1506 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic36 _ _ fact1429 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact1507 : TopologyByExample.SoberSpace (sp20) :=
  propLogic36 _ _ fact1430 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact1508 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic31 _ _ fact1431 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact1509 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic31 _ _ fact1432 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact1510 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic31 _ _ fact1433 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact1511 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic31 _ _ fact1434 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact1512 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic31 _ _ fact1435 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact1513 : CompactSpace (sp20) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact1514 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic31 _ _ fact1437 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact1515 : ¬(PrespectralSpace (sp20)) :=
  propLogic31 _ _ fact1438 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact1516 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic31 _ _ fact1439 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact1517 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic31 _ _ fact1440 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact1518 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3199 : Nonempty (sp45) := condition1501
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1519 : ¬(Finite (sp20)) :=
  propLogic31 _ _ fact1442 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact1520 : ¬(Countable (sp20)) :=
  propLogic31 _ _ fact1443 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact1521 : FirstCountableTopology (sp20) :=
  propLogic36 _ _ fact1444 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact1522 : SecondCountableTopology (sp20) :=
  propLogic36 _ _ fact1445 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact1523 : BaireSpace (sp20) :=
  propLogic36 _ _ fact1446 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact1524 : T0Space (sp20) :=
  propLogic36 _ _ fact1447 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact1525 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic14 _ _ fact598 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1526 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic14 _ _ fact603 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1527 : ¬(T1Space (sp15)) :=
  propLogic13 _ _ fact1526 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp15)))
private theorem fact1528 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic14 _ _ fact614 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1529 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic13 _ _ fact1528 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp15)))
private theorem fact1530 : TopologyByExample.PathPreconnectedSpace (sp15) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp42)))
private theorem fact1531 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp42)) :=
  have _h3228 : Nonempty (sp61) := condition599
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp61)))
private theorem fact1532 : ¬(TopologyByExample.ArcConnectedSpace (sp15)) :=
  propLogic12 _ _ fact1531 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp42)))
private theorem fact1533 : ¬(T2Space (sp15)) :=
  propLogic24 _ _ _ fact1530 fact1532 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp15)))
private theorem fact1534 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic14 _ _ fact604 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1535 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic14 _ _ fact605 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1536 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic12 _ _ fact606 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1537 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic97 _ _ _ fact607 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1538 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic14 _ _ fact608 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1539 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic14 _ _ fact609 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1540 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic16 _ _ fact610 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1541 : CompactSpace (sp15) :=
  propLogic16 _ _ fact611 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1542 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic14 _ _ fact612 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1543 : ¬(PrespectralSpace (sp15)) :=
  propLogic14 _ _ fact613 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1544 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic14 _ _ fact615 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1545 : PreconnectedSpace (sp15) :=
  propLogic1 _ _ fact1530 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp15)))
private theorem fact1546 : ¬(IndiscreteTopology (sp15)) :=
  propLogic2 _ _ fact1544 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp15)))
private theorem fact1547 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic43 _ _ _ fact1545 fact1546 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp15)))
private theorem fact1548 : ¬(Finite (sp15)) :=
  propLogic14 _ _ fact617 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1549 : ¬(Countable (sp15)) :=
  propLogic14 _ _ fact618 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1550 : FirstCountableTopology (sp15) :=
  propLogic16 _ _ fact619 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1551 : SecondCountableTopology (sp15) :=
  propLogic16 _ _ fact620 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1552 : BaireSpace (sp15) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1553 : T0Space (sp15) :=
  propLogic16 _ _ fact622 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1554 : TopologyByExample.TDSpace (sp60) :=
  propLogic50 _ _ _ fact625 Shared03.fact473 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1555 : ¬(T1Space (sp60)) :=
  propLogic37 _ _ _ Shared03.fact474 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1556 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic37 _ _ _ Shared03.fact467 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1557 : ¬(T2Space (sp60)) :=
  propLogic37 _ _ _ Shared03.fact475 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1558 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic37 _ _ _ Shared03.fact464 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1559 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic37 _ _ _ Shared03.fact471 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1560 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic37 _ _ _ Shared03.fact472 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1561 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic28 _ _ _ fact635 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1562 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic28 _ _ _ fact637 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1563 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic28 _ _ _ fact643 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1564 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic28 _ _ _ fact642 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1565 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic28 _ _ _ fact647 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1566 : ¬(CompactSpace (sp60)) :=
  propLogic28 _ _ _ fact651 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1567 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic28 _ _ _ fact641 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1568 : ¬(PrespectralSpace (sp60)) :=
  propLogic28 _ _ _ fact654 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1569 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic50 _ _ _ fact657 Shared03.fact458 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1570 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic28 _ _ _ fact659 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1571 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic28 _ _ _ fact662 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1572 : ¬(Finite (sp60)) :=
  propLogic28 _ _ _ fact666 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1573 : ¬(Countable (sp60)) :=
  propLogic28 _ _ _ fact669 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1574 : FirstCountableTopology (sp60) :=
  propLogic50 _ _ _ fact672 Shared03.fact466 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1575 : SecondCountableTopology (sp60) :=
  propLogic50 _ _ _ fact671 Shared03.fact469 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1576 : BaireSpace (sp60) :=
  propLogic50 _ _ _ fact1420 Shared03.fact455 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1577 : T0Space (sp60) :=
  propLogic50 _ _ _ fact676 Shared03.fact470 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1578 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic31 _ _ fact678 («conditional_rule.closed-extension-t-d» (X := (sp49)))
private theorem fact1579 : ¬(T1Space (sp22)) :=
  have _h3323 : Nonempty (sp49) := condition781
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1580 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h3326 : Nonempty (sp49) := condition781
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1581 : ¬(T2Space (sp22)) :=
  have _h3329 : Nonempty (sp49) := condition781
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1582 : TopologyByExample.DSpace (sp22) :=
  propLogic36 _ _ fact683 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1583 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic31 _ _ fact684 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1584 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic31 _ _ fact685 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1585 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic27 _ _ fact686 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1586 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic39 _ _ _ fact687 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1587 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic31 _ _ fact688 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1588 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic31 _ _ fact689 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1589 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic31 _ _ fact690 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1590 : ¬(CompactSpace (sp22)) :=
  propLogic31 _ _ fact691 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1591 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic31 _ _ fact692 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1592 : ¬(PrespectralSpace (sp22)) :=
  propLogic31 _ _ fact693 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1593 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic36 _ _ fact694 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1594 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic31 _ _ fact695 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1595 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h3358 : Nonempty (sp49) := condition781
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1596 : ¬(Finite (sp22)) :=
  propLogic31 _ _ fact697 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1597 : ¬(Countable (sp22)) :=
  propLogic31 _ _ fact698 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1598 : FirstCountableTopology (sp22) :=
  propLogic36 _ _ fact699 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1599 : SecondCountableTopology (sp22) :=
  propLogic36 _ _ fact700 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1600 : BaireSpace (sp22) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1601 : T0Space (sp22) :=
  propLogic36 _ _ fact702 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1602 : TopologyByExample.TDSpace (sp50) :=
  propLogic36 _ _ fact727 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1603 : ¬(T1Space (sp50)) :=
  have _h3375 : Nonempty (sp68) := condition806
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1604 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3378 : Nonempty (sp68) := condition806
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1605 : ¬(T2Space (sp50)) :=
  have _h3381 : Nonempty (sp68) := condition806
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1606 : TopologyByExample.DSpace (sp50) :=
  propLogic36 _ _ fact731 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1607 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic31 _ _ fact732 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1608 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic31 _ _ fact733 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1609 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic27 _ _ fact734 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1610 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic39 _ _ _ fact735 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1611 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic31 _ _ fact736 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1612 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic31 _ _ fact737 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1613 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic31 _ _ fact738 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1614 : ¬(CompactSpace (sp50)) :=
  propLogic31 _ _ fact739 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1615 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic31 _ _ fact740 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1616 : ¬(PrespectralSpace (sp50)) :=
  propLogic31 _ _ fact741 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1617 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic36 _ _ fact742 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1618 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic31 _ _ fact743 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1619 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3410 : Nonempty (sp68) := condition806
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1620 : ¬(Finite (sp50)) :=
  propLogic31 _ _ fact745 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1621 : ¬(Countable (sp50)) :=
  propLogic31 _ _ fact746 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1622 : FirstCountableTopology (sp50) :=
  propLogic36 _ _ fact747 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1623 : SecondCountableTopology (sp50) :=
  propLogic36 _ _ fact748 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1624 : BaireSpace (sp50) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1625 : T0Space (sp50) :=
  propLogic36 _ _ fact750 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1626 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic37 _ _ _ Shared03.fact195 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1627 : ¬(T1Space (sp65)) :=
  propLogic37 _ _ _ Shared03.fact857 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1628 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic37 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1629 : ¬(T2Space (sp65)) :=
  propLogic37 _ _ _ Shared03.fact1059 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1630 : TopologyByExample.DSpace (sp65) :=
  propLogic50 _ _ _ fact682 Shared03.fact692 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1631 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic50 _ _ _ fact1428 Shared03.fact694 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1632 : TopologyByExample.SoberSpace (sp65) :=
  propLogic50 _ _ _ fact646 Shared03.fact693 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1633 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic28 _ _ _ fact635 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1634 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic28 _ _ _ fact637 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1635 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic28 _ _ _ fact643 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1636 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic28 _ _ _ fact642 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1637 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic28 _ _ _ fact647 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1638 : ¬(CompactSpace (sp65)) :=
  propLogic28 _ _ _ fact651 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1639 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic28 _ _ _ fact641 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1640 : ¬(PrespectralSpace (sp65)) :=
  propLogic28 _ _ _ fact654 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1641 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic50 _ _ _ fact657 Shared03.fact221 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1642 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic28 _ _ _ fact659 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1643 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic28 _ _ _ fact662 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1644 : ¬(Finite (sp65)) :=
  propLogic28 _ _ _ fact666 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1645 : ¬(Countable (sp65)) :=
  propLogic28 _ _ _ fact669 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1646 : FirstCountableTopology (sp65) :=
  propLogic50 _ _ _ fact672 Shared03.fact703 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1647 : SecondCountableTopology (sp65) :=
  propLogic50 _ _ _ fact671 Shared03.fact702 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1648 : BaireSpace (sp65) :=
  propLogic50 _ _ _ fact1420 Shared02.fact249 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1649 : T0Space (sp65) :=
  propLogic50 _ _ _ fact676 Shared03.fact199 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1650 : TopologyByExample.TDSpace (sp41) :=
  propLogic36 _ _ fact1554 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1651 : Nonempty (sp60) := by
  have h3476 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1341
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3476
  have h3475 : Nonempty (sp60) := inferInstance
  exact h3475
private theorem fact1652 : ¬(T1Space (sp41)) :=
  have _h3477 : Nonempty (sp60) := condition1651
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact1653 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h3480 : Nonempty (sp60) := condition1651
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact1654 : ¬(T2Space (sp41)) :=
  have _h3483 : Nonempty (sp60) := condition1651
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact1655 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic31 _ _ fact1558 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact1656 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic31 _ _ fact1559 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact1657 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic31 _ _ fact1560 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact1658 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic31 _ _ fact1561 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact1659 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic31 _ _ fact1562 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact1660 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic31 _ _ fact1563 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact1661 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic31 _ _ fact1564 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact1662 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic31 _ _ fact1565 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact1663 : CompactSpace (sp41) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact1664 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic31 _ _ fact1567 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact1665 : ¬(PrespectralSpace (sp41)) :=
  propLogic31 _ _ fact1568 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact1666 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic36 _ _ fact1569 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact1667 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic31 _ _ fact1570 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact1668 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h3512 : Nonempty (sp60) := condition1651
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact1669 : ¬(Finite (sp41)) :=
  propLogic31 _ _ fact1572 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact1670 : ¬(Countable (sp41)) :=
  propLogic31 _ _ fact1573 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact1671 : FirstCountableTopology (sp41) :=
  propLogic36 _ _ fact1574 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact1672 : SecondCountableTopology (sp41) :=
  propLogic36 _ _ fact1575 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact1673 : BaireSpace (sp41) :=
  propLogic36 _ _ fact1576 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact1674 : T0Space (sp41) :=
  propLogic36 _ _ fact1577 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact1675 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic14 _ _ fact777 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact1676 : ¬(T1Space (sp4)) :=
  propLogic13 _ _ fact1675 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1677 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic14 _ _ fact786 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1678 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic2 _ _ fact1677 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp4)))
private theorem fact1679 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp23)))
private theorem fact1680 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp23)) :=
  have _h3539 : Nonempty (sp49) := condition781
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp49)))
private theorem fact1681 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic12 _ _ fact1680 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp23)))
private theorem fact1682 : ¬(T2Space (sp4)) :=
  propLogic24 _ _ _ fact1679 fact1681 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1683 : TopologyByExample.DSpace (sp4) :=
  propLogic16 _ _ fact785 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1684 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic14 _ _ fact787 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1685 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic12 _ _ fact788 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1686 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic97 _ _ _ fact789 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1687 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic14 _ _ fact790 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1688 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic14 _ _ fact791 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1689 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic14 _ _ fact792 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1690 : CompactSpace (sp4) :=
  propLogic16 _ _ fact793 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1691 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic14 _ _ fact794 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1692 : ¬(PrespectralSpace (sp4)) :=
  propLogic14 _ _ fact795 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1693 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic16 _ _ fact796 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1694 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic14 _ _ fact797 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1695 : PreconnectedSpace (sp4) :=
  propLogic1 _ _ fact1679 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1696 : ¬(IndiscreteTopology (sp4)) :=
  propLogic2 _ _ fact1694 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp4)))
private theorem fact1697 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic43 _ _ _ fact1695 fact1696 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1698 : ¬(Finite (sp4)) :=
  propLogic14 _ _ fact799 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1699 : ¬(Countable (sp4)) :=
  propLogic14 _ _ fact800 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1700 : FirstCountableTopology (sp4) :=
  propLogic16 _ _ fact801 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1701 : SecondCountableTopology (sp4) :=
  propLogic16 _ _ fact802 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1702 : BaireSpace (sp4) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1703 : T0Space (sp4) :=
  propLogic16 _ _ fact804 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1704 : TopologyByExample.TDSpace (sp24) :=
  propLogic16 _ _ fact805 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1705 : TopologyByExample.PathPreconnectedSpace (sp24) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp52)))
private theorem fact1706 : PreconnectedSpace (sp24) :=
  propLogic1 _ _ fact1705 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp24)))
private theorem fact1707 : TopologyByExample.HasIsolatedPoint (sp24) :=
  propLogic15 _ («conditional_rule.closed-extension-isolated-point» (X := (sp52)))
private theorem fact1708 : PreconnectedSpace (sp52) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (sp68)))
private theorem fact1709 : ¬(TotallyDisconnectedSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact132 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1710 : ¬(TopologyByExample.HasDispersionPoint (sp52)) :=
  propLogic114 _ _ fact1709 («conditional_rule.open-extension-dispersion-point» (X := (sp68)))
private theorem fact1711 : ¬(CompletelyNormalSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact117 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1712 : ¬(CompletelyNormalSpace (sp52)) :=
  propLogic31 _ _ fact1711 («conditional_rule.open-extension-completely-normal» (X := (sp68)))
private theorem fact1713 : ¬(TopologyByExample.BiconnectedSpace (sp52)) :=
  propLogic116 _ _ _ _ fact807 fact1710 fact1712 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp52)) (h1 := h1) (h3 := h3))
private theorem fact1714 : ¬(TopologyByExample.BiconnectedSpace (sp24)) :=
  propLogic117 _ _ _ fact1708 fact1713 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp52)))
private theorem fact1715 : ¬(Subsingleton (sp24)) :=
  propLogic13 _ _ fact1714 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp24)))
private theorem fact1716 : ¬(T1Space (sp24)) :=
  propLogic59 _ _ _ _ fact1706 fact1707 fact1715 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp24)))
private theorem fact1717 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic14 _ _ fact811 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1718 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic2 _ _ fact1717 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp24)))
private theorem fact1719 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp52)) :=
  have _h3618 : Nonempty (sp68) := condition806
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1720 : ¬(TopologyByExample.ArcConnectedSpace (sp24)) :=
  propLogic12 _ _ fact1719 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp52)))
private theorem fact1721 : ¬(T2Space (sp24)) :=
  propLogic24 _ _ _ fact1705 fact1720 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp24)))
private theorem fact1722 : TopologyByExample.DSpace (sp24) :=
  propLogic16 _ _ fact810 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1723 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic14 _ _ fact812 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1724 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic12 _ _ fact813 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1725 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic97 _ _ _ fact814 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1726 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic14 _ _ fact815 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1727 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic14 _ _ fact816 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1728 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic14 _ _ fact817 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1729 : CompactSpace (sp24) :=
  propLogic16 _ _ fact818 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1730 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic14 _ _ fact819 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1731 : ¬(PrespectralSpace (sp24)) :=
  propLogic14 _ _ fact820 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1732 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic16 _ _ fact821 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1733 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic14 _ _ fact822 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1734 : ¬(IndiscreteTopology (sp24)) :=
  propLogic2 _ _ fact1733 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp24)))
private theorem fact1735 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic43 _ _ _ fact1706 fact1734 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp24)))
private theorem fact1736 : ¬(Finite (sp24)) :=
  propLogic14 _ _ fact824 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1737 : ¬(Countable (sp24)) :=
  propLogic14 _ _ fact825 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1738 : FirstCountableTopology (sp24) :=
  propLogic16 _ _ fact826 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1739 : SecondCountableTopology (sp24) :=
  propLogic16 _ _ fact827 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1740 : BaireSpace (sp24) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1741 : T0Space (sp24) :=
  propLogic16 _ _ fact829 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1742 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic31 _ _ fact1626 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1743 : Nonempty (sp65) := by
  have h3666 : Nonempty TopologyByExample.NatTopScottSpace := condition779
  let : Nonempty TopologyByExample.NatTopScottSpace := h3666
  have h3665 : Nonempty (sp65) := inferInstance
  exact h3665
private theorem fact1744 : ¬(T1Space (sp47)) :=
  have _h3667 : Nonempty (sp65) := condition1743
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact1745 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h3670 : Nonempty (sp65) := condition1743
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact1746 : ¬(T2Space (sp47)) :=
  have _h3673 : Nonempty (sp65) := condition1743
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact1747 : TopologyByExample.DSpace (sp47) :=
  propLogic36 _ _ fact1630 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact1748 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic36 _ _ fact1631 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact1749 : TopologyByExample.SoberSpace (sp47) :=
  propLogic36 _ _ fact1632 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact1750 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic31 _ _ fact1633 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact1751 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic31 _ _ fact1634 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact1752 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic31 _ _ fact1635 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact1753 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic31 _ _ fact1636 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact1754 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic31 _ _ fact1637 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact1755 : CompactSpace (sp47) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact1756 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic31 _ _ fact1639 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact1757 : ¬(PrespectralSpace (sp47)) :=
  propLogic31 _ _ fact1640 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact1758 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic36 _ _ fact1641 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact1759 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic31 _ _ fact1642 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact1760 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h3702 : Nonempty (sp65) := condition1743
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1761 : ¬(Finite (sp47)) :=
  propLogic31 _ _ fact1644 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact1762 : ¬(Countable (sp47)) :=
  propLogic31 _ _ fact1645 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact1763 : FirstCountableTopology (sp47) :=
  propLogic36 _ _ fact1646 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact1764 : SecondCountableTopology (sp47) :=
  propLogic36 _ _ fact1647 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact1765 : BaireSpace (sp47) :=
  propLogic36 _ _ fact1648 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact1766 : T0Space (sp47) :=
  propLogic36 _ _ fact1649 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact1767 : TopologyByExample.TDSpace (sp67) :=
  propLogic36 _ _ fact625 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact1768 : TopologyByExample.UltraconnectedSpace (sp67) :=
  propLogic15 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.KTopology)))
private theorem fact1769 : ¬(LocallyPathConnectedSpace (sp67)) :=
  propLogic31 _ _ fact634 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1770 : ¬(IndiscreteTopology (sp67)) :=
  propLogic2 _ _ fact1769 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp67)))
private theorem fact1771 : ¬(R0Space (sp67)) :=
  propLogic7 _ _ _ fact1768 fact1770 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (sp67)))
private theorem fact1772 : ¬(T1Space (sp67)) :=
  propLogic13 _ _ fact1771 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp67)))
private theorem fact1773 : FirstCountableTopology (sp67) :=
  propLogic36 _ _ fact672 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1774 : WeaklyLocallyCompactSpace (sp67) :=
  propLogic15 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1775 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact1776 : ¬(TopologyByExample.SemiregularSpace (sp67)) :=
  propLogic27 _ _ fact1775 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact1777 : ¬(RegularSpace (sp67)) :=
  propLogic2 _ _ fact1776 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp67)))
private theorem fact1778 : ¬(T2Space (sp67)) :=
  propLogic95 _ _ _ fact1774 fact1777 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp67)))
private theorem fact1779 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp67)) :=
  propLogic43 _ _ _ fact1773 fact1778 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp67)))
private theorem fact1780 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic2 _ _ fact1779 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp67)))
private theorem fact1781 : TopologyByExample.DSpace (sp67) :=
  propLogic36 _ _ fact682 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact1782 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic36 _ _ fact1428 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1783 : TopologyByExample.SoberSpace (sp67) :=
  propLogic36 _ _ fact646 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact1784 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic31 _ _ fact635 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact1785 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic31 _ _ fact637 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact1786 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic31 _ _ fact643 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact1787 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic31 _ _ fact642 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact1788 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic31 _ _ fact647 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1789 : CompactSpace (sp67) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1790 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic31 _ _ fact641 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1791 : ¬(PrespectralSpace (sp67)) :=
  propLogic31 _ _ fact654 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact1792 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic36 _ _ fact657 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact1793 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic31 _ _ fact659 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact1794 : PreconnectedSpace (sp67) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1795 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic43 _ _ _ fact1794 fact1770 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp67)))
private theorem fact1796 : ¬(Finite (sp67)) :=
  propLogic31 _ _ fact666 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact1797 : ¬(Countable (sp67)) :=
  propLogic31 _ _ fact669 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1798 : SecondCountableTopology (sp67) :=
  propLogic36 _ _ fact671 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1799 : BaireSpace (sp67) :=
  propLogic36 _ _ fact1420 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact1800 : T0Space (sp67) :=
  propLogic36 _ _ fact676 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact1801 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1290 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1802 : ¬(TopologyByExample.PSpace TopologyByExample.IrregularLattice) :=
  propLogic119 _ _ _ _ fact1259 fact1801 fact1285 (fun _ _ _ ↦ «conditional_rule.p-space-lindelof-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1803 : ¬(AlexandrovDiscrete TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1802 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1804 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ _ fact1261 fact1803 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1805 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic45 _ _ _ fact1259 fact1285 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1806 : ¬(LocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1805 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1807 : ¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1806 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1808 : ¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1807 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1809 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic25 _ _ _ fact1271 fact1806 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1810 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
private theorem fact1811 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1810 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1812 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1811 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1813 : ¬(PrespectralSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1806 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1814 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice) :=
  propLogic13 _ _ fact1812 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1815 : ¬(Finite TopologyByExample.IrregularLattice) :=
  propLogic13 _ _ fact1812 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1816 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact1290 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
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
theorem witness219 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨Shared03.fact615, fact585, fact586, fact587, Shared03.fact588, Shared03.fact625, Shared03.fact611, Shared03.fact563, Shared03.fact605, Shared03.fact565, Shared03.fact567, Shared03.fact582, Shared01.fact958, Shared03.fact601, Shared03.fact576, Shared03.fact573, Shared03.fact603, fact588, Shared03.fact590, Shared03.fact584, Shared03.fact597, Shared03.fact607, fact589⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises219 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  Core.mk_realises 1050624 (dec_false Shared03.fact615) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false Shared03.fact588) (dec_false Shared03.fact625) (dec_false Shared03.fact611) (dec_false Shared03.fact563) (dec_false Shared03.fact605) (dec_false Shared03.fact565) (dec_false Shared03.fact567) (dec_true Shared03.fact582) (dec_false Shared01.fact958) (dec_false Shared03.fact601) (dec_false Shared03.fact576) (dec_false Shared03.fact573) (dec_false Shared03.fact603) (dec_false fact588) (dec_false Shared03.fact590) (dec_false Shared03.fact584) (dec_true Shared03.fact597) (dec_false Shared03.fact607) (dec_false fact589)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, Shared03.fact621, realises219⟩
-- 00000000000110000000100: open-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness226 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨Shared03.fact616, fact592, fact593, fact594, Shared03.fact589, Shared03.fact626, Shared03.fact612, Shared03.fact564, Shared03.fact606, Shared03.fact566, Shared03.fact568, Shared03.fact583, Shared03.fact575, Shared03.fact602, Shared03.fact577, Shared03.fact574, Shared03.fact604, fact595, Shared03.fact591, Shared03.fact585, Shared03.fact598, Shared03.fact608, fact596⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises226 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  Core.mk_realises 1054720 (dec_false Shared03.fact616) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false Shared03.fact589) (dec_false Shared03.fact626) (dec_false Shared03.fact612) (dec_false Shared03.fact564) (dec_false Shared03.fact606) (dec_false Shared03.fact566) (dec_false Shared03.fact568) (dec_true Shared03.fact583) (dec_true Shared03.fact575) (dec_false Shared03.fact602) (dec_false Shared03.fact577) (dec_false Shared03.fact574) (dec_false Shared03.fact604) (dec_false fact595) (dec_false Shared03.fact591) (dec_false Shared03.fact585) (dec_true Shared03.fact598) (dec_false Shared03.fact608) (dec_false fact596)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, Shared03.fact622, realises226⟩
-- 00000000000100000000110: product(telophase, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness331 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨Shared03.fact614, fact84, fact86, fact88, Shared03.fact587, Shared03.fact624, Shared03.fact610, fact93, fact95, fact97, fact99, Shared03.fact581, fact102, Shared03.fact600, fact105, Shared03.fact572, fact108, fact110, fact112, fact114, Shared03.fact596, fact597, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises331 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  Core.mk_realises 3147776 (dec_false Shared03.fact614) (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false Shared03.fact587) (dec_false Shared03.fact624) (dec_false Shared03.fact610) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_true Shared03.fact581) (dec_false fact102) (dec_false Shared03.fact600) (dec_false fact105) (dec_false Shared03.fact572) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_true Shared03.fact596) (dec_true fact597) (dec_false fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow331 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)), inferInstance, Shared03.fact620, realises331⟩
-- 00000000000110000000110: open-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness338 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact598, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises338 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  Core.mk_realises 3151872 (dec_false fact598) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact610) (dec_true fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_true fact619) (dec_true fact620) (dec_false fact621)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow338 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact622, realises338⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact636, fact638, fact644, fact645, fact648, fact652, fact653, fact655, fact658, fact660, fact663, fact667, fact670, fact673, fact674, fact675⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact636) (dec_false fact638) (dec_false fact644) (dec_false fact645) (dec_false fact648) (dec_false fact652) (dec_false fact653) (dec_false fact655) (dec_true fact658) (dec_false fact660) (dec_false fact663) (dec_false fact667) (dec_false fact670) (dec_true fact673) (dec_true fact674) (dec_false fact675)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact677, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact678, fact679, fact680, fact681, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_true fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_true fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_true fact700) (dec_false fact701)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact702, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_true fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_true fact723) (dec_true fact724) (dec_false fact725)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact726, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true fact727) (dec_true fact728) (dec_false fact729) (dec_false fact730) (dec_true fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_true fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747) (dec_true fact748) (dec_false fact749)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, fact750, realises375⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact751, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact751) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_true fact765) (dec_false fact766) (dec_false fact767) (dec_true fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_true fact773) (dec_true fact774) (dec_false fact775)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact776, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact777, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact777) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_true fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_true fact793) (dec_false fact794) (dec_false fact795) (dec_true fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_true fact802) (dec_false fact803)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact804, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact805, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact805) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_true fact818) (dec_false fact819) (dec_false fact820) (dec_true fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_true fact826) (dec_true fact827) (dec_false fact828)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact829, realises383⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_true fact852)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact853, realises501⟩
-- 00001000100000000000001: closed-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness511 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises511 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  Core.mk_realises 4194576 (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_true fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_true fact876)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow511 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact877, realises511⟩
-- 00000000000100000000001: closed-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness512 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises512 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  Core.mk_realises 4196352 (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_true fact900)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow512 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact901, realises512⟩
-- 00001000000010000000001: closed-extension(open-extension(product(telophase, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness515 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact902, fact903, fact905, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact904, fact921, fact928, fact929, fact930, fact926, fact931, fact932⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises515 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  Core.mk_realises 4198416 (dec_false fact902) (dec_false fact903) (dec_false fact905) (dec_false fact909) (dec_true fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_true fact918) (dec_false fact919) (dec_false fact920) (dec_false fact904) (dec_false fact921) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact926) (dec_false fact931) (dec_true fact932)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow515 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact933, realises515⟩
-- 00001000100010000000001: closed-extension(open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness524 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact934, fact935, fact937, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact936, fact953, fact960, fact961, fact962, fact958, fact963, fact964⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises524 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  Core.mk_realises 4198672 (dec_false fact934) (dec_false fact935) (dec_false fact937) (dec_false fact941) (dec_true fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_true fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_true fact950) (dec_false fact951) (dec_false fact952) (dec_false fact936) (dec_false fact953) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact958) (dec_false fact963) (dec_true fact964)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow524 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact965, realises524⟩
-- 00000000000110000000001: closed-extension(open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness525 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact966, fact968, fact970, fact974, fact967, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact969, fact985, fact992, fact993, fact994, fact990, fact995, fact996⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises525 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  Core.mk_realises 4200448 (dec_false fact966) (dec_false fact968) (dec_false fact970) (dec_false fact974) (dec_false fact967) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_true fact981) (dec_true fact982) (dec_false fact983) (dec_false fact984) (dec_false fact969) (dec_false fact985) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact990) (dec_false fact995) (dec_true fact996)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow525 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact997, realises525⟩
-- 00001000100000010000001: closed-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness593 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises593 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  Core.mk_realises 4227344 (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_true fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_true fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_true fact1020)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow593 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1021, realises593⟩
-- 00000000000100010000001: closed-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness594 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises594 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  Core.mk_realises 4229120 (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow594 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1045, realises594⟩
-- 00001000100010010000001: closed-extension(open-extension(sum(either-or, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness607 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1046, fact1047, fact1049, fact1053, fact1054, fact1048, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1072, fact1073, fact1074, fact1070, fact1075, fact1076⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises607 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  Core.mk_realises 4231440 (dec_false fact1046) (dec_false fact1047) (dec_false fact1049) (dec_false fact1053) (dec_true fact1054) (dec_false fact1048) (dec_false fact1055) (dec_false fact1056) (dec_true fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_true fact1061) (dec_false fact1062) (dec_false fact1063) (dec_true fact1064) (dec_false fact1065) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1070) (dec_false fact1075) (dec_true fact1076)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow607 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1077, realises607⟩
-- 00000000000110010000001: closed-extension(open-extension(sum(spec-reals, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness608 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1078, fact1080, fact1082, fact1086, fact1079, fact1081, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1104, fact1105, fact1106, fact1102, fact1107, fact1108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises608 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  Core.mk_realises 4233216 (dec_false fact1078) (dec_false fact1080) (dec_false fact1082) (dec_false fact1086) (dec_false fact1079) (dec_false fact1081) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_true fact1092) (dec_true fact1093) (dec_false fact1094) (dec_false fact1095) (dec_true fact1096) (dec_false fact1097) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1102) (dec_false fact1107) (dec_true fact1108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow608 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1109, realises608⟩
-- 00000000100000000001001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness682 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1111, fact1112, fact1113, fact1114, fact1116, fact1118, fact1120, fact1122, fact1124, fact1126, fact1128, fact1130, fact1132, fact1134, fact1136, fact1137, fact1138, fact1139, fact1140, fact1143, fact1145, fact1147, fact1149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises682 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  Core.mk_realises 4718848 (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1116) (dec_false fact1118) (dec_false fact1120) (dec_false fact1122) (dec_true fact1124) (dec_false fact1126) (dec_false fact1128) (dec_false fact1130) (dec_false fact1132) (dec_false fact1134) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_true fact1143) (dec_false fact1145) (dec_false fact1147) (dec_true fact1149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow682 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1151, realises682⟩
-- 00001000100000000001001: closed-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness683 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises683 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  Core.mk_realises 4718864 (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_true fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_true fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact1174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow683 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact1175, realises683⟩
-- 00000000100010000001001: open-extension(sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness693 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact1176, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises693 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  Core.mk_realises 4722944 (dec_false fact1176) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_true fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_true fact1197) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow693 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact1201, realises693⟩
-- 00001000100010000001001: closed-extension(open-extension(sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness694 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact1202, fact1203, fact1205, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1204, fact1221, fact1228, fact1229, fact1230, fact1226, fact1231, fact1232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises694 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  Core.mk_realises 4722960 (dec_false fact1202) (dec_false fact1203) (dec_false fact1205) (dec_false fact1209) (dec_true fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_true fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_true fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1204) (dec_false fact1221) (dec_false fact1228) (dec_false fact1229) (dec_true fact1230) (dec_false fact1226) (dec_false fact1231) (dec_true fact1232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow694 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact1233, realises694⟩
-- 00001000000000010001001: closed-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness705 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises705 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  Core.mk_realises 4751376 (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_true fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_true fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow705 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1257, realises705⟩
-- 11111110000000010001001: sum(arens-space, irregular-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness713 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) := ⟨fact1262, fact1263, fact1265, fact1266, fact1268, fact1270, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1282, fact1283, fact1288, fact1289, fact1293, fact1294, fact1295, fact1297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises713 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)) = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  Core.mk_realises 4751487 (dec_true fact1262) (dec_true fact1263) (dec_true fact1265) (dec_true fact1266) (dec_true fact1268) (dec_true fact1270) (dec_true fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_true fact1282) (dec_false fact1283) (dec_false fact1288) (dec_false fact1289) (dec_true fact1293) (dec_false fact1294) (dec_false fact1295) (dec_true fact1297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow713 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)), inferInstance, fact1299, realises713⟩
-- 00000000100000010001001: sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness714 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1110, fact1300, fact1301, fact1302, fact1115, fact1117, fact1119, fact1121, fact1123, fact1125, fact1127, fact1129, fact1131, fact1133, fact1135, fact1303, fact1304, fact1305, fact1306, fact1142, fact1144, fact1146, fact1148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises714 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  Core.mk_realises 4751616 (dec_false fact1110) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1115) (dec_false fact1117) (dec_false fact1119) (dec_false fact1121) (dec_true fact1123) (dec_false fact1125) (dec_false fact1127) (dec_false fact1129) (dec_false fact1131) (dec_false fact1133) (dec_false fact1135) (dec_true fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_true fact1142) (dec_false fact1144) (dec_false fact1146) (dec_true fact1148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow714 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1150, realises714⟩
-- 00001000100000010001001: closed-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness715 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) := ⟨Shared00.fact65, Shared00.fact68, Shared00.fact53, Shared00.fact69, fact1307, Shared00.fact70, Shared00.fact63, Shared00.fact32, Shared00.fact59, Shared00.fact37, Shared00.fact39, Shared00.fact48, Shared00.fact43, Shared00.fact54, Shared00.fact47, Shared00.fact41, Shared00.fact56, Shared00.fact71, Shared00.fact50, fact1141, Shared00.fact51, Shared00.fact60, Shared00.fact38⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises715 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  Core.mk_realises 4751632 (dec_false Shared00.fact65) (dec_false Shared00.fact68) (dec_false Shared00.fact53) (dec_false Shared00.fact69) (dec_true fact1307) (dec_false Shared00.fact70) (dec_false Shared00.fact63) (dec_false Shared00.fact32) (dec_true Shared00.fact59) (dec_false Shared00.fact37) (dec_false Shared00.fact39) (dec_false Shared00.fact48) (dec_false Shared00.fact43) (dec_false Shared00.fact54) (dec_false Shared00.fact47) (dec_true Shared00.fact41) (dec_false Shared00.fact56) (dec_false Shared00.fact71) (dec_false Shared00.fact50) (dec_true fact1141) (dec_false Shared00.fact51) (dec_false Shared00.fact60) (dec_true Shared00.fact38)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow715 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared00.fact67, realises715⟩
-- 00001000000010010001001: closed-extension(open-extension(sum(rationals, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness718 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1308, fact1309, fact1311, fact1315, fact1316, fact1310, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1334, fact1335, fact1336, fact1332, fact1337, fact1338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises718 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  Core.mk_realises 4755472 (dec_false fact1308) (dec_false fact1309) (dec_false fact1311) (dec_false fact1315) (dec_true fact1316) (dec_false fact1310) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_true fact1323) (dec_false fact1324) (dec_false fact1325) (dec_true fact1326) (dec_false fact1327) (dec_false fact1334) (dec_false fact1335) (dec_true fact1336) (dec_false fact1332) (dec_false fact1337) (dec_true fact1338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow718 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1339, realises718⟩
-- 00000000100010010001001: open-extension(sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness726 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1340, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises726 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  Core.mk_realises 4755712 (dec_false fact1340) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_true fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_true fact1354) (dec_false fact1355) (dec_false fact1356) (dec_true fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_true fact1361) (dec_false fact1362) (dec_false fact1363) (dec_true fact1364)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow726 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1365, realises726⟩
-- 00001000100010010001001: closed-extension(open-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness727 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1366, fact1367, fact1369, fact1373, fact1374, fact1368, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1392, fact1393, fact1394, fact1390, fact1395, fact1396⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises727 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  Core.mk_realises 4755728 (dec_false fact1366) (dec_false fact1367) (dec_false fact1369) (dec_false fact1373) (dec_true fact1374) (dec_false fact1368) (dec_false fact1375) (dec_false fact1376) (dec_true fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_false fact1385) (dec_false fact1392) (dec_false fact1393) (dec_true fact1394) (dec_false fact1390) (dec_false fact1395) (dec_true fact1396)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow727 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1397, realises727⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1421⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_true fact1418) (dec_true fact1419) (dec_true fact1421)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1422, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1423, fact1424, fact1425, fact1426, fact1427, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_true fact1427) (dec_true fact1429) (dec_true fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_true fact1444) (dec_true fact1445) (dec_true fact1446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1447, realises892⟩
-- 00000000000100000000111: closed-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness895 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises895 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  Core.mk_realises 7342080 (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_true fact1468) (dec_true fact1469) (dec_true fact1470)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow895 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1471, realises895⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1472, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1472) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_true fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_true fact1495) (dec_true fact1496) (dec_true fact1497)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1498, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1499, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1499) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_true fact1505) (dec_true fact1506) (dec_true fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_true fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_true fact1521) (dec_true fact1522) (dec_true fact1523)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1524, realises900⟩
-- 00000000000110000000111: closed-extension(open-extension(product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness902 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1525, fact1527, fact1529, fact1533, fact1526, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1528, fact1544, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises902 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  Core.mk_realises 7346176 (dec_false fact1525) (dec_false fact1527) (dec_false fact1529) (dec_false fact1533) (dec_false fact1526) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_true fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1528) (dec_false fact1544) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_true fact1550) (dec_true fact1551) (dec_true fact1552)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow902 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1553, realises902⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_true fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_true fact1574) (dec_true fact1575) (dec_true fact1576)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1577, realises952⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_true fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_true fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_true fact1598) (dec_true fact1599) (dec_true fact1600)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1601, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_true fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_true fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_true fact1622) (dec_true fact1623) (dec_true fact1624)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1625, realises954⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_true fact1630) (dec_true fact1631) (dec_true fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_true fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_true fact1646) (dec_true fact1647) (dec_true fact1648)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1649, realises955⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨fact625, fact624, fact656, fact623, fact682, fact1428, fact646, fact635, fact637, fact643, fact642, fact647, fact651, fact641, fact654, fact657, fact659, fact662, fact666, fact669, fact672, fact671, fact1420⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true fact625) (dec_true fact624) (dec_true fact656) (dec_true fact623) (dec_true fact682) (dec_true fact1428) (dec_true fact646) (dec_false fact635) (dec_false fact637) (dec_false fact643) (dec_false fact642) (dec_false fact647) (dec_false fact651) (dec_false fact641) (dec_false fact654) (dec_true fact657) (dec_false fact659) (dec_false fact662) (dec_false fact666) (dec_false fact669) (dec_true fact672) (dec_true fact671) (dec_true fact1420)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, fact676, realises957⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1650, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1650) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_true fact1663) (dec_false fact1664) (dec_false fact1665) (dec_true fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_true fact1671) (dec_true fact1672) (dec_true fact1673)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1674, realises960⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1675, fact1676, fact1678, fact1682, fact1683, fact1677, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1675) (dec_false fact1676) (dec_false fact1678) (dec_false fact1682) (dec_true fact1683) (dec_false fact1677) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_true fact1690) (dec_false fact1691) (dec_false fact1692) (dec_true fact1693) (dec_false fact1694) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_true fact1700) (dec_true fact1701) (dec_true fact1702)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1703, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1704, fact1716, fact1718, fact1721, fact1722, fact1717, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1704) (dec_false fact1716) (dec_false fact1718) (dec_false fact1721) (dec_true fact1722) (dec_false fact1717) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_true fact1729) (dec_false fact1730) (dec_false fact1731) (dec_true fact1732) (dec_false fact1733) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_true fact1738) (dec_true fact1739) (dec_true fact1740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1741, realises962⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1742, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1742) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_true fact1747) (dec_true fact1748) (dec_true fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_true fact1755) (dec_false fact1756) (dec_false fact1757) (dec_true fact1758) (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_true fact1763) (dec_true fact1764) (dec_true fact1765)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1766, realises963⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact1767, fact1772, fact1780, fact1778, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1795, fact1796, fact1797, fact1773, fact1798, fact1799⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact1767) (dec_false fact1772) (dec_false fact1780) (dec_false fact1778) (dec_true fact1781) (dec_true fact1782) (dec_true fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_true fact1789) (dec_false fact1790) (dec_false fact1791) (dec_true fact1792) (dec_false fact1793) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_true fact1773) (dec_true fact1798) (dec_true fact1799)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact1800, realises964⟩
-- 11111110000000010001111: irregular-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1064 : (TopologyByExample.TDSpace TopologyByExample.IrregularLattice) ∧ (T1Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.KCSpace TopologyByExample.IrregularLattice) ∧ (T2Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.DSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.SoberSpace TopologyByExample.IrregularLattice) ∧ (¬(AlexandrovDiscrete TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(CompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(LocallyCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(PrespectralSpace TopologyByExample.IrregularLattice)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice)) ∧ (¬(Finite TopologyByExample.IrregularLattice)) ∧ (Countable TopologyByExample.IrregularLattice) ∧ (FirstCountableTopology TopologyByExample.IrregularLattice) ∧ (SecondCountableTopology TopologyByExample.IrregularLattice) ∧ (BaireSpace TopologyByExample.IrregularLattice) := ⟨fact1261, fact1260, fact1264, fact1259, fact1267, fact1269, fact1271, fact1803, fact1804, fact1808, fact1807, fact1809, fact1812, fact1806, fact1813, fact1281, fact1814, fact1287, fact1815, fact1292, fact1816, fact1290, fact1296⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1064 : Core.studyRow (TopologyByExample.IrregularLattice) = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  Core.mk_realises 7897215 (dec_true fact1261) (dec_true fact1260) (dec_true fact1264) (dec_true fact1259) (dec_true fact1267) (dec_true fact1269) (dec_true fact1271) (dec_false fact1803) (dec_false fact1804) (dec_false fact1808) (dec_false fact1807) (dec_false fact1809) (dec_false fact1812) (dec_false fact1806) (dec_false fact1813) (dec_true fact1281) (dec_false fact1814) (dec_false fact1287) (dec_false fact1815) (dec_true fact1292) (dec_true fact1816) (dec_true fact1290) (dec_true fact1296)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1064 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IrregularLattice), inferInstance, fact1298, realises1064⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared03.fact352, Shared03.fact354, Shared03.fact344, Shared03.fact355, Shared03.fact338, Shared03.fact356, Shared03.fact350, Shared03.fact235, Shared03.fact348, Shared03.fact332, Shared03.fact335, Shared03.fact237, Shared03.fact231, Shared03.fact236, Shared03.fact336, Shared03.fact222, Shared03.fact269, Shared03.fact343, Shared03.fact339, Shared03.fact245, Shared03.fact340, Shared03.fact349, Shared03.fact333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared03.fact352) (dec_false Shared03.fact354) (dec_false Shared03.fact344) (dec_false Shared03.fact355) (dec_true Shared03.fact338) (dec_true Shared03.fact356) (dec_true Shared03.fact350) (dec_true Shared03.fact235) (dec_true Shared03.fact348) (dec_true Shared03.fact332) (dec_true Shared03.fact335) (dec_true Shared03.fact237) (dec_false Shared03.fact231) (dec_true Shared03.fact236) (dec_true Shared03.fact336) (dec_true Shared03.fact222) (dec_false Shared03.fact269) (dec_false Shared03.fact343) (dec_false Shared03.fact339) (dec_true Shared03.fact245) (dec_true Shared03.fact340) (dec_true Shared03.fact349) (dec_true Shared03.fact333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact288, realises1084⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
