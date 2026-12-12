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
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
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
private noncomputable abbrev sp49 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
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
private noncomputable abbrev sp62 := (TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp63 := (TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp64 := (TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp67 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)
private noncomputable abbrev sp68 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp69 := TopologyByExample.OpenExtension (TopologyByExample.KTopology)
private noncomputable abbrev sp70 := (TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp71 := (ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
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
private theorem fact2 : ¬(TopologyByExample.TDSpace (sp64)) :=
  have _h3 : Nonempty TopologyByExample.Telophase := condition0
  have _h5 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic38 _ _ _ Shared02.fact328 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(T1Space (sp64)) :=
  have _h8 : Nonempty TopologyByExample.Telophase := condition0
  have _h9 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic38 _ _ _ Shared02.fact330 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h12 : Nonempty TopologyByExample.Telophase := condition0
  have _h13 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic72 _ _ _ Shared02.fact324 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(T2Space (sp64)) :=
  have _h16 : Nonempty TopologyByExample.Telophase := condition0
  have _h17 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic38 _ _ _ Shared02.fact331 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : TopologyByExample.DSpace (sp64) :=
  propLogic41 _ _ _ Shared03.fact823 Shared02.fact321 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  have _h22 : Nonempty TopologyByExample.Telophase := condition0
  have _h23 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic43 _ _ _ _ _ Shared02.fact323 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  have _h26 : Nonempty TopologyByExample.Telophase := condition0
  have _h27 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic38 _ _ _ Shared02.fact327 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp64)) :=
  have _h30 : Nonempty TopologyByExample.Telophase := condition0
  have _h31 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic38 _ _ _ Shared02.fact310 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  have _h34 : Nonempty TopologyByExample.Telophase := condition0
  have _h35 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic73 _ _ _ _ _ Shared01.fact1054 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp64)) :=
  have _h38 : Nonempty TopologyByExample.Telophase := condition0
  have _h39 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic38 _ _ _ Shared02.fact314 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(TopologyByExample.CSpace (sp64)) :=
  have _h42 : Nonempty TopologyByExample.Telophase := condition0
  have _h43 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic38 _ _ _ Shared02.fact313 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  have _h46 : Nonempty TopologyByExample.Telophase := condition0
  have _h47 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic38 _ _ _ Shared02.fact318 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact14 : ¬(CompactSpace (sp64)) :=
  have _h50 : Nonempty TopologyByExample.Telophase := condition0
  have _h51 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic38 _ _ _ Shared02.fact317 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact15 : ¬(LocallyCompactSpace (sp64)) :=
  have _h54 : Nonempty TopologyByExample.Telophase := condition0
  have _h55 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic72 _ _ _ Shared02.fact319 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact16 : ¬(PrespectralSpace (sp64)) :=
  have _h58 : Nonempty TopologyByExample.Telophase := condition0
  have _h59 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic38 _ _ _ Shared02.fact320 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp64)) :=
  have _h62 : Nonempty TopologyByExample.Telophase := condition0
  have _h63 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic39 _ _ _ _ _ Shared03.fact818 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact18 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  have _h66 : Nonempty TopologyByExample.Telophase := condition0
  have _h67 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic38 _ _ _ Shared02.fact325 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h70 : Nonempty TopologyByExample.Telophase := condition0
  have _h71 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic38 _ _ _ Shared02.fact333 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact20 : ¬(Finite (sp64)) :=
  have _h74 : Nonempty TopologyByExample.Telophase := condition0
  have _h75 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic38 _ _ _ Shared02.fact322 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact21 : ¬(Countable (sp64)) :=
  have _h78 : Nonempty TopologyByExample.Telophase := condition0
  have _h79 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic40 _ _ _ Shared01.fact1041 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact22 : ¬(FirstCountableTopology (sp64)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition0
  propLogic14 _ _ Shared02.fact309 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : ¬(SecondCountableTopology (sp64)) :=
  have _h85 : Nonempty TopologyByExample.Telophase := condition0
  propLogic14 _ _ Shared02.fact312 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(BaireSpace (sp64)) :=
  have _h88 : Nonempty TopologyByExample.Telophase := condition0
  have _h89 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic71 _ _ _ _ _ _ _ Shared02.fact315 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact25 : T0Space (sp64) :=
  propLogic41 _ _ _ Shared03.fact834 Shared02.fact329 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact26 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact862 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact27 : ¬(T1Space (sp28)) :=
  propLogic28 _ _ _ Shared03.fact863 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact858 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact29 : ¬(T2Space (sp28)) :=
  propLogic28 _ _ _ Shared03.fact864 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact30 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact854 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact857 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact861 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact33 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic28 _ _ _ Shared03.fact845 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact34 : TopologyByExample.ScottTopologySpace (sp58) :=
  propLogic53 _ _ _ Shared02.fact326 Shared03.fact555 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact35 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic33 _ _ _ Shared03.fact860 fact34 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact36 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact847 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact37 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic30 _ _ _ Shared02.fact313 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact38 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic31 _ _ _ fact37 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact39 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic30 _ _ _ Shared02.fact318 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact40 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic31 _ _ _ fact39 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact41 : ¬(CompactSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact851 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact42 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic30 _ _ _ Shared02.fact319 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact43 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic31 _ _ _ fact42 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact44 : ¬(PrespectralSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact846 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact45 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic35 _ _ _ Shared03.fact63 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact46 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic31 _ _ _ fact45 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact47 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact859 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact48 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact865 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact49 : ¬(Finite (sp28)) :=
  propLogic28 _ _ _ Shared03.fact855 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact50 : ¬(Countable (sp28)) :=
  propLogic28 _ _ _ Shared03.fact844 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact51 : ¬(FirstCountableTopology (sp58)) :=
  propLogic30 _ _ _ Shared02.fact309 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact52 : ¬(FirstCountableTopology (sp28)) :=
  propLogic31 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact53 : ¬(SecondCountableTopology (sp58)) :=
  propLogic30 _ _ _ Shared02.fact312 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact54 : ¬(SecondCountableTopology (sp28)) :=
  propLogic31 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact55 : ¬(BaireSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact848 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact56 : T0Space (sp58) :=
  propLogic53 _ _ _ Shared02.fact329 Shared03.fact134 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact57 : T0Space (sp28) :=
  propLogic33 _ _ _ Shared03.fact842 fact56 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp58)))
private theorem fact58 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic40 _ _ _ Shared02.fact328 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact59 : ¬(T1Space (sp46)) :=
  propLogic40 _ _ _ Shared02.fact330 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact60 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic40 _ _ _ Shared02.fact324 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact61 : ¬(T2Space (sp46)) :=
  propLogic40 _ _ _ Shared02.fact331 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact62 : TopologyByExample.DSpace (sp46) :=
  propLogic54 _ _ _ Shared02.fact321 Shared03.fact1233 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic40 _ _ _ Shared02.fact323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact64 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic40 _ _ _ Shared02.fact327 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact65 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic40 _ _ _ Shared02.fact310 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact66 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic54 _ _ _ Shared02.fact326 Shared03.fact1234 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic40 _ _ _ Shared02.fact314 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact68 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic40 _ _ _ Shared02.fact313 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact69 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic40 _ _ _ Shared02.fact318 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact70 : ¬(CompactSpace (sp46)) :=
  propLogic40 _ _ _ Shared02.fact317 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact71 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic40 _ _ _ Shared02.fact319 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact72 : ¬(PrespectralSpace (sp46)) :=
  propLogic40 _ _ _ Shared02.fact320 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact73 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic38 _ _ _ Shared03.fact1214 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic40 _ _ _ Shared02.fact325 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic40 _ _ _ Shared02.fact333 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact76 : ¬(Finite (sp46)) :=
  propLogic40 _ _ _ Shared02.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact77 : ¬(Countable (sp46)) :=
  propLogic38 _ _ _ Shared00.fact1143 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact78 : ¬(FirstCountableTopology (sp46)) :=
  propLogic40 _ _ _ Shared02.fact309 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact79 : ¬(SecondCountableTopology (sp46)) :=
  propLogic40 _ _ _ Shared02.fact312 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact80 : ¬(BaireSpace (sp46)) :=
  propLogic40 _ _ _ Shared02.fact315 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact81 : T0Space (sp46) :=
  propLogic54 _ _ _ Shared02.fact329 Shared03.fact1245 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact82 : ¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_tdSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h208 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h208
private theorem fact84 : ¬(TopologyByExample.TDSpace (sp63)) :=
  have _h207 : Nonempty TopologyByExample.Telophase := condition0
  have _h209 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic38 _ _ _ fact82 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact85 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic38 _ _ _ fact84 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact86 : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_dSpace
private theorem fact87 : ¬(T1Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact88 : ¬(T1Space (sp63)) :=
  have _h216 : Nonempty TopologyByExample.Telophase := condition0
  have _h217 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic38 _ _ _ fact87 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact89 : ¬(T1Space (sp33)) :=
  propLogic38 _ _ _ fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact90 : T0Space TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instT0Space
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic52 _ _ _ fact90 fact86 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact92 : ¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact91 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact93 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h226 : Nonempty TopologyByExample.Telophase := condition0
  have _h227 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic72 _ _ _ fact92 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact94 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic38 _ _ _ fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact95 : ¬(T2Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact96 : ¬(T2Space (sp63)) :=
  have _h234 : Nonempty TopologyByExample.Telophase := condition0
  have _h235 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic38 _ _ _ fact95 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact97 : ¬(T2Space (sp33)) :=
  propLogic38 _ _ _ fact96 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact98 : ¬(TopologyByExample.DSpace (sp63)) :=
  have _h240 : Nonempty TopologyByExample.Telophase := condition0
  have _h241 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic38 _ _ _ fact86 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact99 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic38 _ _ _ fact98 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact100 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  have _h246 : Nonempty TopologyByExample.Telophase := condition0
  have _h247 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic43 _ _ _ _ _ fact91 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact101 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic38 _ _ _ fact100 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact102 : TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoreCompactSpace
private theorem fact103 : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
private theorem fact104 : ¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic46 _ _ _ fact102 fact103 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact105 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  have _h254 : Nonempty TopologyByExample.Telophase := condition0
  have _h255 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic38 _ _ _ fact104 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact106 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic38 _ _ _ fact105 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact107 : SecondCountableTopology TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
private theorem fact108 : ¬(Countable TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_countable
private theorem fact109 : ¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace) :=
  propLogic21 _ _ _ _ fact90 fact107 fact108 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact110 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h262 : Nonempty TopologyByExample.Telophase := condition0
  have _h263 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic38 _ _ _ fact109 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact111 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic38 _ _ _ fact110 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact112 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_scottTopologySpace
private theorem fact113 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h268 : Nonempty TopologyByExample.Telophase := condition0
  have _h269 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic43 _ _ _ _ _ fact112 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact114 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic38 _ _ _ fact113 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact115 : ¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact116 : ¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact117 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h278 : Nonempty TopologyByExample.Telophase := condition0
  have _h279 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic38 _ _ _ fact116 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact118 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic38 _ _ _ fact117 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact119 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h284 : Nonempty TopologyByExample.Telophase := condition0
  have _h285 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic38 _ _ _ fact115 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact120 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic38 _ _ _ fact119 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact121 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic41 _ _ _ Shared01.fact1036 fact102 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact122 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic54 _ _ _ Shared03.fact873 fact121 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact123 : ¬(CompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_compactSpace
private theorem fact124 : ¬(CompactSpace (sp63)) :=
  have _h294 : Nonempty TopologyByExample.Telophase := condition0
  have _h295 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic38 _ _ _ fact123 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact125 : ¬(CompactSpace (sp33)) :=
  propLogic38 _ _ _ fact124 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact126 : ¬(LocallyCompactSpace (sp63)) :=
  have _h300 : Nonempty TopologyByExample.Telophase := condition0
  have _h301 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic72 _ _ _ fact103 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact127 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic38 _ _ _ fact126 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact128 : ¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact129 : ¬(PrespectralSpace (sp63)) :=
  have _h308 : Nonempty TopologyByExample.Telophase := condition0
  have _h309 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic38 _ _ _ fact128 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact130 : ¬(PrespectralSpace (sp33)) :=
  propLogic38 _ _ _ fact129 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact131 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h314 : Nonempty TopologyByExample.Telophase := condition0
  have _h315 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic39 _ _ _ _ _ Shared03.fact818 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact132 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic38 _ _ _ fact131 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact133 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact134 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h322 : Nonempty TopologyByExample.Telophase := condition0
  have _h323 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic38 _ _ _ fact133 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact135 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic38 _ _ _ fact134 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact136 : ¬(TotallySeparatedSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact95 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact137 : ¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic46 _ _ _ fact90 fact136 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact138 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h332 : Nonempty TopologyByExample.Telophase := condition0
  have _h333 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic38 _ _ _ fact137 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic38 _ _ _ fact138 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact140 : ¬(Finite TopologyByExample.HofmannLawsonSpace) :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact141 : ¬(Finite (sp63)) :=
  have _h340 : Nonempty TopologyByExample.Telophase := condition0
  have _h341 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic38 _ _ _ fact140 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact142 : ¬(Finite (sp33)) :=
  propLogic38 _ _ _ fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact143 : ¬(Countable (sp63)) :=
  have _h346 : Nonempty TopologyByExample.Telophase := condition0
  have _h347 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic38 _ _ _ fact108 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact144 : ¬(Countable (sp33)) :=
  propLogic38 _ _ _ fact143 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact145 : ¬(FirstCountableTopology (sp33)) :=
  propLogic40 _ _ _ Shared03.fact866 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact146 : ¬(SecondCountableTopology (sp33)) :=
  propLogic40 _ _ _ Shared03.fact875 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact147 : ¬(BaireSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_baireSpace
private theorem fact148 : ¬(BaireSpace (sp63)) :=
  have _h356 : Nonempty TopologyByExample.Telophase := condition0
  have _h357 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic71 _ _ _ _ _ _ _ fact147 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact149 : ¬(BaireSpace (sp33)) :=
  propLogic38 _ _ _ fact148 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact150 : T0Space (sp63) :=
  propLogic41 _ _ _ Shared03.fact834 fact90 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact151 : T0Space (sp33) :=
  propLogic54 _ _ _ Shared03.fact824 fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact152 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic32 _ _ fact2 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition153 : Nonempty (sp64) := by
  have h368 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h368
  have h369 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h369
  have h367 : Nonempty (sp64) := inferInstance
  exact h367
private theorem fact154 : ¬(T1Space (sp45)) :=
  have _h370 : Nonempty (sp64) := condition153
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact155 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h373 : Nonempty (sp64) := condition153
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact156 : ¬(T2Space (sp45)) :=
  have _h376 : Nonempty (sp64) := condition153
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact157 : TopologyByExample.DSpace (sp45) :=
  propLogic34 _ _ fact6 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact158 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic32 _ _ fact7 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact159 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic32 _ _ fact8 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact160 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic32 _ _ fact9 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact161 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic32 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact162 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic32 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact163 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic32 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact164 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic32 _ _ fact13 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact165 : CompactSpace (sp45) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact166 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic32 _ _ fact15 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact167 : ¬(PrespectralSpace (sp45)) :=
  propLogic32 _ _ fact16 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact168 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic32 _ _ fact17 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact169 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic32 _ _ fact18 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact170 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h405 : Nonempty (sp64) := condition153
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact171 : ¬(Finite (sp45)) :=
  propLogic32 _ _ fact20 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact172 : ¬(Countable (sp45)) :=
  propLogic32 _ _ fact21 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact173 : ¬(FirstCountableTopology (sp45)) :=
  propLogic32 _ _ fact22 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact174 : ¬(SecondCountableTopology (sp45)) :=
  propLogic32 _ _ fact23 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact175 : ¬(BaireSpace (sp45)) :=
  propLogic32 _ _ fact24 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact176 : T0Space (sp45) :=
  propLogic34 _ _ fact25 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact177 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic32 _ _ fact26 («conditional_rule.open-extension-t-d» (X := (sp28)))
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
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact181 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h428 : Nonempty (sp28) := condition179
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact182 : ¬(T2Space (sp8)) :=
  have _h431 : Nonempty (sp28) := condition179
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact183 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic32 _ _ fact30 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact184 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic32 _ _ fact31 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact185 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic32 _ _ fact32 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact186 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic32 _ _ fact33 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact187 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic34 _ _ fact35 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact188 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic32 _ _ fact36 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact189 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic32 _ _ fact38 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact190 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic32 _ _ fact40 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact191 : CompactSpace (sp8) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact192 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic32 _ _ fact43 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact193 : ¬(PrespectralSpace (sp8)) :=
  propLogic32 _ _ fact44 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact194 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic32 _ _ fact46 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact195 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic32 _ _ fact47 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h460 : Nonempty (sp28) := condition179
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact197 : ¬(Finite (sp8)) :=
  propLogic32 _ _ fact49 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact198 : ¬(Countable (sp8)) :=
  propLogic32 _ _ fact50 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact199 : ¬(FirstCountableTopology (sp8)) :=
  propLogic32 _ _ fact52 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact200 : ¬(SecondCountableTopology (sp8)) :=
  propLogic32 _ _ fact54 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact201 : ¬(BaireSpace (sp8)) :=
  propLogic32 _ _ fact55 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact202 : T0Space (sp8) :=
  propLogic34 _ _ fact57 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact203 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic32 _ _ fact58 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition204 : Nonempty (sp46) := by
  have h478 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h478
  have h477 : Nonempty (sp46) := inferInstance
  exact h477
private theorem fact205 : ¬(T1Space (sp21)) :=
  have _h479 : Nonempty (sp46) := condition204
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact206 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h482 : Nonempty (sp46) := condition204
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact207 : ¬(T2Space (sp21)) :=
  have _h485 : Nonempty (sp46) := condition204
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact208 : TopologyByExample.DSpace (sp21) :=
  propLogic34 _ _ fact62 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact209 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic32 _ _ fact63 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact210 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic32 _ _ fact64 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact211 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic32 _ _ fact65 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact212 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic34 _ _ fact66 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact213 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic32 _ _ fact67 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact214 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic32 _ _ fact68 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact215 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic32 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact216 : CompactSpace (sp21) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact217 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic32 _ _ fact71 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact218 : ¬(PrespectralSpace (sp21)) :=
  propLogic32 _ _ fact72 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact219 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic32 _ _ fact73 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact220 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic32 _ _ fact74 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact221 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h514 : Nonempty (sp46) := condition204
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact222 : ¬(Finite (sp21)) :=
  propLogic32 _ _ fact76 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact223 : ¬(Countable (sp21)) :=
  propLogic32 _ _ fact77 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact224 : ¬(FirstCountableTopology (sp21)) :=
  propLogic32 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact225 : ¬(SecondCountableTopology (sp21)) :=
  propLogic32 _ _ fact79 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact226 : ¬(BaireSpace (sp21)) :=
  propLogic32 _ _ fact80 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact227 : T0Space (sp21) :=
  propLogic34 _ _ fact81 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact228 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic32 _ _ fact85 («conditional_rule.open-extension-t-d» (X := (sp33)))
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
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact232 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h537 : Nonempty (sp33) := condition230
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact233 : ¬(T2Space (sp14)) :=
  have _h540 : Nonempty (sp33) := condition230
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact234 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic32 _ _ fact99 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact235 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic32 _ _ fact101 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact236 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic32 _ _ fact106 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact237 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic32 _ _ fact111 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact238 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic32 _ _ fact114 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact239 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic32 _ _ fact118 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact240 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic32 _ _ fact120 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact241 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic34 _ _ fact122 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact242 : CompactSpace (sp14) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact243 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic32 _ _ fact127 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact244 : ¬(PrespectralSpace (sp14)) :=
  propLogic32 _ _ fact130 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact245 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic32 _ _ fact132 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact246 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic32 _ _ fact135 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact247 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h569 : Nonempty (sp33) := condition230
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact248 : ¬(Finite (sp14)) :=
  propLogic32 _ _ fact142 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact249 : ¬(Countable (sp14)) :=
  propLogic32 _ _ fact144 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact250 : ¬(FirstCountableTopology (sp14)) :=
  propLogic32 _ _ fact145 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact251 : ¬(SecondCountableTopology (sp14)) :=
  propLogic32 _ _ fact146 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact252 : ¬(BaireSpace (sp14)) :=
  propLogic32 _ _ fact149 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact253 : T0Space (sp14) :=
  propLogic34 _ _ fact151 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact254 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact328 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact255 : ¬(T1Space (sp56)) :=
  propLogic38 _ _ _ Shared02.fact330 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact256 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact324 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact257 : ¬(T2Space (sp56)) :=
  propLogic38 _ _ _ Shared02.fact331 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact258 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic40 _ _ _ Shared03.fact854 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact259 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact260 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact327 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact261 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic38 _ _ _ Shared02.fact310 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact262 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic54 _ _ _ Shared03.fact860 Shared02.fact326 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact263 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact314 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact264 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact313 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact265 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact318 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact266 : ¬(CompactSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact317 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact267 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact319 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact268 : ¬(PrespectralSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact320 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact269 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic54 _ _ _ Shared03.fact850 Shared02.fact316 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact270 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact325 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact271 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact333 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact272 : ¬(Finite (sp56)) :=
  propLogic38 _ _ _ Shared02.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact273 : ¬(Countable (sp56)) :=
  propLogic40 _ _ _ Shared03.fact844 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact274 : ¬(FirstCountableTopology (sp56)) :=
  propLogic38 _ _ _ Shared02.fact309 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact275 : ¬(SecondCountableTopology (sp56)) :=
  propLogic38 _ _ _ Shared02.fact312 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact276 : ¬(BaireSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact315 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact277 : T0Space (sp56) :=
  propLogic54 _ _ _ Shared03.fact842 Shared02.fact329 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact278 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic38 _ _ _ Shared02.fact328 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact279 : ¬(T1Space (sp37)) :=
  propLogic40 _ _ _ Shared01.fact350 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact280 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic40 _ _ _ Shared01.fact330 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact281 : ¬(T2Space (sp37)) :=
  propLogic40 _ _ _ Shared01.fact352 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact282 : TopologyByExample.DSpace (sp37) :=
  propLogic54 _ _ _ Shared01.fact318 Shared02.fact321 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact283 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic38 _ _ _ Shared02.fact323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact284 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic38 _ _ _ Shared02.fact327 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact285 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic38 _ _ _ Shared02.fact310 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact286 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic54 _ _ _ Shared01.fact335 Shared02.fact326 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact287 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic38 _ _ _ Shared02.fact314 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact288 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic38 _ _ _ Shared02.fact313 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact289 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic38 _ _ _ Shared02.fact318 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact290 : ¬(CompactSpace (sp37)) :=
  propLogic38 _ _ _ Shared02.fact317 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact291 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic38 _ _ _ Shared02.fact319 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact292 : ¬(PrespectralSpace (sp37)) :=
  propLogic38 _ _ _ Shared02.fact320 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact293 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic54 _ _ _ Shared01.fact303 Shared02.fact316 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact294 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic40 _ _ _ Shared01.fact319 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact295 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic40 _ _ _ Shared01.fact363 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact296 : ¬(Finite (sp37)) :=
  propLogic40 _ _ _ Shared01.fact320 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact297 : ¬(Countable (sp37)) :=
  propLogic40 _ _ _ Shared01.fact317 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact298 : ¬(FirstCountableTopology (sp37)) :=
  propLogic38 _ _ _ Shared02.fact309 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact299 : ¬(SecondCountableTopology (sp37)) :=
  propLogic40 _ _ _ Shared01.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact300 : ¬(BaireSpace (sp37)) :=
  propLogic38 _ _ _ Shared02.fact315 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact301 : T0Space (sp37) :=
  propLogic54 _ _ _ Shared01.fact349 Shared02.fact329 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact302 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic38 _ _ _ fact82 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact303 : ¬(T1Space (sp59)) :=
  propLogic38 _ _ _ fact87 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact304 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic38 _ _ _ fact92 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact305 : ¬(T2Space (sp59)) :=
  propLogic38 _ _ _ fact95 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact306 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic38 _ _ _ fact86 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact307 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic38 _ _ _ fact91 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact308 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic38 _ _ _ fact104 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact309 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic38 _ _ _ fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact310 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic38 _ _ _ fact112 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact311 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic38 _ _ _ fact116 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact312 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic38 _ _ _ fact115 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact313 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic54 _ _ _ Shared03.fact873 fact102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact314 : ¬(CompactSpace (sp59)) :=
  propLogic38 _ _ _ fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact315 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic38 _ _ _ fact103 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact316 : ¬(PrespectralSpace (sp59)) :=
  propLogic38 _ _ _ fact128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact317 : TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoherentSpace
private theorem fact318 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic54 _ _ _ Shared03.fact871 fact317 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact319 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic38 _ _ _ fact133 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact320 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic38 _ _ _ fact137 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact321 : ¬(Finite (sp59)) :=
  propLogic38 _ _ _ fact140 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact322 : ¬(Countable (sp59)) :=
  propLogic38 _ _ _ fact108 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact323 : ¬(FirstCountableTopology (sp59)) :=
  propLogic40 _ _ _ Shared03.fact866 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact324 : ¬(SecondCountableTopology (sp59)) :=
  propLogic40 _ _ _ Shared03.fact875 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact325 : ¬(BaireSpace (sp59)) :=
  propLogic38 _ _ _ fact147 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact326 : T0Space (sp59) :=
  propLogic54 _ _ _ Shared03.fact824 fact90 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact327 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic32 _ _ fact254 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition328 : Nonempty (sp56) := by
  have h731 : Nonempty TopologyByExample.RealScottSpace := condition178
  let : Nonempty TopologyByExample.RealScottSpace := h731
  have h730 : Nonempty (sp56) := inferInstance
  exact h730
private theorem fact329 : ¬(T1Space (sp32)) :=
  have _h732 : Nonempty (sp56) := condition328
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact330 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h735 : Nonempty (sp56) := condition328
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact331 : ¬(T2Space (sp32)) :=
  have _h738 : Nonempty (sp56) := condition328
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact332 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic32 _ _ fact258 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact333 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic32 _ _ fact259 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact334 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic32 _ _ fact260 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact335 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic32 _ _ fact261 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact336 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic34 _ _ fact262 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact337 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic32 _ _ fact263 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact338 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic32 _ _ fact264 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact339 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic32 _ _ fact265 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact340 : CompactSpace (sp32) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact341 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic32 _ _ fact267 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact342 : ¬(PrespectralSpace (sp32)) :=
  propLogic32 _ _ fact268 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact343 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic34 _ _ fact269 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact344 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic32 _ _ fact270 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact345 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h767 : Nonempty (sp56) := condition328
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact346 : ¬(Finite (sp32)) :=
  propLogic32 _ _ fact272 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact347 : ¬(Countable (sp32)) :=
  propLogic32 _ _ fact273 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact348 : ¬(FirstCountableTopology (sp32)) :=
  propLogic32 _ _ fact274 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact349 : ¬(SecondCountableTopology (sp32)) :=
  propLogic32 _ _ fact275 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact350 : ¬(BaireSpace (sp32)) :=
  propLogic32 _ _ fact276 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact351 : T0Space (sp32) :=
  propLogic34 _ _ fact277 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact352 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic32 _ _ fact278 («conditional_rule.open-extension-t-d» (X := (sp37)))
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
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact357 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h792 : Nonempty (sp37) := condition355
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact358 : ¬(T2Space (sp17)) :=
  have _h795 : Nonempty (sp37) := condition355
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact359 : TopologyByExample.DSpace (sp17) :=
  propLogic34 _ _ fact282 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact360 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic32 _ _ fact283 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact361 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic32 _ _ fact284 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact362 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic32 _ _ fact285 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact363 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic34 _ _ fact286 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact364 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic32 _ _ fact287 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact365 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic32 _ _ fact288 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact366 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic32 _ _ fact289 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact367 : CompactSpace (sp17) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact368 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic32 _ _ fact291 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact369 : ¬(PrespectralSpace (sp17)) :=
  propLogic32 _ _ fact292 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact370 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic34 _ _ fact293 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact371 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic32 _ _ fact294 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact372 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h824 : Nonempty (sp37) := condition355
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact373 : ¬(Finite (sp17)) :=
  propLogic32 _ _ fact296 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact374 : ¬(Countable (sp17)) :=
  propLogic32 _ _ fact297 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact375 : ¬(FirstCountableTopology (sp17)) :=
  propLogic32 _ _ fact298 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact376 : ¬(SecondCountableTopology (sp17)) :=
  propLogic32 _ _ fact299 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact377 : ¬(BaireSpace (sp17)) :=
  propLogic32 _ _ fact300 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact378 : T0Space (sp17) :=
  propLogic34 _ _ fact301 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact379 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic32 _ _ fact302 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition380 : Nonempty (sp59) := by
  have h842 : Nonempty TopologyByExample.SpecRealSpace := condition229
  let : Nonempty TopologyByExample.SpecRealSpace := h842
  have h841 : Nonempty (sp59) := inferInstance
  exact h841
private theorem fact381 : ¬(T1Space (sp36)) :=
  have _h843 : Nonempty (sp59) := condition380
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact382 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h846 : Nonempty (sp59) := condition380
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact383 : ¬(T2Space (sp36)) :=
  have _h849 : Nonempty (sp59) := condition380
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact384 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic32 _ _ fact306 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact385 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic32 _ _ fact307 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact386 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic32 _ _ fact308 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact387 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic32 _ _ fact309 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact388 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic32 _ _ fact310 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact389 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic32 _ _ fact311 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact390 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic32 _ _ fact312 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact391 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic34 _ _ fact313 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact392 : CompactSpace (sp36) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact393 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic32 _ _ fact315 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact394 : ¬(PrespectralSpace (sp36)) :=
  propLogic32 _ _ fact316 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact395 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic34 _ _ fact318 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact396 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic32 _ _ fact319 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact397 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h878 : Nonempty (sp59) := condition380
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact398 : ¬(Finite (sp36)) :=
  propLogic32 _ _ fact321 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact399 : ¬(Countable (sp36)) :=
  propLogic32 _ _ fact322 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact400 : ¬(FirstCountableTopology (sp36)) :=
  propLogic32 _ _ fact323 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact401 : ¬(SecondCountableTopology (sp36)) :=
  propLogic32 _ _ fact324 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact402 : ¬(BaireSpace (sp36)) :=
  propLogic32 _ _ fact325 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact403 : T0Space (sp36) :=
  propLogic34 _ _ fact326 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact404 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic40 _ _ _ Shared02.fact328 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact405 : ¬(T1Space (sp29)) :=
  propLogic40 _ _ _ Shared02.fact330 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact406 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic40 _ _ _ Shared02.fact324 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact407 : ¬(T2Space (sp29)) :=
  propLogic40 _ _ _ Shared02.fact331 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact408 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic38 _ _ _ Shared01.fact1381 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact409 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic40 _ _ _ Shared02.fact323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact410 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic40 _ _ _ Shared02.fact327 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact411 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic40 _ _ _ Shared02.fact310 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact412 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic54 _ _ _ Shared02.fact326 Shared01.fact1384 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact413 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic40 _ _ _ Shared02.fact314 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact414 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic40 _ _ _ Shared02.fact313 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic40 _ _ _ Shared02.fact318 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact416 : ¬(CompactSpace (sp29)) :=
  propLogic40 _ _ _ Shared02.fact317 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact417 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic40 _ _ _ Shared02.fact319 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact418 : ¬(PrespectralSpace (sp29)) :=
  propLogic40 _ _ _ Shared02.fact320 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact419 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic38 _ _ _ Shared01.fact1379 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact420 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic40 _ _ _ Shared02.fact325 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact421 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic40 _ _ _ Shared02.fact333 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact422 : ¬(Finite (sp29)) :=
  propLogic40 _ _ _ Shared02.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact423 : Countable (sp29) :=
  propLogic54 _ _ _ Shared02.fact311 Shared01.fact1380 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact424 : ¬(FirstCountableTopology (sp29)) :=
  propLogic40 _ _ _ Shared02.fact309 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact425 : ¬(SecondCountableTopology (sp29)) :=
  propLogic40 _ _ _ Shared02.fact312 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact426 : ¬(BaireSpace (sp29)) :=
  propLogic40 _ _ _ Shared02.fact315 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact427 : T0Space (sp29) :=
  propLogic54 _ _ _ Shared02.fact329 Shared01.fact1385 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact428 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic30 _ _ _ Shared02.fact328 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact429 : ¬(T1Space (sp58)) :=
  propLogic30 _ _ _ Shared02.fact330 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact430 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic30 _ _ _ Shared02.fact324 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact431 : ¬(T2Space (sp58)) :=
  propLogic30 _ _ _ Shared02.fact331 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact432 : TopologyByExample.DSpace (sp58) :=
  propLogic53 _ _ _ Shared02.fact321 Shared03.fact547 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact433 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic30 _ _ _ Shared02.fact323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact434 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic30 _ _ _ Shared02.fact327 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact435 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic30 _ _ _ Shared02.fact310 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact436 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic30 _ _ _ Shared02.fact314 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact437 : ¬(CompactSpace (sp58)) :=
  propLogic30 _ _ _ Shared02.fact317 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact438 : ¬(PrespectralSpace (sp58)) :=
  propLogic30 _ _ _ Shared02.fact320 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact439 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic30 _ _ _ Shared02.fact325 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact440 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic30 _ _ _ Shared02.fact333 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact441 : ¬(Finite (sp58)) :=
  propLogic30 _ _ _ Shared02.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact442 : Countable (sp58) :=
  propLogic53 _ _ _ Shared02.fact311 Shared03.fact92 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact443 : ¬(BaireSpace (sp58)) :=
  propLogic30 _ _ _ Shared02.fact315 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact444 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic32 _ _ fact404 («conditional_rule.open-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition445 : Nonempty (sp29) := by
  have h976 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h976
  have h975 : Nonempty (sp29) := inferInstance
  exact h975
private theorem fact446 : ¬(T1Space (sp9)) :=
  have _h977 : Nonempty (sp29) := condition445
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact447 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h980 : Nonempty (sp29) := condition445
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact448 : ¬(T2Space (sp9)) :=
  have _h983 : Nonempty (sp29) := condition445
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact449 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic32 _ _ fact408 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact450 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic32 _ _ fact409 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact451 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic32 _ _ fact410 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact452 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic32 _ _ fact411 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact453 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic34 _ _ fact412 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact454 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic32 _ _ fact413 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact455 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic32 _ _ fact414 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact456 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic32 _ _ fact415 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact457 : CompactSpace (sp9) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact458 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic32 _ _ fact417 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact459 : ¬(PrespectralSpace (sp9)) :=
  propLogic32 _ _ fact418 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact460 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic32 _ _ fact419 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact461 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic32 _ _ fact420 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact462 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1012 : Nonempty (sp29) := condition445
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact463 : ¬(Finite (sp9)) :=
  propLogic32 _ _ fact422 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact464 : Countable (sp9) :=
  propLogic34 _ _ fact423 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact465 : ¬(FirstCountableTopology (sp9)) :=
  propLogic32 _ _ fact424 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact466 : ¬(SecondCountableTopology (sp9)) :=
  propLogic32 _ _ fact425 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact467 : ¬(BaireSpace (sp9)) :=
  propLogic32 _ _ fact426 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact468 : T0Space (sp9) :=
  propLogic34 _ _ fact427 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact469 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic32 _ _ fact428 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition470 : Nonempty (sp58) := by
  have h1030 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1030
  have h1029 : Nonempty (sp58) := inferInstance
  exact h1029
private theorem fact471 : ¬(T1Space (sp35)) :=
  have _h1031 : Nonempty (sp58) := condition470
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact472 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1034 : Nonempty (sp58) := condition470
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact473 : ¬(T2Space (sp35)) :=
  have _h1037 : Nonempty (sp58) := condition470
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact474 : TopologyByExample.DSpace (sp35) :=
  propLogic34 _ _ fact432 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact475 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic32 _ _ fact433 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact476 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic32 _ _ fact434 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact477 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic32 _ _ fact435 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact478 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic34 _ _ fact34 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact479 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic32 _ _ fact436 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact480 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic32 _ _ fact37 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact481 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic32 _ _ fact39 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact482 : CompactSpace (sp35) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact483 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic32 _ _ fact42 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact484 : ¬(PrespectralSpace (sp35)) :=
  propLogic32 _ _ fact438 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact485 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic32 _ _ fact45 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact486 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic32 _ _ fact439 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact487 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1066 : Nonempty (sp58) := condition470
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact488 : ¬(Finite (sp35)) :=
  propLogic32 _ _ fact441 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact489 : Countable (sp35) :=
  propLogic34 _ _ fact442 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact490 : ¬(FirstCountableTopology (sp35)) :=
  propLogic32 _ _ fact51 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact491 : ¬(SecondCountableTopology (sp35)) :=
  propLogic32 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact492 : ¬(BaireSpace (sp35)) :=
  propLogic32 _ _ fact443 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact493 : T0Space (sp35) :=
  propLogic34 _ _ fact56 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact494 : ¬(TopologyByExample.TDSpace (sp71)) :=
  propLogic38 _ _ _ Shared02.fact328 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact495 : ¬(T1Space (sp71)) :=
  propLogic38 _ _ _ Shared02.fact330 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact496 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic38 _ _ _ Shared02.fact324 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact497 : ¬(T2Space (sp71)) :=
  propLogic38 _ _ _ Shared02.fact331 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact498 : TopologyByExample.DSpace (sp71) :=
  propLogic54 _ _ _ Shared02.fact824 Shared02.fact321 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact499 : ¬(TopologyByExample.WellFilteredSpace (sp71)) :=
  propLogic38 _ _ _ Shared02.fact323 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact500 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  propLogic38 _ _ _ Shared02.fact327 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact501 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic38 _ _ _ Shared02.fact310 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact502 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic40 _ _ _ Shared00.fact1259 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact503 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic38 _ _ _ Shared02.fact314 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact504 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic38 _ _ _ Shared02.fact313 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact505 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  propLogic38 _ _ _ Shared02.fact318 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact506 : ¬(CompactSpace (sp71)) :=
  propLogic38 _ _ _ Shared02.fact317 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact507 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic38 _ _ _ Shared02.fact319 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact508 : ¬(PrespectralSpace (sp71)) :=
  propLogic38 _ _ _ Shared02.fact320 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact509 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic54 _ _ _ Shared00.fact1244 Shared02.fact316 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact510 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic38 _ _ _ Shared02.fact325 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact511 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic38 _ _ _ Shared02.fact333 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact512 : ¬(Finite (sp71)) :=
  propLogic38 _ _ _ Shared02.fact322 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact513 : Countable (sp71) :=
  propLogic54 _ _ _ Shared03.fact387 Shared02.fact311 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact514 : ¬(FirstCountableTopology (sp71)) :=
  propLogic38 _ _ _ Shared02.fact309 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact515 : ¬(SecondCountableTopology (sp71)) :=
  propLogic38 _ _ _ Shared02.fact312 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact516 : ¬(BaireSpace (sp71)) :=
  propLogic38 _ _ _ Shared02.fact315 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact517 : T0Space (sp71) :=
  propLogic54 _ _ _ Shared03.fact407 Shared02.fact329 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact518 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic30 _ _ _ Shared02.fact328 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact519 : ¬(T1Space (sp57)) :=
  propLogic30 _ _ _ Shared02.fact330 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact520 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic30 _ _ _ Shared02.fact324 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact521 : ¬(T2Space (sp57)) :=
  propLogic30 _ _ _ Shared02.fact331 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact522 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic35 _ _ _ Shared03.fact99 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact523 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic30 _ _ _ Shared02.fact323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact524 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic30 _ _ _ Shared02.fact327 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact525 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic30 _ _ _ Shared02.fact310 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact526 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic53 _ _ _ Shared02.fact326 Shared03.fact908 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact527 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic30 _ _ _ Shared02.fact314 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact528 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic30 _ _ _ Shared02.fact313 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact529 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic30 _ _ _ Shared02.fact318 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact530 : ¬(CompactSpace (sp57)) :=
  propLogic30 _ _ _ Shared02.fact317 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact531 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic30 _ _ _ Shared02.fact319 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact532 : ¬(PrespectralSpace (sp57)) :=
  propLogic30 _ _ _ Shared02.fact320 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact533 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic53 _ _ _ Shared02.fact316 Shared03.fact1098 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact534 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic30 _ _ _ Shared02.fact325 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact535 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic30 _ _ _ Shared02.fact333 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact536 : ¬(Finite (sp57)) :=
  propLogic30 _ _ _ Shared02.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact537 : Countable (sp57) :=
  propLogic53 _ _ _ Shared02.fact311 Shared03.fact95 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact538 : ¬(FirstCountableTopology (sp57)) :=
  propLogic30 _ _ _ Shared02.fact309 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact539 : ¬(SecondCountableTopology (sp57)) :=
  propLogic30 _ _ _ Shared02.fact312 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact540 : ¬(BaireSpace (sp57)) :=
  propLogic30 _ _ _ Shared02.fact315 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact541 : T0Space (sp57) :=
  propLogic53 _ _ _ Shared02.fact329 Shared03.fact137 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact542 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic32 _ _ fact494 («conditional_rule.open-extension-t-d» (X := (sp71)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition543 : Nonempty ℚ := by
  have h1180 : Nonempty ℚ := inferInstance
  exact h1180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition544 : Nonempty (sp71) := by
  have h1181 : Nonempty ℚ := condition543
  let : Nonempty ℚ := h1181
  have h1179 : Nonempty (sp71) := inferInstance
  exact h1179
private theorem fact545 : ¬(T1Space (sp55)) :=
  have _h1182 : Nonempty (sp71) := condition544
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp71)))
private theorem fact546 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1185 : Nonempty (sp71) := condition544
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp71)))
private theorem fact547 : ¬(T2Space (sp55)) :=
  have _h1188 : Nonempty (sp71) := condition544
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp71)))
private theorem fact548 : TopologyByExample.DSpace (sp55) :=
  propLogic34 _ _ fact498 («conditional_rule.open-extension-d-space» (X := (sp71)))
private theorem fact549 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic32 _ _ fact499 («conditional_rule.open-extension-well-filtered» (X := (sp71)))
private theorem fact550 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic32 _ _ fact500 («conditional_rule.open-extension-sober» (X := (sp71)))
private theorem fact551 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic32 _ _ fact501 («conditional_rule.open-extension-alexandrov» (X := (sp71)))
private theorem fact552 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic32 _ _ fact502 («conditional_rule.open-extension-scott» (X := (sp71)))
private theorem fact553 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic32 _ _ fact503 («conditional_rule.open-extension-b-space» (X := (sp71)))
private theorem fact554 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic32 _ _ fact504 («conditional_rule.open-extension-c-space» (X := (sp71)))
private theorem fact555 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic32 _ _ fact505 («conditional_rule.open-extension-core-compact» (X := (sp71)))
private theorem fact556 : CompactSpace (sp55) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp71)))
private theorem fact557 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic32 _ _ fact507 («conditional_rule.open-extension-locally-compact» (X := (sp71)))
private theorem fact558 : ¬(PrespectralSpace (sp55)) :=
  propLogic32 _ _ fact508 («conditional_rule.open-extension-compact-open-basis» (X := (sp71)))
private theorem fact559 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic34 _ _ fact509 («conditional_rule.open-extension-coherent» (X := (sp71)))
private theorem fact560 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic32 _ _ fact510 («conditional_rule.open-extension-noetherian» (X := (sp71)))
private theorem fact561 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1217 : Nonempty (sp71) := condition544
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact562 : ¬(Finite (sp55)) :=
  propLogic32 _ _ fact512 («conditional_rule.open-extension-finite» (X := (sp71)))
private theorem fact563 : Countable (sp55) :=
  propLogic34 _ _ fact513 («conditional_rule.open-extension-countable» (X := (sp71)))
private theorem fact564 : ¬(FirstCountableTopology (sp55)) :=
  propLogic32 _ _ fact514 («conditional_rule.open-extension-first-countable» (X := (sp71)))
private theorem fact565 : ¬(SecondCountableTopology (sp55)) :=
  propLogic32 _ _ fact515 («conditional_rule.open-extension-second-countable» (X := (sp71)))
private theorem fact566 : ¬(BaireSpace (sp55)) :=
  propLogic32 _ _ fact516 («conditional_rule.open-extension-baire» (X := (sp71)))
private theorem fact567 : T0Space (sp55) :=
  propLogic34 _ _ fact517 («conditional_rule.open-extension-t0» (X := (sp71)))
private theorem fact568 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic32 _ _ fact518 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition569 : Nonempty (sp57) := by
  have h1235 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1235
  have h1234 : Nonempty (sp57) := inferInstance
  exact h1234
private theorem fact570 : ¬(T1Space (sp34)) :=
  have _h1236 : Nonempty (sp57) := condition569
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact571 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h1239 : Nonempty (sp57) := condition569
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact572 : ¬(T2Space (sp34)) :=
  have _h1242 : Nonempty (sp57) := condition569
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact573 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic32 _ _ fact522 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact574 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic32 _ _ fact523 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact575 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic32 _ _ fact524 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact576 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic32 _ _ fact525 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact577 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic34 _ _ fact526 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact578 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic32 _ _ fact527 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact579 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic32 _ _ fact528 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact580 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic32 _ _ fact529 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact581 : CompactSpace (sp34) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact582 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic32 _ _ fact531 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact583 : ¬(PrespectralSpace (sp34)) :=
  propLogic32 _ _ fact532 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact584 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic34 _ _ fact533 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact585 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic32 _ _ fact534 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact586 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h1271 : Nonempty (sp57) := condition569
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact587 : ¬(Finite (sp34)) :=
  propLogic32 _ _ fact536 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact588 : Countable (sp34) :=
  propLogic34 _ _ fact537 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact589 : ¬(FirstCountableTopology (sp34)) :=
  propLogic32 _ _ fact538 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact590 : ¬(SecondCountableTopology (sp34)) :=
  propLogic32 _ _ fact539 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact591 : ¬(BaireSpace (sp34)) :=
  propLogic32 _ _ fact540 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact592 : T0Space (sp34) :=
  propLogic34 _ _ fact541 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact593 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic32 _ _ Shared02.fact328 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact594 : ¬(T1Space (sp66)) :=
  have _h1288 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact595 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h1291 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact596 : ¬(T2Space (sp66)) :=
  have _h1294 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact597 : TopologyByExample.DSpace (sp66) :=
  propLogic34 _ _ Shared02.fact321 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact598 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic32 _ _ Shared02.fact323 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact599 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic32 _ _ Shared02.fact327 («conditional_rule.open-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact600 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic32 _ _ Shared02.fact310 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact601 : TopologyByExample.ScottTopologySpace (sp66) :=
  propLogic34 _ _ Shared02.fact326 («conditional_rule.open-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact602 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic32 _ _ Shared02.fact314 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact603 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic32 _ _ Shared02.fact313 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact604 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic32 _ _ Shared02.fact318 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact605 : CompactSpace (sp66) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact606 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic32 _ _ Shared02.fact319 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact607 : ¬(PrespectralSpace (sp66)) :=
  propLogic32 _ _ Shared02.fact320 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact608 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic34 _ _ Shared02.fact316 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact609 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic32 _ _ Shared02.fact325 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact610 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h1323 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact611 : ¬(Finite (sp66)) :=
  propLogic32 _ _ Shared02.fact322 («conditional_rule.open-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact612 : Countable (sp66) :=
  propLogic34 _ _ Shared02.fact311 («conditional_rule.open-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact613 : ¬(FirstCountableTopology (sp66)) :=
  propLogic32 _ _ Shared02.fact309 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact614 : ¬(SecondCountableTopology (sp66)) :=
  propLogic32 _ _ Shared02.fact312 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact615 : ¬(BaireSpace (sp66)) :=
  propLogic32 _ _ Shared02.fact315 («conditional_rule.open-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact616 : T0Space (sp66) :=
  propLogic34 _ _ Shared02.fact329 («conditional_rule.open-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact617 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic38 _ _ _ fact84 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact618 : ¬(T1Space (sp47)) :=
  propLogic38 _ _ _ fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact619 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic38 _ _ _ fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact620 : ¬(T2Space (sp47)) :=
  propLogic38 _ _ _ fact96 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact621 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic38 _ _ _ fact98 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact622 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic38 _ _ _ fact100 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact623 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic38 _ _ _ fact105 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact624 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic40 _ _ _ Shared03.fact246 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact625 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic40 _ _ _ Shared03.fact272 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact626 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic40 _ _ _ Shared03.fact253 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact627 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic40 _ _ _ Shared03.fact260 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact628 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic54 _ _ _ Shared03.fact264 fact121 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact629 : ¬(CompactSpace (sp47)) :=
  propLogic40 _ _ _ Shared03.fact262 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact630 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic38 _ _ _ fact126 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact631 : ¬(PrespectralSpace (sp47)) :=
  propLogic40 _ _ _ Shared03.fact252 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact632 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic38 _ _ _ fact131 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact633 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic40 _ _ _ Shared03.fact271 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact634 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic40 _ _ _ Shared03.fact251 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact635 : ¬(Finite (sp47)) :=
  propLogic40 _ _ _ Shared03.fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact636 : ¬(Countable (sp47)) :=
  propLogic40 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact637 : FirstCountableTopology TopologyByExample.HofmannLawsonSpace :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact638 : FirstCountableTopology (sp63) :=
  propLogic41 _ _ _ Shared01.fact1047 fact637 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact639 : FirstCountableTopology (sp47) :=
  propLogic54 _ _ _ Shared03.fact270 fact638 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact640 : ¬(SecondCountableTopology (sp47)) :=
  propLogic40 _ _ _ Shared03.fact273 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact641 : ¬(BaireSpace (sp47)) :=
  propLogic38 _ _ _ fact148 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact642 : T0Space (sp47) :=
  propLogic54 _ _ _ Shared03.fact275 fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (sp63)))
private theorem fact643 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic32 _ _ fact617 («conditional_rule.open-extension-t-d» (X := (sp47)))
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
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact647 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h1398 : Nonempty (sp47) := condition645
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact648 : ¬(T2Space (sp22)) :=
  have _h1401 : Nonempty (sp47) := condition645
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact649 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic32 _ _ fact621 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact650 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic32 _ _ fact622 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact651 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic32 _ _ fact623 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact652 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic32 _ _ fact624 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact653 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic32 _ _ fact625 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact654 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic32 _ _ fact626 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact655 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic32 _ _ fact627 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact656 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic34 _ _ fact628 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact657 : CompactSpace (sp22) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact658 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic32 _ _ fact630 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact659 : ¬(PrespectralSpace (sp22)) :=
  propLogic32 _ _ fact631 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact660 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic32 _ _ fact632 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact661 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic32 _ _ fact633 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact662 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h1430 : Nonempty (sp47) := condition645
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact663 : ¬(Finite (sp22)) :=
  propLogic32 _ _ fact635 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact664 : ¬(Countable (sp22)) :=
  propLogic32 _ _ fact636 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact665 : FirstCountableTopology (sp22) :=
  propLogic34 _ _ fact639 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact666 : ¬(SecondCountableTopology (sp22)) :=
  propLogic32 _ _ fact640 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact667 : ¬(BaireSpace (sp22)) :=
  propLogic32 _ _ fact641 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact668 : T0Space (sp22) :=
  propLogic34 _ _ fact642 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact669 : TopologyByExample.TDSpace (sp42) :=
  propLogic33 _ _ _ Shared02.fact281 Shared01.fact887 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact670 : ¬(T1Space (sp42)) :=
  propLogic31 _ _ _ Shared01.fact890 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact671 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic31 _ _ _ Shared01.fact880 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact672 : ¬(T2Space (sp42)) :=
  propLogic31 _ _ _ Shared01.fact891 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact673 : TopologyByExample.DSpace (sp42) :=
  propLogic33 _ _ _ Shared02.fact300 Shared01.fact877 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact674 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic31 _ _ _ Shared01.fact892 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact675 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic31 _ _ _ Shared01.fact886 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact676 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic28 _ _ _ Shared02.fact280 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact677 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic28 _ _ _ Shared02.fact306 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact678 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic28 _ _ _ Shared02.fact283 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact679 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic28 _ _ _ Shared02.fact282 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact680 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic33 _ _ _ Shared02.fact299 Shared01.fact875 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact681 : CompactSpace (sp42) :=
  propLogic33 _ _ _ Shared02.fact284 Shared01.fact874 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact682 : LocallyCompactSpace (sp42) :=
  propLogic33 _ _ _ Shared02.fact298 Shared01.fact881 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact683 : ¬(PrespectralSpace (sp42)) :=
  propLogic28 _ _ _ Shared02.fact297 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact684 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic31 _ _ _ Shared01.fact873 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact685 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic28 _ _ _ Shared02.fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact686 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic28 _ _ _ Shared02.fact296 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact687 : ¬(Finite (sp42)) :=
  propLogic28 _ _ _ Shared02.fact302 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact688 : ¬(Countable (sp42)) :=
  propLogic28 _ _ _ Shared02.fact278 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact689 : FirstCountableTopology (sp42) :=
  propLogic33 _ _ _ Shared02.fact303 Shared01.fact879 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact690 : ¬(SecondCountableTopology (sp42)) :=
  propLogic28 _ _ _ Shared02.fact301 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact691 : ¬(BaireSpace (sp42)) :=
  propLogic31 _ _ _ Shared01.fact871 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact692 : T0Space (sp42) :=
  propLogic33 _ _ _ Shared02.fact307 Shared01.fact888 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact693 : ¬(TopologyByExample.TDSpace (sp68)) :=
  propLogic38 _ _ _ fact82 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact694 : ¬(T1Space (sp68)) :=
  propLogic38 _ _ _ fact87 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact695 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic38 _ _ _ fact92 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact696 : ¬(T2Space (sp68)) :=
  propLogic38 _ _ _ fact95 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact697 : ¬(TopologyByExample.DSpace (sp68)) :=
  propLogic38 _ _ _ fact86 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact698 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic38 _ _ _ fact91 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact699 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic38 _ _ _ fact104 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact700 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic38 _ _ _ fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact701 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic38 _ _ _ fact112 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact702 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic38 _ _ _ fact116 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact703 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic38 _ _ _ fact115 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact704 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic54 _ _ _ Shared03.fact264 fact102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact705 : ¬(CompactSpace (sp68)) :=
  propLogic38 _ _ _ fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact706 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic38 _ _ _ fact103 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact707 : ¬(PrespectralSpace (sp68)) :=
  propLogic38 _ _ _ fact128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact708 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic54 _ _ _ Shared03.fact261 fact317 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact709 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic38 _ _ _ fact133 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact710 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic38 _ _ _ fact137 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact711 : ¬(Finite (sp68)) :=
  propLogic38 _ _ _ fact140 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact712 : ¬(Countable (sp68)) :=
  propLogic38 _ _ _ fact108 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact713 : FirstCountableTopology (sp68) :=
  propLogic54 _ _ _ Shared03.fact270 fact637 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact714 : ¬(SecondCountableTopology (sp68)) :=
  propLogic40 _ _ _ Shared03.fact273 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact715 : ¬(BaireSpace (sp68)) :=
  propLogic38 _ _ _ fact147 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact716 : T0Space (sp68) :=
  propLogic54 _ _ _ Shared03.fact275 fact90 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact717 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic32 _ _ fact693 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition718 : Nonempty (sp68) := by
  have h1544 : Nonempty TopologyByExample.LongRay := condition644
  let : Nonempty TopologyByExample.LongRay := h1544
  have h1543 : Nonempty (sp68) := inferInstance
  exact h1543
private theorem fact719 : ¬(T1Space (sp48)) :=
  have _h1545 : Nonempty (sp68) := condition718
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact720 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h1548 : Nonempty (sp68) := condition718
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact721 : ¬(T2Space (sp48)) :=
  have _h1551 : Nonempty (sp68) := condition718
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact722 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic32 _ _ fact697 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact723 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic32 _ _ fact698 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact724 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic32 _ _ fact699 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact725 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic32 _ _ fact700 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact726 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic32 _ _ fact701 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact727 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic32 _ _ fact702 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact728 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic32 _ _ fact703 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact729 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic34 _ _ fact704 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact730 : CompactSpace (sp48) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact731 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic32 _ _ fact706 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact732 : ¬(PrespectralSpace (sp48)) :=
  propLogic32 _ _ fact707 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact733 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic34 _ _ fact708 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact734 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic32 _ _ fact709 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact735 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h1580 : Nonempty (sp68) := condition718
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact736 : ¬(Finite (sp48)) :=
  propLogic32 _ _ fact711 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact737 : ¬(Countable (sp48)) :=
  propLogic32 _ _ fact712 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact738 : FirstCountableTopology (sp48) :=
  propLogic34 _ _ fact713 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact739 : ¬(SecondCountableTopology (sp48)) :=
  propLogic32 _ _ fact714 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact740 : ¬(BaireSpace (sp48)) :=
  propLogic32 _ _ fact715 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact741 : T0Space (sp48) :=
  propLogic34 _ _ fact716 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact742 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic31 _ _ _ Shared02.fact1000 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact743 : ¬(T1Space (sp49)) :=
  propLogic31 _ _ _ Shared01.fact862 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact744 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic31 _ _ _ Shared01.fact853 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact745 : ¬(T2Space (sp49)) :=
  propLogic31 _ _ _ Shared01.fact864 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact746 : TopologyByExample.DSpace (sp49) :=
  propLogic33 _ _ _ Shared02.fact300 Shared02.fact978 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact747 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic31 _ _ _ Shared02.fact1005 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact748 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic31 _ _ _ Shared02.fact998 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact749 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic28 _ _ _ Shared02.fact280 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact750 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact306 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact751 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact283 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact752 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact282 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact753 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic33 _ _ _ Shared02.fact299 Shared01.fact841 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact754 : CompactSpace (sp49) :=
  propLogic33 _ _ _ Shared02.fact284 Shared01.fact835 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact755 : LocallyCompactSpace (sp49) :=
  propLogic33 _ _ _ Shared02.fact298 Shared01.fact854 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact756 : ¬(PrespectralSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact297 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact757 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic33 _ _ _ Shared02.fact290 Shared02.fact961 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact758 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact759 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact296 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact760 : ¬(Finite (sp49)) :=
  propLogic28 _ _ _ Shared02.fact302 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact761 : ¬(Countable (sp49)) :=
  propLogic28 _ _ _ Shared02.fact278 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact762 : FirstCountableTopology (sp49) :=
  propLogic33 _ _ _ Shared02.fact303 Shared02.fact988 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact763 : ¬(SecondCountableTopology (sp49)) :=
  propLogic28 _ _ _ Shared02.fact301 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact764 : ¬(BaireSpace (sp49)) :=
  propLogic31 _ _ _ Shared01.fact829 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact765 : T0Space (sp49) :=
  propLogic33 _ _ _ Shared02.fact307 Shared02.fact1003 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact766 : SecondCountableTopology (sp63) :=
  propLogic41 _ _ _ Shared01.fact1046 fact107 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact767 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic32 _ _ fact84 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition768 : Nonempty (sp63) := by
  have h1648 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h1648
  have h1649 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  let : Nonempty TopologyByExample.HofmannLawsonSpace := h1649
  have h1647 : Nonempty (sp63) := inferInstance
  exact h1647
private theorem fact769 : ¬(T1Space (sp44)) :=
  have _h1650 : Nonempty (sp63) := condition768
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact770 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1653 : Nonempty (sp63) := condition768
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact771 : ¬(T2Space (sp44)) :=
  have _h1656 : Nonempty (sp63) := condition768
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact772 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic32 _ _ fact98 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact773 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic32 _ _ fact100 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact774 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic32 _ _ fact105 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact775 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic32 _ _ fact110 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact776 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic32 _ _ fact113 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact777 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic32 _ _ fact117 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact778 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic32 _ _ fact119 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact779 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic34 _ _ fact121 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact780 : CompactSpace (sp44) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact781 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic32 _ _ fact126 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact782 : ¬(PrespectralSpace (sp44)) :=
  propLogic32 _ _ fact129 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact783 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic32 _ _ fact131 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact784 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic32 _ _ fact134 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact785 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1685 : Nonempty (sp63) := condition768
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact786 : ¬(Finite (sp44)) :=
  propLogic32 _ _ fact141 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact787 : ¬(Countable (sp44)) :=
  propLogic32 _ _ fact143 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact788 : FirstCountableTopology (sp44) :=
  propLogic34 _ _ fact638 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact789 : SecondCountableTopology (sp44) :=
  propLogic34 _ _ fact766 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact790 : ¬(BaireSpace (sp44)) :=
  propLogic32 _ _ fact148 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact791 : T0Space (sp44) :=
  propLogic34 _ _ fact150 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact792 : TopologyByExample.TDSpace (sp51) :=
  propLogic53 _ _ _ Shared03.fact207 Shared03.fact453 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact793 : ¬(T1Space (sp51)) :=
  propLogic35 _ _ _ Shared03.fact456 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact794 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic35 _ _ _ Shared03.fact446 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact795 : ¬(T2Space (sp51)) :=
  propLogic35 _ _ _ Shared03.fact457 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact796 : TopologyByExample.DSpace (sp51) :=
  propLogic53 _ _ _ Shared03.fact201 Shared03.fact438 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact797 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic35 _ _ _ Shared03.fact458 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact798 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic35 _ _ _ Shared03.fact452 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact799 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic30 _ _ _ Shared03.fact180 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact800 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact208 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact801 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact802 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact803 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact197 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact804 : ¬(CompactSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact192 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact805 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact184 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact806 : ¬(PrespectralSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact193 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact807 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic53 _ _ _ Shared03.fact189 Shared03.fact431 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact808 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact206 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact809 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact211 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact810 : ¬(Finite (sp51)) :=
  propLogic30 _ _ _ Shared03.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact811 : ¬(Countable (sp51)) :=
  propLogic30 _ _ _ Shared03.fact200 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact812 : FirstCountableTopology (sp51) :=
  propLogic53 _ _ _ Shared03.fact205 Shared03.fact445 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact813 : SecondCountableTopology (sp51) :=
  propLogic53 _ _ _ Shared03.fact204 Shared03.fact451 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact814 : ¬(BaireSpace (sp51)) :=
  propLogic35 _ _ _ Shared03.fact427 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact815 : T0Space (sp51) :=
  propLogic53 _ _ _ Shared03.fact209 Shared03.fact455 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact816 : TopologyByExample.TDSpace (sp70) :=
  propLogic54 _ _ _ Shared03.fact207 Shared03.fact448 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact817 : T1Space (sp70) :=
  propLogic54 _ _ _ Shared03.fact198 Shared03.fact415 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact818 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic38 _ _ _ Shared02.fact256 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact819 : ¬(T2Space (sp70)) :=
  propLogic38 _ _ _ Shared02.fact260 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact820 : TopologyByExample.DSpace (sp70) :=
  propLogic54 _ _ _ Shared03.fact201 Shared03.fact416 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact821 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic38 _ _ _ Shared03.fact417 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact822 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic38 _ _ _ Shared03.fact418 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact823 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic38 _ _ _ Shared03.fact413 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact824 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic38 _ _ _ Shared03.fact449 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact825 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic38 _ _ _ Shared03.fact420 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact826 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic38 _ _ _ Shared03.fact419 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact827 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic40 _ _ _ Shared03.fact197 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact828 : ¬(CompactSpace (sp70)) :=
  propLogic40 _ _ _ Shared03.fact192 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact829 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic40 _ _ _ Shared03.fact184 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact830 : ¬(PrespectralSpace (sp70)) :=
  propLogic40 _ _ _ Shared03.fact193 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact831 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic54 _ _ _ Shared03.fact189 Shared03.fact430 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact832 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic40 _ _ _ Shared03.fact206 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact833 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic38 _ _ _ Shared02.fact262 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact834 : ¬(Finite (sp70)) :=
  propLogic38 _ _ _ Shared03.fact441 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact835 : ¬(Countable (sp70)) :=
  propLogic40 _ _ _ Shared03.fact200 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact836 : FirstCountableTopology (sp70) :=
  propLogic54 _ _ _ Shared03.fact205 Shared03.fact444 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact837 : SecondCountableTopology (sp70) :=
  propLogic54 _ _ _ Shared03.fact204 Shared03.fact443 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact838 : ¬(BaireSpace (sp70)) :=
  propLogic38 _ _ _ Shared03.fact426 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact839 : T0Space (sp70) :=
  propLogic54 _ _ _ Shared03.fact209 Shared03.fact454 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact840 : TopologyByExample.TDSpace (sp52) :=
  propLogic34 _ _ fact816 («conditional_rule.open-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition841 : Nonempty (CofiniteTopology ℕ) := by
  have h1800 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1800
  have h1799 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1800
    exact (inferInstance))
  exact h1799
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition842 : Nonempty (sp70) := by
  have h1801 : Nonempty (CofiniteTopology ℕ) := condition841
  let : Nonempty (CofiniteTopology ℕ) := h1801
  have h1798 : Nonempty (sp70) := inferInstance
  exact h1798
private theorem fact843 : ¬(T1Space (sp52)) :=
  have _h1802 : Nonempty (sp70) := condition842
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp70)))
private theorem fact844 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1805 : Nonempty (sp70) := condition842
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp70)))
private theorem fact845 : ¬(T2Space (sp52)) :=
  have _h1808 : Nonempty (sp70) := condition842
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp70)))
private theorem fact846 : TopologyByExample.DSpace (sp52) :=
  propLogic34 _ _ fact820 («conditional_rule.open-extension-d-space» (X := (sp70)))
private theorem fact847 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic32 _ _ fact821 («conditional_rule.open-extension-well-filtered» (X := (sp70)))
private theorem fact848 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic32 _ _ fact822 («conditional_rule.open-extension-sober» (X := (sp70)))
private theorem fact849 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic32 _ _ fact823 («conditional_rule.open-extension-alexandrov» (X := (sp70)))
private theorem fact850 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic32 _ _ fact824 («conditional_rule.open-extension-scott» (X := (sp70)))
private theorem fact851 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic32 _ _ fact825 («conditional_rule.open-extension-b-space» (X := (sp70)))
private theorem fact852 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic32 _ _ fact826 («conditional_rule.open-extension-c-space» (X := (sp70)))
private theorem fact853 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic32 _ _ fact827 («conditional_rule.open-extension-core-compact» (X := (sp70)))
private theorem fact854 : CompactSpace (sp52) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp70)))
private theorem fact855 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic32 _ _ fact829 («conditional_rule.open-extension-locally-compact» (X := (sp70)))
private theorem fact856 : ¬(PrespectralSpace (sp52)) :=
  propLogic32 _ _ fact830 («conditional_rule.open-extension-compact-open-basis» (X := (sp70)))
private theorem fact857 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic34 _ _ fact831 («conditional_rule.open-extension-coherent» (X := (sp70)))
private theorem fact858 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic32 _ _ fact832 («conditional_rule.open-extension-noetherian» (X := (sp70)))
private theorem fact859 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1837 : Nonempty (sp70) := condition842
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact860 : ¬(Finite (sp52)) :=
  propLogic32 _ _ fact834 («conditional_rule.open-extension-finite» (X := (sp70)))
private theorem fact861 : ¬(Countable (sp52)) :=
  propLogic32 _ _ fact835 («conditional_rule.open-extension-countable» (X := (sp70)))
private theorem fact862 : FirstCountableTopology (sp52) :=
  propLogic34 _ _ fact836 («conditional_rule.open-extension-first-countable» (X := (sp70)))
private theorem fact863 : SecondCountableTopology (sp52) :=
  propLogic34 _ _ fact837 («conditional_rule.open-extension-second-countable» (X := (sp70)))
private theorem fact864 : ¬(BaireSpace (sp52)) :=
  propLogic32 _ _ fact838 («conditional_rule.open-extension-baire» (X := (sp70)))
private theorem fact865 : T0Space (sp52) :=
  propLogic34 _ _ fact839 («conditional_rule.open-extension-t0» (X := (sp70)))
private theorem fact866 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic32 _ _ fact82 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact867 : ¬(T1Space (sp65)) :=
  have _h1854 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact868 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1857 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact869 : ¬(T2Space (sp65)) :=
  have _h1860 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact870 : ¬(TopologyByExample.DSpace (sp65)) :=
  propLogic32 _ _ fact86 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact871 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic32 _ _ fact91 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact872 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic32 _ _ fact104 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact873 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic32 _ _ fact109 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact874 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic32 _ _ fact112 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact875 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic32 _ _ fact116 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact876 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic32 _ _ fact115 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact877 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic34 _ _ fact102 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact878 : CompactSpace (sp65) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact879 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic32 _ _ fact103 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact880 : ¬(PrespectralSpace (sp65)) :=
  propLogic32 _ _ fact128 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact881 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic34 _ _ fact317 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact882 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic32 _ _ fact133 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact883 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1889 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact884 : ¬(Finite (sp65)) :=
  propLogic32 _ _ fact140 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact885 : ¬(Countable (sp65)) :=
  propLogic32 _ _ fact108 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact886 : FirstCountableTopology (sp65) :=
  propLogic34 _ _ fact637 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact887 : SecondCountableTopology (sp65) :=
  propLogic34 _ _ fact107 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact888 : ¬(BaireSpace (sp65)) :=
  propLogic32 _ _ fact147 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact889 : T0Space (sp65) :=
  propLogic34 _ _ fact90 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact890 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic32 _ _ fact2 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact891 : ¬(T1Space (sp39)) :=
  have _h1906 : Nonempty (sp64) := condition153
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact892 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h1909 : Nonempty (sp64) := condition153
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact893 : ¬(T2Space (sp39)) :=
  have _h1912 : Nonempty (sp64) := condition153
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact894 : TopologyByExample.DSpace (sp39) :=
  propLogic34 _ _ fact6 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact895 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic32 _ _ fact7 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact896 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic32 _ _ fact8 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact897 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic29 _ _ fact9 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact898 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic37 _ _ _ fact10 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact899 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic32 _ _ fact11 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact900 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic32 _ _ fact12 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact901 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic32 _ _ fact13 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact902 : ¬(CompactSpace (sp39)) :=
  propLogic32 _ _ fact14 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact903 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic32 _ _ fact15 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact904 : ¬(PrespectralSpace (sp39)) :=
  propLogic32 _ _ fact16 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact905 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic32 _ _ fact17 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact906 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic32 _ _ fact18 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact907 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h1941 : Nonempty (sp64) := condition153
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact908 : ¬(Finite (sp39)) :=
  propLogic32 _ _ fact20 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact909 : ¬(Countable (sp39)) :=
  propLogic32 _ _ fact21 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact910 : ¬(FirstCountableTopology (sp39)) :=
  propLogic32 _ _ fact22 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact911 : ¬(SecondCountableTopology (sp39)) :=
  propLogic32 _ _ fact23 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact912 : BaireSpace (sp39) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact913 : T0Space (sp39) :=
  propLogic34 _ _ fact25 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact914 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic32 _ _ fact58 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact915 : ¬(T1Space (sp18)) :=
  have _h1958 : Nonempty (sp46) := condition204
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact916 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1961 : Nonempty (sp46) := condition204
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact917 : ¬(T2Space (sp18)) :=
  have _h1964 : Nonempty (sp46) := condition204
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact918 : TopologyByExample.DSpace (sp18) :=
  propLogic34 _ _ fact62 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact919 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic32 _ _ fact63 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact920 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic32 _ _ fact64 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact921 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic29 _ _ fact65 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact922 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic124 _ _ _ fact66 fact62 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact923 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic32 _ _ fact67 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact924 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic32 _ _ fact68 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact925 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic32 _ _ fact69 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact926 : ¬(CompactSpace (sp18)) :=
  propLogic32 _ _ fact70 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact927 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic32 _ _ fact71 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact928 : ¬(PrespectralSpace (sp18)) :=
  propLogic32 _ _ fact72 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact929 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic32 _ _ fact73 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact930 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic32 _ _ fact74 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact931 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1993 : Nonempty (sp46) := condition204
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact932 : ¬(Finite (sp18)) :=
  propLogic32 _ _ fact76 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact933 : ¬(Countable (sp18)) :=
  propLogic32 _ _ fact77 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact934 : ¬(FirstCountableTopology (sp18)) :=
  propLogic32 _ _ fact78 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact935 : ¬(SecondCountableTopology (sp18)) :=
  propLogic32 _ _ fact79 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact936 : BaireSpace (sp18) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact937 : T0Space (sp18) :=
  propLogic34 _ _ fact81 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact938 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic32 _ _ fact85 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact939 : ¬(T1Space (sp10)) :=
  have _h2010 : Nonempty (sp33) := condition230
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact940 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2013 : Nonempty (sp33) := condition230
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact941 : ¬(T2Space (sp10)) :=
  have _h2016 : Nonempty (sp33) := condition230
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact942 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic32 _ _ fact99 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact943 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic32 _ _ fact101 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact944 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic32 _ _ fact106 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact945 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic29 _ _ fact111 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact946 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic37 _ _ _ fact114 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact947 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic32 _ _ fact118 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact948 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic32 _ _ fact120 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact949 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic34 _ _ fact122 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact950 : ¬(CompactSpace (sp10)) :=
  propLogic32 _ _ fact125 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact951 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic32 _ _ fact127 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact952 : ¬(PrespectralSpace (sp10)) :=
  propLogic32 _ _ fact130 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact953 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic32 _ _ fact132 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact954 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic32 _ _ fact135 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact955 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2045 : Nonempty (sp33) := condition230
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact956 : ¬(Finite (sp10)) :=
  propLogic32 _ _ fact142 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact957 : ¬(Countable (sp10)) :=
  propLogic32 _ _ fact144 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact958 : ¬(FirstCountableTopology (sp10)) :=
  propLogic32 _ _ fact145 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact959 : ¬(SecondCountableTopology (sp10)) :=
  propLogic32 _ _ fact146 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact960 : BaireSpace (sp10) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact961 : T0Space (sp10) :=
  propLogic34 _ _ fact151 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact962 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic15 _ _ fact152 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact963 : ¬(T1Space (sp16)) :=
  propLogic2 _ _ fact962 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp16)))
private theorem fact964 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic15 _ _ fact168 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact965 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic2 _ _ fact964 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp16)))
private theorem fact966 : TopologyByExample.PathPreconnectedSpace (sp16) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp45)))
private theorem fact967 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp45)) :=
  have _h2072 : Nonempty (sp64) := condition153
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp64)))
private theorem fact968 : ¬(TopologyByExample.ArcConnectedSpace (sp16)) :=
  propLogic14 _ _ fact967 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp45)))
private theorem fact969 : ¬(T2Space (sp16)) :=
  propLogic25 _ _ _ fact966 fact968 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp16)))
private theorem fact970 : TopologyByExample.DSpace (sp16) :=
  propLogic17 _ _ fact157 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact971 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic15 _ _ fact158 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact972 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic15 _ _ fact159 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact973 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic14 _ _ fact160 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact974 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic107 _ _ _ fact161 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact975 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic15 _ _ fact162 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact976 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic15 _ _ fact163 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact977 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic15 _ _ fact164 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact978 : CompactSpace (sp16) :=
  propLogic17 _ _ fact165 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact979 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic15 _ _ fact166 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact980 : ¬(PrespectralSpace (sp16)) :=
  propLogic15 _ _ fact167 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact981 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic15 _ _ fact169 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact982 : LocallyPathConnectedSpace (sp16) :=
  propLogic16 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp45)))
private theorem fact983 : LocallyConnectedSpace (sp16) :=
  propLogic0 _ _ fact982 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp16)))
private theorem fact984 : CountablyCompactSpace (sp45) :=
  propLogic16 _ («conditional_rule.open-extension-countably-compact» (X := (sp64)))
private theorem fact985 : CountablyCompactSpace (sp16) :=
  propLogic17 _ _ fact984 («conditional_rule.closed-extension-countably-compact» (X := (sp45)))
private theorem fact986 : ¬(FirstCountableTopology (sp16)) :=
  propLogic15 _ _ fact173 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact987 : ¬(PerfectlyNormalSpace (sp16)) :=
  propLogic26 _ _ _ fact985 fact986 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp16)))
private theorem fact988 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic26 _ _ _ fact983 fact987 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp16)))
private theorem fact989 : ¬(Finite (sp16)) :=
  propLogic15 _ _ fact171 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact990 : ¬(Countable (sp16)) :=
  propLogic15 _ _ fact172 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact991 : ¬(SecondCountableTopology (sp16)) :=
  propLogic15 _ _ fact174 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact992 : BaireSpace (sp16) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact993 : T0Space (sp16) :=
  propLogic17 _ _ fact176 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact994 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic15 _ _ fact203 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact995 : ¬(T1Space (sp3)) :=
  propLogic2 _ _ fact994 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact996 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic15 _ _ fact219 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact997 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic2 _ _ fact996 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp3)))
private theorem fact998 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact999 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h2137 : Nonempty (sp46) := condition204
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp46)))
private theorem fact1000 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic14 _ _ fact999 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact1001 : ¬(T2Space (sp3)) :=
  propLogic25 _ _ _ fact998 fact1000 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1002 : TopologyByExample.DSpace (sp3) :=
  propLogic17 _ _ fact208 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1003 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic15 _ _ fact209 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1004 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic15 _ _ fact210 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1005 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic14 _ _ fact211 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1006 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic19 _ _ _ fact212 fact208 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1007 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic15 _ _ fact213 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1008 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic15 _ _ fact214 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1009 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic15 _ _ fact215 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1010 : CompactSpace (sp3) :=
  propLogic17 _ _ fact216 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1011 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic15 _ _ fact217 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1012 : ¬(PrespectralSpace (sp3)) :=
  propLogic15 _ _ fact218 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1013 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic15 _ _ fact220 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1014 : LocallyPathConnectedSpace (sp3) :=
  propLogic16 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp21)))
private theorem fact1015 : LocallyConnectedSpace (sp3) :=
  propLogic0 _ _ fact1014 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact1016 : CountablyCompactSpace (sp21) :=
  propLogic16 _ («conditional_rule.open-extension-countably-compact» (X := (sp46)))
private theorem fact1017 : CountablyCompactSpace (sp3) :=
  propLogic17 _ _ fact1016 («conditional_rule.closed-extension-countably-compact» (X := (sp21)))
private theorem fact1018 : ¬(FirstCountableTopology (sp3)) :=
  propLogic15 _ _ fact224 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1019 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic26 _ _ _ fact1017 fact1018 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact1020 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic26 _ _ _ fact1015 fact1019 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact1021 : ¬(Finite (sp3)) :=
  propLogic15 _ _ fact222 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1022 : ¬(Countable (sp3)) :=
  propLogic15 _ _ fact223 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1023 : ¬(SecondCountableTopology (sp3)) :=
  propLogic15 _ _ fact225 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1024 : BaireSpace (sp3) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1025 : T0Space (sp3) :=
  propLogic17 _ _ fact227 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1026 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic15 _ _ fact228 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1027 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic15 _ _ fact234 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1028 : ¬(T1Space (sp1)) :=
  propLogic2 _ _ fact1027 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1029 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic15 _ _ fact245 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1030 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic2 _ _ fact1029 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1031 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact1032 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2204 : Nonempty (sp33) := condition230
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp33)))
private theorem fact1033 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic14 _ _ fact1032 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact1034 : ¬(T2Space (sp1)) :=
  propLogic25 _ _ _ fact1031 fact1033 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1035 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic15 _ _ fact235 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1036 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic15 _ _ fact236 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1037 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic14 _ _ fact237 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1038 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic107 _ _ _ fact238 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1039 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic15 _ _ fact239 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1040 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic15 _ _ fact240 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1041 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic17 _ _ fact241 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1042 : CompactSpace (sp1) :=
  propLogic17 _ _ fact242 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1043 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic15 _ _ fact243 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1044 : ¬(PrespectralSpace (sp1)) :=
  propLogic15 _ _ fact244 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1045 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic15 _ _ fact246 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1046 : LocallyPathConnectedSpace (sp1) :=
  propLogic16 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp14)))
private theorem fact1047 : LocallyConnectedSpace (sp1) :=
  propLogic0 _ _ fact1046 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1048 : CountablyCompactSpace (sp14) :=
  propLogic16 _ («conditional_rule.open-extension-countably-compact» (X := (sp33)))
private theorem fact1049 : CountablyCompactSpace (sp1) :=
  propLogic17 _ _ fact1048 («conditional_rule.closed-extension-countably-compact» (X := (sp14)))
private theorem fact1050 : ¬(FirstCountableTopology (sp1)) :=
  propLogic15 _ _ fact250 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1051 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic26 _ _ _ fact1049 fact1050 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact1052 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic26 _ _ _ fact1047 fact1051 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact1053 : ¬(Finite (sp1)) :=
  propLogic15 _ _ fact248 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1054 : ¬(Countable (sp1)) :=
  propLogic15 _ _ fact249 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1055 : ¬(SecondCountableTopology (sp1)) :=
  propLogic15 _ _ fact251 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1056 : BaireSpace (sp1) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1057 : T0Space (sp1) :=
  propLogic17 _ _ fact253 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1058 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic32 _ _ fact278 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact1059 : ¬(T1Space (sp13)) :=
  have _h2257 : Nonempty (sp37) := condition355
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1060 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2260 : Nonempty (sp37) := condition355
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1061 : ¬(T2Space (sp13)) :=
  have _h2263 : Nonempty (sp37) := condition355
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1062 : TopologyByExample.DSpace (sp13) :=
  propLogic34 _ _ fact282 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1063 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic32 _ _ fact283 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1064 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic32 _ _ fact284 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1065 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic29 _ _ fact285 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1066 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic124 _ _ _ fact286 fact282 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1067 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic32 _ _ fact287 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1068 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic32 _ _ fact288 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1069 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic32 _ _ fact289 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1070 : ¬(CompactSpace (sp13)) :=
  propLogic32 _ _ fact290 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1071 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic32 _ _ fact291 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1072 : ¬(PrespectralSpace (sp13)) :=
  propLogic32 _ _ fact292 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1073 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic34 _ _ fact293 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1074 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic32 _ _ fact294 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1075 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2292 : Nonempty (sp37) := condition355
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1076 : ¬(Finite (sp13)) :=
  propLogic32 _ _ fact296 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1077 : ¬(Countable (sp13)) :=
  propLogic32 _ _ fact297 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1078 : ¬(FirstCountableTopology (sp13)) :=
  propLogic32 _ _ fact298 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1079 : ¬(SecondCountableTopology (sp13)) :=
  propLogic32 _ _ fact299 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1080 : BaireSpace (sp13) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1081 : T0Space (sp13) :=
  propLogic34 _ _ fact301 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1082 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic32 _ _ fact302 («conditional_rule.closed-extension-t-d» (X := (sp59)))
private theorem fact1083 : ¬(T1Space (sp31)) :=
  have _h2309 : Nonempty (sp59) := condition380
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact1084 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2312 : Nonempty (sp59) := condition380
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact1085 : ¬(T2Space (sp31)) :=
  have _h2315 : Nonempty (sp59) := condition380
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact1086 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic32 _ _ fact306 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact1087 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic32 _ _ fact307 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact1088 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic32 _ _ fact308 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact1089 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic29 _ _ fact309 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact1090 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic37 _ _ _ fact310 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact1091 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic32 _ _ fact311 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact1092 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic32 _ _ fact312 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact1093 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic34 _ _ fact313 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact1094 : ¬(CompactSpace (sp31)) :=
  propLogic32 _ _ fact314 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact1095 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic32 _ _ fact315 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact1096 : ¬(PrespectralSpace (sp31)) :=
  propLogic32 _ _ fact316 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact1097 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic34 _ _ fact318 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact1098 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic32 _ _ fact319 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact1099 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2344 : Nonempty (sp59) := condition380
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1100 : ¬(Finite (sp31)) :=
  propLogic32 _ _ fact321 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact1101 : ¬(Countable (sp31)) :=
  propLogic32 _ _ fact322 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact1102 : ¬(FirstCountableTopology (sp31)) :=
  propLogic32 _ _ fact323 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact1103 : ¬(SecondCountableTopology (sp31)) :=
  propLogic32 _ _ fact324 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact1104 : BaireSpace (sp31) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact1105 : T0Space (sp31) :=
  propLogic34 _ _ fact326 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact1106 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic15 _ _ fact352 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact1107 : ¬(T1Space (sp2)) :=
  propLogic2 _ _ fact1106 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1108 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic15 _ _ fact360 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1109 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic1 _ _ fact1108 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1110 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp17)))
private theorem fact1111 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp17)) :=
  have _h2371 : Nonempty (sp37) := condition355
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp37)))
private theorem fact1112 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic14 _ _ fact1111 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp17)))
private theorem fact1113 : ¬(T2Space (sp2)) :=
  propLogic25 _ _ _ fact1110 fact1112 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1114 : TopologyByExample.DSpace (sp2) :=
  propLogic17 _ _ fact359 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1115 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic15 _ _ fact361 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1116 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic14 _ _ fact362 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1117 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic19 _ _ _ fact363 fact359 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1118 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic15 _ _ fact364 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1119 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic15 _ _ fact365 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1120 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic15 _ _ fact366 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1121 : CompactSpace (sp2) :=
  propLogic17 _ _ fact367 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1122 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic15 _ _ fact368 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1123 : ¬(PrespectralSpace (sp2)) :=
  propLogic15 _ _ fact369 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1124 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic17 _ _ fact370 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1125 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic15 _ _ fact371 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1126 : LocallyPathConnectedSpace (sp2) :=
  propLogic16 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp17)))
private theorem fact1127 : LocallyConnectedSpace (sp2) :=
  propLogic0 _ _ fact1126 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact1128 : CountablyCompactSpace (sp17) :=
  propLogic16 _ («conditional_rule.open-extension-countably-compact» (X := (sp37)))
private theorem fact1129 : CountablyCompactSpace (sp2) :=
  propLogic17 _ _ fact1128 («conditional_rule.closed-extension-countably-compact» (X := (sp17)))
private theorem fact1130 : ¬(FirstCountableTopology (sp2)) :=
  propLogic15 _ _ fact375 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1131 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic26 _ _ _ fact1129 fact1130 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp2)))
private theorem fact1132 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic26 _ _ _ fact1127 fact1131 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp2)))
private theorem fact1133 : ¬(Finite (sp2)) :=
  propLogic15 _ _ fact373 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1134 : ¬(Countable (sp2)) :=
  propLogic15 _ _ fact374 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1135 : ¬(SecondCountableTopology (sp2)) :=
  propLogic15 _ _ fact376 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1136 : BaireSpace (sp2) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1137 : T0Space (sp2) :=
  propLogic17 _ _ fact378 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1138 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic15 _ _ fact379 («conditional_rule.closed-extension-t-d» (X := (sp36)))
private theorem fact1139 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic15 _ _ fact384 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1140 : ¬(T1Space (sp12)) :=
  propLogic2 _ _ fact1139 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp12)))
private theorem fact1141 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic15 _ _ fact385 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1142 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic1 _ _ fact1141 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp12)))
private theorem fact1143 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp36)))
private theorem fact1144 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp36)) :=
  have _h2438 : Nonempty (sp59) := condition380
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp59)))
private theorem fact1145 : ¬(TopologyByExample.ArcConnectedSpace (sp12)) :=
  propLogic14 _ _ fact1144 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp36)))
private theorem fact1146 : ¬(T2Space (sp12)) :=
  propLogic25 _ _ _ fact1143 fact1145 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp12)))
private theorem fact1147 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic15 _ _ fact386 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1148 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic14 _ _ fact387 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1149 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic107 _ _ _ fact388 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1150 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic15 _ _ fact389 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1151 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic15 _ _ fact390 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1152 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic17 _ _ fact391 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1153 : CompactSpace (sp12) :=
  propLogic17 _ _ fact392 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1154 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic15 _ _ fact393 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1155 : ¬(PrespectralSpace (sp12)) :=
  propLogic15 _ _ fact394 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1156 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic17 _ _ fact395 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1157 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic15 _ _ fact396 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1158 : LocallyPathConnectedSpace (sp12) :=
  propLogic16 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp36)))
private theorem fact1159 : LocallyConnectedSpace (sp12) :=
  propLogic0 _ _ fact1158 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp12)))
private theorem fact1160 : CountablyCompactSpace (sp36) :=
  propLogic16 _ («conditional_rule.open-extension-countably-compact» (X := (sp59)))
private theorem fact1161 : CountablyCompactSpace (sp12) :=
  propLogic17 _ _ fact1160 («conditional_rule.closed-extension-countably-compact» (X := (sp36)))
private theorem fact1162 : ¬(FirstCountableTopology (sp12)) :=
  propLogic15 _ _ fact400 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1163 : ¬(PerfectlyNormalSpace (sp12)) :=
  propLogic26 _ _ _ fact1161 fact1162 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp12)))
private theorem fact1164 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic26 _ _ _ fact1159 fact1163 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp12)))
private theorem fact1165 : ¬(Finite (sp12)) :=
  propLogic15 _ _ fact398 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1166 : ¬(Countable (sp12)) :=
  propLogic15 _ _ fact399 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1167 : ¬(SecondCountableTopology (sp12)) :=
  propLogic15 _ _ fact401 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1168 : BaireSpace (sp12) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1169 : T0Space (sp12) :=
  propLogic17 _ _ fact403 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1170 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic38 _ _ _ Shared00.fact79 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1171 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic31 _ _ _ fact1170 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1172 : ¬(T1Space (sp6)) :=
  propLogic28 _ _ _ Shared03.fact559 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1173 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic28 _ _ _ Shared03.fact551 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1174 : ¬(T2Space (sp6)) :=
  propLogic28 _ _ _ Shared03.fact560 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1175 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic40 _ _ _ Shared03.fact718 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1176 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic31 _ _ _ fact1175 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1177 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic38 _ _ _ Shared00.fact84 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1178 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic31 _ _ _ fact1177 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1179 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic38 _ _ _ Shared00.fact77 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1180 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic31 _ _ _ fact1179 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1181 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic38 _ _ _ Shared00.fact46 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1182 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic31 _ _ _ fact1181 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1183 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact1041 Shared00.fact73 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1184 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic33 _ _ _ Shared03.fact555 fact1183 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1185 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic38 _ _ _ Shared00.fact51 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1186 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic31 _ _ _ fact1185 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1187 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic38 _ _ _ Shared00.fact53 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1188 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic31 _ _ _ fact1187 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1189 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic38 _ _ _ Shared00.fact62 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1190 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic31 _ _ _ fact1189 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1191 : ¬(CompactSpace (sp26)) :=
  propLogic38 _ _ _ Shared00.fact57 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1192 : ¬(CompactSpace (sp6)) :=
  propLogic31 _ _ _ fact1191 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1193 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic38 _ _ _ Shared00.fact68 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1194 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic31 _ _ _ fact1193 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1195 : ¬(PrespectralSpace (sp26)) :=
  propLogic38 _ _ _ Shared00.fact61 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1196 : ¬(PrespectralSpace (sp6)) :=
  propLogic31 _ _ _ fact1195 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1197 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic28 _ _ _ Shared03.fact63 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1198 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic28 _ _ _ Shared03.fact116 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1199 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic28 _ _ _ Shared03.fact562 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1200 : ¬(Finite (sp6)) :=
  propLogic28 _ _ _ Shared03.fact548 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1201 : Countable (sp61) :=
  propLogic17 _ _ Shared02.fact311 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1202 : Countable (sp26) :=
  propLogic54 _ _ _ Shared03.fact724 fact1201 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1203 : Countable (sp6) :=
  propLogic33 _ _ _ Shared03.fact92 fact1202 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1204 : ¬(FirstCountableTopology (sp26)) :=
  propLogic38 _ _ _ Shared00.fact65 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1205 : ¬(FirstCountableTopology (sp6)) :=
  propLogic31 _ _ _ fact1204 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1206 : ¬(SecondCountableTopology (sp26)) :=
  propLogic38 _ _ _ Shared00.fact74 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1207 : ¬(SecondCountableTopology (sp6)) :=
  propLogic31 _ _ _ fact1206 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1208 : BaireSpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact714 Shared00.fact52 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1209 : BaireSpace (sp6) :=
  propLogic33 _ _ _ Shared03.fact543 fact1208 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1210 : T0Space (sp26) :=
  propLogic54 _ _ _ Shared03.fact727 Shared00.fact81 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1211 : T0Space (sp6) :=
  propLogic33 _ _ _ Shared03.fact134 fact1210 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp26)))
private theorem fact1212 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic32 _ _ fact428 («conditional_rule.closed-extension-t-d» (X := (sp58)))
private theorem fact1213 : ¬(T1Space (sp30)) :=
  have _h2575 : Nonempty (sp58) := condition470
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1214 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h2578 : Nonempty (sp58) := condition470
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1215 : ¬(T2Space (sp30)) :=
  have _h2581 : Nonempty (sp58) := condition470
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1216 : TopologyByExample.DSpace (sp30) :=
  propLogic34 _ _ fact432 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1217 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic32 _ _ fact433 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1218 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic32 _ _ fact434 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1219 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic29 _ _ fact435 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1220 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic124 _ _ _ fact34 fact432 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1221 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic32 _ _ fact436 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1222 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic32 _ _ fact37 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1223 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic32 _ _ fact39 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1224 : ¬(CompactSpace (sp30)) :=
  propLogic32 _ _ fact437 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1225 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic32 _ _ fact42 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1226 : ¬(PrespectralSpace (sp30)) :=
  propLogic32 _ _ fact438 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1227 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic32 _ _ fact45 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1228 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic32 _ _ fact439 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1229 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h2610 : Nonempty (sp58) := condition470
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1230 : ¬(Finite (sp30)) :=
  propLogic32 _ _ fact441 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1231 : Countable (sp30) :=
  propLogic34 _ _ fact442 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1232 : ¬(FirstCountableTopology (sp30)) :=
  propLogic32 _ _ fact51 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1233 : ¬(SecondCountableTopology (sp30)) :=
  propLogic32 _ _ fact53 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1234 : BaireSpace (sp30) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1235 : T0Space (sp30) :=
  propLogic34 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1236 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic32 _ _ fact1171 («conditional_rule.open-extension-t-d» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1237 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2628 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1238 : Nonempty (sp6) := by
  have h2629 : Nonempty TopologyByExample.PosetTwoZeros := condition1237
  let : Nonempty TopologyByExample.PosetTwoZeros := h2629
  have h2627 : Nonempty (sp6) := inferInstance
  exact h2627
private theorem fact1239 : ¬(T1Space (sp0)) :=
  have _h2630 : Nonempty (sp6) := condition1238
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp6)))
private theorem fact1240 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2633 : Nonempty (sp6) := condition1238
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp6)))
private theorem fact1241 : ¬(T2Space (sp0)) :=
  have _h2636 : Nonempty (sp6) := condition1238
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp6)))
private theorem fact1242 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic32 _ _ fact1176 («conditional_rule.open-extension-d-space» (X := (sp6)))
private theorem fact1243 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic32 _ _ fact1178 («conditional_rule.open-extension-well-filtered» (X := (sp6)))
private theorem fact1244 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic32 _ _ fact1180 («conditional_rule.open-extension-sober» (X := (sp6)))
private theorem fact1245 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic32 _ _ fact1182 («conditional_rule.open-extension-alexandrov» (X := (sp6)))
private theorem fact1246 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic34 _ _ fact1184 («conditional_rule.open-extension-scott» (X := (sp6)))
private theorem fact1247 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic32 _ _ fact1186 («conditional_rule.open-extension-b-space» (X := (sp6)))
private theorem fact1248 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic32 _ _ fact1188 («conditional_rule.open-extension-c-space» (X := (sp6)))
private theorem fact1249 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic32 _ _ fact1190 («conditional_rule.open-extension-core-compact» (X := (sp6)))
private theorem fact1250 : CompactSpace (sp0) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp6)))
private theorem fact1251 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic32 _ _ fact1194 («conditional_rule.open-extension-locally-compact» (X := (sp6)))
private theorem fact1252 : ¬(PrespectralSpace (sp0)) :=
  propLogic32 _ _ fact1196 («conditional_rule.open-extension-compact-open-basis» (X := (sp6)))
private theorem fact1253 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic32 _ _ fact1197 («conditional_rule.open-extension-coherent» (X := (sp6)))
private theorem fact1254 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic32 _ _ fact1198 («conditional_rule.open-extension-noetherian» (X := (sp6)))
private theorem fact1255 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2665 : Nonempty (sp6) := condition1238
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp6)))
private theorem fact1256 : ¬(Finite (sp0)) :=
  propLogic32 _ _ fact1200 («conditional_rule.open-extension-finite» (X := (sp6)))
private theorem fact1257 : Countable (sp0) :=
  propLogic34 _ _ fact1203 («conditional_rule.open-extension-countable» (X := (sp6)))
private theorem fact1258 : ¬(FirstCountableTopology (sp0)) :=
  propLogic32 _ _ fact1205 («conditional_rule.open-extension-first-countable» (X := (sp6)))
private theorem fact1259 : ¬(SecondCountableTopology (sp0)) :=
  propLogic32 _ _ fact1207 («conditional_rule.open-extension-second-countable» (X := (sp6)))
private theorem fact1260 : BaireSpace (sp0) :=
  propLogic34 _ _ fact1209 («conditional_rule.open-extension-baire» (X := (sp6)))
private theorem fact1261 : T0Space (sp0) :=
  propLogic34 _ _ fact1211 («conditional_rule.open-extension-t0» (X := (sp6)))
private theorem fact1262 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic15 _ _ fact469 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1263 : ¬(T1Space (sp11)) :=
  propLogic2 _ _ fact1262 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1264 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic15 _ _ fact485 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1265 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic2 _ _ fact1264 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp11)))
private theorem fact1266 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1267 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have _h2692 : Nonempty (sp58) := condition470
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp58)))
private theorem fact1268 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic14 _ _ fact1267 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1269 : ¬(T2Space (sp11)) :=
  propLogic25 _ _ _ fact1266 fact1268 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1270 : TopologyByExample.DSpace (sp11) :=
  propLogic17 _ _ fact474 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1271 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic15 _ _ fact475 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1272 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic15 _ _ fact476 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1273 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic14 _ _ fact477 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1274 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic19 _ _ _ fact478 fact474 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1275 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic15 _ _ fact479 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1276 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic15 _ _ fact480 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1277 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic15 _ _ fact481 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1278 : CompactSpace (sp11) :=
  propLogic17 _ _ fact482 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1279 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic15 _ _ fact483 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1280 : ¬(PrespectralSpace (sp11)) :=
  propLogic15 _ _ fact484 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1281 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic15 _ _ fact486 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1282 : LocallyPathConnectedSpace (sp11) :=
  propLogic16 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp35)))
private theorem fact1283 : LocallyConnectedSpace (sp11) :=
  propLogic0 _ _ fact1282 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1284 : CountablyCompactSpace (sp35) :=
  propLogic16 _ («conditional_rule.open-extension-countably-compact» (X := (sp58)))
private theorem fact1285 : CountablyCompactSpace (sp11) :=
  propLogic17 _ _ fact1284 («conditional_rule.closed-extension-countably-compact» (X := (sp35)))
private theorem fact1286 : ¬(FirstCountableTopology (sp11)) :=
  propLogic15 _ _ fact490 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1287 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic26 _ _ _ fact1285 fact1286 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact1288 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic26 _ _ _ fact1283 fact1287 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact1289 : ¬(Finite (sp11)) :=
  propLogic15 _ _ fact488 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1290 : Countable (sp11) :=
  propLogic17 _ _ fact489 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1291 : ¬(SecondCountableTopology (sp11)) :=
  propLogic15 _ _ fact491 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1292 : BaireSpace (sp11) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1293 : T0Space (sp11) :=
  propLogic17 _ _ fact493 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1294 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic32 _ _ fact494 («conditional_rule.closed-extension-t-d» (X := (sp71)))
private theorem fact1295 : ¬(T1Space (sp54)) :=
  have _h2747 : Nonempty (sp71) := condition544
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp71)))
private theorem fact1296 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2750 : Nonempty (sp71) := condition544
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp71)))
private theorem fact1297 : ¬(T2Space (sp54)) :=
  have _h2753 : Nonempty (sp71) := condition544
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp71)))
private theorem fact1298 : TopologyByExample.DSpace (sp54) :=
  propLogic34 _ _ fact498 («conditional_rule.closed-extension-d-space» (X := (sp71)))
private theorem fact1299 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic32 _ _ fact499 («conditional_rule.closed-extension-well-filtered» (X := (sp71)))
private theorem fact1300 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic32 _ _ fact500 («conditional_rule.closed-extension-sober» (X := (sp71)))
private theorem fact1301 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic29 _ _ fact501 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp71)))
private theorem fact1302 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic37 _ _ _ fact502 («conditional_rule.closed-extension-scott» (X := (sp71)))
private theorem fact1303 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic32 _ _ fact503 («conditional_rule.closed-extension-b-space» (X := (sp71)))
private theorem fact1304 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic32 _ _ fact504 («conditional_rule.closed-extension-c-space» (X := (sp71)))
private theorem fact1305 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic32 _ _ fact505 («conditional_rule.closed-extension-core-compact» (X := (sp71)))
private theorem fact1306 : ¬(CompactSpace (sp54)) :=
  propLogic32 _ _ fact506 («conditional_rule.closed-extension-compact» (X := (sp71)))
private theorem fact1307 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic32 _ _ fact507 («conditional_rule.closed-extension-locally-compact» (X := (sp71)))
private theorem fact1308 : ¬(PrespectralSpace (sp54)) :=
  propLogic32 _ _ fact508 («conditional_rule.closed-extension-compact-open-basis» (X := (sp71)))
private theorem fact1309 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic34 _ _ fact509 («conditional_rule.closed-extension-coherent» (X := (sp71)))
private theorem fact1310 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic32 _ _ fact510 («conditional_rule.closed-extension-noetherian» (X := (sp71)))
private theorem fact1311 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2782 : Nonempty (sp71) := condition544
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact1312 : ¬(Finite (sp54)) :=
  propLogic32 _ _ fact512 («conditional_rule.closed-extension-finite» (X := (sp71)))
private theorem fact1313 : Countable (sp54) :=
  propLogic34 _ _ fact513 («conditional_rule.closed-extension-countable» (X := (sp71)))
private theorem fact1314 : ¬(FirstCountableTopology (sp54)) :=
  propLogic32 _ _ fact514 («conditional_rule.closed-extension-first-countable» (X := (sp71)))
private theorem fact1315 : ¬(SecondCountableTopology (sp54)) :=
  propLogic32 _ _ fact515 («conditional_rule.closed-extension-second-countable» (X := (sp71)))
private theorem fact1316 : BaireSpace (sp54) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp71)))
private theorem fact1317 : T0Space (sp54) :=
  propLogic34 _ _ fact517 («conditional_rule.closed-extension-t0» (X := (sp71)))
private theorem fact1318 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
private theorem fact1319 : T2Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1318 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1320 : T1Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1319 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1321 : TopologyByExample.TDSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1320 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1322 : TopologyByExample.TDSpace (sp67) :=
  propLogic53 _ _ _ Shared02.fact28 fact1321 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1323 : T1Space (sp67) :=
  propLogic53 _ _ _ Shared02.fact27 fact1320 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1324 : TopologyByExample.KCSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1319 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1325 : TopologyByExample.KCSpace (sp67) :=
  propLogic53 _ _ _ Shared02.fact13 fact1324 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1326 : T2Space (sp67) :=
  propLogic53 _ _ _ Shared02.fact12 fact1319 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1327 : TopologyByExample.DSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1320 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1328 : TopologyByExample.DSpace (sp67) :=
  propLogic53 _ _ _ Shared02.fact24 fact1327 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1329 : TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1324 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1330 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic53 _ _ _ Shared02.fact23 fact1329 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1331 : TopologyByExample.SoberSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1319 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1332 : TopologyByExample.SoberSpace (sp67) :=
  propLogic53 _ _ _ Shared02.fact21 fact1331 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1333 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic30 _ _ _ Shared02.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1334 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic30 _ _ _ Shared02.fact29 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1335 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic30 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1336 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic30 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1337 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic30 _ _ _ Shared02.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1338 : ¬(CompactSpace (sp67)) :=
  propLogic30 _ _ _ Shared02.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1339 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic30 _ _ _ Shared02.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1340 : ¬(PrespectralSpace (sp67)) :=
  propLogic30 _ _ _ Shared02.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1341 : TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1324 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1342 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic53 _ _ _ Shared02.fact14 fact1341 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1343 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic30 _ _ _ Shared02.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1344 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
private theorem fact1345 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1344 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1346 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1345 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1347 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1346 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1348 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic35 _ _ _ fact1347 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1349 : ¬(Finite (sp67)) :=
  propLogic30 _ _ _ Shared02.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1350 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
private theorem fact1351 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
private theorem fact1352 : Countable TopologyByExample.IrregularLattice :=
  propLogic41 _ _ _ fact1350 fact1351 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1353 : Countable (sp67) :=
  propLogic53 _ _ _ Shared02.fact3 fact1352 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1354 : ¬(FirstCountableTopology (sp67)) :=
  propLogic30 _ _ _ Shared02.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1355 : ¬(SecondCountableTopology (sp67)) :=
  propLogic30 _ _ _ Shared02.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1356 : BaireSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1351 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1357 : BaireSpace (sp67) :=
  propLogic53 _ _ _ Shared02.fact8 fact1356 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1358 : T0Space TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact1351 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1359 : T0Space (sp67) :=
  propLogic53 _ _ _ Shared02.fact10 fact1358 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.IrregularLattice)))
private theorem fact1360 : ¬(T1Space (sp26)) :=
  propLogic38 _ _ _ Shared00.fact82 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1361 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic38 _ _ _ Shared00.fact67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1362 : ¬(T2Space (sp26)) :=
  propLogic38 _ _ _ Shared00.fact83 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1363 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic54 _ _ _ Shared02.fact1321 Shared00.fact55 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1364 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic38 _ _ _ Shared00.fact70 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1365 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic38 _ _ _ Shared00.fact85 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1366 : ¬(Finite (sp26)) :=
  propLogic38 _ _ _ Shared00.fact64 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp61)))
private theorem fact1367 : TopologyByExample.DSpace (sp61) :=
  propLogic17 _ _ Shared02.fact321 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1368 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic15 _ _ fact542 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1369 : ¬(T1Space (sp27)) :=
  propLogic2 _ _ fact1368 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp27)))
private theorem fact1370 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic15 _ _ fact549 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1371 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic1 _ _ fact1370 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp27)))
private theorem fact1372 : TopologyByExample.PathPreconnectedSpace (sp27) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp55)))
private theorem fact1373 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp55)) :=
  have _h2901 : Nonempty (sp71) := condition544
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp71)))
private theorem fact1374 : ¬(TopologyByExample.ArcConnectedSpace (sp27)) :=
  propLogic14 _ _ fact1373 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp55)))
private theorem fact1375 : ¬(T2Space (sp27)) :=
  propLogic25 _ _ _ fact1372 fact1374 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp27)))
private theorem fact1376 : TopologyByExample.DSpace (sp27) :=
  propLogic17 _ _ fact548 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1377 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic15 _ _ fact550 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1378 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic14 _ _ fact551 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1379 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic107 _ _ _ fact552 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1380 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic15 _ _ fact553 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1381 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic15 _ _ fact554 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1382 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic15 _ _ fact555 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1383 : CompactSpace (sp27) :=
  propLogic17 _ _ fact556 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1384 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic15 _ _ fact557 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1385 : ¬(PrespectralSpace (sp27)) :=
  propLogic15 _ _ fact558 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1386 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic17 _ _ fact559 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1387 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic15 _ _ fact560 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1388 : LocallyPathConnectedSpace (sp27) :=
  propLogic16 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp55)))
private theorem fact1389 : LocallyConnectedSpace (sp27) :=
  propLogic0 _ _ fact1388 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp27)))
private theorem fact1390 : CountablyCompactSpace (sp55) :=
  propLogic16 _ («conditional_rule.open-extension-countably-compact» (X := (sp71)))
private theorem fact1391 : CountablyCompactSpace (sp27) :=
  propLogic17 _ _ fact1390 («conditional_rule.closed-extension-countably-compact» (X := (sp55)))
private theorem fact1392 : ¬(FirstCountableTopology (sp27)) :=
  propLogic15 _ _ fact564 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1393 : ¬(PerfectlyNormalSpace (sp27)) :=
  propLogic26 _ _ _ fact1391 fact1392 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp27)))
private theorem fact1394 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic26 _ _ _ fact1389 fact1393 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp27)))
private theorem fact1395 : ¬(Finite (sp27)) :=
  propLogic15 _ _ fact562 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1396 : Countable (sp27) :=
  propLogic17 _ _ fact563 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1397 : ¬(SecondCountableTopology (sp27)) :=
  propLogic15 _ _ fact565 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1398 : BaireSpace (sp27) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1399 : T0Space (sp27) :=
  propLogic17 _ _ fact567 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1400 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic32 _ _ fact1170 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1401 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2957 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2957
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1402 : Nonempty (sp26) := by
  have h2958 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1401
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2958
  have h2956 : Nonempty (sp26) := inferInstance
  exact h2956
private theorem fact1403 : ¬(T1Space (sp7)) :=
  have _h2959 : Nonempty (sp26) := condition1402
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact1404 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2962 : Nonempty (sp26) := condition1402
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact1405 : ¬(T2Space (sp7)) :=
  have _h2965 : Nonempty (sp26) := condition1402
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact1406 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic32 _ _ fact1175 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact1407 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic32 _ _ fact1177 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact1408 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic32 _ _ fact1179 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact1409 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic32 _ _ fact1181 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact1410 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic34 _ _ fact1183 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact1411 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic32 _ _ fact1185 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact1412 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic32 _ _ fact1187 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact1413 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic32 _ _ fact1189 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact1414 : CompactSpace (sp7) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact1415 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic32 _ _ fact1193 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact1416 : ¬(PrespectralSpace (sp7)) :=
  propLogic32 _ _ fact1195 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact1417 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic34 _ _ fact1363 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact1418 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic32 _ _ fact1364 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact1419 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2994 : Nonempty (sp26) := condition1402
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact1420 : ¬(Finite (sp7)) :=
  propLogic32 _ _ fact1366 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact1421 : Countable (sp7) :=
  propLogic34 _ _ fact1202 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact1422 : ¬(FirstCountableTopology (sp7)) :=
  propLogic32 _ _ fact1204 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact1423 : ¬(SecondCountableTopology (sp7)) :=
  propLogic32 _ _ fact1206 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact1424 : BaireSpace (sp7) :=
  propLogic34 _ _ fact1208 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact1425 : T0Space (sp7) :=
  propLogic34 _ _ fact1210 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact1426 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic15 _ _ fact593 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1427 : ¬(T1Space (sp41)) :=
  propLogic2 _ _ fact1426 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp41)))
private theorem fact1428 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic15 _ _ fact598 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1429 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic1 _ _ fact1428 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp41)))
private theorem fact1430 : TopologyByExample.PathPreconnectedSpace (sp41) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp66)))
private theorem fact1431 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp66)) :=
  have _h3021 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1432 : ¬(TopologyByExample.ArcConnectedSpace (sp41)) :=
  propLogic14 _ _ fact1431 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp66)))
private theorem fact1433 : ¬(T2Space (sp41)) :=
  propLogic25 _ _ _ fact1430 fact1432 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp41)))
private theorem fact1434 : TopologyByExample.DSpace (sp41) :=
  propLogic17 _ _ fact597 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1435 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic15 _ _ fact599 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1436 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic14 _ _ fact600 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1437 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic19 _ _ _ fact601 fact597 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1438 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic15 _ _ fact602 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1439 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic15 _ _ fact603 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1440 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic15 _ _ fact604 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1441 : CompactSpace (sp41) :=
  propLogic17 _ _ fact605 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1442 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic15 _ _ fact606 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1443 : ¬(PrespectralSpace (sp41)) :=
  propLogic15 _ _ fact607 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1444 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic17 _ _ fact608 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1445 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic15 _ _ fact609 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1446 : LocallyPathConnectedSpace (sp41) :=
  propLogic16 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp66)))
private theorem fact1447 : LocallyConnectedSpace (sp41) :=
  propLogic0 _ _ fact1446 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp41)))
private theorem fact1448 : CountablyCompactSpace (sp66) :=
  propLogic16 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1449 : CountablyCompactSpace (sp41) :=
  propLogic17 _ _ fact1448 («conditional_rule.closed-extension-countably-compact» (X := (sp66)))
private theorem fact1450 : ¬(FirstCountableTopology (sp41)) :=
  propLogic15 _ _ fact613 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1451 : ¬(PerfectlyNormalSpace (sp41)) :=
  propLogic26 _ _ _ fact1449 fact1450 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp41)))
private theorem fact1452 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic26 _ _ _ fact1447 fact1451 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp41)))
private theorem fact1453 : ¬(Finite (sp41)) :=
  propLogic15 _ _ fact611 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1454 : Countable (sp41) :=
  propLogic17 _ _ fact612 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1455 : ¬(SecondCountableTopology (sp41)) :=
  propLogic15 _ _ fact614 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1456 : BaireSpace (sp41) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1457 : T0Space (sp41) :=
  propLogic17 _ _ fact616 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1458 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic32 _ _ fact617 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1459 : ¬(T1Space (sp19)) :=
  have _h3076 : Nonempty (sp47) := condition645
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1460 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h3079 : Nonempty (sp47) := condition645
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1461 : ¬(T2Space (sp19)) :=
  have _h3082 : Nonempty (sp47) := condition645
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1462 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic32 _ _ fact621 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1463 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic32 _ _ fact622 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1464 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic32 _ _ fact623 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1465 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic29 _ _ fact624 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1466 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic37 _ _ _ fact625 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1467 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic32 _ _ fact626 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1468 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic32 _ _ fact627 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1469 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic34 _ _ fact628 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1470 : ¬(CompactSpace (sp19)) :=
  propLogic32 _ _ fact629 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1471 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic32 _ _ fact630 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1472 : ¬(PrespectralSpace (sp19)) :=
  propLogic32 _ _ fact631 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1473 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic32 _ _ fact632 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1474 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic32 _ _ fact633 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1475 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h3111 : Nonempty (sp47) := condition645
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1476 : ¬(Finite (sp19)) :=
  propLogic32 _ _ fact635 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1477 : ¬(Countable (sp19)) :=
  propLogic32 _ _ fact636 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1478 : FirstCountableTopology (sp19) :=
  propLogic34 _ _ fact639 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1479 : ¬(SecondCountableTopology (sp19)) :=
  propLogic32 _ _ fact640 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1480 : BaireSpace (sp19) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1481 : T0Space (sp19) :=
  propLogic34 _ _ fact642 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1482 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic15 _ _ fact643 («conditional_rule.closed-extension-t-d» (X := (sp22)))
private theorem fact1483 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic15 _ _ fact649 («conditional_rule.closed-extension-d-space» (X := (sp22)))
private theorem fact1484 : ¬(T1Space (sp4)) :=
  propLogic2 _ _ fact1483 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp4)))
private theorem fact1485 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic15 _ _ fact660 («conditional_rule.closed-extension-coherent» (X := (sp22)))
private theorem fact1486 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic2 _ _ fact1485 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact1487 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp22)))
private theorem fact1488 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp22)) :=
  have _h3140 : Nonempty (sp47) := condition645
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp47)))
private theorem fact1489 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic14 _ _ fact1488 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp22)))
private theorem fact1490 : ¬(T2Space (sp4)) :=
  propLogic25 _ _ _ fact1487 fact1489 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1491 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic15 _ _ fact650 («conditional_rule.closed-extension-well-filtered» (X := (sp22)))
private theorem fact1492 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic15 _ _ fact651 («conditional_rule.closed-extension-sober» (X := (sp22)))
private theorem fact1493 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic14 _ _ fact652 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp22)))
private theorem fact1494 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic107 _ _ _ fact653 («conditional_rule.closed-extension-scott» (X := (sp22)))
private theorem fact1495 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic15 _ _ fact654 («conditional_rule.closed-extension-b-space» (X := (sp22)))
private theorem fact1496 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic15 _ _ fact655 («conditional_rule.closed-extension-c-space» (X := (sp22)))
private theorem fact1497 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic17 _ _ fact656 («conditional_rule.closed-extension-core-compact» (X := (sp22)))
private theorem fact1498 : CompactSpace (sp4) :=
  propLogic17 _ _ fact657 («conditional_rule.closed-extension-compact» (X := (sp22)))
private theorem fact1499 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic15 _ _ fact658 («conditional_rule.closed-extension-locally-compact» (X := (sp22)))
private theorem fact1500 : ¬(PrespectralSpace (sp4)) :=
  propLogic15 _ _ fact659 («conditional_rule.closed-extension-compact-open-basis» (X := (sp22)))
private theorem fact1501 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic15 _ _ fact661 («conditional_rule.closed-extension-noetherian» (X := (sp22)))
private theorem fact1502 : PreconnectedSpace (sp4) :=
  propLogic0 _ _ fact1487 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1503 : ¬(SecondCountableTopology (sp4)) :=
  propLogic15 _ _ fact666 («conditional_rule.closed-extension-second-countable» (X := (sp22)))
private theorem fact1504 : ¬(IndiscreteTopology (sp4)) :=
  propLogic1 _ _ fact1503 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp4)))
private theorem fact1505 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic26 _ _ _ fact1502 fact1504 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1506 : ¬(Finite (sp4)) :=
  propLogic15 _ _ fact663 («conditional_rule.closed-extension-finite» (X := (sp22)))
private theorem fact1507 : ¬(Countable (sp4)) :=
  propLogic15 _ _ fact664 («conditional_rule.closed-extension-countable» (X := (sp22)))
private theorem fact1508 : FirstCountableTopology (sp4) :=
  propLogic17 _ _ fact665 («conditional_rule.closed-extension-first-countable» (X := (sp22)))
private theorem fact1509 : BaireSpace (sp4) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp22)))
private theorem fact1510 : T0Space (sp4) :=
  propLogic17 _ _ fact668 («conditional_rule.closed-extension-t0» (X := (sp22)))
private theorem fact1511 : TopologyByExample.TDSpace (sp53) :=
  propLogic8 _ _ _ Shared02.fact281 Shared02.fact376 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1512 : Nonempty TopologyByExample.Helly.Space := by
  have h3187 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h3187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1513 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h3189 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h3189
private theorem fact1514 : ¬(T1Space (sp53)) :=
  have _h3188 : Nonempty TopologyByExample.Helly.Space := condition1512
  have _h3190 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1513
  propLogic35 _ _ _ Shared02.fact377 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1515 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h3193 : Nonempty TopologyByExample.Helly.Space := condition1512
  have _h3194 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1513
  propLogic92 _ _ _ Shared02.fact371 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1516 : ¬(T2Space (sp53)) :=
  have _h3197 : Nonempty TopologyByExample.Helly.Space := condition1512
  have _h3198 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1513
  propLogic35 _ _ _ Shared02.fact378 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1517 : TopologyByExample.DSpace (sp53) :=
  propLogic8 _ _ _ Shared02.fact300 Shared03.fact1004 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1518 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic8 _ _ _ Shared02.fact308 Shared03.fact1006 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1519 : TopologyByExample.SoberSpace (sp53) :=
  propLogic8 _ _ _ Shared02.fact304 Shared03.fact1005 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1520 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h3207 : Nonempty TopologyByExample.Helly.Space := condition1512
  have _h3208 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1513
  propLogic30 _ _ _ Shared02.fact280 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1521 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h3211 : Nonempty TopologyByExample.Helly.Space := condition1512
  have _h3212 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1513
  propLogic36 _ _ _ _ _ Shared02.fact306 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1522 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h3215 : Nonempty TopologyByExample.Helly.Space := condition1512
  have _h3216 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1513
  propLogic30 _ _ _ Shared02.fact283 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1523 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h3219 : Nonempty TopologyByExample.Helly.Space := condition1512
  have _h3220 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1513
  propLogic30 _ _ _ Shared02.fact282 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1524 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic8 _ _ _ Shared02.fact299 Shared03.fact1023 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1525 : CompactSpace (sp53) :=
  propLogic8 _ _ _ Shared02.fact284 Shared02.fact363 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1526 : LocallyCompactSpace (sp53) :=
  propLogic8 _ _ _ Shared02.fact298 Shared03.fact1001 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1527 : ¬(PrespectralSpace (sp53)) :=
  have _h3229 : Nonempty TopologyByExample.Helly.Space := condition1512
  have _h3230 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1513
  propLogic30 _ _ _ Shared02.fact297 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1528 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h3233 : Nonempty TopologyByExample.Helly.Space := condition1512
  have _h3234 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1513
  propLogic65 _ _ _ _ _ Shared03.fact1011 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1529 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h3237 : Nonempty TopologyByExample.Helly.Space := condition1512
  have _h3238 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1513
  propLogic30 _ _ _ Shared02.fact305 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1530 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h3241 : Nonempty TopologyByExample.Helly.Space := condition1512
  have _h3242 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1513
  propLogic30 _ _ _ Shared02.fact296 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1531 : ¬(Finite (sp53)) :=
  have _h3245 : Nonempty TopologyByExample.Helly.Space := condition1512
  have _h3246 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1513
  propLogic30 _ _ _ Shared02.fact302 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1532 : ¬(Countable (sp53)) :=
  have _h3249 : Nonempty TopologyByExample.Helly.Space := condition1512
  have _h3250 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1513
  propLogic30 _ _ _ Shared02.fact278 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1533 : FirstCountableTopology (sp53) :=
  propLogic8 _ _ _ Shared02.fact303 Shared03.fact1032 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1534 : ¬(SecondCountableTopology (sp53)) :=
  have _h3255 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1513
  propLogic14 _ _ Shared02.fact301 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1535 : BaireSpace (sp53) :=
  have _h3258 : Nonempty TopologyByExample.Helly.Space := condition1512
  have _h3259 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1513
  propLogic61 _ _ _ _ _ _ _ Shared02.fact288 Shared03.fact1001 Shared03.fact1006 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1536 : T0Space (sp53) :=
  propLogic8 _ _ _ Shared02.fact307 Shared03.fact1050 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1537 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic32 _ _ fact693 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1538 : ¬(T1Space (sp43)) :=
  have _h3266 : Nonempty (sp68) := condition718
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1539 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h3269 : Nonempty (sp68) := condition718
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1540 : ¬(T2Space (sp43)) :=
  have _h3272 : Nonempty (sp68) := condition718
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1541 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic32 _ _ fact697 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1542 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic32 _ _ fact698 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1543 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic32 _ _ fact699 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1544 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic29 _ _ fact700 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1545 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic37 _ _ _ fact701 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1546 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic32 _ _ fact702 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1547 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic32 _ _ fact703 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1548 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic34 _ _ fact704 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1549 : ¬(CompactSpace (sp43)) :=
  propLogic32 _ _ fact705 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1550 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic32 _ _ fact706 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1551 : ¬(PrespectralSpace (sp43)) :=
  propLogic32 _ _ fact707 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1552 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic34 _ _ fact708 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1553 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic32 _ _ fact709 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1554 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h3301 : Nonempty (sp68) := condition718
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1555 : ¬(Finite (sp43)) :=
  propLogic32 _ _ fact711 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1556 : ¬(Countable (sp43)) :=
  propLogic32 _ _ fact712 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1557 : FirstCountableTopology (sp43) :=
  propLogic34 _ _ fact713 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1558 : ¬(SecondCountableTopology (sp43)) :=
  propLogic32 _ _ fact714 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1559 : BaireSpace (sp43) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1560 : T0Space (sp43) :=
  propLogic34 _ _ fact716 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1561 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic15 _ _ fact717 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact1562 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic15 _ _ fact722 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1563 : ¬(T1Space (sp20)) :=
  propLogic2 _ _ fact1562 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp20)))
private theorem fact1564 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic15 _ _ fact723 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1565 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic1 _ _ fact1564 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp20)))
private theorem fact1566 : TopologyByExample.PathPreconnectedSpace (sp20) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp48)))
private theorem fact1567 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp48)) :=
  have _h3330 : Nonempty (sp68) := condition718
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1568 : ¬(TopologyByExample.ArcConnectedSpace (sp20)) :=
  propLogic14 _ _ fact1567 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp48)))
private theorem fact1569 : ¬(T2Space (sp20)) :=
  propLogic25 _ _ _ fact1566 fact1568 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp20)))
private theorem fact1570 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic15 _ _ fact724 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1571 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic14 _ _ fact725 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1572 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic107 _ _ _ fact726 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1573 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic15 _ _ fact727 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1574 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic15 _ _ fact728 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1575 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic17 _ _ fact729 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1576 : CompactSpace (sp20) :=
  propLogic17 _ _ fact730 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1577 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic15 _ _ fact731 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1578 : ¬(PrespectralSpace (sp20)) :=
  propLogic15 _ _ fact732 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1579 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic17 _ _ fact733 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1580 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic15 _ _ fact734 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1581 : PreconnectedSpace (sp20) :=
  propLogic0 _ _ fact1566 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp20)))
private theorem fact1582 : ¬(SecondCountableTopology (sp20)) :=
  propLogic15 _ _ fact739 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1583 : ¬(IndiscreteTopology (sp20)) :=
  propLogic1 _ _ fact1582 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp20)))
private theorem fact1584 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic26 _ _ _ fact1581 fact1583 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp20)))
private theorem fact1585 : ¬(Finite (sp20)) :=
  propLogic15 _ _ fact736 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1586 : ¬(Countable (sp20)) :=
  propLogic15 _ _ fact737 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1587 : FirstCountableTopology (sp20) :=
  propLogic17 _ _ fact738 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1588 : BaireSpace (sp20) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1589 : T0Space (sp20) :=
  propLogic17 _ _ fact741 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1590 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic32 _ _ fact742 («conditional_rule.closed-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1591 : Nonempty (sp49) := by
  have h3378 : Nonempty TopologyByExample.Helly.Space := condition1512
  let : Nonempty TopologyByExample.Helly.Space := h3378
  have h3377 : Nonempty (sp49) := inferInstance
  exact h3377
private theorem fact1592 : ¬(T1Space (sp23)) :=
  have _h3379 : Nonempty (sp49) := condition1591
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1593 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h3382 : Nonempty (sp49) := condition1591
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1594 : ¬(T2Space (sp23)) :=
  have _h3385 : Nonempty (sp49) := condition1591
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1595 : TopologyByExample.DSpace (sp23) :=
  propLogic34 _ _ fact746 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1596 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic32 _ _ fact747 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1597 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic32 _ _ fact748 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1598 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic29 _ _ fact749 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1599 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic37 _ _ _ fact750 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1600 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic32 _ _ fact751 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1601 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic32 _ _ fact752 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1602 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic34 _ _ fact753 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1603 : CompactSpace (sp23) :=
  propLogic34 _ _ fact754 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1604 : LocallyCompactSpace (sp23) :=
  propLogic34 _ _ fact755 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1605 : ¬(PrespectralSpace (sp23)) :=
  propLogic32 _ _ fact756 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1606 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic34 _ _ fact757 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1607 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic32 _ _ fact758 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1608 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h3414 : Nonempty (sp49) := condition1591
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1609 : ¬(Finite (sp23)) :=
  propLogic32 _ _ fact760 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1610 : ¬(Countable (sp23)) :=
  propLogic32 _ _ fact761 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1611 : FirstCountableTopology (sp23) :=
  propLogic34 _ _ fact762 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1612 : ¬(SecondCountableTopology (sp23)) :=
  propLogic32 _ _ fact763 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1613 : BaireSpace (sp23) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1614 : T0Space (sp23) :=
  propLogic34 _ _ fact765 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1615 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic35 _ _ _ Shared03.fact129 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1616 : ¬(T1Space (sp62)) :=
  propLogic35 _ _ _ Shared03.fact327 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1617 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic35 _ _ _ Shared03.fact325 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1618 : ¬(T2Space (sp62)) :=
  propLogic35 _ _ _ Shared03.fact328 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1619 : TopologyByExample.DSpace (sp62) :=
  propLogic53 _ _ _ Shared02.fact300 Shared03.fact316 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1620 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic53 _ _ _ Shared02.fact308 Shared03.fact318 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1621 : TopologyByExample.SoberSpace (sp62) :=
  propLogic53 _ _ _ Shared02.fact304 Shared03.fact317 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1622 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic30 _ _ _ Shared02.fact280 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1623 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic30 _ _ _ Shared02.fact306 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1624 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic30 _ _ _ Shared02.fact283 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1625 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic30 _ _ _ Shared02.fact282 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1626 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic53 _ _ _ Shared02.fact299 Shared03.fact84 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1627 : CompactSpace (sp62) :=
  propLogic53 _ _ _ Shared02.fact284 Shared03.fact71 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1628 : LocallyCompactSpace (sp62) :=
  propLogic53 _ _ _ Shared02.fact298 Shared03.fact83 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1629 : ¬(PrespectralSpace (sp62)) :=
  propLogic30 _ _ _ Shared02.fact297 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1630 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic53 _ _ _ Shared02.fact290 Shared03.fact320 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1631 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic30 _ _ _ Shared02.fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1632 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic30 _ _ _ Shared02.fact296 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1633 : ¬(Finite (sp62)) :=
  propLogic30 _ _ _ Shared02.fact302 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1634 : ¬(Countable (sp62)) :=
  propLogic30 _ _ _ Shared02.fact278 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1635 : FirstCountableTopology (sp62) :=
  propLogic53 _ _ _ Shared02.fact303 Shared03.fact324 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1636 : ¬(SecondCountableTopology (sp62)) :=
  propLogic30 _ _ _ Shared02.fact301 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1637 : BaireSpace (sp62) :=
  propLogic53 _ _ _ Shared02.fact288 Shared03.fact319 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1638 : T0Space (sp62) :=
  propLogic53 _ _ _ Shared02.fact307 Shared03.fact135 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1639 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic32 _ _ fact84 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1640 : ¬(T1Space (sp38)) :=
  have _h3479 : Nonempty (sp63) := condition768
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1641 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h3482 : Nonempty (sp63) := condition768
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1642 : ¬(T2Space (sp38)) :=
  have _h3485 : Nonempty (sp63) := condition768
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1643 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic32 _ _ fact98 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1644 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic32 _ _ fact100 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1645 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic32 _ _ fact105 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1646 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic29 _ _ fact110 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1647 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic37 _ _ _ fact113 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1648 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic32 _ _ fact117 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1649 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic32 _ _ fact119 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1650 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic34 _ _ fact121 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1651 : ¬(CompactSpace (sp38)) :=
  propLogic32 _ _ fact124 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1652 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic32 _ _ fact126 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1653 : ¬(PrespectralSpace (sp38)) :=
  propLogic32 _ _ fact129 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1654 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic32 _ _ fact131 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1655 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic32 _ _ fact134 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1656 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h3514 : Nonempty (sp63) := condition768
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1657 : ¬(Finite (sp38)) :=
  propLogic32 _ _ fact141 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1658 : ¬(Countable (sp38)) :=
  propLogic32 _ _ fact143 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1659 : FirstCountableTopology (sp38) :=
  propLogic34 _ _ fact638 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1660 : SecondCountableTopology (sp38) :=
  propLogic34 _ _ fact766 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1661 : BaireSpace (sp38) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1662 : T0Space (sp38) :=
  propLogic34 _ _ fact150 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1663 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic15 _ _ fact767 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1664 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic15 _ _ fact772 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1665 : ¬(T1Space (sp15)) :=
  propLogic2 _ _ fact1664 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp15)))
private theorem fact1666 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic15 _ _ fact783 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1667 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic2 _ _ fact1666 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp15)))
private theorem fact1668 : TopologyByExample.PathPreconnectedSpace (sp15) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1669 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h3543 : Nonempty (sp63) := condition768
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact1670 : ¬(TopologyByExample.ArcConnectedSpace (sp15)) :=
  propLogic14 _ _ fact1669 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1671 : ¬(T2Space (sp15)) :=
  propLogic25 _ _ _ fact1668 fact1670 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp15)))
private theorem fact1672 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic15 _ _ fact773 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1673 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic15 _ _ fact774 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1674 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic14 _ _ fact775 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1675 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic107 _ _ _ fact776 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1676 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic15 _ _ fact777 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1677 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic15 _ _ fact778 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1678 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic17 _ _ fact779 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1679 : CompactSpace (sp15) :=
  propLogic17 _ _ fact780 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1680 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic15 _ _ fact781 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1681 : ¬(PrespectralSpace (sp15)) :=
  propLogic15 _ _ fact782 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1682 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic15 _ _ fact784 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1683 : PreconnectedSpace (sp15) :=
  propLogic0 _ _ fact1668 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp15)))
private theorem fact1684 : ¬(IndiscreteTopology (sp15)) :=
  propLogic1 _ _ fact1682 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp15)))
private theorem fact1685 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic26 _ _ _ fact1683 fact1684 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp15)))
private theorem fact1686 : ¬(Finite (sp15)) :=
  propLogic15 _ _ fact786 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1687 : ¬(Countable (sp15)) :=
  propLogic15 _ _ fact787 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1688 : FirstCountableTopology (sp15) :=
  propLogic17 _ _ fact788 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1689 : SecondCountableTopology (sp15) :=
  propLogic17 _ _ fact789 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1690 : BaireSpace (sp15) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1691 : T0Space (sp15) :=
  propLogic17 _ _ fact791 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1692 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic32 _ _ Shared02.fact1001 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1693 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h3593 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h3593
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1694 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3592 : Nonempty (CofiniteTopology ℕ) := condition841
  let : Nonempty (CofiniteTopology ℕ) := h3592
  have h3594 : Nonempty TopologyByExample.NatTopScottSpace := condition1693
  let : Nonempty TopologyByExample.NatTopScottSpace := h3594
  have h3591 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3591
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1695 : Nonempty ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := by
  have h3595 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1694
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3595
  have h3590 : Nonempty ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := inferInstance
  exact h3590
private theorem fact1696 : ¬(T1Space (sp24)) :=
  have _h3596 : Nonempty ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition1695
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1697 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h3599 : Nonempty ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition1695
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1698 : ¬(T2Space (sp24)) :=
  have _h3602 : Nonempty ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition1695
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1699 : TopologyByExample.DSpace (sp24) :=
  propLogic34 _ _ Shared02.fact979 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1700 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic32 _ _ Shared02.fact1006 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1701 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic32 _ _ Shared02.fact999 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1702 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic29 _ _ Shared02.fact949 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1703 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic37 _ _ _ Shared02.fact995 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1704 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic32 _ _ Shared02.fact956 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1705 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic32 _ _ Shared02.fact957 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1706 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic32 _ _ Shared02.fact971 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1707 : ¬(CompactSpace (sp24)) :=
  propLogic32 _ _ Shared02.fact966 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1708 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic32 _ _ Shared02.fact990 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1709 : ¬(PrespectralSpace (sp24)) :=
  propLogic32 _ _ Shared02.fact968 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1710 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic34 _ _ Shared02.fact962 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1711 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic32 _ _ Shared02.fact992 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1712 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h3631 : Nonempty ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition1695
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1713 : ¬(Finite (sp24)) :=
  propLogic32 _ _ Shared02.fact983 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1714 : ¬(Countable (sp24)) :=
  propLogic32 _ _ Shared02.fact975 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1715 : FirstCountableTopology (sp24) :=
  propLogic34 _ _ Shared02.fact989 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1716 : SecondCountableTopology (sp24) :=
  propLogic34 _ _ Shared02.fact997 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1717 : BaireSpace (sp24) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1718 : T0Space (sp24) :=
  propLogic34 _ _ Shared02.fact1004 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1719 : TopologyByExample.TDSpace (sp50) :=
  propLogic34 _ _ fact816 («conditional_rule.closed-extension-t-d» (X := (sp70)))
private theorem fact1720 : ¬(T1Space (sp50)) :=
  have _h3648 : Nonempty (sp70) := condition842
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact1721 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3651 : Nonempty (sp70) := condition842
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact1722 : ¬(T2Space (sp50)) :=
  have _h3654 : Nonempty (sp70) := condition842
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact1723 : TopologyByExample.DSpace (sp50) :=
  propLogic34 _ _ fact820 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact1724 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic32 _ _ fact821 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact1725 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic32 _ _ fact822 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact1726 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic29 _ _ fact823 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact1727 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic37 _ _ _ fact824 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact1728 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic32 _ _ fact825 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact1729 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic32 _ _ fact826 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact1730 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic32 _ _ fact827 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact1731 : ¬(CompactSpace (sp50)) :=
  propLogic32 _ _ fact828 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact1732 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic32 _ _ fact829 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact1733 : ¬(PrespectralSpace (sp50)) :=
  propLogic32 _ _ fact830 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact1734 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic34 _ _ fact831 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact1735 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic32 _ _ fact832 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact1736 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3683 : Nonempty (sp70) := condition842
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1737 : ¬(Finite (sp50)) :=
  propLogic32 _ _ fact834 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact1738 : ¬(Countable (sp50)) :=
  propLogic32 _ _ fact835 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact1739 : FirstCountableTopology (sp50) :=
  propLogic34 _ _ fact836 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact1740 : SecondCountableTopology (sp50) :=
  propLogic34 _ _ fact837 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact1741 : BaireSpace (sp50) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact1742 : T0Space (sp50) :=
  propLogic34 _ _ fact839 («conditional_rule.closed-extension-t0» (X := (sp70)))
private theorem fact1743 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic15 _ _ fact82 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1744 : ¬(T1Space (sp60)) :=
  have _h3700 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1745 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3703 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1746 : ¬(T2Space (sp60)) :=
  have _h3706 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1747 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic15 _ _ fact86 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1748 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic15 _ _ fact91 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1749 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic15 _ _ fact104 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1750 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic14 _ _ fact109 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1751 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic107 _ _ _ fact112 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1752 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic15 _ _ fact116 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1753 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic15 _ _ fact115 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1754 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic17 _ _ fact102 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1755 : ¬(CompactSpace (sp60)) :=
  propLogic15 _ _ fact123 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1756 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic15 _ _ fact103 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1757 : ¬(PrespectralSpace (sp60)) :=
  propLogic15 _ _ fact128 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1758 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic17 _ _ fact317 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1759 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic15 _ _ fact133 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1760 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3735 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1761 : ¬(Finite (sp60)) :=
  propLogic15 _ _ fact140 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1762 : ¬(Countable (sp60)) :=
  propLogic15 _ _ fact108 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1763 : FirstCountableTopology (sp60) :=
  propLogic17 _ _ fact637 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1764 : SecondCountableTopology (sp60) :=
  propLogic17 _ _ fact107 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1765 : BaireSpace (sp60) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1766 : T0Space (sp60) :=
  propLogic17 _ _ fact90 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1767 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic15 _ _ Shared00.fact743 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1768 : ¬(T1Space (sp5)) :=
  propLogic2 _ _ fact1767 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp5)))
private theorem fact1769 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic15 _ _ Shared00.fact751 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1770 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic1 _ _ fact1769 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp5)))
private theorem fact1771 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1772 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h3762 : Nonempty ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition1695
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1773 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic14 _ _ fact1772 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1774 : ¬(T2Space (sp5)) :=
  propLogic25 _ _ _ fact1771 fact1773 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1775 : TopologyByExample.DSpace (sp5) :=
  propLogic17 _ _ Shared00.fact705 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1776 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic15 _ _ Shared00.fact740 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1777 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic14 _ _ Shared00.fact668 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1778 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic107 _ _ _ Shared00.fact731 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1779 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic15 _ _ Shared00.fact676 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1780 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic15 _ _ Shared00.fact678 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1781 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic15 _ _ Shared00.fact693 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1782 : CompactSpace (sp5) :=
  propLogic17 _ _ Shared00.fact686 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1783 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic15 _ _ Shared00.fact721 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1784 : ¬(PrespectralSpace (sp5)) :=
  propLogic15 _ _ Shared00.fact689 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1785 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic17 _ _ Shared00.fact685 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1786 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic15 _ _ Shared00.fact727 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1787 : PreconnectedSpace (sp5) :=
  propLogic0 _ _ fact1771 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp5)))
private theorem fact1788 : ¬(IndiscreteTopology (sp5)) :=
  propLogic1 _ _ fact1786 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp5)))
private theorem fact1789 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic26 _ _ _ fact1787 fact1788 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp5)))
private theorem fact1790 : ¬(Finite (sp5)) :=
  propLogic15 _ _ Shared00.fact710 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1791 : ¬(Countable (sp5)) :=
  propLogic15 _ _ Shared00.fact698 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1792 : FirstCountableTopology (sp5) :=
  propLogic17 _ _ Shared00.fact719 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1793 : SecondCountableTopology (sp5) :=
  propLogic17 _ _ Shared00.fact734 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1794 : BaireSpace (sp5) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1795 : T0Space (sp5) :=
  propLogic17 _ _ Shared00.fact748 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1796 : TopologyByExample.TDSpace (sp25) :=
  propLogic17 _ _ fact840 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1797 : TopologyByExample.PathPreconnectedSpace (sp25) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp52)))
private theorem fact1798 : PreconnectedSpace (sp25) :=
  propLogic0 _ _ fact1797 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp25)))
private theorem fact1799 : TopologyByExample.HasIsolatedPoint (sp25) :=
  propLogic16 _ («conditional_rule.closed-extension-isolated-point» (X := (sp52)))
private theorem fact1800 : PreconnectedSpace (sp52) :=
  propLogic16 _ («conditional_rule.open-extension-connected» (X := (sp70)))
private theorem fact1801 : ¬(TotallyDisconnectedSpace (sp70)) :=
  propLogic38 _ _ _ Shared02.fact261 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1802 : ¬(TopologyByExample.HasDispersionPoint (sp52)) :=
  propLogic120 _ _ fact1801 («conditional_rule.open-extension-dispersion-point» (X := (sp70)))
private theorem fact1803 : ¬(CompletelyNormalSpace (sp70)) :=
  propLogic38 _ _ _ Shared02.fact246 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1804 : ¬(CompletelyNormalSpace (sp52)) :=
  propLogic32 _ _ fact1803 («conditional_rule.open-extension-completely-normal» (X := (sp70)))
private theorem fact1805 : ¬(TopologyByExample.BiconnectedSpace (sp52)) :=
  propLogic122 _ _ _ _ fact843 fact1802 fact1804 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp52)) (h1 := h1) (h3 := h3))
private theorem fact1806 : ¬(TopologyByExample.BiconnectedSpace (sp25)) :=
  propLogic123 _ _ _ fact1800 fact1805 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp52)))
private theorem fact1807 : ¬(Subsingleton (sp25)) :=
  propLogic2 _ _ fact1806 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp25)))
private theorem fact1808 : ¬(T1Space (sp25)) :=
  propLogic60 _ _ _ _ fact1798 fact1799 fact1807 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp25)))
private theorem fact1809 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic15 _ _ fact847 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1810 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic1 _ _ fact1809 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp25)))
private theorem fact1811 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp52)) :=
  have _h3841 : Nonempty (sp70) := condition842
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp70)))
private theorem fact1812 : ¬(TopologyByExample.ArcConnectedSpace (sp25)) :=
  propLogic14 _ _ fact1811 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp52)))
private theorem fact1813 : ¬(T2Space (sp25)) :=
  propLogic25 _ _ _ fact1797 fact1812 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp25)))
private theorem fact1814 : TopologyByExample.DSpace (sp25) :=
  propLogic17 _ _ fact846 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1815 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic15 _ _ fact848 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1816 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic14 _ _ fact849 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1817 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic107 _ _ _ fact850 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1818 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic15 _ _ fact851 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1819 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic15 _ _ fact852 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1820 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic15 _ _ fact853 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1821 : CompactSpace (sp25) :=
  propLogic17 _ _ fact854 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1822 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic15 _ _ fact855 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1823 : ¬(PrespectralSpace (sp25)) :=
  propLogic15 _ _ fact856 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1824 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic17 _ _ fact857 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1825 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic15 _ _ fact858 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1826 : ¬(IndiscreteTopology (sp25)) :=
  propLogic1 _ _ fact1825 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp25)))
private theorem fact1827 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic26 _ _ _ fact1798 fact1826 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp25)))
private theorem fact1828 : ¬(Finite (sp25)) :=
  propLogic15 _ _ fact860 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1829 : ¬(Countable (sp25)) :=
  propLogic15 _ _ fact861 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1830 : FirstCountableTopology (sp25) :=
  propLogic17 _ _ fact862 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1831 : SecondCountableTopology (sp25) :=
  propLogic17 _ _ fact863 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1832 : BaireSpace (sp25) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1833 : T0Space (sp25) :=
  propLogic17 _ _ fact865 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1834 : TopologyByExample.TDSpace (sp69) :=
  propLogic34 _ _ Shared03.fact207 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact1835 : TopologyByExample.UltraconnectedSpace (sp69) :=
  propLogic16 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.KTopology)))
private theorem fact1836 : ¬(LocallyPathConnectedSpace (sp69)) :=
  propLogic32 _ _ Shared03.fact179 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1837 : ¬(IndiscreteTopology (sp69)) :=
  propLogic1 _ _ fact1836 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp69)))
private theorem fact1838 : ¬(R0Space (sp69)) :=
  propLogic9 _ _ _ fact1835 fact1837 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (sp69)))
private theorem fact1839 : ¬(T1Space (sp69)) :=
  propLogic2 _ _ fact1838 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp69)))
private theorem fact1840 : FirstCountableTopology (sp69) :=
  propLogic34 _ _ Shared03.fact205 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1841 : WeaklyLocallyCompactSpace (sp69) :=
  propLogic16 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1842 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact1843 : ¬(TopologyByExample.SemiregularSpace (sp69)) :=
  propLogic29 _ _ fact1842 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact1844 : ¬(RegularSpace (sp69)) :=
  propLogic1 _ _ fact1843 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp69)))
private theorem fact1845 : ¬(T2Space (sp69)) :=
  propLogic101 _ _ _ fact1841 fact1844 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp69)))
private theorem fact1846 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp69)) :=
  propLogic26 _ _ _ fact1840 fact1845 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp69)))
private theorem fact1847 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic1 _ _ fact1846 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp69)))
private theorem fact1848 : TopologyByExample.DSpace (sp69) :=
  propLogic34 _ _ Shared03.fact201 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact1849 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic34 _ _ Shared03.fact210 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1850 : TopologyByExample.SoberSpace (sp69) :=
  propLogic34 _ _ Shared03.fact196 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact1851 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic32 _ _ Shared03.fact180 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact1852 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic32 _ _ Shared03.fact208 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact1853 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic32 _ _ Shared03.fact186 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact1854 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic32 _ _ Shared03.fact185 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact1855 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic32 _ _ Shared03.fact197 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1856 : CompactSpace (sp69) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1857 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic32 _ _ Shared03.fact184 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1858 : ¬(PrespectralSpace (sp69)) :=
  propLogic32 _ _ Shared03.fact193 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact1859 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic34 _ _ Shared03.fact189 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact1860 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic32 _ _ Shared03.fact206 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact1861 : PreconnectedSpace (sp69) :=
  propLogic16 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1862 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic26 _ _ _ fact1861 fact1837 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp69)))
private theorem fact1863 : ¬(Finite (sp69)) :=
  propLogic32 _ _ Shared03.fact203 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact1864 : ¬(Countable (sp69)) :=
  propLogic32 _ _ Shared03.fact200 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1865 : SecondCountableTopology (sp69) :=
  propLogic34 _ _ Shared03.fact204 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1866 : BaireSpace (sp69) :=
  propLogic34 _ _ Shared03.fact187 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact1867 : T0Space (sp69) :=
  propLogic34 _ _ Shared03.fact209 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact1868 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic15 _ _ fact866 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1869 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic15 _ _ fact870 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1870 : ¬(T1Space (sp40)) :=
  propLogic2 _ _ fact1869 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp40)))
private theorem fact1871 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic15 _ _ fact871 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1872 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic1 _ _ fact1871 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp40)))
private theorem fact1873 : TopologyByExample.PathPreconnectedSpace (sp40) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp65)))
private theorem fact1874 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp65)) :=
  have _h3966 : Nonempty TopologyByExample.HofmannLawsonSpace := condition83
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1875 : ¬(TopologyByExample.ArcConnectedSpace (sp40)) :=
  propLogic14 _ _ fact1874 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp65)))
private theorem fact1876 : ¬(T2Space (sp40)) :=
  propLogic25 _ _ _ fact1873 fact1875 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp40)))
private theorem fact1877 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic15 _ _ fact872 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1878 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic14 _ _ fact873 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1879 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic107 _ _ _ fact874 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1880 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic15 _ _ fact875 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1881 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic15 _ _ fact876 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1882 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic17 _ _ fact877 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1883 : CompactSpace (sp40) :=
  propLogic17 _ _ fact878 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1884 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic15 _ _ fact879 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1885 : ¬(PrespectralSpace (sp40)) :=
  propLogic15 _ _ fact880 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1886 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic17 _ _ fact881 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1887 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic15 _ _ fact882 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1888 : PreconnectedSpace (sp40) :=
  propLogic0 _ _ fact1873 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp40)))
private theorem fact1889 : ¬(IndiscreteTopology (sp40)) :=
  propLogic1 _ _ fact1887 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp40)))
private theorem fact1890 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic26 _ _ _ fact1888 fact1889 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp40)))
private theorem fact1891 : ¬(Finite (sp40)) :=
  propLogic15 _ _ fact884 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1892 : ¬(Countable (sp40)) :=
  propLogic15 _ _ fact885 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1893 : FirstCountableTopology (sp40) :=
  propLogic17 _ _ fact886 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1894 : SecondCountableTopology (sp40) :=
  propLogic17 _ _ fact887 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1895 : BaireSpace (sp40) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1896 : T0Space (sp40) :=
  propLogic17 _ _ fact889 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1897 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1350 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1898 : ¬(TopologyByExample.PSpace TopologyByExample.IrregularLattice) :=
  propLogic125 _ _ _ _ fact1319 fact1897 fact1345 (fun _ _ _ ↦ «conditional_rule.p-space-lindelof-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1899 : ¬(AlexandrovDiscrete TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1898 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1900 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice) :=
  propLogic9 _ _ _ fact1321 fact1899 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1901 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic52 _ _ _ fact1319 fact1345 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1902 : ¬(LocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1901 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1903 : ¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1902 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1904 : ¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1903 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1905 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic27 _ _ _ fact1331 fact1902 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1906 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
private theorem fact1907 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1906 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1908 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1907 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1909 : ¬(PrespectralSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1902 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1910 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1908 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1911 : ¬(Finite TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact1908 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.IrregularLattice)))
private theorem fact1912 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1350 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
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
theorem witness181 : (¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T1Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(T2Space TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(Finite TopologyByExample.JohnstoneDcpoSpace)) ∧ (Countable TopologyByExample.JohnstoneDcpoSpace) ∧ (¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace)) ∧ (¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace)) := ⟨Shared02.fact328, Shared02.fact330, Shared02.fact324, Shared02.fact331, Shared02.fact321, Shared02.fact323, Shared02.fact327, Shared02.fact310, Shared02.fact326, Shared02.fact314, Shared02.fact313, Shared02.fact318, Shared02.fact317, Shared02.fact319, Shared02.fact320, Shared02.fact316, Shared02.fact325, Shared02.fact333, Shared02.fact322, Shared02.fact311, Shared02.fact309, Shared02.fact312, Shared02.fact315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow (TopologyByExample.JohnstoneDcpoSpace) = (fun i ↦ (557328 : Nat).testBit i.val) :=
  Core.mk_realises 557328 (dec_false Shared02.fact328) (dec_false Shared02.fact330) (dec_false Shared02.fact324) (dec_false Shared02.fact331) (dec_true Shared02.fact321) (dec_false Shared02.fact323) (dec_false Shared02.fact327) (dec_false Shared02.fact310) (dec_true Shared02.fact326) (dec_false Shared02.fact314) (dec_false Shared02.fact313) (dec_false Shared02.fact318) (dec_false Shared02.fact317) (dec_false Shared02.fact319) (dec_false Shared02.fact320) (dec_true Shared02.fact316) (dec_false Shared02.fact325) (dec_false Shared02.fact333) (dec_false Shared02.fact322) (dec_true Shared02.fact311) (dec_false Shared02.fact309) (dec_false Shared02.fact312) (dec_false Shared02.fact315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557328 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.JohnstoneDcpoSpace), inferInstance, Shared02.fact329, realises181⟩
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
-- 00000000000100000000110: product(telophase, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness331 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact84, fact88, fact93, fact96, fact98, fact100, fact105, fact110, fact113, fact117, fact119, fact121, fact124, fact126, fact129, fact131, fact134, fact138, fact141, fact143, fact638, fact766, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises331 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  Core.mk_realises 3147776 (dec_false fact84) (dec_false fact88) (dec_false fact93) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_false fact105) (dec_false fact110) (dec_false fact113) (dec_false fact117) (dec_false fact119) (dec_true fact121) (dec_false fact124) (dec_false fact126) (dec_false fact129) (dec_false fact131) (dec_false fact134) (dec_false fact138) (dec_false fact141) (dec_false fact143) (dec_true fact638) (dec_true fact766) (dec_false fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow331 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact150, realises331⟩
-- 00000000000110000000110: open-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness338 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact767, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises338 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  Core.mk_realises 3151872 (dec_false fact767) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_true fact779) (dec_true fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_true fact789) (dec_false fact790)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow338 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151872 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact791, realises338⟩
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
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact840, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact840) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_true fact854) (dec_false fact855) (dec_false fact856) (dec_true fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_true fact862) (dec_true fact863) (dec_false fact864)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact865, realises383⟩
-- 00000000000110010000110: open-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness386 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises386 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  Core.mk_realises 3184640 (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877) (dec_true fact878) (dec_false fact879) (dec_false fact880) (dec_true fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_true fact886) (dec_true fact887) (dec_false fact888)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow386 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact889, realises386⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_true fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_true fact912)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact913, realises501⟩
-- 00001000100000000000001: closed-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness511 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises511 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  Core.mk_realises 4194576 (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_true fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_true fact936)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow511 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194576 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact937, realises511⟩
-- 00000000000100000000001: closed-extension(sum(spec-reals, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness512 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises512 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  Core.mk_realises 4196352 (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_true fact960)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow512 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196352 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact961, realises512⟩
-- 00001000000010000000001: closed-extension(open-extension(product(telophase, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness515 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact962, fact963, fact965, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact964, fact981, fact988, fact989, fact990, fact986, fact991, fact992⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises515 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  Core.mk_realises 4198416 (dec_false fact962) (dec_false fact963) (dec_false fact965) (dec_false fact969) (dec_true fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978) (dec_false fact979) (dec_false fact980) (dec_false fact964) (dec_false fact981) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact986) (dec_false fact991) (dec_true fact992)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow515 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact993, realises515⟩
-- 00001000100010000000001: closed-extension(open-extension(sum(johnstone-dcpo, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness524 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact994, fact995, fact997, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact996, fact1013, fact1020, fact1021, fact1022, fact1018, fact1023, fact1024⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises524 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  Core.mk_realises 4198672 (dec_false fact994) (dec_false fact995) (dec_false fact997) (dec_false fact1001) (dec_true fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_true fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_true fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact996) (dec_false fact1013) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1018) (dec_false fact1023) (dec_true fact1024)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow524 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact1025, realises524⟩
-- 00000000000110000000001: closed-extension(open-extension(sum(spec-reals, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness525 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1026, fact1028, fact1030, fact1034, fact1027, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1029, fact1045, fact1052, fact1053, fact1054, fact1050, fact1055, fact1056⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises525 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  Core.mk_realises 4200448 (dec_false fact1026) (dec_false fact1028) (dec_false fact1030) (dec_false fact1034) (dec_false fact1027) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_true fact1041) (dec_true fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1029) (dec_false fact1045) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1050) (dec_false fact1055) (dec_true fact1056)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow525 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1057, realises525⟩
-- 00001000100000010000001: closed-extension(sum(either-or, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness593 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises593 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  Core.mk_realises 4227344 (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_true fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_true fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_true fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow593 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1081, realises593⟩
-- 00000000000100010000001: closed-extension(sum(spec-reals, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness594 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises594 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  Core.mk_realises 4229120 (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_true fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_true fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_true fact1104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow594 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4229120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1105, realises594⟩
-- 00001000100010010000001: closed-extension(open-extension(sum(either-or, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness607 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1106, fact1107, fact1109, fact1113, fact1114, fact1108, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1132, fact1133, fact1134, fact1130, fact1135, fact1136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises607 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  Core.mk_realises 4231440 (dec_false fact1106) (dec_false fact1107) (dec_false fact1109) (dec_false fact1113) (dec_true fact1114) (dec_false fact1108) (dec_false fact1115) (dec_false fact1116) (dec_true fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_true fact1121) (dec_false fact1122) (dec_false fact1123) (dec_true fact1124) (dec_false fact1125) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1130) (dec_false fact1135) (dec_true fact1136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow607 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1137, realises607⟩
-- 00000000000110010000001: closed-extension(open-extension(sum(spec-reals, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness608 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1138, fact1140, fact1142, fact1146, fact1139, fact1141, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1164, fact1165, fact1166, fact1162, fact1167, fact1168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises608 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  Core.mk_realises 4233216 (dec_false fact1138) (dec_false fact1140) (dec_false fact1142) (dec_false fact1146) (dec_false fact1139) (dec_false fact1141) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_true fact1152) (dec_true fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156) (dec_false fact1157) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1162) (dec_false fact1167) (dec_true fact1168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow608 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4233216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1169, realises608⟩
-- 00000000100000000001001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness682 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1171, fact1172, fact1173, fact1174, fact1176, fact1178, fact1180, fact1182, fact1184, fact1186, fact1188, fact1190, fact1192, fact1194, fact1196, fact1197, fact1198, fact1199, fact1200, fact1203, fact1205, fact1207, fact1209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises682 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  Core.mk_realises 4718848 (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1176) (dec_false fact1178) (dec_false fact1180) (dec_false fact1182) (dec_true fact1184) (dec_false fact1186) (dec_false fact1188) (dec_false fact1190) (dec_false fact1192) (dec_false fact1194) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1203) (dec_false fact1205) (dec_false fact1207) (dec_true fact1209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow682 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1211, realises682⟩
-- 00001000100000000001001: closed-extension(sum(johnstone-dcpo, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness683 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises683 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  Core.mk_realises 4718864 (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_true fact1231) (dec_false fact1232) (dec_false fact1233) (dec_true fact1234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow683 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact1235, realises683⟩
-- 00000000100010000001001: open-extension(sum(poset-two-zeros, sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness693 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact1236, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises693 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  Core.mk_realises 4722944 (dec_false fact1236) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_true fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_true fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact1257) (dec_false fact1258) (dec_false fact1259) (dec_true fact1260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow693 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact1261, realises693⟩
-- 00001000100010000001001: closed-extension(open-extension(sum(johnstone-dcpo, poset-two-zeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness694 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact1262, fact1263, fact1265, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1264, fact1281, fact1288, fact1289, fact1290, fact1286, fact1291, fact1292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises694 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  Core.mk_realises 4722960 (dec_false fact1262) (dec_false fact1263) (dec_false fact1265) (dec_false fact1269) (dec_true fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_true fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_true fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1264) (dec_false fact1281) (dec_false fact1288) (dec_false fact1289) (dec_true fact1290) (dec_false fact1286) (dec_false fact1291) (dec_true fact1292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow694 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.PosetTwoZeros)))), inferInstance, fact1293, realises694⟩
-- 00001000000000010001001: closed-extension(sum(rationals, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness705 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises705 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  Core.mk_realises 4751376 (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_true fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_true fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313) (dec_false fact1314) (dec_false fact1315) (dec_true fact1316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow705 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1317, realises705⟩
-- 11111110000000010001001: sum(arens-space, irregular-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness713 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)))) ∧ (BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice))) := ⟨fact1322, fact1323, fact1325, fact1326, fact1328, fact1330, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1342, fact1343, fact1348, fact1349, fact1353, fact1354, fact1355, fact1357⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises713 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)) = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  Core.mk_realises 4751487 (dec_true fact1322) (dec_true fact1323) (dec_true fact1325) (dec_true fact1326) (dec_true fact1328) (dec_true fact1330) (dec_true fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_true fact1342) (dec_false fact1343) (dec_false fact1348) (dec_false fact1349) (dec_true fact1353) (dec_false fact1354) (dec_false fact1355) (dec_true fact1357)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow713 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751487 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.IrregularLattice)), inferInstance, fact1359, realises713⟩
-- 00000000100000010001001: sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness714 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1170, fact1360, fact1361, fact1362, fact1175, fact1177, fact1179, fact1181, fact1183, fact1185, fact1187, fact1189, fact1191, fact1193, fact1195, fact1363, fact1364, fact1365, fact1366, fact1202, fact1204, fact1206, fact1208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises714 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  Core.mk_realises 4751616 (dec_false fact1170) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1175) (dec_false fact1177) (dec_false fact1179) (dec_false fact1181) (dec_true fact1183) (dec_false fact1185) (dec_false fact1187) (dec_false fact1189) (dec_false fact1191) (dec_false fact1193) (dec_false fact1195) (dec_true fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_true fact1202) (dec_false fact1204) (dec_false fact1206) (dec_true fact1208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow714 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1210, realises714⟩
-- 00001000100000010001001: closed-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness715 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) := ⟨Shared00.fact79, Shared00.fact82, Shared00.fact67, Shared00.fact83, fact1367, Shared00.fact84, Shared00.fact77, Shared00.fact46, Shared00.fact73, Shared00.fact51, Shared00.fact53, Shared00.fact62, Shared00.fact57, Shared00.fact68, Shared00.fact61, Shared00.fact55, Shared00.fact70, Shared00.fact85, Shared00.fact64, fact1201, Shared00.fact65, Shared00.fact74, Shared00.fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises715 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  Core.mk_realises 4751632 (dec_false Shared00.fact79) (dec_false Shared00.fact82) (dec_false Shared00.fact67) (dec_false Shared00.fact83) (dec_true fact1367) (dec_false Shared00.fact84) (dec_false Shared00.fact77) (dec_false Shared00.fact46) (dec_true Shared00.fact73) (dec_false Shared00.fact51) (dec_false Shared00.fact53) (dec_false Shared00.fact62) (dec_false Shared00.fact57) (dec_false Shared00.fact68) (dec_false Shared00.fact61) (dec_true Shared00.fact55) (dec_false Shared00.fact70) (dec_false Shared00.fact85) (dec_false Shared00.fact64) (dec_true fact1201) (dec_false Shared00.fact65) (dec_false Shared00.fact74) (dec_true Shared00.fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow715 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared00.fact81, realises715⟩
-- 00001000000010010001001: closed-extension(open-extension(sum(rationals, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness718 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1368, fact1369, fact1371, fact1375, fact1376, fact1370, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1394, fact1395, fact1396, fact1392, fact1397, fact1398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises718 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  Core.mk_realises 4755472 (dec_false fact1368) (dec_false fact1369) (dec_false fact1371) (dec_false fact1375) (dec_true fact1376) (dec_false fact1370) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_true fact1383) (dec_false fact1384) (dec_false fact1385) (dec_true fact1386) (dec_false fact1387) (dec_false fact1394) (dec_false fact1395) (dec_true fact1396) (dec_false fact1392) (dec_false fact1397) (dec_true fact1398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow718 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1399, realises718⟩
-- 00000000100010010001001: open-extension(sum(nat-two-tops-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness726 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1400, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises726 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  Core.mk_realises 4755712 (dec_false fact1400) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_true fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414) (dec_false fact1415) (dec_false fact1416) (dec_true fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_true fact1421) (dec_false fact1422) (dec_false fact1423) (dec_true fact1424)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow726 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1425, realises726⟩
-- 00001000100010010001001: closed-extension(open-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness727 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1426, fact1427, fact1429, fact1433, fact1434, fact1428, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1452, fact1453, fact1454, fact1450, fact1455, fact1456⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises727 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  Core.mk_realises 4755728 (dec_false fact1426) (dec_false fact1427) (dec_false fact1429) (dec_false fact1433) (dec_true fact1434) (dec_false fact1428) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_false fact1442) (dec_false fact1443) (dec_true fact1444) (dec_false fact1445) (dec_false fact1452) (dec_false fact1453) (dec_true fact1454) (dec_false fact1450) (dec_false fact1455) (dec_true fact1456)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow727 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1457, realises727⟩
-- 00000000000100000000101: closed-extension(sum(long-ray, product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness748 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises748 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  Core.mk_realises 5244928 (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_true fact1478) (dec_false fact1479) (dec_true fact1480)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow748 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244928 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1481, realises748⟩
-- 00000000000110000000101: closed-extension(open-extension(sum(long-ray, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness755 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1482, fact1484, fact1486, fact1490, fact1483, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1485, fact1501, fact1505, fact1506, fact1507, fact1508, fact1503, fact1509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises755 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  Core.mk_realises 5249024 (dec_false fact1482) (dec_false fact1484) (dec_false fact1486) (dec_false fact1490) (dec_false fact1483) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_true fact1497) (dec_true fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1485) (dec_false fact1501) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_true fact1508) (dec_false fact1503) (dec_true fact1509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow755 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1510, realises755⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1511, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1511) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_true fact1517) (dec_true fact1518) (dec_true fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_true fact1524) (dec_true fact1525) (dec_true fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_true fact1533) (dec_false fact1534) (dec_true fact1535)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1536, realises773⟩
-- 00000000000100010000101: closed-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness817 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises817 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  Core.mk_realises 5277696 (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_true fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_true fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_false fact1558) (dec_true fact1559)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow817 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1560, realises817⟩
-- 00000000000110010000101: closed-extension(open-extension(sum(long-ray, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness824 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1561, fact1563, fact1565, fact1569, fact1562, fact1564, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1584, fact1585, fact1586, fact1587, fact1582, fact1588⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises824 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  Core.mk_realises 5281792 (dec_false fact1561) (dec_false fact1563) (dec_false fact1565) (dec_false fact1569) (dec_false fact1562) (dec_false fact1564) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1575) (dec_true fact1576) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_false fact1580) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_true fact1587) (dec_false fact1582) (dec_true fact1588)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow824 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1589, realises824⟩
-- 00001000000111010000101: closed-extension(sum(helly-space, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness839 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1590, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises839 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  Core.mk_realises 5290000 (dec_false fact1590) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_true fact1602) (dec_true fact1603) (dec_true fact1604) (dec_false fact1605) (dec_true fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_true fact1611) (dec_false fact1612) (dec_true fact1613)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow839 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1614, realises839⟩
-- 00001110000111010000101: sum(helly-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness841 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises841 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  Core.mk_realises 5290096 (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_true fact1620) (dec_true fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_true fact1626) (dec_true fact1627) (dec_true fact1628) (dec_false fact1629) (dec_true fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_true fact1635) (dec_false fact1636) (dec_true fact1637)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow841 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1638, realises841⟩
-- 00000000000100000000111: closed-extension(product(telophase, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness895 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises895 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  Core.mk_realises 7342080 (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_true fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_true fact1659) (dec_true fact1660) (dec_true fact1661)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow895 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1662, realises895⟩
-- 00000000000110000000111: closed-extension(open-extension(product(telophase, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness902 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1663, fact1665, fact1667, fact1671, fact1664, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1666, fact1682, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises902 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  Core.mk_realises 7346176 (dec_false fact1663) (dec_false fact1665) (dec_false fact1667) (dec_false fact1671) (dec_false fact1664) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_true fact1678) (dec_true fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1666) (dec_false fact1682) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_true fact1688) (dec_true fact1689) (dec_true fact1690)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow902 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1691, realises902⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1692, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1692) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_true fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_true fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_true fact1715) (dec_true fact1716) (dec_true fact1717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1718, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_true fact1723) (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_true fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_true fact1739) (dec_true fact1740) (dec_true fact1741)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1742, realises954⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨Shared03.fact207, Shared03.fact198, Shared03.fact188, Shared03.fact181, Shared03.fact201, Shared03.fact210, Shared03.fact196, Shared03.fact180, Shared03.fact208, Shared03.fact186, Shared03.fact185, Shared03.fact197, Shared03.fact192, Shared03.fact184, Shared03.fact193, Shared03.fact189, Shared03.fact206, Shared03.fact211, Shared03.fact203, Shared03.fact200, Shared03.fact205, Shared03.fact204, Shared03.fact187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true Shared03.fact207) (dec_true Shared03.fact198) (dec_true Shared03.fact188) (dec_true Shared03.fact181) (dec_true Shared03.fact201) (dec_true Shared03.fact210) (dec_true Shared03.fact196) (dec_false Shared03.fact180) (dec_false Shared03.fact208) (dec_false Shared03.fact186) (dec_false Shared03.fact185) (dec_false Shared03.fact197) (dec_false Shared03.fact192) (dec_false Shared03.fact184) (dec_false Shared03.fact193) (dec_true Shared03.fact189) (dec_false Shared03.fact206) (dec_false Shared03.fact211) (dec_false Shared03.fact203) (dec_false Shared03.fact200) (dec_true Shared03.fact205) (dec_true Shared03.fact204) (dec_true Shared03.fact187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, Shared03.fact209, realises957⟩
-- 00000000000100010000111: closed-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness958 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) := ⟨fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises958 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  Core.mk_realises 7374848 (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_true fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_true fact1758) (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_true fact1763) (dec_true fact1764) (dec_true fact1765)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow958 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact1766, realises958⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1767, fact1768, fact1770, fact1774, fact1775, fact1769, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1767) (dec_false fact1768) (dec_false fact1770) (dec_false fact1774) (dec_true fact1775) (dec_false fact1769) (dec_false fact1776) (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_false fact1780) (dec_false fact1781) (dec_true fact1782) (dec_false fact1783) (dec_false fact1784) (dec_true fact1785) (dec_false fact1786) (dec_false fact1789) (dec_false fact1790) (dec_false fact1791) (dec_true fact1792) (dec_true fact1793) (dec_true fact1794)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1795, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1796, fact1808, fact1810, fact1813, fact1814, fact1809, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1796) (dec_false fact1808) (dec_false fact1810) (dec_false fact1813) (dec_true fact1814) (dec_false fact1809) (dec_false fact1815) (dec_false fact1816) (dec_false fact1817) (dec_false fact1818) (dec_false fact1819) (dec_false fact1820) (dec_true fact1821) (dec_false fact1822) (dec_false fact1823) (dec_true fact1824) (dec_false fact1825) (dec_false fact1827) (dec_false fact1828) (dec_false fact1829) (dec_true fact1830) (dec_true fact1831) (dec_true fact1832)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1833, realises962⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact1834, fact1839, fact1847, fact1845, fact1848, fact1849, fact1850, fact1851, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1862, fact1863, fact1864, fact1840, fact1865, fact1866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact1834) (dec_false fact1839) (dec_false fact1847) (dec_false fact1845) (dec_true fact1848) (dec_true fact1849) (dec_true fact1850) (dec_false fact1851) (dec_false fact1852) (dec_false fact1853) (dec_false fact1854) (dec_false fact1855) (dec_true fact1856) (dec_false fact1857) (dec_false fact1858) (dec_true fact1859) (dec_false fact1860) (dec_false fact1862) (dec_false fact1863) (dec_false fact1864) (dec_true fact1840) (dec_true fact1865) (dec_true fact1866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact1867, realises964⟩
-- 00000000000110010000111: closed-extension(open-extension(hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness965 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1868, fact1870, fact1872, fact1876, fact1869, fact1871, fact1877, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883, fact1884, fact1885, fact1886, fact1887, fact1890, fact1891, fact1892, fact1893, fact1894, fact1895⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises965 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  Core.mk_realises 7378944 (dec_false fact1868) (dec_false fact1870) (dec_false fact1872) (dec_false fact1876) (dec_false fact1869) (dec_false fact1871) (dec_false fact1877) (dec_false fact1878) (dec_false fact1879) (dec_false fact1880) (dec_false fact1881) (dec_true fact1882) (dec_true fact1883) (dec_false fact1884) (dec_false fact1885) (dec_true fact1886) (dec_false fact1887) (dec_false fact1890) (dec_false fact1891) (dec_false fact1892) (dec_true fact1893) (dec_true fact1894) (dec_true fact1895)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow965 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1896, realises965⟩
-- 11111110000000010001111: irregular-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1064 : (TopologyByExample.TDSpace TopologyByExample.IrregularLattice) ∧ (T1Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.KCSpace TopologyByExample.IrregularLattice) ∧ (T2Space TopologyByExample.IrregularLattice) ∧ (TopologyByExample.DSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.IrregularLattice) ∧ (TopologyByExample.SoberSpace TopologyByExample.IrregularLattice) ∧ (¬(AlexandrovDiscrete TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.IrregularLattice)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(CompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(LocallyCompactSpace TopologyByExample.IrregularLattice)) ∧ (¬(PrespectralSpace TopologyByExample.IrregularLattice)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.IrregularLattice) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.IrregularLattice)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice)) ∧ (¬(Finite TopologyByExample.IrregularLattice)) ∧ (Countable TopologyByExample.IrregularLattice) ∧ (FirstCountableTopology TopologyByExample.IrregularLattice) ∧ (SecondCountableTopology TopologyByExample.IrregularLattice) ∧ (BaireSpace TopologyByExample.IrregularLattice) := ⟨fact1321, fact1320, fact1324, fact1319, fact1327, fact1329, fact1331, fact1899, fact1900, fact1904, fact1903, fact1905, fact1908, fact1902, fact1909, fact1341, fact1910, fact1347, fact1911, fact1352, fact1912, fact1350, fact1356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1064 : Core.studyRow (TopologyByExample.IrregularLattice) = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  Core.mk_realises 7897215 (dec_true fact1321) (dec_true fact1320) (dec_true fact1324) (dec_true fact1319) (dec_true fact1327) (dec_true fact1329) (dec_true fact1331) (dec_false fact1899) (dec_false fact1900) (dec_false fact1904) (dec_false fact1903) (dec_false fact1905) (dec_false fact1908) (dec_false fact1902) (dec_false fact1909) (dec_true fact1341) (dec_false fact1910) (dec_false fact1347) (dec_false fact1911) (dec_true fact1352) (dec_true fact1912) (dec_true fact1350) (dec_true fact1356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1064 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897215 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IrregularLattice), inferInstance, fact1358, realises1064⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
