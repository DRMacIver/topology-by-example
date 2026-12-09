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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalErdosDimension
import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RationalsPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.Tangora
public import TopologyByExample.Spaces.TangoraConnected
public import TopologyByExample.Spaces.TangoraProperties
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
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
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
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
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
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
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp2 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := (TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp8 := (TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp12 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp14 := (TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp15 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp16 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp17 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp21 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp23 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp24 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := ((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))
private noncomputable abbrev sp28 := (TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp29 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp31 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp33 := (Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp34 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp35 := (TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp36 := (TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp37 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp39 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp40 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp41 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp42 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp43 := (TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp44 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp45 := (TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp46 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))
private noncomputable abbrev sp48 := (TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp49 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp51 := (TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp52 := (TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp53 := TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension (TopologyByExample.Telophase)
private noncomputable abbrev sp56 := TopologyByExample.OpenExtension (TopologyByExample.Tangora)
private noncomputable abbrev sp57 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp58 := (CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp59 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)
private noncomputable abbrev sp60 := (TopologyByExample.ErdosSpace) × (Prop)
private noncomputable abbrev sp61 := (ℚ) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp62 := (TopologyByExample.Tangora) × (Prop)
private noncomputable abbrev sp63 := (TopologyByExample.Telophase) × (ℚ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp52)) :=
  have _h3 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h4 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact265 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic59 _ _ _ fact0 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp52)))
private theorem fact2 : ¬(T1Space (sp52)) :=
  have _h9 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h10 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact266 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact3 : ¬(T1Space (sp41)) :=
  propLogic59 _ _ _ fact2 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp52)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h15 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h16 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic50 _ _ _ Shared03.fact262 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact5 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic59 _ _ _ fact4 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact6 : ¬(T2Space (sp52)) :=
  have _h21 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h22 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact267 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact7 : ¬(T2Space (sp41)) :=
  propLogic59 _ _ _ fact6 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp52)))
private theorem fact8 : TopologyByExample.DSpace (sp52) :=
  propLogic22 _ _ _ Shared03.fact286 Shared03.fact260 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact9 : TopologyByExample.DSpace (sp41) :=
  propLogic58 _ _ _ Shared01.fact253 fact8 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact10 : TopologyByExample.SoberSpace (sp52) :=
  propLogic22 _ _ _ Shared03.fact292 Shared03.fact258 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact11 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp52)))
private theorem fact12 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic58 _ _ _ Shared01.fact261 fact11 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp52)))
private theorem fact13 : TopologyByExample.SoberSpace (sp41) :=
  propLogic58 _ _ _ Shared01.fact250 fact10 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp52)))
private theorem fact14 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h39 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h40 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact246 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact15 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic59 _ _ _ fact14 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp52)))
private theorem fact16 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h45 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h46 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic42 _ _ _ _ _ Shared03.fact263 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact17 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic59 _ _ _ fact16 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp52)))
private theorem fact18 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h51 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h52 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact248 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact19 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic59 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact20 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h57 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h58 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact247 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact21 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic59 _ _ _ fact20 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact22 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic60 _ _ _ Shared01.fact251 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact23 : ¬(CompactSpace (sp41)) :=
  propLogic60 _ _ _ Shared01.fact243 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact24 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic60 _ _ _ Shared01.fact230 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact25 : ¬(PrespectralSpace (sp52)) :=
  have _h69 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h70 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact270 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact26 : ¬(PrespectralSpace (sp41)) :=
  propLogic59 _ _ _ fact25 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp52)))
private theorem fact27 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h75 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h76 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic47 _ _ _ _ _ Shared03.fact278 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact28 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic59 _ _ _ fact27 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp52)))
private theorem fact29 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h81 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h82 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact290 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact30 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic59 _ _ _ fact29 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp52)))
private theorem fact31 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h87 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h88 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact269 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact32 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic59 _ _ _ fact31 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp52)))
private theorem fact33 : ¬(Finite (sp52)) :=
  have _h93 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h94 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact261 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact34 : ¬(Finite (sp41)) :=
  propLogic59 _ _ _ fact33 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp52)))
private theorem fact35 : ¬(Countable (sp52)) :=
  have _h99 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h100 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact256 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact36 : ¬(Countable (sp41)) :=
  propLogic59 _ _ _ fact35 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact37 : ¬(FirstCountableTopology (sp52)) :=
  have _h105 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic48 _ _ Shared03.fact245 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact38 : ¬(FirstCountableTopology (sp41)) :=
  propLogic59 _ _ _ fact37 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact39 : ¬(SecondCountableTopology (sp52)) :=
  have _h110 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic48 _ _ Shared03.fact264 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact40 : ¬(SecondCountableTopology (sp41)) :=
  propLogic59 _ _ _ fact39 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact41 : ¬(BaireSpace (sp41)) :=
  propLogic60 _ _ _ Shared01.fact240 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp52)))
private theorem fact42 : T0Space (sp52) :=
  propLogic22 _ _ _ Shared03.fact293 Shared03.fact257 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact43 : T0Space (sp41) :=
  propLogic58 _ _ _ Shared01.fact260 fact42 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp52)))
private theorem fact44 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic44 _ _ _ fact0 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact45 : ¬(T1Space (sp21)) :=
  propLogic44 _ _ _ fact2 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact46 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic44 _ _ _ fact4 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact47 : ¬(T2Space (sp21)) :=
  propLogic44 _ _ _ fact6 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact48 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic46 _ _ _ Shared02.fact219 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact49 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic46 _ _ _ Shared02.fact222 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact50 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic46 _ _ _ Shared02.fact226 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact51 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic44 _ _ _ fact14 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact52 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic44 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact53 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic44 _ _ _ fact18 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact54 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic44 _ _ _ fact20 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact55 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic22 _ _ _ Shared03.fact283 Shared03.fact255 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact56 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic57 _ _ _ Shared02.fact218 fact55 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact57 : ¬(CompactSpace (sp21)) :=
  propLogic46 _ _ _ Shared02.fact216 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact58 : LocallyCompactSpace (sp52) :=
  propLogic22 _ _ _ Shared03.fact282 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact59 : LocallyCompactSpace (sp21) :=
  propLogic57 _ _ _ Shared02.fact217 fact58 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact60 : ¬(PrespectralSpace (sp21)) :=
  propLogic44 _ _ _ fact25 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact61 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic44 _ _ _ fact27 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact62 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic44 _ _ _ fact29 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact63 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic44 _ _ _ fact31 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact64 : ¬(Finite (sp21)) :=
  propLogic44 _ _ _ fact33 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact65 : ¬(Countable (sp21)) :=
  propLogic44 _ _ _ fact35 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact66 : ¬(FirstCountableTopology (sp21)) :=
  propLogic44 _ _ _ fact37 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact67 : ¬(SecondCountableTopology (sp21)) :=
  propLogic44 _ _ _ fact39 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact68 : ¬(BaireSpace (sp21)) :=
  propLogic46 _ _ _ Shared02.fact213 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact69 : T0Space (sp21) :=
  propLogic57 _ _ _ Shared02.fact207 fact42 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact70 : ¬(TopologyByExample.TDSpace (sp45)) :=
  have _h173 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h174 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact265 («conditional_rule.product-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact71 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic59 _ _ _ fact70 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact72 : ¬(T1Space (sp45)) :=
  have _h179 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h180 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared02.fact180 («conditional_rule.product-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact73 : ¬(T1Space (sp23)) :=
  propLogic59 _ _ _ fact72 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact74 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h185 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h186 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact173 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact75 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic59 _ _ _ fact74 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact76 : ¬(T2Space (sp45)) :=
  have _h191 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h192 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared02.fact181 («conditional_rule.product-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact77 : ¬(T2Space (sp23)) :=
  propLogic59 _ _ _ fact76 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact78 : ¬(TopologyByExample.DSpace (sp45)) :=
  have _h197 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h198 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared02.fact170 («conditional_rule.product-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact79 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic59 _ _ _ fact78 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact80 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  have _h203 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h204 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared02.fact177 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact81 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic59 _ _ _ fact80 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact82 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  have _h209 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h210 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared02.fact178 («conditional_rule.product-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact83 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic59 _ _ _ fact82 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact84 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h215 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h216 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact246 («conditional_rule.product-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact85 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic59 _ _ _ fact84 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact86 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h221 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h222 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic79 _ _ _ _ _ Shared03.fact263 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact87 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic59 _ _ _ fact86 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact88 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h227 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h228 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact248 («conditional_rule.product-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact89 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic59 _ _ _ fact88 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact90 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h233 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h234 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact247 («conditional_rule.product-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact91 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic59 _ _ _ fact90 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact92 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic1 _ _ _ Shared02.fact168 Shared03.fact255 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact93 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic58 _ _ _ Shared03.fact283 fact92 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact94 : CompactSpace (sp45) :=
  propLogic1 _ _ _ Shared02.fact165 Shared03.fact252 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact95 : CompactSpace (sp23) :=
  propLogic58 _ _ _ Shared03.fact279 fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact96 : LocallyCompactSpace (sp45) :=
  propLogic1 _ _ _ Shared02.fact167 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact97 : LocallyCompactSpace (sp23) :=
  propLogic58 _ _ _ Shared03.fact282 fact96 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact98 : ¬(PrespectralSpace (sp23)) :=
  propLogic60 _ _ _ Shared03.fact270 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact99 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic60 _ _ _ Shared03.fact278 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact100 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic60 _ _ _ Shared03.fact290 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact101 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h257 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h258 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared02.fact183 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact102 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic59 _ _ _ fact101 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact103 : ¬(Finite (sp45)) :=
  have _h263 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h264 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared02.fact171 («conditional_rule.product-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact104 : ¬(Finite (sp23)) :=
  propLogic59 _ _ _ fact103 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact105 : ¬(Countable (sp45)) :=
  have _h269 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h270 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact256 («conditional_rule.product-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact106 : ¬(Countable (sp23)) :=
  propLogic59 _ _ _ fact105 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact107 : ¬(FirstCountableTopology (sp45)) :=
  have _h275 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ Shared03.fact245 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact108 : ¬(FirstCountableTopology (sp23)) :=
  propLogic59 _ _ _ fact107 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact109 : ¬(SecondCountableTopology (sp45)) :=
  have _h280 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ Shared03.fact264 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact110 : ¬(SecondCountableTopology (sp23)) :=
  propLogic59 _ _ _ fact109 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact111 : ¬(BaireSpace (sp45)) :=
  have _h285 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h286 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic55 _ _ _ _ _ _ _ Shared02.fact161 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact112 : ¬(BaireSpace (sp23)) :=
  propLogic59 _ _ _ fact111 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact113 : T0Space (sp45) :=
  propLogic1 _ _ _ Shared02.fact176 Shared03.fact257 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact114 : T0Space (sp23) :=
  propLogic58 _ _ _ Shared03.fact293 fact113 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact115 : ¬(TopologyByExample.TDSpace (sp58)) :=
  have h296 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h296
  have _h295 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h296
    exact (inferInstance))
  have _h297 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact265 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact116 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic59 _ _ _ fact115 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact117 : ¬(T1Space (sp58)) :=
  have h303 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h303
  have _h302 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h303
    exact (inferInstance))
  have _h304 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact266 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact118 : ¬(T1Space (sp32)) :=
  propLogic59 _ _ _ fact117 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact119 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have h310 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h310
  have _h309 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h310
    exact (inferInstance))
  have _h311 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic56 _ _ _ Shared01.fact113 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact120 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic59 _ _ _ fact119 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact121 : ¬(T2Space (sp58)) :=
  have h317 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h317
  have _h316 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h317
    exact (inferInstance))
  have _h318 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact117 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact122 : ¬(T2Space (sp32)) :=
  propLogic59 _ _ _ fact121 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact123 : TopologyByExample.DSpace (sp58) :=
  propLogic1 _ _ _ Shared01.fact86 Shared03.fact260 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact124 : TopologyByExample.DSpace (sp32) :=
  propLogic58 _ _ _ Shared03.fact286 fact123 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact125 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  have h328 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h328
  have _h327 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h328
    exact (inferInstance))
  have _h329 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared01.fact87 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact126 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic59 _ _ _ fact125 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact127 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  have h335 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h335
  have _h334 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h335
    exact (inferInstance))
  have _h336 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact88 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact128 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic59 _ _ _ fact127 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact129 : ¬(AlexandrovDiscrete (sp58)) :=
  have h342 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h342
  have _h341 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h342
    exact (inferInstance))
  have _h343 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact84 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact130 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic59 _ _ _ fact129 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact131 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  have h349 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h349
  have _h348 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h349
    exact (inferInstance))
  have _h350 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared01.fact115 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact132 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic59 _ _ _ fact131 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact133 : ¬(TopologyByExample.BSpace (sp58)) :=
  have h356 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h356
  have _h355 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h356
    exact (inferInstance))
  have _h357 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact90 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact134 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic59 _ _ _ fact133 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact135 : ¬(TopologyByExample.CSpace (sp58)) :=
  have h363 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h363
  have _h362 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h363
    exact (inferInstance))
  have _h364 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact89 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact136 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic59 _ _ _ fact135 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact137 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic1 _ _ _ Shared01.fact105 Shared03.fact255 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact138 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic58 _ _ _ Shared03.fact283 fact137 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact139 : CompactSpace (sp58) :=
  propLogic1 _ _ _ Shared01.fact97 Shared03.fact252 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact140 : CompactSpace (sp32) :=
  propLogic58 _ _ _ Shared03.fact279 fact139 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact141 : LocallyCompactSpace (sp58) :=
  propLogic1 _ _ _ Shared01.fact104 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact142 : LocallyCompactSpace (sp32) :=
  propLogic58 _ _ _ Shared03.fact282 fact141 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact143 : ¬(PrespectralSpace (sp32)) :=
  propLogic60 _ _ _ Shared03.fact270 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact144 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic60 _ _ _ Shared03.fact278 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact145 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic60 _ _ _ Shared03.fact290 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact146 : ¬(ZeroDimensionalSpace (sp58)) :=
  have h388 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h388
  have _h387 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h388
    exact (inferInstance))
  have _h389 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact119 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact147 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic59 _ _ _ fact146 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact148 : ¬(Finite (sp58)) :=
  have h395 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h395
  have _h394 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h395
    exact (inferInstance))
  have _h396 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact110 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact149 : ¬(Finite (sp32)) :=
  propLogic59 _ _ _ fact148 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact150 : ¬(Countable (sp58)) :=
  have h402 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h402
  have _h401 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h402
    exact (inferInstance))
  have _h403 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact256 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact151 : ¬(Countable (sp32)) :=
  propLogic59 _ _ _ fact150 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact152 : ¬(FirstCountableTopology (sp58)) :=
  have h409 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h409
  have _h408 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h409
    exact (inferInstance))
  propLogic48 _ _ Shared03.fact245 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact153 : ¬(FirstCountableTopology (sp32)) :=
  propLogic59 _ _ _ fact152 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact154 : ¬(SecondCountableTopology (sp58)) :=
  have h415 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h415
  have _h414 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h415
    exact (inferInstance))
  propLogic48 _ _ Shared03.fact264 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact155 : ¬(SecondCountableTopology (sp32)) :=
  propLogic59 _ _ _ fact154 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact156 : ¬(BaireSpace (sp58)) :=
  have h421 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h421
  have _h420 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h421
    exact (inferInstance))
  have _h422 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic55 _ _ _ _ _ _ _ Shared01.fact94 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact157 : ¬(BaireSpace (sp32)) :=
  propLogic59 _ _ _ fact156 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact158 : T0Space (sp58) :=
  propLogic1 _ _ _ Shared01.fact116 Shared03.fact257 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact159 : T0Space (sp32) :=
  propLogic58 _ _ _ Shared03.fact293 fact158 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact160 : TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared03.fact35 Shared02.fact179 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact161 : TopologyByExample.TDSpace (sp14) :=
  propLogic58 _ _ _ Shared02.fact236 fact160 («conditional_rule.sum-t-d» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact162 : ¬(T1Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h435 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h436 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact180 («conditional_rule.product-t1» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact163 : ¬(T1Space (sp14)) :=
  propLogic59 _ _ _ fact162 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact164 : ¬(TopologyByExample.KCSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h441 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h442 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact32 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact165 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic59 _ _ _ fact164 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact166 : ¬(T2Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h447 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h448 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact37 («conditional_rule.product-t2» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact167 : ¬(T2Space (sp14)) :=
  propLogic59 _ _ _ fact166 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact168 : ¬(TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h453 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h454 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact170 («conditional_rule.product-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact169 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic59 _ _ _ fact168 («conditional_rule.sum-d-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact170 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h459 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h460 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic79 _ _ _ _ _ Shared02.fact177 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact171 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic59 _ _ _ fact170 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact172 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h465 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h466 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact178 («conditional_rule.product-sober» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact173 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic59 _ _ _ fact172 («conditional_rule.sum-sober» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact174 : ¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h471 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h472 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact16 («conditional_rule.product-alexandrov» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact175 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic59 _ _ _ fact174 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact176 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h477 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h478 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact34 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact177 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic59 _ _ _ fact176 («conditional_rule.sum-scott» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact178 : ¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h483 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h484 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact18 («conditional_rule.product-b-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact179 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic59 _ _ _ fact178 («conditional_rule.sum-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact180 : ¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h489 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h490 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact17 («conditional_rule.product-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact181 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic59 _ _ _ fact180 («conditional_rule.sum-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact182 : TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared03.fact26 Shared02.fact168 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact183 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic58 _ _ _ Shared02.fact250 fact182 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact184 : ¬(CompactSpace (sp14)) :=
  propLogic60 _ _ _ Shared02.fact243 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact185 : LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared03.fact20 Shared02.fact167 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact186 : LocallyCompactSpace (sp14) :=
  propLogic58 _ _ _ Shared02.fact248 fact185 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact187 : PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared03.fact19 Shared02.fact166 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact188 : PrespectralSpace (sp14) :=
  propLogic58 _ _ _ Shared02.fact249 fact187 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact189 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h509 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h510 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic64 _ _ _ _ _ Shared03.fact24 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact190 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic59 _ _ _ fact189 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact191 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h515 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h516 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact33 («conditional_rule.product-noetherian» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact192 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic59 _ _ _ fact191 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact193 : ¬(ZeroDimensionalSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h521 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h522 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact14 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact194 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic59 _ _ _ fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact195 : ¬(Finite ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h527 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h528 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact29 («conditional_rule.product-finite» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact196 : ¬(Finite (sp14)) :=
  propLogic59 _ _ _ fact195 («conditional_rule.sum-finite» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact197 : ¬(Countable ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h533 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h534 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact27 («conditional_rule.product-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact198 : ¬(Countable (sp14)) :=
  propLogic59 _ _ _ fact197 («conditional_rule.sum-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact199 : ¬(FirstCountableTopology (sp14)) :=
  propLogic60 _ _ _ Shared02.fact231 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact200 : ¬(SecondCountableTopology (sp14)) :=
  propLogic60 _ _ _ Shared02.fact256 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact201 : ¬(BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h543 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h544 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic62 _ _ _ _ _ _ _ Shared02.fact161 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact202 : ¬(BaireSpace (sp14)) :=
  propLogic59 _ _ _ fact201 («conditional_rule.sum-baire» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact203 : T0Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared03.fact36 Shared02.fact176 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact204 : T0Space (sp14) :=
  propLogic58 _ _ _ Shared02.fact258 fact203 («conditional_rule.sum-t0» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact205 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic60 _ _ _ Shared03.fact265 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact206 : ¬(T1Space (sp12)) :=
  propLogic59 _ _ _ fact162 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact207 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic59 _ _ _ fact164 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact208 : ¬(T2Space (sp12)) :=
  propLogic59 _ _ _ fact166 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact209 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic59 _ _ _ fact168 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact210 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic59 _ _ _ fact170 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact211 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic59 _ _ _ fact172 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact212 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic59 _ _ _ fact174 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact213 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic59 _ _ _ fact176 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact214 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic59 _ _ _ fact178 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact215 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic59 _ _ _ fact180 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact216 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic58 _ _ _ Shared03.fact255 fact182 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact217 : CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ _ Shared03.fact25 Shared02.fact165 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact218 : CompactSpace (sp12) :=
  propLogic58 _ _ _ Shared03.fact252 fact217 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact219 : LocallyCompactSpace (sp12) :=
  propLogic58 _ _ _ Shared03.fact254 fact185 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact220 : PrespectralSpace (sp12) :=
  propLogic58 _ _ _ Shared03.fact253 fact187 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact221 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic59 _ _ _ fact189 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact222 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic59 _ _ _ fact191 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact223 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic59 _ _ _ fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact224 : ¬(Finite (sp12)) :=
  propLogic59 _ _ _ fact195 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact225 : ¬(Countable (sp12)) :=
  propLogic59 _ _ _ fact197 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact226 : ¬(FirstCountableTopology (sp12)) :=
  propLogic60 _ _ _ Shared03.fact245 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact227 : ¬(SecondCountableTopology (sp12)) :=
  propLogic60 _ _ _ Shared03.fact264 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact228 : ¬(BaireSpace (sp12)) :=
  propLogic59 _ _ _ fact201 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact229 : T0Space (sp12) :=
  propLogic58 _ _ _ Shared03.fact257 fact203 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact230 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic60 _ _ _ Shared03.fact265 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact231 : ¬(T1Space (sp24)) :=
  propLogic60 _ _ _ Shared03.fact266 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact232 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h608 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h608
  have _h607 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h608
    exact (inferInstance))
  have _h609 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic63 _ _ _ Shared03.fact32 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact233 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic59 _ _ _ fact232 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact234 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h615 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h615
  have _h614 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h615
    exact (inferInstance))
  have _h616 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact37 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact235 : ¬(T2Space (sp24)) :=
  propLogic59 _ _ _ fact234 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact236 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact86 Shared03.fact28 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact237 : TopologyByExample.DSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact260 fact236 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact238 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h626 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h626
  have _h625 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h626
    exact (inferInstance))
  have _h627 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared01.fact87 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact239 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic59 _ _ _ fact238 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact240 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h633 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h633
  have _h632 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h633
    exact (inferInstance))
  have _h634 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact88 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact241 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic59 _ _ _ fact240 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact242 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h640 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h640
  have _h639 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h640
    exact (inferInstance))
  have _h641 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact16 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact243 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic59 _ _ _ fact242 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact244 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h647 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h647
  have _h646 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h647
    exact (inferInstance))
  have _h648 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic79 _ _ _ _ _ Shared03.fact34 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact245 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic59 _ _ _ fact244 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact246 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h654 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h654
  have _h653 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h654
    exact (inferInstance))
  have _h655 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact18 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact247 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic59 _ _ _ fact246 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact248 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h661 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h661
  have _h660 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h661
    exact (inferInstance))
  have _h662 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact17 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact249 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic59 _ _ _ fact248 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact250 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact105 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact251 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact255 fact250 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact252 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact97 Shared03.fact25 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact253 : CompactSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact252 fact252 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact254 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact104 Shared03.fact20 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact255 : LocallyCompactSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact254 fact254 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact256 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact98 Shared03.fact19 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact257 : PrespectralSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact253 fact256 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact258 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h684 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h684
  have _h683 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h684
    exact (inferInstance))
  have _h685 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared03.fact24 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact259 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic59 _ _ _ fact258 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact260 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h691 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h691
  have _h690 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h691
    exact (inferInstance))
  have _h692 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact33 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact261 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic59 _ _ _ fact260 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact262 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h698 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h698
  have _h697 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h698
    exact (inferInstance))
  have _h699 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact14 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact263 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic59 _ _ _ fact262 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact264 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h705 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h705
  have _h704 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h705
    exact (inferInstance))
  have _h706 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact29 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact265 : ¬(Finite (sp24)) :=
  propLogic59 _ _ _ fact264 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact266 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h712 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h712
  have _h711 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h712
    exact (inferInstance))
  have _h713 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact27 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact267 : ¬(Countable (sp24)) :=
  propLogic59 _ _ _ fact266 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact268 : ¬(FirstCountableTopology (sp24)) :=
  propLogic60 _ _ _ Shared03.fact245 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact269 : ¬(SecondCountableTopology (sp24)) :=
  propLogic60 _ _ _ Shared03.fact264 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact270 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h723 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h723
  have _h722 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h723
    exact (inferInstance))
  have _h724 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ _ _ _ _ Shared01.fact94 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact271 : ¬(BaireSpace (sp24)) :=
  propLogic59 _ _ _ fact270 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact272 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared01.fact116 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact273 : T0Space (sp24) :=
  propLogic58 _ _ _ Shared03.fact257 fact272 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact274 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact265 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact275 : ¬(T1Space (sp61)) :=
  propLogic44 _ _ _ Shared03.fact266 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact276 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact262 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact277 : ¬(T2Space (sp61)) :=
  propLogic44 _ _ _ Shared03.fact267 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact278 : TopologyByExample.DSpace (sp61) :=
  propLogic57 _ _ _ Shared01.fact253 Shared03.fact260 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact279 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic57 _ _ _ Shared01.fact261 Shared03.fact259 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact280 : TopologyByExample.SoberSpace (sp61) :=
  propLogic57 _ _ _ Shared01.fact250 Shared03.fact258 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact281 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic46 _ _ _ Shared01.fact231 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact282 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic46 _ _ _ Shared01.fact258 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact283 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic46 _ _ _ Shared01.fact233 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact284 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic46 _ _ _ Shared01.fact232 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact285 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic46 _ _ _ Shared01.fact251 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact286 : ¬(CompactSpace (sp61)) :=
  propLogic46 _ _ _ Shared01.fact243 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact287 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic46 _ _ _ Shared01.fact230 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact288 : ¬(PrespectralSpace (sp61)) :=
  propLogic46 _ _ _ Shared01.fact244 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact289 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic57 _ _ _ Shared01.fact242 Shared03.fact251 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact290 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic46 _ _ _ Shared01.fact256 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact291 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact269 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact292 : ¬(Finite (sp61)) :=
  propLogic46 _ _ _ Shared01.fact254 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact293 : ¬(Countable (sp61)) :=
  propLogic44 _ _ _ Shared03.fact256 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact294 : ¬(FirstCountableTopology (sp61)) :=
  propLogic44 _ _ _ Shared03.fact245 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact295 : ¬(SecondCountableTopology (sp61)) :=
  propLogic44 _ _ _ Shared03.fact264 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact296 : ¬(BaireSpace (sp61)) :=
  propLogic46 _ _ _ Shared01.fact240 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact297 : T0Space (sp61) :=
  propLogic57 _ _ _ Shared01.fact260 Shared03.fact257 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact298 : T0Space Prop := inferInstance
private theorem fact299 : Finite Prop := inferInstance
private theorem fact300 : AlexandrovDiscrete Prop :=
  propLogic4 _ _ fact299 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
private theorem fact301 : TopologyByExample.TDSpace Prop :=
  propLogic9 _ _ _ fact298 fact300 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Prop)))
private theorem fact302 : TopologyByExample.TDSpace (sp59) :=
  propLogic22 _ _ _ Shared03.fact137 fact301 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact303 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
private theorem fact304 : ¬(T1Space (sp59)) :=
  have _h786 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h787 : Nonempty Prop := inferInstance
  propLogic44 _ _ _ fact303 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact305 : ¬(TopologyByExample.UniqueSequentialLimitsSpace Prop) :=
  propLogic10 _ _ fact303 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (Prop)))
private theorem fact306 : ¬(TopologyByExample.KCSpace Prop) :=
  propLogic5 _ _ fact305 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Prop)))
private theorem fact307 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h794 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h795 : Nonempty Prop := inferInstance
  propLogic50 _ _ _ fact306 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact308 : ¬(T2Space Prop) :=
  propLogic10 _ _ fact303 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
private theorem fact309 : ¬(T2Space (sp59)) :=
  have _h800 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h801 : Nonempty Prop := inferInstance
  propLogic44 _ _ _ fact308 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact310 : TopologyByExample.SoberSpace Prop :=
  propLogic11 _ _ _ fact299 fact298 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (Prop)))
private theorem fact311 : TopologyByExample.WellFilteredSpace Prop :=
  propLogic0 _ _ fact310 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Prop)))
private theorem fact312 : TopologyByExample.DSpace Prop :=
  propLogic1 _ _ _ fact298 fact311 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Prop)))
private theorem fact313 : TopologyByExample.DSpace (sp59) :=
  propLogic22 _ _ _ Shared03.fact157 fact312 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact314 : TopologyByExample.WellFilteredSpace (sp59) :=
  have _h812 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h813 : Nonempty Prop := inferInstance
  propLogic119 _ _ _ _ _ Shared03.fact167 fact299 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact315 : TopologyByExample.SoberSpace (sp59) :=
  propLogic22 _ _ _ Shared03.fact152 fact310 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact316 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h818 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h819 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared03.fact134 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact317 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h822 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h823 : Nonempty Prop := inferInstance
  propLogic73 _ _ _ _ _ Shared03.fact162 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact318 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h826 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h827 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared03.fact139 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact319 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h830 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h831 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared03.fact138 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact320 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  have _h834 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h835 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared03.fact153 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact321 : ¬(CompactSpace (sp59)) :=
  have _h838 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h839 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared03.fact146 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact322 : ¬(LocallyCompactSpace (sp59)) :=
  have _h842 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h843 : Nonempty Prop := inferInstance
  propLogic75 _ _ _ Shared03.fact150 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact323 : ¬(PrespectralSpace (sp59)) :=
  have _h846 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h847 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared03.fact151 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact324 : TopologyByExample.CoherentSpace (sp59) :=
  have _h850 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h851 : Nonempty Prop := inferInstance
  propLogic120 _ _ _ _ _ Shared03.fact143 fact299 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact325 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h854 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h855 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared03.fact161 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact326 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h858 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h859 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared03.fact168 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact327 : ¬(Finite (sp59)) :=
  have _h862 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h863 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared03.fact159 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact328 : ¬(Countable (sp59)) :=
  have _h866 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h867 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared03.fact156 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact329 : ¬(FirstCountableTopology (sp59)) :=
  have _h870 : Nonempty Prop := inferInstance
  propLogic48 _ _ Shared03.fact160 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact330 : ¬(SecondCountableTopology (sp59)) :=
  have _h873 : Nonempty Prop := inferInstance
  propLogic48 _ _ Shared03.fact163 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact331 : ¬(BaireSpace (sp59)) :=
  have _h876 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h877 : Nonempty Prop := inferInstance
  propLogic104 _ _ _ _ _ _ _ Shared03.fact141 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact332 : T0Space (sp59) :=
  propLogic22 _ _ _ Shared03.fact164 fact298 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact333 : PrespectralSpace (sp45) :=
  propLogic1 _ _ _ Shared02.fact166 Shared03.fact253 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact334 : TopologicalSpace.NoetherianSpace (sp45) :=
  propLogic1 _ _ _ Shared02.fact163 Shared03.fact250 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact335 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic4 _ _ fact334 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp45)))
private theorem fact336 : PrespectralSpace (sp58) :=
  propLogic1 _ _ _ Shared01.fact98 Shared03.fact253 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact337 : TopologicalSpace.NoetherianSpace (sp58) :=
  propLogic1 _ _ _ Shared01.fact95 Shared03.fact250 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact338 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic4 _ _ fact337 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp58)))
private theorem fact339 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic46 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact340 : ¬(T1Space (sp16)) :=
  propLogic46 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact341 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic46 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact342 : ¬(T2Space (sp16)) :=
  propLogic46 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact343 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Tangora := TopologyByExample.Tangora.totallyPathDisconnectedSpace
private theorem fact344 : T1Space TopologyByExample.Tangora :=
  propLogic4 _ _ fact343 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.Tangora)))
private theorem fact345 : TopologyByExample.DSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact344 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact346 : TopologyByExample.DSpace (sp43) :=
  propLogic22 _ _ _ fact345 Shared03.fact28 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact347 : TopologyByExample.DSpace (sp16) :=
  propLogic57 _ _ _ Shared03.fact175 fact346 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact348 : TopologyByExample.SubmetrizableSpace TopologyByExample.Tangora := TopologyByExample.Tangora.submetrizableSpace
private theorem fact349 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact348 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Tangora)))
private theorem fact350 : T25Space TopologyByExample.Tangora :=
  propLogic0 _ _ fact349 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Tangora)))
private theorem fact351 : T2Space TopologyByExample.Tangora :=
  propLogic4 _ _ fact350 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Tangora)))
private theorem fact352 : TopologyByExample.SoberSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact351 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Tangora)))
private theorem fact353 : TopologyByExample.SoberSpace (sp43) :=
  propLogic22 _ _ _ fact352 Shared03.fact21 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact354 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic0 _ _ fact353 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp43)))
private theorem fact355 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic57 _ _ _ Shared03.fact177 fact354 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact356 : TopologyByExample.SoberSpace (sp16) :=
  propLogic57 _ _ _ Shared03.fact176 fact353 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact357 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic46 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact358 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  have _h929 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h930 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic42 _ _ _ _ _ Shared03.fact34 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact359 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic44 _ _ _ fact358 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact360 : ¬(TopologyByExample.BSpace (sp43)) :=
  have _h935 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h936 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact18 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact361 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic44 _ _ _ fact360 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact362 : ¬(TopologyByExample.CSpace (sp43)) :=
  have _h941 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h942 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact17 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact363 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic44 _ _ _ fact362 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact364 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_semiregularSpace
private theorem fact365 : ¬(RegularSpace TopologyByExample.Tangora) :=
  propLogic5 _ _ fact364 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.Tangora)))
private theorem fact366 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic8 _ _ _ fact351 fact365 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact367 : ¬(LocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic5 _ _ fact366 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact368 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora) :=
  propLogic6 _ _ _ fact352 fact367 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact369 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  have _h955 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h956 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact368 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact370 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic44 _ _ _ fact369 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact371 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_pseudocompactSpace
private theorem fact372 : ¬(CountablyCompactSpace TopologyByExample.Tangora) :=
  propLogic5 _ _ fact371 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.Tangora)))
private theorem fact373 : ¬(CompactSpace TopologyByExample.Tangora) :=
  propLogic5 _ _ fact372 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Tangora)))
private theorem fact374 : ¬(CompactSpace (sp43)) :=
  have _h965 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h966 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact373 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact375 : ¬(CompactSpace (sp16)) :=
  propLogic44 _ _ _ fact374 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact376 : ¬(LocallyCompactSpace (sp43)) :=
  have _h971 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h972 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic75 _ _ _ fact367 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact377 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic44 _ _ _ fact376 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact378 : TopologyByExample.KCSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact351 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Tangora)))
private theorem fact379 : ¬(CompletelyRegularSpace TopologyByExample.Tangora) :=
  propLogic5 _ _ fact365 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact380 : ¬(ZeroDimensionalSpace TopologyByExample.Tangora) :=
  propLogic10 _ _ fact379 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Tangora)))
private theorem fact381 : ¬(PrespectralSpace TopologyByExample.Tangora) :=
  propLogic24 _ _ _ fact378 fact380 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact382 : ¬(PrespectralSpace (sp43)) :=
  have _h985 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h986 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact381 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact383 : ¬(PrespectralSpace (sp16)) :=
  propLogic44 _ _ _ fact382 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact384 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have _h991 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h992 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic76 _ _ _ _ _ Shared03.fact24 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact385 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic44 _ _ _ fact384 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact386 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have _h997 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h998 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact33 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact387 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic44 _ _ _ fact386 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact388 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic46 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact389 : ¬(Finite (sp16)) :=
  propLogic46 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact390 : ¬(Countable (sp43)) :=
  have _h1007 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1008 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact27 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact391 : ¬(Countable (sp16)) :=
  propLogic44 _ _ _ fact390 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact392 : FirstCountableTopology TopologyByExample.Tangora := inferInstance
private theorem fact393 : FirstCountableTopology (sp43) :=
  propLogic22 _ _ _ fact392 Shared03.fact31 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact394 : FirstCountableTopology (sp16) :=
  propLogic57 _ _ _ Shared03.fact187 fact393 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact395 : ∃ s : Set TopologyByExample.Tangora, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.Tangora.exists_closed_discrete_continuum_le
private theorem fact396 : ¬(∀ s : Set TopologyByExample.Tangora, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic33 _ _ fact395 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact397 : ¬(LindelofSpace TopologyByExample.Tangora) :=
  propLogic10 _ _ fact396 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Tangora)))
private theorem fact398 : ¬(SecondCountableTopology TopologyByExample.Tangora) :=
  propLogic10 _ _ fact397 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Tangora)))
private theorem fact399 : ¬(SecondCountableTopology (sp43)) :=
  have _h1023 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ fact398 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact400 : ¬(SecondCountableTopology (sp16)) :=
  propLogic44 _ _ _ fact399 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact401 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Tangora)) := TopologyByExample.Tangora.not_secondCategory
private theorem fact402 : ¬(BaireSpace TopologyByExample.Tangora) :=
  have _h1029 : Nonempty TopologyByExample.Tangora := inferInstance
  propLogic5 _ _ fact401 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Tangora)))
private theorem fact403 : ¬(BaireSpace (sp43)) :=
  have _h1031 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1032 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic104 _ _ _ _ _ _ _ fact402 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact404 : ¬(BaireSpace (sp16)) :=
  propLogic44 _ _ _ fact403 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact405 : T0Space TopologyByExample.Tangora :=
  propLogic4 _ _ fact344 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Tangora)))
private theorem fact406 : T0Space (sp43) :=
  propLogic22 _ _ _ fact405 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact407 : T0Space (sp16) :=
  propLogic57 _ _ _ Shared03.fact169 fact406 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact408 : TopologyByExample.TDSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact344 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact409 : TopologyByExample.TDSpace (sp36) :=
  propLogic22 _ _ _ fact408 Shared02.fact201 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact410 : ¬(T1Space (sp36)) :=
  have _h1046 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1047 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact202 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact411 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h1050 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1051 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic50 _ _ _ Shared02.fact196 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact412 : ¬(T2Space (sp36)) :=
  have _h1054 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1055 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact203 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact413 : TopologyByExample.DSpace (sp36) :=
  propLogic22 _ _ _ fact345 Shared02.fact193 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact414 : TopologyByExample.SoberSpace (sp36) :=
  propLogic22 _ _ _ fact352 Shared02.fact199 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact415 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic0 _ _ fact414 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp36)))
private theorem fact416 : ¬(LocallyConnectedSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_locallyConnectedSpace
private theorem fact417 : ¬(LocallyPathConnectedSpace TopologyByExample.Tangora) :=
  propLogic10 _ _ fact416 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Tangora)))
private theorem fact418 : ¬(AlexandrovDiscrete TopologyByExample.Tangora) :=
  propLogic5 _ _ fact417 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Tangora)))
private theorem fact419 : ¬(AlexandrovDiscrete (sp36)) :=
  have _h1068 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1069 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ _ fact418 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact420 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora) :=
  propLogic12 _ _ _ fact408 fact418 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact421 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  have _h1074 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1075 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic73 _ _ _ _ _ fact420 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact422 : ¬(TopologyByExample.CSpace TopologyByExample.Tangora) :=
  propLogic12 _ _ _ fact408 fact418 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact423 : ¬(TopologyByExample.BSpace TopologyByExample.Tangora) :=
  propLogic5 _ _ fact422 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact424 : ¬(TopologyByExample.BSpace (sp36)) :=
  have _h1082 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1083 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ _ fact423 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact425 : ¬(TopologyByExample.CSpace (sp36)) :=
  have _h1086 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1087 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ _ fact422 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact426 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  have _h1090 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1091 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ _ fact368 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact427 : ¬(CompactSpace (sp36)) :=
  have _h1094 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1095 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ _ fact373 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact428 : ¬(LocallyCompactSpace (sp36)) :=
  have _h1098 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1099 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic75 _ _ _ fact367 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact429 : ¬(PrespectralSpace (sp36)) :=
  have _h1102 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1103 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ _ fact381 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact430 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  have _h1106 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1107 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic76 _ _ _ _ _ Shared02.fact187 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact431 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  have _h1110 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1111 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact197 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact432 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h1114 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1115 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact206 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact433 : ¬(Finite (sp36)) :=
  have _h1118 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1119 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact194 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact434 : Cardinal.mk TopologyByExample.Tangora = Cardinal.continuum := TopologyByExample.Tangora.cardinality
private theorem fact435 : ¬(Cardinal.mk TopologyByExample.Tangora < Cardinal.continuum) :=
  propLogic33 _ _ fact434 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact436 : ¬(Countable TopologyByExample.Tangora) :=
  propLogic10 _ _ fact435 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Tangora)))
private theorem fact437 : ¬(Countable (sp36)) :=
  have _h1126 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1127 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ _ fact436 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact438 : FirstCountableTopology (sp36) :=
  propLogic22 _ _ _ fact392 Shared02.fact195 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact439 : ¬(SecondCountableTopology (sp36)) :=
  have _h1132 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic48 _ _ fact398 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact440 : ¬(BaireSpace (sp36)) :=
  have _h1135 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1136 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic104 _ _ _ _ _ _ _ fact402 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact441 : T0Space (sp36) :=
  propLogic22 _ _ _ fact405 Shared02.fact200 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact442 : TopologyByExample.TDSpace (sp43) :=
  propLogic22 _ _ _ fact408 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact443 : T1Space (sp43) :=
  propLogic22 _ _ _ fact344 Shared03.fact13 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact444 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h1145 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1146 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic50 _ _ _ Shared03.fact32 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact445 : ¬(T2Space (sp43)) :=
  have _h1149 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1150 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact37 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact446 : ¬(AlexandrovDiscrete (sp43)) :=
  have _h1153 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1154 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact16 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact447 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h1157 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1158 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact14 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact448 : ¬(Finite (sp43)) :=
  have _h1161 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1162 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact29 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact449 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic43 _ _ fact339 («conditional_rule.open-extension-t-d» (X := (sp16)))
private theorem fact450 : ¬(T1Space (sp2)) :=
  have h1168 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1168
  have _h1167 : Nonempty (sp16) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp16)))
private theorem fact451 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have h1172 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1172
  have _h1171 : Nonempty (sp16) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp16)))
private theorem fact452 : ¬(T2Space (sp2)) :=
  have h1176 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1176
  have _h1175 : Nonempty (sp16) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp16)))
private theorem fact453 : TopologyByExample.DSpace (sp2) :=
  propLogic40 _ _ fact347 («conditional_rule.open-extension-d-space» (X := (sp16)))
private theorem fact454 : TopologyByExample.WellFilteredSpace (sp2) :=
  propLogic40 _ _ fact355 («conditional_rule.open-extension-well-filtered» (X := (sp16)))
private theorem fact455 : TopologyByExample.SoberSpace (sp2) :=
  propLogic40 _ _ fact356 («conditional_rule.open-extension-sober» (X := (sp16)))
private theorem fact456 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic43 _ _ fact357 («conditional_rule.open-extension-alexandrov» (X := (sp16)))
private theorem fact457 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic43 _ _ fact359 («conditional_rule.open-extension-scott» (X := (sp16)))
private theorem fact458 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic43 _ _ fact361 («conditional_rule.open-extension-b-space» (X := (sp16)))
private theorem fact459 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic43 _ _ fact363 («conditional_rule.open-extension-c-space» (X := (sp16)))
private theorem fact460 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic43 _ _ fact370 («conditional_rule.open-extension-core-compact» (X := (sp16)))
private theorem fact461 : CompactSpace (sp2) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp16)))
private theorem fact462 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic43 _ _ fact377 («conditional_rule.open-extension-locally-compact» (X := (sp16)))
private theorem fact463 : ¬(PrespectralSpace (sp2)) :=
  propLogic43 _ _ fact383 («conditional_rule.open-extension-compact-open-basis» (X := (sp16)))
private theorem fact464 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic43 _ _ fact385 («conditional_rule.open-extension-coherent» (X := (sp16)))
private theorem fact465 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic43 _ _ fact387 («conditional_rule.open-extension-noetherian» (X := (sp16)))
private theorem fact466 : ¬(ZeroDimensionalSpace (sp2)) :=
  have h1206 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1206
  have _h1205 : Nonempty (sp16) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact467 : ¬(Finite (sp2)) :=
  propLogic43 _ _ fact389 («conditional_rule.open-extension-finite» (X := (sp16)))
private theorem fact468 : ¬(Countable (sp2)) :=
  propLogic43 _ _ fact391 («conditional_rule.open-extension-countable» (X := (sp16)))
private theorem fact469 : FirstCountableTopology (sp2) :=
  propLogic40 _ _ fact394 («conditional_rule.open-extension-first-countable» (X := (sp16)))
private theorem fact470 : ¬(SecondCountableTopology (sp2)) :=
  propLogic43 _ _ fact400 («conditional_rule.open-extension-second-countable» (X := (sp16)))
private theorem fact471 : ¬(BaireSpace (sp2)) :=
  propLogic43 _ _ fact404 («conditional_rule.open-extension-baire» (X := (sp16)))
private theorem fact472 : T0Space (sp2) :=
  propLogic40 _ _ fact407 («conditional_rule.open-extension-t0» (X := (sp16)))
private theorem fact473 : TopologyByExample.TDSpace (sp20) :=
  propLogic40 _ _ fact442 («conditional_rule.open-extension-t-d» (X := (sp43)))
private theorem fact474 : ¬(T1Space (sp20)) :=
  have h1224 : Nonempty TopologyByExample.Tangora := inferInstance
  let : Nonempty TopologyByExample.Tangora := h1224
  have h1225 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1225
  have _h1223 : Nonempty (sp43) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact475 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have h1229 : Nonempty TopologyByExample.Tangora := inferInstance
  let : Nonempty TopologyByExample.Tangora := h1229
  have h1230 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1230
  have _h1228 : Nonempty (sp43) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact476 : ¬(T2Space (sp20)) :=
  have h1234 : Nonempty TopologyByExample.Tangora := inferInstance
  let : Nonempty TopologyByExample.Tangora := h1234
  have h1235 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1235
  have _h1233 : Nonempty (sp43) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact477 : TopologyByExample.DSpace (sp20) :=
  propLogic40 _ _ fact346 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact478 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic40 _ _ fact354 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact479 : TopologyByExample.SoberSpace (sp20) :=
  propLogic40 _ _ fact353 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact480 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic43 _ _ fact446 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact481 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic43 _ _ fact358 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact482 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic43 _ _ fact360 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact483 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic43 _ _ fact362 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact484 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic43 _ _ fact369 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact485 : CompactSpace (sp20) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact486 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic43 _ _ fact376 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact487 : ¬(PrespectralSpace (sp20)) :=
  propLogic43 _ _ fact382 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact488 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic43 _ _ fact384 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact489 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic43 _ _ fact386 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact490 : ¬(ZeroDimensionalSpace (sp20)) :=
  have h1265 : Nonempty TopologyByExample.Tangora := inferInstance
  let : Nonempty TopologyByExample.Tangora := h1265
  have h1266 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1266
  have _h1264 : Nonempty (sp43) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact491 : ¬(Finite (sp20)) :=
  propLogic43 _ _ fact448 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact492 : ¬(Countable (sp20)) :=
  propLogic43 _ _ fact390 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact493 : FirstCountableTopology (sp20) :=
  propLogic40 _ _ fact393 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact494 : ¬(SecondCountableTopology (sp20)) :=
  propLogic43 _ _ fact399 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact495 : ¬(BaireSpace (sp20)) :=
  propLogic43 _ _ fact403 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact496 : T0Space (sp20) :=
  propLogic40 _ _ fact406 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact497 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic52 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact498 : ¬(T1Space (sp49)) :=
  propLogic52 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact499 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic52 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact500 : ¬(T2Space (sp49)) :=
  propLogic52 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact501 : TopologyByExample.DSpace (sp49) :=
  propLogic61 _ _ _ Shared03.fact175 fact345 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact502 : TopologyByExample.WellFilteredSpace TopologyByExample.Tangora :=
  propLogic0 _ _ fact378 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact503 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic61 _ _ _ Shared03.fact177 fact502 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact504 : TopologyByExample.SoberSpace (sp49) :=
  propLogic61 _ _ _ Shared03.fact176 fact352 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact505 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic52 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact506 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic54 _ _ _ fact420 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact507 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic54 _ _ _ fact423 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact508 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic54 _ _ _ fact422 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact509 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic54 _ _ _ fact368 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact510 : ¬(CompactSpace (sp49)) :=
  propLogic54 _ _ _ fact373 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact511 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic54 _ _ _ fact367 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact512 : ¬(PrespectralSpace (sp49)) :=
  propLogic54 _ _ _ fact381 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact513 : TopologyByExample.CoherentSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact378 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact514 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic61 _ _ _ Shared03.fact180 fact513 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact515 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora) :=
  propLogic10 _ _ fact373 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Tangora)))
private theorem fact516 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic54 _ _ _ fact515 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact517 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic52 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact518 : ¬(Finite (sp49)) :=
  propLogic52 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact519 : ¬(Countable (sp49)) :=
  propLogic54 _ _ _ fact436 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact520 : FirstCountableTopology (sp49) :=
  propLogic61 _ _ _ Shared03.fact187 fact392 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact521 : ¬(SecondCountableTopology (sp49)) :=
  propLogic54 _ _ _ fact398 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact522 : ¬(BaireSpace (sp49)) :=
  propLogic54 _ _ _ fact402 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact523 : T0Space (sp49) :=
  propLogic61 _ _ _ Shared03.fact169 fact405 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact524 : TopologyByExample.TDSpace (sp62) :=
  propLogic22 _ _ _ fact408 fact301 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact525 : ¬(T1Space (sp62)) :=
  have _h1337 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1338 : Nonempty Prop := inferInstance
  propLogic44 _ _ _ fact303 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact526 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1341 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1342 : Nonempty Prop := inferInstance
  propLogic50 _ _ _ fact306 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact527 : ¬(T2Space (sp62)) :=
  have _h1345 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1346 : Nonempty Prop := inferInstance
  propLogic44 _ _ _ fact308 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact528 : TopologyByExample.DSpace (sp62) :=
  propLogic22 _ _ _ fact345 fact312 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact529 : TopologyByExample.WellFilteredSpace (sp62) :=
  have _h1351 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1352 : Nonempty Prop := inferInstance
  propLogic119 _ _ _ _ _ fact502 fact299 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact530 : TopologyByExample.SoberSpace (sp62) :=
  propLogic22 _ _ _ fact352 fact310 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact531 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h1357 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1358 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ fact418 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact532 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h1361 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1362 : Nonempty Prop := inferInstance
  propLogic73 _ _ _ _ _ fact420 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact533 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h1365 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1366 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ fact423 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact534 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h1369 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1370 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ fact422 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact535 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  have _h1373 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1374 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ fact368 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact536 : ¬(CompactSpace (sp62)) :=
  have _h1377 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1378 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ fact373 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact537 : ¬(LocallyCompactSpace (sp62)) :=
  have _h1381 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1382 : Nonempty Prop := inferInstance
  propLogic75 _ _ _ fact367 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact538 : ¬(PrespectralSpace (sp62)) :=
  have _h1385 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1386 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ fact381 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact539 : TopologyByExample.CoherentSpace (sp62) :=
  have _h1389 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1390 : Nonempty Prop := inferInstance
  propLogic120 _ _ _ _ _ fact513 fact299 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact540 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h1393 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1394 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ fact515 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact541 : ¬(TotallySeparatedSpace Prop) :=
  propLogic10 _ _ fact308 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact542 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic19 _ _ _ fact298 fact541 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
private theorem fact543 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h1401 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1402 : Nonempty Prop := inferInstance
  propLogic44 _ _ _ fact542 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact544 : PreconnectedSpace TopologyByExample.Tangora := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := by
  have h1407 : (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) → (PreconnectedSpace TopologyByExample.Tangora) → (LocallyConnectedSpace TopologyByExample.Tangora) := by
    clear * - 
    let X : Type _ := TopologyByExample.Tangora
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.Tangora := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.Tangora)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.Tangora)
  have h1406 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := propLogic2 (PreconnectedSpace TopologyByExample.Tangora) (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.Tangora) fact544 fact416 h1407
  exact h1406
private theorem fact546 : ¬(Finite TopologyByExample.Tangora) :=
  propLogic7 _ _ _ fact344 fact545 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.Tangora)))
private theorem fact547 : ¬(Finite (sp62)) :=
  have _h1409 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1410 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ fact546 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact548 : ¬(Countable (sp62)) :=
  have _h1413 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1414 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ fact436 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact549 : SecondCountableTopology Prop :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact550 : FirstCountableTopology Prop :=
  propLogic4 _ _ fact549 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
private theorem fact551 : FirstCountableTopology (sp62) :=
  propLogic22 _ _ _ fact392 fact550 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact552 : ¬(SecondCountableTopology (sp62)) :=
  have _h1423 : Nonempty Prop := inferInstance
  propLogic48 _ _ fact398 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact553 : ¬(BaireSpace (sp62)) :=
  have _h1426 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1427 : Nonempty Prop := inferInstance
  propLogic104 _ _ _ _ _ _ _ fact402 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact554 : T0Space (sp62) :=
  propLogic22 _ _ _ fact405 fact298 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact555 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic70 _ _ Shared01.fact257 («conditional_rule.open-extension-t-d» (X := (ℚ)))
private theorem fact556 : TopologyByExample.TDSpace (sp33) :=
  propLogic61 _ _ _ Shared00.fact45 fact555 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact557 : ¬(T1Space (sp33)) :=
  propLogic52 _ _ _ Shared00.fact46 («conditional_rule.sum-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact558 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic52 _ _ _ Shared00.fact43 («conditional_rule.sum-kc-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact559 : ¬(T2Space (sp33)) :=
  propLogic52 _ _ _ Shared00.fact47 («conditional_rule.sum-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact560 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic52 _ _ _ Shared00.fact37 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact561 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic52 _ _ _ Shared00.fact42 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact562 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic52 _ _ _ Shared00.fact44 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact563 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ℚ)) :=
  propLogic69 _ _ Shared01.fact231 («conditional_rule.open-extension-alexandrov» (X := (ℚ)))
private theorem fact564 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic54 _ _ _ fact563 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact565 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic52 _ _ _ Shared00.fact39 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact566 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic69 _ _ Shared01.fact233 («conditional_rule.open-extension-b-space» (X := (ℚ)))
private theorem fact567 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic54 _ _ _ fact566 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact568 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic69 _ _ Shared01.fact232 («conditional_rule.open-extension-c-space» (X := (ℚ)))
private theorem fact569 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic54 _ _ _ fact568 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact570 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic69 _ _ Shared01.fact251 («conditional_rule.open-extension-core-compact» (X := (ℚ)))
private theorem fact571 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic54 _ _ _ fact570 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact572 : CompactSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact573 : CompactSpace (sp33) :=
  propLogic61 _ _ _ Shared00.fact25 fact572 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact574 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic69 _ _ Shared01.fact230 («conditional_rule.open-extension-locally-compact» (X := (ℚ)))
private theorem fact575 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic54 _ _ _ fact574 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact576 : ¬(PrespectralSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic69 _ _ Shared01.fact244 («conditional_rule.open-extension-compact-open-basis» (X := (ℚ)))
private theorem fact577 : ¬(PrespectralSpace (sp33)) :=
  propLogic54 _ _ _ fact576 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact578 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic70 _ _ Shared01.fact242 («conditional_rule.open-extension-coherent» (X := (ℚ)))
private theorem fact579 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic61 _ _ _ Shared00.fact24 fact578 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact580 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic69 _ _ Shared01.fact256 («conditional_rule.open-extension-noetherian» (X := (ℚ)))
private theorem fact581 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic54 _ _ _ fact580 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact582 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic52 _ _ _ Shared00.fact48 («conditional_rule.sum-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact583 : ¬(Finite (sp33)) :=
  propLogic52 _ _ _ Shared00.fact40 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact584 : ¬(Countable (sp33)) :=
  propLogic52 _ _ _ Shared00.fact36 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact585 : FirstCountableTopology (TopologyByExample.OpenExtension ℚ) :=
  propLogic70 _ _ Shared01.fact255 («conditional_rule.open-extension-first-countable» (X := (ℚ)))
private theorem fact586 : FirstCountableTopology (sp33) :=
  propLogic61 _ _ _ Shared00.fact41 fact585 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact587 : ¬(SecondCountableTopology (sp33)) :=
  propLogic52 _ _ _ Shared00.fact31 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact588 : ¬(BaireSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic69 _ _ Shared01.fact240 («conditional_rule.open-extension-baire» (X := (ℚ)))
private theorem fact589 : ¬(BaireSpace (sp33)) :=
  propLogic54 _ _ _ fact588 («conditional_rule.sum-baire» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact590 : T0Space (TopologyByExample.OpenExtension ℚ) :=
  propLogic70 _ _ Shared01.fact260 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact591 : T0Space (sp33) :=
  propLogic61 _ _ _ Shared00.fact38 fact590 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact592 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic43 _ _ fact497 («conditional_rule.open-extension-t-d» (X := (sp49)))
private theorem fact593 : ¬(T1Space (sp27)) :=
  have h1509 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1509
  have _h1508 : Nonempty (sp49) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact594 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have h1513 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1513
  have _h1512 : Nonempty (sp49) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact595 : ¬(T2Space (sp27)) :=
  have h1517 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1517
  have _h1516 : Nonempty (sp49) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact596 : TopologyByExample.DSpace (sp27) :=
  propLogic40 _ _ fact501 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact597 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic40 _ _ fact503 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact598 : TopologyByExample.SoberSpace (sp27) :=
  propLogic40 _ _ fact504 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact599 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic43 _ _ fact505 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact600 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic43 _ _ fact506 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact601 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic43 _ _ fact507 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact602 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic43 _ _ fact508 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact603 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic43 _ _ fact509 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact604 : CompactSpace (sp27) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact605 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic43 _ _ fact511 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact606 : ¬(PrespectralSpace (sp27)) :=
  propLogic43 _ _ fact512 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact607 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic40 _ _ fact514 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact608 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic43 _ _ fact516 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact609 : ¬(ZeroDimensionalSpace (sp27)) :=
  have h1547 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1547
  have _h1546 : Nonempty (sp49) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact610 : ¬(Finite (sp27)) :=
  propLogic43 _ _ fact518 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact611 : ¬(Countable (sp27)) :=
  propLogic43 _ _ fact519 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact612 : FirstCountableTopology (sp27) :=
  propLogic40 _ _ fact520 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact613 : ¬(SecondCountableTopology (sp27)) :=
  propLogic43 _ _ fact521 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact614 : ¬(BaireSpace (sp27)) :=
  propLogic43 _ _ fact522 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact615 : T0Space (sp27) :=
  propLogic40 _ _ fact523 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact616 : TopologyByExample.TDSpace (sp56) :=
  propLogic70 _ _ fact408 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact617 : ¬(T1Space (sp56)) :=
  have _h1564 : Nonempty TopologyByExample.Tangora := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Tangora)))
private theorem fact618 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h1567 : Nonempty TopologyByExample.Tangora := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Tangora)))
private theorem fact619 : ¬(T2Space (sp56)) :=
  have _h1570 : Nonempty TopologyByExample.Tangora := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Tangora)))
private theorem fact620 : TopologyByExample.DSpace (sp56) :=
  propLogic70 _ _ fact345 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact621 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic70 _ _ fact502 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact622 : TopologyByExample.SoberSpace (sp56) :=
  propLogic70 _ _ fact352 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Tangora)))
private theorem fact623 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic69 _ _ fact418 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact624 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic69 _ _ fact420 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Tangora)))
private theorem fact625 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic69 _ _ fact423 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Tangora)))
private theorem fact626 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic69 _ _ fact422 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact627 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic69 _ _ fact368 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Tangora)))
private theorem fact628 : CompactSpace (sp56) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Tangora)))
private theorem fact629 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic69 _ _ fact367 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact630 : ¬(PrespectralSpace (sp56)) :=
  propLogic69 _ _ fact381 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Tangora)))
private theorem fact631 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic70 _ _ fact513 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact632 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic69 _ _ fact515 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Tangora)))
private theorem fact633 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h1599 : Nonempty TopologyByExample.Tangora := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact634 : ¬(Finite (sp56)) :=
  propLogic69 _ _ fact546 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Tangora)))
private theorem fact635 : ¬(Countable (sp56)) :=
  propLogic69 _ _ fact436 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Tangora)))
private theorem fact636 : FirstCountableTopology (sp56) :=
  propLogic70 _ _ fact392 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Tangora)))
private theorem fact637 : ¬(SecondCountableTopology (sp56)) :=
  propLogic69 _ _ fact398 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Tangora)))
private theorem fact638 : ¬(BaireSpace (sp56)) :=
  propLogic69 _ _ fact402 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Tangora)))
private theorem fact639 : T0Space (sp56) :=
  propLogic70 _ _ fact405 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Tangora)))
private theorem fact640 : TopologyByExample.TDSpace (sp51) :=
  propLogic22 _ _ _ Shared03.fact276 Shared02.fact179 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact641 : TopologyByExample.TDSpace (sp40) :=
  propLogic58 _ _ _ Shared01.fact257 fact640 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp51)))
private theorem fact642 : ¬(T1Space (sp51)) :=
  have _h1619 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1620 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact180 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact643 : ¬(T1Space (sp40)) :=
  propLogic59 _ _ _ fact642 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp51)))
private theorem fact644 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1625 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1626 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic50 _ _ _ Shared02.fact173 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact645 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic59 _ _ _ fact644 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact646 : ¬(T2Space (sp51)) :=
  have _h1631 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1632 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact181 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact647 : ¬(T2Space (sp40)) :=
  propLogic59 _ _ _ fact646 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp51)))
private theorem fact648 : ¬(TopologyByExample.DSpace (sp51)) :=
  have _h1637 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1638 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact170 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact649 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic59 _ _ _ fact648 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact650 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  have _h1643 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1644 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic42 _ _ _ _ _ Shared02.fact177 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact651 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic59 _ _ _ fact650 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp51)))
private theorem fact652 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  have _h1649 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1650 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact178 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact653 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic59 _ _ _ fact652 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp51)))
private theorem fact654 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h1655 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1656 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact272 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact655 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic59 _ _ _ fact654 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp51)))
private theorem fact656 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h1661 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1662 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic73 _ _ _ _ _ Shared03.fact291 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact657 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic59 _ _ _ fact656 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp51)))
private theorem fact658 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h1667 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1668 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact271 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact659 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic59 _ _ _ fact658 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact660 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h1673 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1674 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact277 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact661 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic59 _ _ _ fact660 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact662 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic60 _ _ _ Shared01.fact251 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact663 : ¬(CompactSpace (sp40)) :=
  propLogic60 _ _ _ Shared01.fact243 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact664 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic60 _ _ _ Shared01.fact230 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact665 : ¬(PrespectralSpace (sp51)) :=
  have _h1685 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1686 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact270 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact666 : ¬(PrespectralSpace (sp40)) :=
  propLogic59 _ _ _ fact665 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp51)))
private theorem fact667 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h1691 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1692 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic47 _ _ _ _ _ Shared03.fact278 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact668 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic59 _ _ _ fact667 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp51)))
private theorem fact669 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1697 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1698 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact290 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact670 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic59 _ _ _ fact669 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp51)))
private theorem fact671 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1703 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1704 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact183 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact672 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic59 _ _ _ fact671 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp51)))
private theorem fact673 : ¬(Finite (sp51)) :=
  have _h1709 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1710 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared02.fact171 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact674 : ¬(Finite (sp40)) :=
  propLogic59 _ _ _ fact673 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp51)))
private theorem fact675 : ¬(Countable (sp51)) :=
  have _h1715 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1716 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact285 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact676 : ¬(Countable (sp40)) :=
  propLogic59 _ _ _ fact675 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact677 : FirstCountableTopology (sp51) :=
  propLogic22 _ _ _ Shared03.fact288 Shared02.fact172 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact678 : FirstCountableTopology (sp40) :=
  propLogic58 _ _ _ Shared01.fact255 fact677 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact679 : SecondCountableTopology (sp51) :=
  propLogic22 _ _ _ Shared03.fact287 Shared02.fact175 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact680 : SecondCountableTopology (sp40) :=
  propLogic58 _ _ _ Shared01.fact259 fact679 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact681 : ¬(BaireSpace (sp51)) :=
  have _h1729 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1730 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic49 _ _ _ _ _ _ _ Shared02.fact161 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact682 : ¬(BaireSpace (sp40)) :=
  propLogic59 _ _ _ fact681 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp51)))
private theorem fact683 : T0Space (sp51) :=
  propLogic22 _ _ _ Shared03.fact293 Shared02.fact176 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact684 : T0Space (sp40) :=
  propLogic58 _ _ _ Shared01.fact260 fact683 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp51)))
private theorem fact685 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1740 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1740
  have _h1739 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1740
    exact (inferInstance))
  have _h1741 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact170 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact686 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic44 _ _ _ fact685 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact687 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1747 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1747
  have _h1746 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1747
    exact (inferInstance))
  have _h1748 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact190 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact688 : ¬(T1Space (sp25)) :=
  propLogic44 _ _ _ fact687 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact689 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1754 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1754
  have _h1753 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1754
    exact (inferInstance))
  have _h1755 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared01.fact113 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact690 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic44 _ _ _ fact689 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact691 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1761 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1761
  have _h1760 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1761
    exact (inferInstance))
  have _h1762 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact117 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact692 : ¬(T2Space (sp25)) :=
  propLogic44 _ _ _ fact691 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact693 : TopologyByExample.DSpace (sp63) :=
  propLogic1 _ _ _ Shared03.fact286 Shared01.fact253 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact694 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact86 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact695 : TopologyByExample.DSpace (sp25) :=
  propLogic57 _ _ _ fact693 fact694 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact696 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1774 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1774
  have _h1773 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1774
    exact (inferInstance))
  have _h1775 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared01.fact87 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact697 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic44 _ _ _ fact696 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact698 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1781 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1781
  have _h1780 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1781
    exact (inferInstance))
  have _h1782 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact88 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact699 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic44 _ _ _ fact698 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact700 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1788 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1788
  have _h1787 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1788
    exact (inferInstance))
  have _h1789 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact84 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact701 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic44 _ _ _ fact700 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact702 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1795 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1795
  have _h1794 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1795
    exact (inferInstance))
  have _h1796 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared01.fact115 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact703 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic44 _ _ _ fact702 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact704 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1802 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1802
  have _h1801 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1802
    exact (inferInstance))
  have _h1803 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact90 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact705 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic44 _ _ _ fact704 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact706 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1809 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1809
  have _h1808 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1809
    exact (inferInstance))
  have _h1810 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact89 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact707 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic44 _ _ _ fact706 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact708 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  have _h1815 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1816 : Nonempty ℚ := inferInstance
  propLogic54 _ _ _ Shared01.fact251 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact709 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic46 _ _ _ fact708 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact710 : ¬(CompactSpace (sp63)) :=
  have _h1821 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1822 : Nonempty ℚ := inferInstance
  propLogic54 _ _ _ Shared01.fact243 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact711 : ¬(CompactSpace (sp25)) :=
  propLogic46 _ _ _ fact710 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact712 : ¬(LocallyCompactSpace (sp63)) :=
  have _h1827 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1828 : Nonempty ℚ := inferInstance
  propLogic63 _ _ _ Shared01.fact230 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact713 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic46 _ _ _ fact712 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact714 : ¬(PrespectralSpace (sp63)) :=
  have _h1833 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1834 : Nonempty ℚ := inferInstance
  propLogic54 _ _ _ Shared01.fact244 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact715 : ¬(PrespectralSpace (sp25)) :=
  propLogic46 _ _ _ fact714 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact716 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h1839 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1840 : Nonempty ℚ := inferInstance
  propLogic64 _ _ _ _ _ Shared03.fact278 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact717 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic46 _ _ _ fact716 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact718 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h1845 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1846 : Nonempty ℚ := inferInstance
  propLogic54 _ _ _ Shared01.fact256 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact719 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic46 _ _ _ fact718 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact720 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1852 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1852
  have _h1851 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1852
    exact (inferInstance))
  have _h1853 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact119 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact721 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic44 _ _ _ fact720 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact722 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1859 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1859
  have _h1858 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1859
    exact (inferInstance))
  have _h1860 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact110 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact723 : ¬(Finite (sp25)) :=
  propLogic44 _ _ _ fact722 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact724 : ¬(Countable (sp63)) :=
  have _h1865 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1866 : Nonempty ℚ := inferInstance
  propLogic52 _ _ _ Shared03.fact285 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact725 : ¬(Countable (sp25)) :=
  propLogic46 _ _ _ fact724 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact726 : FirstCountableTopology (sp63) :=
  propLogic1 _ _ _ Shared03.fact288 Shared01.fact255 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact727 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact112 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact728 : FirstCountableTopology (sp25) :=
  propLogic57 _ _ _ fact726 fact727 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact729 : SecondCountableTopology (sp63) :=
  propLogic1 _ _ _ Shared03.fact287 Shared01.fact259 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact730 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact111 Shared03.fact186 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact731 : SecondCountableTopology (sp25) :=
  propLogic57 _ _ _ fact729 fact730 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact732 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1884 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1884
  have _h1883 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1884
    exact (inferInstance))
  have _h1885 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic55 _ _ _ _ _ _ _ Shared01.fact94 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact733 : ¬(BaireSpace (sp25)) :=
  propLogic44 _ _ _ fact732 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact734 : T0Space (sp63) :=
  propLogic1 _ _ _ Shared03.fact293 Shared01.fact260 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact735 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact116 Shared03.fact169 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact736 : T0Space (sp25) :=
  propLogic57 _ _ _ fact734 fact735 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact737 : ¬(TopologyByExample.TDSpace (sp48)) :=
  have _h1896 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1897 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact170 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact738 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic59 _ _ _ fact737 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp48)))
private theorem fact739 : ¬(T1Space (sp48)) :=
  have _h1902 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1903 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact190 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact740 : ¬(T1Space (sp37)) :=
  propLogic59 _ _ _ fact739 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp48)))
private theorem fact741 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h1908 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1909 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic50 _ _ _ Shared03.fact188 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact742 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic59 _ _ _ fact741 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact743 : ¬(T2Space (sp48)) :=
  have _h1914 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1915 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact191 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact744 : ¬(T2Space (sp37)) :=
  propLogic59 _ _ _ fact743 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp48)))
private theorem fact745 : TopologyByExample.DSpace (sp48) :=
  propLogic22 _ _ _ Shared03.fact286 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact746 : TopologyByExample.DSpace (sp37) :=
  propLogic58 _ _ _ Shared01.fact253 fact745 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact747 : TopologyByExample.SoberSpace (sp48) :=
  propLogic22 _ _ _ Shared03.fact292 Shared03.fact176 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact748 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic0 _ _ fact747 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact749 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic58 _ _ _ Shared01.fact261 fact748 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp48)))
private theorem fact750 : TopologyByExample.SoberSpace (sp37) :=
  propLogic58 _ _ _ Shared01.fact250 fact747 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp48)))
private theorem fact751 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h1932 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1933 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact171 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact752 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic59 _ _ _ fact751 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp48)))
private theorem fact753 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h1938 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1939 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic73 _ _ _ _ _ Shared03.fact291 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact754 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic59 _ _ _ fact753 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp48)))
private theorem fact755 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h1944 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1945 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact271 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact756 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic59 _ _ _ fact755 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact757 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h1950 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1951 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact277 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact758 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic59 _ _ _ fact757 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact759 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic60 _ _ _ Shared01.fact251 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact760 : ¬(CompactSpace (sp37)) :=
  propLogic60 _ _ _ Shared01.fact243 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact761 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic60 _ _ _ Shared01.fact230 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact762 : ¬(PrespectralSpace (sp48)) :=
  have _h1962 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1963 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact270 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact763 : ¬(PrespectralSpace (sp37)) :=
  propLogic59 _ _ _ fact762 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp48)))
private theorem fact764 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h1968 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1969 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic47 _ _ _ _ _ Shared03.fact278 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact765 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic59 _ _ _ fact764 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp48)))
private theorem fact766 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h1974 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1975 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact290 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact767 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic59 _ _ _ fact766 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp48)))
private theorem fact768 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h1980 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1981 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact193 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact769 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic59 _ _ _ fact768 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp48)))
private theorem fact770 : ¬(Finite (sp48)) :=
  have _h1986 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1987 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact185 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact771 : ¬(Finite (sp37)) :=
  propLogic59 _ _ _ fact770 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp48)))
private theorem fact772 : ¬(Countable (sp48)) :=
  have _h1992 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1993 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact285 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact773 : ¬(Countable (sp37)) :=
  propLogic59 _ _ _ fact772 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact774 : FirstCountableTopology (sp48) :=
  propLogic22 _ _ _ Shared03.fact288 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact775 : FirstCountableTopology (sp37) :=
  propLogic58 _ _ _ Shared01.fact255 fact774 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact776 : SecondCountableTopology (sp48) :=
  propLogic22 _ _ _ Shared03.fact287 Shared03.fact186 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact777 : SecondCountableTopology (sp37) :=
  propLogic58 _ _ _ Shared01.fact259 fact776 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact778 : ¬(BaireSpace (sp37)) :=
  propLogic60 _ _ _ Shared01.fact240 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp48)))
private theorem fact779 : T0Space (sp48) :=
  propLogic22 _ _ _ Shared03.fact293 Shared03.fact169 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact780 : T0Space (sp37) :=
  propLogic58 _ _ _ Shared01.fact260 fact779 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp48)))
private theorem fact781 : TopologyByExample.TDSpace (sp63) :=
  propLogic1 _ _ _ Shared03.fact276 Shared01.fact257 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact782 : T1Space (sp63) :=
  propLogic1 _ _ _ Shared03.fact275 Shared01.fact252 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact783 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2015 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2016 : Nonempty ℚ := inferInstance
  propLogic56 _ _ _ Shared03.fact289 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact784 : ¬(T2Space (sp63)) :=
  have _h2019 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2020 : Nonempty ℚ := inferInstance
  propLogic52 _ _ _ Shared03.fact294 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact785 : TopologyByExample.SoberSpace (sp63) :=
  propLogic1 _ _ _ Shared03.fact292 Shared01.fact250 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact786 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic0 _ _ fact785 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp63)))
private theorem fact787 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h2027 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2028 : Nonempty ℚ := inferInstance
  propLogic54 _ _ _ Shared01.fact231 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact788 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h2031 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2032 : Nonempty ℚ := inferInstance
  propLogic79 _ _ _ _ _ Shared01.fact258 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact789 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h2035 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2036 : Nonempty ℚ := inferInstance
  propLogic54 _ _ _ Shared01.fact233 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact790 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h2039 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2040 : Nonempty ℚ := inferInstance
  propLogic54 _ _ _ Shared01.fact232 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact791 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2043 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2044 : Nonempty ℚ := inferInstance
  propLogic52 _ _ _ Shared03.fact296 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact792 : ¬(Finite (sp63)) :=
  have _h2047 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2048 : Nonempty ℚ := inferInstance
  propLogic54 _ _ _ Shared01.fact254 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact793 : ¬(BaireSpace (sp63)) :=
  have _h2051 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2052 : Nonempty ℚ := inferInstance
  propLogic62 _ _ _ _ _ _ _ Shared01.fact240 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact794 : TopologyByExample.TDSpace (sp19) :=
  propLogic40 _ _ fact641 («conditional_rule.open-extension-t-d» (X := (sp40)))
private theorem fact795 : ¬(T1Space (sp19)) :=
  have h2058 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2058
  have _h2057 : Nonempty (sp40) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact796 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have h2062 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2062
  have _h2061 : Nonempty (sp40) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact797 : ¬(T2Space (sp19)) :=
  have h2066 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2066
  have _h2065 : Nonempty (sp40) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact798 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic43 _ _ fact649 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact799 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic43 _ _ fact651 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact800 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic43 _ _ fact653 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact801 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic43 _ _ fact655 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact802 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic43 _ _ fact657 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact803 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic43 _ _ fact659 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact804 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic43 _ _ fact661 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact805 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic43 _ _ fact662 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact806 : CompactSpace (sp19) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact807 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic43 _ _ fact664 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact808 : ¬(PrespectralSpace (sp19)) :=
  propLogic43 _ _ fact666 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact809 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic43 _ _ fact668 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact810 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic43 _ _ fact670 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact811 : ¬(ZeroDimensionalSpace (sp19)) :=
  have h2096 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2096
  have _h2095 : Nonempty (sp40) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact812 : ¬(Finite (sp19)) :=
  propLogic43 _ _ fact674 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact813 : ¬(Countable (sp19)) :=
  propLogic43 _ _ fact676 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact814 : FirstCountableTopology (sp19) :=
  propLogic40 _ _ fact678 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact815 : SecondCountableTopology (sp19) :=
  propLogic40 _ _ fact680 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact816 : ¬(BaireSpace (sp19)) :=
  propLogic43 _ _ fact682 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact817 : T0Space (sp19) :=
  propLogic40 _ _ fact684 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact818 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic43 _ _ fact686 («conditional_rule.open-extension-t-d» (X := (sp25)))
private theorem fact819 : ¬(T1Space (sp6)) :=
  have h2115 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2115
  have h2116 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2116
  have h2114 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h2114
  have _h2113 : Nonempty (sp25) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact820 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have h2121 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2121
  have h2122 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2122
  have h2120 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h2120
  have _h2119 : Nonempty (sp25) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact821 : ¬(T2Space (sp6)) :=
  have h2127 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2127
  have h2128 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2128
  have h2126 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h2126
  have _h2125 : Nonempty (sp25) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact822 : TopologyByExample.DSpace (sp6) :=
  propLogic40 _ _ fact695 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact823 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic43 _ _ fact697 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact824 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic43 _ _ fact699 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact825 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic43 _ _ fact701 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact826 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic43 _ _ fact703 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact827 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic43 _ _ fact705 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact828 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic43 _ _ fact707 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact829 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic43 _ _ fact709 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact830 : CompactSpace (sp6) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact831 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic43 _ _ fact713 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact832 : ¬(PrespectralSpace (sp6)) :=
  propLogic43 _ _ fact715 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact833 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic43 _ _ fact717 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact834 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic43 _ _ fact719 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact835 : ¬(ZeroDimensionalSpace (sp6)) :=
  have h2159 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2159
  have h2160 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2160
  have h2158 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h2158
  have _h2157 : Nonempty (sp25) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact836 : ¬(Finite (sp6)) :=
  propLogic43 _ _ fact723 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact837 : ¬(Countable (sp6)) :=
  propLogic43 _ _ fact725 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact838 : FirstCountableTopology (sp6) :=
  propLogic40 _ _ fact728 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact839 : SecondCountableTopology (sp6) :=
  propLogic40 _ _ fact731 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact840 : ¬(BaireSpace (sp6)) :=
  propLogic43 _ _ fact733 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact841 : T0Space (sp6) :=
  propLogic40 _ _ fact736 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact842 : TopologyByExample.TDSpace (sp47) :=
  propLogic40 _ _ fact781 («conditional_rule.open-extension-t-d» (X := (sp63)))
private theorem fact843 : TopologyByExample.TDSpace (sp29) :=
  propLogic61 _ _ _ Shared01.fact114 fact842 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact844 : ¬(T1Space (sp47)) :=
  have h2181 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2181
  have h2182 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2182
  have _h2180 : Nonempty (sp63) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact845 : ¬(T1Space (sp29)) :=
  propLogic54 _ _ _ fact844 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact846 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic52 _ _ _ Shared01.fact113 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact847 : ¬(T2Space (sp29)) :=
  propLogic52 _ _ _ Shared01.fact117 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact848 : TopologyByExample.DSpace (sp47) :=
  propLogic40 _ _ fact693 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact849 : TopologyByExample.DSpace (sp29) :=
  propLogic61 _ _ _ Shared01.fact86 fact848 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact850 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic52 _ _ _ Shared01.fact87 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact851 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic52 _ _ _ Shared01.fact88 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact852 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic52 _ _ _ Shared01.fact84 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact853 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic52 _ _ _ Shared01.fact115 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact854 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic52 _ _ _ Shared01.fact90 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact855 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic52 _ _ _ Shared01.fact89 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact856 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic43 _ _ fact708 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact857 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic54 _ _ _ fact856 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact858 : CompactSpace (sp47) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact859 : CompactSpace (sp29) :=
  propLogic61 _ _ _ Shared01.fact97 fact858 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact860 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic43 _ _ fact712 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact861 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic54 _ _ _ fact860 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact862 : ¬(PrespectralSpace (sp47)) :=
  propLogic43 _ _ fact714 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact863 : ¬(PrespectralSpace (sp29)) :=
  propLogic54 _ _ _ fact862 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact864 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic43 _ _ fact716 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact865 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic54 _ _ _ fact864 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact866 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic43 _ _ fact718 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact867 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic54 _ _ _ fact866 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact868 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic52 _ _ _ Shared01.fact119 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact869 : ¬(Finite (sp29)) :=
  propLogic52 _ _ _ Shared01.fact110 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact870 : ¬(Countable (sp47)) :=
  propLogic43 _ _ fact724 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact871 : ¬(Countable (sp29)) :=
  propLogic54 _ _ _ fact870 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact872 : FirstCountableTopology (sp47) :=
  propLogic40 _ _ fact726 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact873 : FirstCountableTopology (sp29) :=
  propLogic61 _ _ _ Shared01.fact112 fact872 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact874 : SecondCountableTopology (sp47) :=
  propLogic40 _ _ fact729 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact875 : SecondCountableTopology (sp29) :=
  propLogic61 _ _ _ Shared01.fact111 fact874 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact876 : ¬(BaireSpace (sp29)) :=
  propLogic52 _ _ _ Shared01.fact94 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact877 : T0Space (sp47) :=
  propLogic40 _ _ fact734 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact878 : T0Space (sp29) :=
  propLogic61 _ _ _ Shared01.fact116 fact877 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact879 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic43 _ _ fact738 («conditional_rule.open-extension-t-d» (X := (sp37)))
private theorem fact880 : ¬(T1Space (sp18)) :=
  have h2255 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2255
  have _h2254 : Nonempty (sp37) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact881 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have h2259 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2259
  have _h2258 : Nonempty (sp37) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact882 : ¬(T2Space (sp18)) :=
  have h2263 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2263
  have _h2262 : Nonempty (sp37) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact883 : TopologyByExample.DSpace (sp18) :=
  propLogic40 _ _ fact746 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact884 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic40 _ _ fact749 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact885 : TopologyByExample.SoberSpace (sp18) :=
  propLogic40 _ _ fact750 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact886 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic43 _ _ fact752 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact887 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic43 _ _ fact754 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact888 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic43 _ _ fact756 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact889 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic43 _ _ fact758 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact890 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic43 _ _ fact759 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact891 : CompactSpace (sp18) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact892 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic43 _ _ fact761 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact893 : ¬(PrespectralSpace (sp18)) :=
  propLogic43 _ _ fact763 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact894 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic43 _ _ fact765 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact895 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic43 _ _ fact767 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact896 : ¬(ZeroDimensionalSpace (sp18)) :=
  have h2293 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2293
  have _h2292 : Nonempty (sp37) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact897 : ¬(Finite (sp18)) :=
  propLogic43 _ _ fact771 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact898 : ¬(Countable (sp18)) :=
  propLogic43 _ _ fact773 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact899 : FirstCountableTopology (sp18) :=
  propLogic40 _ _ fact775 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact900 : SecondCountableTopology (sp18) :=
  propLogic40 _ _ fact777 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact901 : ¬(BaireSpace (sp18)) :=
  propLogic43 _ _ fact778 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact902 : T0Space (sp18) :=
  propLogic40 _ _ fact780 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact903 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have h2309 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2309
  have h2310 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2310
  have _h2308 : Nonempty (sp63) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact904 : ¬(T2Space (sp47)) :=
  have h2314 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2314
  have h2315 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2315
  have _h2313 : Nonempty (sp63) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact905 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic40 _ _ fact786 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact906 : TopologyByExample.SoberSpace (sp47) :=
  propLogic40 _ _ fact785 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact907 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic43 _ _ fact787 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact908 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic43 _ _ fact788 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact909 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic43 _ _ fact789 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact910 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic43 _ _ fact790 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact911 : ¬(ZeroDimensionalSpace (sp47)) :=
  have h2331 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2331
  have h2332 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2332
  have _h2330 : Nonempty (sp63) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact912 : ¬(Finite (sp47)) :=
  propLogic43 _ _ fact792 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact913 : ¬(BaireSpace (sp47)) :=
  propLogic43 _ _ fact793 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact914 : ¬(TopologyByExample.TDSpace (sp35)) :=
  have _h2339 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2340 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ Shared02.fact227 («conditional_rule.product-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact915 : ¬(T1Space (sp35)) :=
  have _h2343 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2344 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ Shared02.fact228 («conditional_rule.product-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact916 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h2347 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2348 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic50 _ _ _ Shared03.fact32 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact917 : ¬(T2Space (sp35)) :=
  have _h2351 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2352 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact37 («conditional_rule.product-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact918 : ¬(TopologyByExample.DSpace (sp35)) :=
  have _h2355 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2356 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ Shared02.fact219 («conditional_rule.product-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact919 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  have _h2359 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2360 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic73 _ _ _ _ _ Shared02.fact222 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact920 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  have _h2363 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2364 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ Shared02.fact226 («conditional_rule.product-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact921 : ¬(AlexandrovDiscrete (sp35)) :=
  have _h2367 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2368 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact16 («conditional_rule.product-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact922 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  have _h2371 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2372 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic42 _ _ _ _ _ Shared03.fact34 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact923 : ¬(TopologyByExample.BSpace (sp35)) :=
  have _h2375 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2376 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact18 («conditional_rule.product-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact924 : ¬(TopologyByExample.CSpace (sp35)) :=
  have _h2379 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2380 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact17 («conditional_rule.product-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact925 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic22 _ _ _ Shared02.fact218 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact926 : ¬(CompactSpace (sp35)) :=
  have _h2385 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2386 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ Shared02.fact216 («conditional_rule.product-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact927 : LocallyCompactSpace (sp35) :=
  propLogic22 _ _ _ Shared02.fact217 Shared03.fact20 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact928 : ¬(PrespectralSpace (sp35)) :=
  have _h2391 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2392 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ Shared02.fact211 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact929 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  have _h2395 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2396 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic76 _ _ _ _ _ Shared03.fact24 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact930 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  have _h2399 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2400 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact33 («conditional_rule.product-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact931 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h2403 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2404 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact14 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact932 : ¬(Finite (sp35)) :=
  have _h2407 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2408 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact29 («conditional_rule.product-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact933 : ¬(Countable (sp35)) :=
  have _h2411 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2412 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact27 («conditional_rule.product-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact934 : FirstCountableTopology (sp35) :=
  propLogic22 _ _ _ Shared02.fact221 Shared03.fact31 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact935 : SecondCountableTopology (sp35) :=
  propLogic22 _ _ _ Shared02.fact208 Shared03.fact30 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact936 : ¬(BaireSpace (sp35)) :=
  have _h2419 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2420 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic104 _ _ _ _ _ _ _ Shared02.fact213 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact937 : T0Space (sp35) :=
  propLogic22 _ _ _ Shared02.fact207 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact938 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact227 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact939 : ¬(T1Space (sp44)) :=
  propLogic44 _ _ _ Shared03.fact241 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact940 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic44 _ _ _ Shared03.fact231 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact941 : ¬(T2Space (sp44)) :=
  propLogic44 _ _ _ Shared03.fact242 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact942 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact219 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact943 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact222 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact944 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact226 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact945 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic46 _ _ _ Shared02.fact210 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact946 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic57 _ _ _ Shared02.fact225 Shared03.fact236 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact947 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact212 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact948 : TopologyByExample.CSpace (sp44) :=
  propLogic57 _ _ _ Shared02.fact214 Shared03.fact219 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact949 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic57 _ _ _ Shared02.fact218 Shared03.fact225 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact950 : ¬(CompactSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact216 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact951 : LocallyCompactSpace (sp44) :=
  propLogic57 _ _ _ Shared02.fact217 Shared03.fact224 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact952 : ¬(PrespectralSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact211 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact953 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic44 _ _ _ Shared03.fact220 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact954 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic44 _ _ _ Shared03.fact233 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact955 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic44 _ _ _ Shared03.fact244 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact956 : ¬(Finite (sp44)) :=
  propLogic44 _ _ _ Shared03.fact228 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact957 : ¬(Countable (sp44)) :=
  propLogic46 _ _ _ Shared02.fact209 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact958 : FirstCountableTopology (sp44) :=
  propLogic57 _ _ _ Shared02.fact221 Shared03.fact229 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact959 : SecondCountableTopology (sp44) :=
  propLogic57 _ _ _ Shared02.fact208 Shared03.fact237 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact960 : ¬(BaireSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact213 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact961 : T0Space (sp44) :=
  propLogic57 _ _ _ Shared02.fact207 Shared03.fact239 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact962 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic43 _ _ fact914 («conditional_rule.open-extension-t-d» (X := (sp35)))
private theorem fact963 : ¬(T1Space (sp17)) :=
  have h2476 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2476
  have h2477 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2477
  have _h2475 : Nonempty (sp35) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact964 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have h2481 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2481
  have h2482 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2482
  have _h2480 : Nonempty (sp35) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact965 : ¬(T2Space (sp17)) :=
  have h2486 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2486
  have h2487 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2487
  have _h2485 : Nonempty (sp35) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact966 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic43 _ _ fact918 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact967 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic43 _ _ fact919 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact968 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic43 _ _ fact920 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact969 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic43 _ _ fact921 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact970 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic43 _ _ fact922 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact971 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic43 _ _ fact923 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact972 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic43 _ _ fact924 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact973 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic40 _ _ fact925 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact974 : CompactSpace (sp17) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact975 : LocallyCompactSpace (sp17) :=
  propLogic40 _ _ fact927 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact976 : ¬(PrespectralSpace (sp17)) :=
  propLogic43 _ _ fact928 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact977 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic43 _ _ fact929 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact978 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic43 _ _ fact930 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact979 : ¬(ZeroDimensionalSpace (sp17)) :=
  have h2517 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2517
  have h2518 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2518
  have _h2516 : Nonempty (sp35) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact980 : ¬(Finite (sp17)) :=
  propLogic43 _ _ fact932 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact981 : ¬(Countable (sp17)) :=
  propLogic43 _ _ fact933 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact982 : FirstCountableTopology (sp17) :=
  propLogic40 _ _ fact934 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact983 : SecondCountableTopology (sp17) :=
  propLogic40 _ _ fact935 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact984 : ¬(BaireSpace (sp17)) :=
  propLogic43 _ _ fact936 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact985 : T0Space (sp17) :=
  propLogic40 _ _ fact937 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact986 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic22 _ _ _ Shared03.fact283 Shared02.fact168 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact987 : CompactSpace (sp51) :=
  propLogic22 _ _ _ Shared03.fact279 Shared02.fact165 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact988 : LocallyCompactSpace (sp51) :=
  propLogic22 _ _ _ Shared03.fact282 Shared02.fact167 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact989 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic59 _ _ _ fact685 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact990 : ¬(T1Space (sp31)) :=
  propLogic59 _ _ _ fact687 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact991 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic59 _ _ _ fact689 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact992 : ¬(T2Space (sp31)) :=
  propLogic59 _ _ _ fact691 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact993 : TopologyByExample.DSpace (sp31) :=
  propLogic58 _ _ _ Shared03.fact286 fact694 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact994 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic59 _ _ _ fact696 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact995 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic59 _ _ _ fact698 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact996 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic59 _ _ _ fact700 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact997 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic59 _ _ _ fact702 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact998 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic59 _ _ _ fact704 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact999 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic59 _ _ _ fact706 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1000 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact105 Shared03.fact183 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1001 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic58 _ _ _ Shared03.fact283 fact1000 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1002 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact97 Shared03.fact181 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1003 : CompactSpace (sp31) :=
  propLogic58 _ _ _ Shared03.fact279 fact1002 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1004 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact104 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1005 : LocallyCompactSpace (sp31) :=
  propLogic58 _ _ _ Shared03.fact282 fact1004 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1006 : ¬(PrespectralSpace (sp31)) :=
  propLogic60 _ _ _ Shared03.fact270 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1007 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic60 _ _ _ Shared03.fact278 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1008 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic60 _ _ _ Shared03.fact290 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1009 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic59 _ _ _ fact720 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1010 : ¬(Finite (sp31)) :=
  propLogic59 _ _ _ fact722 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1011 : ¬(Countable (sp31)) :=
  propLogic60 _ _ _ Shared03.fact285 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1012 : FirstCountableTopology (sp31) :=
  propLogic58 _ _ _ Shared03.fact288 fact727 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1013 : SecondCountableTopology (sp31) :=
  propLogic58 _ _ _ Shared03.fact287 fact730 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1014 : ¬(BaireSpace (sp31)) :=
  propLogic59 _ _ _ fact732 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1015 : T0Space (sp31) :=
  propLogic58 _ _ _ Shared03.fact293 fact735 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1016 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic43 _ _ fact938 («conditional_rule.open-extension-t-d» (X := (sp44)))
private theorem fact1017 : ¬(T1Space (sp22)) :=
  have h2596 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2596
  have _h2595 : Nonempty (sp44) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact1018 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have h2600 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2600
  have _h2599 : Nonempty (sp44) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact1019 : ¬(T2Space (sp22)) :=
  have h2604 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2604
  have _h2603 : Nonempty (sp44) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact1020 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic43 _ _ fact942 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact1021 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic43 _ _ fact943 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact1022 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic43 _ _ fact944 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact1023 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic43 _ _ fact945 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact1024 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic40 _ _ fact946 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact1025 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic43 _ _ fact947 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact1026 : TopologyByExample.CSpace (sp22) :=
  propLogic40 _ _ fact948 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact1027 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic40 _ _ fact949 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact1028 : CompactSpace (sp22) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact1029 : LocallyCompactSpace (sp22) :=
  propLogic40 _ _ fact951 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact1030 : ¬(PrespectralSpace (sp22)) :=
  propLogic43 _ _ fact952 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact1031 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic43 _ _ fact953 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact1032 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic43 _ _ fact954 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact1033 : ¬(ZeroDimensionalSpace (sp22)) :=
  have h2634 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2634
  have _h2633 : Nonempty (sp44) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1034 : ¬(Finite (sp22)) :=
  propLogic43 _ _ fact956 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact1035 : ¬(Countable (sp22)) :=
  propLogic43 _ _ fact957 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact1036 : FirstCountableTopology (sp22) :=
  propLogic40 _ _ fact958 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact1037 : SecondCountableTopology (sp22) :=
  propLogic40 _ _ fact959 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact1038 : ¬(BaireSpace (sp22)) :=
  propLogic43 _ _ fact960 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact1039 : T0Space (sp22) :=
  propLogic40 _ _ fact961 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact1040 : TopologyByExample.TDSpace (sp60) :=
  propLogic22 _ _ _ Shared01.fact170 fact301 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1041 : ¬(T1Space (sp60)) :=
  have _h2651 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2652 : Nonempty Prop := inferInstance
  propLogic44 _ _ _ fact303 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1042 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h2655 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2656 : Nonempty Prop := inferInstance
  propLogic50 _ _ _ fact306 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1043 : ¬(T2Space (sp60)) :=
  have _h2659 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2660 : Nonempty Prop := inferInstance
  propLogic44 _ _ _ fact308 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1044 : TopologyByExample.DSpace (sp60) :=
  propLogic22 _ _ _ Shared01.fact166 fact312 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1045 : TopologyByExample.WellFilteredSpace (sp60) :=
  have _h2665 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2666 : Nonempty Prop := inferInstance
  propLogic119 _ _ _ _ _ Shared01.fact173 fact299 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1046 : TopologyByExample.SoberSpace (sp60) :=
  propLogic22 _ _ _ Shared01.fact163 fact310 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1047 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h2671 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2672 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared01.fact149 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1048 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h2675 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2676 : Nonempty Prop := inferInstance
  propLogic73 _ _ _ _ _ Shared01.fact171 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1049 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h2679 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2680 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared01.fact152 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1050 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h2683 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2684 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared01.fact160 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1051 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  have _h2687 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2688 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared01.fact164 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1052 : ¬(CompactSpace (sp60)) :=
  have _h2691 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2692 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared01.fact162 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1053 : ¬(LocallyCompactSpace (sp60)) :=
  have _h2695 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2696 : Nonempty Prop := inferInstance
  propLogic75 _ _ _ Shared01.fact159 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1054 : ¬(PrespectralSpace (sp60)) :=
  have _h2699 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2700 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared01.fact151 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1055 : TopologyByExample.CoherentSpace (sp60) :=
  have _h2703 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2704 : Nonempty Prop := inferInstance
  propLogic120 _ _ _ _ _ Shared01.fact161 fact299 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1056 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h2707 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2708 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared01.fact169 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1057 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h2711 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2712 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared01.fact147 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1058 : ¬(Finite (sp60)) :=
  have _h2715 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2716 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared01.fact167 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1059 : ¬(Countable (sp60)) :=
  have _h2719 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2720 : Nonempty Prop := inferInstance
  propLogic46 _ _ _ Shared01.fact165 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1060 : FirstCountableTopology (sp60) :=
  propLogic22 _ _ _ Shared01.fact168 fact550 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1061 : SecondCountableTopology (sp60) :=
  propLogic22 _ _ _ Shared01.fact155 fact549 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1062 : ¬(BaireSpace (sp60)) :=
  have _h2727 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2728 : Nonempty Prop := inferInstance
  propLogic104 _ _ _ _ _ _ _ Shared01.fact154 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1063 : T0Space (sp60) :=
  propLogic22 _ _ _ Shared01.fact172 fact298 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact1064 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic69 _ _ Shared02.fact227 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1065 : ¬(T1Space (sp50)) :=
  have _h2735 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1066 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h2738 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1067 : ¬(T2Space (sp50)) :=
  have _h2741 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1068 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic69 _ _ Shared02.fact219 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1069 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic69 _ _ Shared02.fact222 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1070 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic69 _ _ Shared02.fact226 («conditional_rule.open-extension-sober» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1071 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic69 _ _ Shared02.fact210 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1072 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic70 _ _ Shared02.fact225 («conditional_rule.open-extension-scott» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1073 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic69 _ _ Shared02.fact212 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1074 : TopologyByExample.CSpace (sp50) :=
  propLogic70 _ _ Shared02.fact214 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1075 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic70 _ _ Shared02.fact218 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1076 : CompactSpace (sp50) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1077 : LocallyCompactSpace (sp50) :=
  propLogic70 _ _ Shared02.fact217 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1078 : ¬(PrespectralSpace (sp50)) :=
  propLogic69 _ _ Shared02.fact211 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1079 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic70 _ _ Shared02.fact215 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1080 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic69 _ _ Shared02.fact224 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1081 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h2770 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1082 : ¬(Finite (sp50)) :=
  propLogic69 _ _ Shared02.fact220 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1083 : ¬(Countable (sp50)) :=
  propLogic69 _ _ Shared02.fact209 («conditional_rule.open-extension-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1084 : FirstCountableTopology (sp50) :=
  propLogic70 _ _ Shared02.fact221 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1085 : SecondCountableTopology (sp50) :=
  propLogic70 _ _ Shared02.fact208 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1086 : ¬(BaireSpace (sp50)) :=
  propLogic69 _ _ Shared02.fact213 («conditional_rule.open-extension-baire» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1087 : T0Space (sp50) :=
  propLogic70 _ _ Shared02.fact207 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RealScottSpace)))
private theorem fact1088 : T1Space (ℕ → ℚ) :=
  propLogic70 _ _ Shared01.fact252 («conditional_rule.countable-power-t1» (X := (ℚ)))
private theorem fact1089 : TopologyByExample.TDSpace (ℕ → ℚ) :=
  propLogic4 _ _ fact1088 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℚ)))
private theorem fact1090 : T2Space (ℕ → ℚ) :=
  propLogic70 _ _ Shared01.fact239 («conditional_rule.countable-power-t2» (X := (ℚ)))
private theorem fact1091 : TopologyByExample.KCSpace (ℕ → ℚ) :=
  propLogic4 _ _ fact1090 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℚ)))
private theorem fact1092 : TopologyByExample.DSpace (ℕ → ℚ) :=
  propLogic4 _ _ fact1088 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℚ)))
private theorem fact1093 : TopologyByExample.WellFilteredSpace (ℕ → ℚ) :=
  propLogic0 _ _ fact1091 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℚ)))
private theorem fact1094 : TopologyByExample.SoberSpace (ℕ → ℚ) :=
  propLogic4 _ _ fact1090 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℚ)))
private theorem fact1095 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact1096 : ¬(Subsingleton ℚ) :=
  have _h2803 : Nonempty ℚ := inferInstance
  propLogic10 _ _ fact1095 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact1097 : ¬(TopologyByExample.ArcConnectedSpace ℚ) :=
  propLogic24 _ _ _ Shared01.fact236 fact1096 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℚ)))
private theorem fact1098 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) :=
  propLogic12 _ _ _ Shared01.fact239 fact1097 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (ℚ)))
private theorem fact1099 : ¬(LocallyPathConnectedSpace (ℕ → ℚ)) :=
  propLogic98 _ _ _ fact1098 («conditional_rule.countable-power-locally-path-connected» (X := (ℚ)))
private theorem fact1100 : ¬(AlexandrovDiscrete (ℕ → ℚ)) :=
  propLogic5 _ _ fact1099 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℚ)))
private theorem fact1101 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ)) :=
  propLogic12 _ _ _ fact1089 fact1100 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℚ)))
private theorem fact1102 : ¬(WeaklyLocallyCompactSpace (ℕ → ℚ)) :=
  propLogic74 _ _ Shared01.fact243 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℚ)))
private theorem fact1103 : ¬(LocallyCompactSpace (ℕ → ℚ)) :=
  propLogic5 _ _ fact1102 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℚ)))
private theorem fact1104 : ¬(TopologyByExample.CSpace (ℕ → ℚ)) :=
  propLogic5 _ _ fact1103 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact1105 : ¬(TopologyByExample.BSpace (ℕ → ℚ)) :=
  propLogic5 _ _ fact1104 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℚ)))
private theorem fact1106 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ)) :=
  propLogic6 _ _ _ fact1094 fact1103 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact1107 : ¬(CompactSpace (ℕ → ℚ)) :=
  propLogic69 _ _ Shared01.fact243 («conditional_rule.countable-power-compact» (X := (ℚ)))
private theorem fact1108 : ¬(PrespectralSpace (ℕ → ℚ)) :=
  propLogic5 _ _ fact1103 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact1109 : TopologyByExample.CoherentSpace (ℕ → ℚ) :=
  propLogic4 _ _ fact1091 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℚ)))
private theorem fact1110 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ)) :=
  propLogic10 _ _ fact1107 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℚ)))
private theorem fact1111 : ZeroDimensionalSpace (ℕ → ℚ) :=
  propLogic70 _ _ Shared01.fact262 («conditional_rule.countable-power-zero-dimensional» (X := (ℚ)))
private theorem fact1112 : ¬(Finite (ℕ → ℚ)) :=
  propLogic10 _ _ fact1107 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℕ → ℚ)))
private theorem fact1113 : ¬(SigmaCompactSpace (ℕ → ℚ)) :=
  propLogic74 _ _ Shared01.fact243 («conditional_rule.countable-power-sigma-compact» (X := (ℚ)))
private theorem fact1114 : ¬(Countable (ℕ → ℚ)) :=
  propLogic5 _ _ fact1113 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℚ)))
private theorem fact1115 : FirstCountableTopology (ℕ → ℚ) :=
  propLogic70 _ _ Shared01.fact255 («conditional_rule.countable-power-first-countable» (X := (ℚ)))
private theorem fact1116 : SecondCountableTopology (ℕ → ℚ) :=
  propLogic70 _ _ Shared01.fact259 («conditional_rule.countable-power-second-countable» (X := (ℚ)))
private theorem fact1117 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) :=
  propLogic29 _ _ _ _ Shared01.fact236 Shared01.fact252 fact1095 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (ℚ)) (h3 := h3))
private theorem fact1118 : ¬(¬ IsMeagre (Set.univ : Set (ℕ → ℚ))) :=
  propLogic48 _ _ fact1117 («conditional_rule.countable-power-second-category» (X := (ℚ)))
private theorem fact1119 : ¬(BaireSpace (ℕ → ℚ)) :=
  have _h2846 : Nonempty (ℕ → ℚ) := inferInstance
  propLogic5 _ _ fact1118 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ → ℚ)))
private theorem fact1120 : T0Space (ℕ → ℚ) :=
  propLogic70 _ _ Shared01.fact260 («conditional_rule.countable-power-t0» (X := (ℚ)))
private theorem fact1121 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic46 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1122 : ¬(T1Space (sp15)) :=
  propLogic46 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1123 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic46 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1124 : ¬(T2Space (sp15)) :=
  propLogic46 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1125 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic52 _ _ _ Shared02.fact170 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1126 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic44 _ _ _ fact1125 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1127 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic52 _ _ _ Shared02.fact177 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1128 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic44 _ _ _ fact1127 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1129 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic52 _ _ _ Shared02.fact178 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1130 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic44 _ _ _ fact1129 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1131 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic46 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1132 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic69 _ _ Shared01.fact258 («conditional_rule.open-extension-scott» (X := (ℚ)))
private theorem fact1133 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic54 _ _ _ fact1132 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1134 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic44 _ _ _ fact1133 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1135 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic54 _ _ _ fact566 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1136 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic44 _ _ _ fact1135 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1137 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic54 _ _ _ fact568 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1138 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic44 _ _ _ fact1137 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1139 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic54 _ _ _ fact570 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1140 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic44 _ _ _ fact1139 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1141 : CompactSpace (sp42) :=
  propLogic61 _ _ _ Shared02.fact165 fact572 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1142 : CompactSpace (sp15) :=
  propLogic57 _ _ _ Shared03.fact181 fact1141 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1143 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic54 _ _ _ fact574 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1144 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic44 _ _ _ fact1143 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1145 : ¬(PrespectralSpace (sp42)) :=
  propLogic54 _ _ _ fact576 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1146 : ¬(PrespectralSpace (sp15)) :=
  propLogic44 _ _ _ fact1145 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1147 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic61 _ _ _ Shared02.fact164 fact578 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1148 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic57 _ _ _ Shared03.fact180 fact1147 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1149 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic54 _ _ _ fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1150 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic44 _ _ _ fact1149 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1151 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic46 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1152 : ¬(Finite (sp15)) :=
  propLogic46 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1153 : Countable (TopologyByExample.OpenExtension ℚ) :=
  propLogic70 _ _ Shared01.fact236 («conditional_rule.open-extension-countable» (X := (ℚ)))
private theorem fact1154 : Countable (sp42) :=
  propLogic61 _ _ _ Shared02.fact169 fact1153 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1155 : Countable (sp15) :=
  propLogic57 _ _ _ Shared03.fact184 fact1154 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1156 : FirstCountableTopology (sp42) :=
  propLogic61 _ _ _ Shared02.fact172 fact585 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1157 : FirstCountableTopology (sp15) :=
  propLogic57 _ _ _ Shared03.fact187 fact1156 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1158 : SecondCountableTopology (TopologyByExample.OpenExtension ℚ) :=
  propLogic70 _ _ Shared01.fact259 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
private theorem fact1159 : SecondCountableTopology (sp42) :=
  propLogic61 _ _ _ Shared02.fact175 fact1158 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1160 : SecondCountableTopology (sp15) :=
  propLogic57 _ _ _ Shared03.fact186 fact1159 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1161 : ¬(BaireSpace (sp42)) :=
  propLogic52 _ _ _ Shared02.fact161 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1162 : ¬(BaireSpace (sp15)) :=
  propLogic44 _ _ _ fact1161 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1163 : T0Space (sp42) :=
  propLogic61 _ _ _ Shared02.fact176 fact590 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1164 : T0Space (sp15) :=
  propLogic57 _ _ _ Shared03.fact169 fact1163 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1165 : TopologyByExample.TDSpace (sp42) :=
  propLogic61 _ _ _ Shared02.fact179 fact555 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1166 : ¬(T1Space (sp42)) :=
  propLogic52 _ _ _ Shared02.fact180 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1167 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic52 _ _ _ Shared02.fact173 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1168 : ¬(T2Space (sp42)) :=
  propLogic52 _ _ _ Shared02.fact181 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1169 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic54 _ _ _ fact563 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1170 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic52 _ _ _ Shared02.fact183 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1171 : ¬(Finite (sp42)) :=
  propLogic52 _ _ _ Shared02.fact171 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1172 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic59 _ _ _ fact685 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1173 : ¬(T1Space (sp28)) :=
  propLogic59 _ _ _ fact687 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1174 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic59 _ _ _ fact689 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1175 : ¬(T2Space (sp28)) :=
  propLogic59 _ _ _ fact691 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1176 : TopologyByExample.DSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic70 _ _ Shared01.fact253 («conditional_rule.open-extension-d-space» (X := (ℚ)))
private theorem fact1177 : TopologyByExample.DSpace (sp28) :=
  propLogic58 _ _ _ fact1176 fact694 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1178 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic59 _ _ _ fact696 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1179 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic59 _ _ _ fact698 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1180 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic59 _ _ _ fact700 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1181 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic59 _ _ _ fact702 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1182 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic59 _ _ _ fact704 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1183 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic59 _ _ _ fact706 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1184 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic60 _ _ _ fact570 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1185 : CompactSpace (sp28) :=
  propLogic58 _ _ _ fact572 fact1002 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1186 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic60 _ _ _ fact574 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1187 : ¬(PrespectralSpace (sp28)) :=
  propLogic60 _ _ _ fact576 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1188 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact95 Shared03.fact179 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1189 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic4 _ _ fact1188 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1190 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic58 _ _ _ fact578 fact1189 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1191 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic60 _ _ _ fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1192 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic59 _ _ _ fact720 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1193 : ¬(Finite (sp28)) :=
  propLogic59 _ _ _ fact722 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1194 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact91 Shared03.fact184 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1195 : Countable (sp28) :=
  propLogic58 _ _ _ fact1153 fact1194 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1196 : FirstCountableTopology (sp28) :=
  propLogic58 _ _ _ fact585 fact727 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1197 : SecondCountableTopology (sp28) :=
  propLogic58 _ _ _ fact1158 fact730 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1198 : ¬(BaireSpace (sp28)) :=
  propLogic59 _ _ _ fact732 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1199 : T0Space (sp28) :=
  propLogic58 _ _ _ fact590 fact735 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1200 : TopologyByExample.TDSpace (sp57) :=
  propLogic61 _ _ _ Shared01.fact114 fact555 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1201 : ¬(T1Space (TopologyByExample.OpenExtension ℚ)) :=
  have _h3012 : Nonempty ℚ := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact1202 : ¬(T1Space (sp57)) :=
  propLogic54 _ _ _ fact1201 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1203 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic52 _ _ _ Shared01.fact113 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1204 : ¬(T2Space (sp57)) :=
  propLogic52 _ _ _ Shared01.fact117 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1205 : TopologyByExample.DSpace (sp57) :=
  propLogic61 _ _ _ Shared01.fact86 fact1176 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1206 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic52 _ _ _ Shared01.fact87 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1207 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic52 _ _ _ Shared01.fact88 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1208 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic52 _ _ _ Shared01.fact84 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1209 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic52 _ _ _ Shared01.fact115 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1210 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic52 _ _ _ Shared01.fact90 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1211 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic52 _ _ _ Shared01.fact89 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1212 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic54 _ _ _ fact570 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1213 : CompactSpace (sp57) :=
  propLogic61 _ _ _ Shared01.fact97 fact572 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1214 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic54 _ _ _ fact574 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1215 : ¬(PrespectralSpace (sp57)) :=
  propLogic54 _ _ _ fact576 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1216 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic61 _ _ _ Shared01.fact96 fact578 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1217 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic54 _ _ _ fact580 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1218 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic52 _ _ _ Shared01.fact119 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1219 : ¬(Finite (sp57)) :=
  propLogic52 _ _ _ Shared01.fact110 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1220 : Countable (sp57) :=
  propLogic61 _ _ _ Shared01.fact91 fact1153 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1221 : FirstCountableTopology (sp57) :=
  propLogic61 _ _ _ Shared01.fact112 fact585 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1222 : SecondCountableTopology (sp57) :=
  propLogic61 _ _ _ Shared01.fact111 fact1158 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1223 : ¬(BaireSpace (sp57)) :=
  propLogic52 _ _ _ Shared01.fact94 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1224 : T0Space (sp57) :=
  propLogic61 _ _ _ Shared01.fact116 fact590 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1225 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic52 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1226 : ¬(T1Space (sp39)) :=
  propLogic52 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1227 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic52 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1228 : ¬(T2Space (sp39)) :=
  propLogic52 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1229 : TopologyByExample.DSpace (sp39) :=
  propLogic61 _ _ _ Shared03.fact175 fact1176 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1230 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic70 _ _ Shared01.fact261 («conditional_rule.open-extension-well-filtered» (X := (ℚ)))
private theorem fact1231 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic61 _ _ _ Shared03.fact177 fact1230 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1232 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic70 _ _ Shared01.fact250 («conditional_rule.open-extension-sober» (X := (ℚ)))
private theorem fact1233 : TopologyByExample.SoberSpace (sp39) :=
  propLogic61 _ _ _ Shared03.fact176 fact1232 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1234 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic52 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1235 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic54 _ _ _ fact1132 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1236 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic54 _ _ _ fact566 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1237 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic54 _ _ _ fact568 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1238 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic54 _ _ _ fact570 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1239 : CompactSpace (sp39) :=
  propLogic61 _ _ _ Shared03.fact181 fact572 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1240 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic54 _ _ _ fact574 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1241 : ¬(PrespectralSpace (sp39)) :=
  propLogic54 _ _ _ fact576 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1242 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic61 _ _ _ Shared03.fact180 fact578 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1243 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic54 _ _ _ fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1244 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic52 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1245 : ¬(Finite (sp39)) :=
  propLogic52 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1246 : Countable (sp39) :=
  propLogic61 _ _ _ Shared03.fact184 fact1153 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1247 : FirstCountableTopology (sp39) :=
  propLogic61 _ _ _ Shared03.fact187 fact585 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1248 : SecondCountableTopology (sp39) :=
  propLogic61 _ _ _ Shared03.fact186 fact1158 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1249 : ¬(BaireSpace (sp39)) :=
  propLogic54 _ _ _ fact588 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1250 : T0Space (sp39) :=
  propLogic61 _ _ _ Shared03.fact169 fact590 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1251 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic43 _ _ fact44 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact1252 : ¬(T1Space (sp3)) :=
  have h3115 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3115
  have _h3114 : Nonempty (sp21) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp21)))
private theorem fact1253 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have h3119 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3119
  have _h3118 : Nonempty (sp21) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp21)))
private theorem fact1254 : ¬(T2Space (sp3)) :=
  have h3123 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3123
  have _h3122 : Nonempty (sp21) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp21)))
private theorem fact1255 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic43 _ _ fact48 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1256 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic43 _ _ fact49 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1257 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic43 _ _ fact50 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1258 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic65 _ _ fact51 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1259 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic66 _ _ _ fact52 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1260 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic43 _ _ fact53 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1261 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic43 _ _ fact54 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1262 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic40 _ _ fact56 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1263 : ¬(CompactSpace (sp3)) :=
  propLogic43 _ _ fact57 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1264 : LocallyCompactSpace (sp3) :=
  propLogic40 _ _ fact59 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1265 : ¬(PrespectralSpace (sp3)) :=
  propLogic43 _ _ fact60 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1266 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic43 _ _ fact61 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1267 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic43 _ _ fact62 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1268 : ¬(ZeroDimensionalSpace (sp3)) :=
  have h3153 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3153
  have _h3152 : Nonempty (sp21) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact1269 : ¬(Finite (sp3)) :=
  propLogic43 _ _ fact64 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1270 : ¬(Countable (sp3)) :=
  propLogic43 _ _ fact65 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1271 : ¬(FirstCountableTopology (sp3)) :=
  propLogic43 _ _ fact66 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1272 : ¬(SecondCountableTopology (sp3)) :=
  propLogic43 _ _ fact67 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1273 : BaireSpace (sp3) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1274 : T0Space (sp3) :=
  propLogic40 _ _ fact69 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1275 : ¬(TopologyByExample.TDSpace (sp34)) :=
  have h3170 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3171 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3170
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3171
  have _h3169 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3170
    let h_nonempty := h3171
    exact (inferInstance))
  have _h3172 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact265 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1276 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic59 _ _ _ fact1275 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1277 : ¬(T1Space (sp34)) :=
  have h3178 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3179 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3178
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3179
  have _h3177 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3178
    let h_nonempty := h3179
    exact (inferInstance))
  have _h3180 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact46 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1278 : ¬(T1Space (sp11)) :=
  propLogic59 _ _ _ fact1277 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1279 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have h3186 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3187 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3186
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3187
  have _h3185 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3186
    let h_nonempty := h3187
    exact (inferInstance))
  have _h3188 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact43 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1280 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic59 _ _ _ fact1279 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1281 : ¬(T2Space (sp34)) :=
  have h3194 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3195 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3194
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3195
  have _h3193 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3194
    let h_nonempty := h3195
    exact (inferInstance))
  have _h3196 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact47 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1282 : ¬(T2Space (sp11)) :=
  propLogic59 _ _ _ fact1281 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1283 : ¬(TopologyByExample.DSpace (sp34)) :=
  have h3202 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3203 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3202
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3203
  have _h3201 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3202
    let h_nonempty := h3203
    exact (inferInstance))
  have _h3204 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact37 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1284 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic59 _ _ _ fact1283 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1285 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  have h3210 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3211 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3210
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3211
  have _h3209 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3210
    let h_nonempty := h3211
    exact (inferInstance))
  have _h3212 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact42 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1286 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic59 _ _ _ fact1285 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1287 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  have h3218 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3219 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3218
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3219
  have _h3217 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3218
    let h_nonempty := h3219
    exact (inferInstance))
  have _h3220 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact44 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1288 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic59 _ _ _ fact1287 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1289 : ¬(AlexandrovDiscrete (sp34)) :=
  have h3226 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3227 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3226
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3227
  have _h3225 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3226
    let h_nonempty := h3227
    exact (inferInstance))
  have _h3228 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact246 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1290 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic59 _ _ _ fact1289 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1291 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  have h3234 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3235 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3234
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3235
  have _h3233 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3234
    let h_nonempty := h3235
    exact (inferInstance))
  have _h3236 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact39 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1292 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic59 _ _ _ fact1291 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1293 : ¬(TopologyByExample.BSpace (sp34)) :=
  have h3242 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3243 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3242
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3243
  have _h3241 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3242
    let h_nonempty := h3243
    exact (inferInstance))
  have _h3244 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact248 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1294 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic59 _ _ _ fact1293 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1295 : ¬(TopologyByExample.CSpace (sp34)) :=
  have h3250 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3251 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3250
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3251
  have _h3249 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3250
    let h_nonempty := h3251
    exact (inferInstance))
  have _h3252 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact247 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1296 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic59 _ _ _ fact1295 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1297 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic1 _ _ _ Shared00.fact35 Shared03.fact255 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1298 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic58 _ _ _ Shared03.fact283 fact1297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1299 : CompactSpace (sp34) :=
  propLogic1 _ _ _ Shared00.fact25 Shared03.fact252 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1300 : CompactSpace (sp11) :=
  propLogic58 _ _ _ Shared03.fact279 fact1299 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1301 : LocallyCompactSpace (sp34) :=
  propLogic1 _ _ _ Shared00.fact34 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1302 : LocallyCompactSpace (sp11) :=
  propLogic58 _ _ _ Shared03.fact282 fact1301 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1303 : ¬(PrespectralSpace (sp11)) :=
  propLogic60 _ _ _ Shared03.fact270 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1304 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic60 _ _ _ Shared03.fact278 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1305 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic60 _ _ _ Shared03.fact290 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1306 : ¬(ZeroDimensionalSpace (sp34)) :=
  have h3276 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3277 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3276
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3277
  have _h3275 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3276
    let h_nonempty := h3277
    exact (inferInstance))
  have _h3278 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact48 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1307 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic59 _ _ _ fact1306 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1308 : ¬(Finite (sp34)) :=
  have h3284 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3285 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3284
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3285
  have _h3283 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3284
    let h_nonempty := h3285
    exact (inferInstance))
  have _h3286 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact40 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1309 : ¬(Finite (sp11)) :=
  propLogic59 _ _ _ fact1308 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1310 : ¬(Countable (sp34)) :=
  have h3292 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3293 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3292
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3293
  have _h3291 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3292
    let h_nonempty := h3293
    exact (inferInstance))
  have _h3294 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact36 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1311 : ¬(Countable (sp11)) :=
  propLogic59 _ _ _ fact1310 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1312 : ¬(FirstCountableTopology (sp34)) :=
  have h3300 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3301 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3300
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3301
  have _h3299 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3300
    let h_nonempty := h3301
    exact (inferInstance))
  propLogic48 _ _ Shared03.fact245 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1313 : ¬(FirstCountableTopology (sp11)) :=
  propLogic59 _ _ _ fact1312 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1314 : ¬(SecondCountableTopology (sp34)) :=
  have _h3306 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic48 _ _ Shared00.fact31 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1315 : ¬(SecondCountableTopology (sp11)) :=
  propLogic59 _ _ _ fact1314 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1316 : BaireSpace (sp34) :=
  have h3312 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3313 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3312
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3313
  have _h3311 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3312
    let h_nonempty := h3313
    exact (inferInstance))
  have _h3314 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared00.fact21 Shared03.fact254 Shared03.fact259 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1317 : BaireSpace (sp11) :=
  propLogic58 _ _ _ Shared03.fact274 fact1316 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1318 : T0Space (sp34) :=
  propLogic1 _ _ _ Shared00.fact38 Shared03.fact257 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1319 : T0Space (sp11) :=
  propLogic58 _ _ _ Shared03.fact293 fact1318 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1320 : CompactSpace (sp52) :=
  propLogic22 _ _ _ Shared03.fact279 Shared03.fact252 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1321 : BaireSpace (sp52) :=
  have _h3324 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h3325 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic68 _ _ _ _ _ _ _ Shared03.fact274 Shared03.fact254 Shared03.fact259 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1322 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact45 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1323 : TopologyByExample.TDSpace (sp8) :=
  propLogic58 _ _ _ Shared02.fact236 fact1322 («conditional_rule.sum-t-d» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1324 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h3334 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3335 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3334
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3335
  have _h3333 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3334
    let h_nonempty := h3335
    exact (inferInstance))
  have _h3336 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact46 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1325 : ¬(T1Space (sp8)) :=
  propLogic59 _ _ _ fact1324 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1326 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h3342 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3343 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3342
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3343
  have _h3341 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3342
    let h_nonempty := h3343
    exact (inferInstance))
  have _h3344 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic63 _ _ _ Shared03.fact32 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1327 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic59 _ _ _ fact1326 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1328 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h3350 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3351 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3350
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3351
  have _h3349 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3350
    let h_nonempty := h3351
    exact (inferInstance))
  have _h3352 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact37 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1329 : ¬(T2Space (sp8)) :=
  propLogic59 _ _ _ fact1328 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1330 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h3358 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3359 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3358
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3359
  have _h3357 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3358
    let h_nonempty := h3359
    exact (inferInstance))
  have _h3360 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact37 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1331 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic59 _ _ _ fact1330 («conditional_rule.sum-d-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1332 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h3366 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3367 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3366
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3367
  have _h3365 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3366
    let h_nonempty := h3367
    exact (inferInstance))
  have _h3368 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact42 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1333 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic59 _ _ _ fact1332 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1334 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h3374 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3375 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3374
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3375
  have _h3373 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3374
    let h_nonempty := h3375
    exact (inferInstance))
  have _h3376 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact44 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1335 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic59 _ _ _ fact1334 («conditional_rule.sum-sober» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1336 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h3382 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3383 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3382
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3383
  have _h3381 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3382
    let h_nonempty := h3383
    exact (inferInstance))
  have _h3384 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact16 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1337 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic59 _ _ _ fact1336 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1338 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h3390 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3391 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3390
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3391
  have _h3389 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3390
    let h_nonempty := h3391
    exact (inferInstance))
  have _h3392 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic79 _ _ _ _ _ Shared03.fact34 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1339 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic59 _ _ _ fact1338 («conditional_rule.sum-scott» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1340 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h3398 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3399 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3398
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3399
  have _h3397 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3398
    let h_nonempty := h3399
    exact (inferInstance))
  have _h3400 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact18 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1341 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic59 _ _ _ fact1340 («conditional_rule.sum-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1342 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h3406 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3407 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3406
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3407
  have _h3405 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3406
    let h_nonempty := h3407
    exact (inferInstance))
  have _h3408 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact17 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1343 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic59 _ _ _ fact1342 («conditional_rule.sum-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1344 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact35 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1345 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic58 _ _ _ Shared02.fact250 fact1344 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1346 : ¬(CompactSpace (sp8)) :=
  propLogic60 _ _ _ Shared02.fact243 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1347 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact34 Shared03.fact20 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1348 : LocallyCompactSpace (sp8) :=
  propLogic58 _ _ _ Shared02.fact248 fact1347 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1349 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact26 Shared03.fact19 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1350 : PrespectralSpace (sp8) :=
  propLogic58 _ _ _ Shared02.fact249 fact1349 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1351 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h3428 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3429 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3428
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3429
  have _h3427 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3428
    let h_nonempty := h3429
    exact (inferInstance))
  have _h3430 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared03.fact24 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1352 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic59 _ _ _ fact1351 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1353 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h3436 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3437 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3436
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3437
  have _h3435 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3436
    let h_nonempty := h3437
    exact (inferInstance))
  have _h3438 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact33 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1354 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic59 _ _ _ fact1353 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1355 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h3444 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3445 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3444
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3445
  have _h3443 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3444
    let h_nonempty := h3445
    exact (inferInstance))
  have _h3446 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact14 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1356 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic59 _ _ _ fact1355 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1357 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h3452 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3453 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3452
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3453
  have _h3451 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3452
    let h_nonempty := h3453
    exact (inferInstance))
  have _h3454 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact29 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1358 : ¬(Finite (sp8)) :=
  propLogic59 _ _ _ fact1357 («conditional_rule.sum-finite» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1359 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h3460 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3461 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3460
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3461
  have _h3459 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3460
    let h_nonempty := h3461
    exact (inferInstance))
  have _h3462 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact27 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1360 : ¬(Countable (sp8)) :=
  propLogic59 _ _ _ fact1359 («conditional_rule.sum-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1361 : ¬(FirstCountableTopology (sp8)) :=
  propLogic60 _ _ _ Shared02.fact231 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1362 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h3469 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ Shared00.fact31 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1363 : ¬(SecondCountableTopology (sp8)) :=
  propLogic59 _ _ _ fact1362 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1364 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have h3475 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3476 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3475
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3476
  have _h3474 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3475
    let h_nonempty := h3476
    exact (inferInstance))
  have _h3477 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared00.fact21 Shared03.fact20 Shared03.fact22 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1365 : BaireSpace (sp8) :=
  propLogic58 _ _ _ Shared02.fact240 fact1364 («conditional_rule.sum-baire» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1366 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact38 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1367 : T0Space (sp8) :=
  propLogic58 _ _ _ Shared02.fact258 fact1366 («conditional_rule.sum-t0» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1368 : TopologyByExample.TDSpace (sp38) :=
  propLogic22 _ _ _ Shared02.fact236 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1369 : T1Space (sp38) :=
  propLogic22 _ _ _ Shared02.fact235 Shared03.fact13 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1370 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h3489 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h3490 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic50 _ _ _ Shared03.fact32 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1371 : ¬(T2Space (sp38)) :=
  have _h3493 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h3494 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact37 («conditional_rule.product-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1372 : TopologyByExample.DSpace (sp38) :=
  propLogic22 _ _ _ Shared02.fact254 Shared03.fact28 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1373 : TopologyByExample.SoberSpace (sp38) :=
  propLogic22 _ _ _ Shared02.fact257 Shared03.fact21 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1374 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic0 _ _ fact1373 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp38)))
private theorem fact1375 : ¬(AlexandrovDiscrete (sp38)) :=
  have _h3503 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h3504 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact16 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1376 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  have _h3507 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h3508 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic42 _ _ _ _ _ Shared03.fact34 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1377 : ¬(TopologyByExample.BSpace (sp38)) :=
  have _h3511 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h3512 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact18 («conditional_rule.product-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1378 : ¬(TopologyByExample.CSpace (sp38)) :=
  have _h3515 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h3516 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact17 («conditional_rule.product-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1379 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic22 _ _ _ Shared02.fact250 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1380 : ¬(CompactSpace (sp38)) :=
  have _h3521 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h3522 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ Shared02.fact243 («conditional_rule.product-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1381 : LocallyCompactSpace (sp38) :=
  propLogic22 _ _ _ Shared02.fact248 Shared03.fact20 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1382 : PrespectralSpace (sp38) :=
  propLogic22 _ _ _ Shared02.fact249 Shared03.fact19 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1383 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  have _h3529 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h3530 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic76 _ _ _ _ _ Shared03.fact24 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1384 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  have _h3533 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h3534 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact33 («conditional_rule.product-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1385 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h3537 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h3538 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact14 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1386 : ¬(Finite (sp38)) :=
  have _h3541 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h3542 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact29 («conditional_rule.product-finite» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1387 : ¬(Countable (sp38)) :=
  have _h3545 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h3546 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact27 («conditional_rule.product-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1388 : ¬(FirstCountableTopology (sp38)) :=
  have _h3549 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ Shared02.fact231 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1389 : ¬(SecondCountableTopology (sp38)) :=
  have _h3552 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ Shared02.fact256 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1390 : BaireSpace (sp38) :=
  have _h3555 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h3556 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic68 _ _ _ _ _ _ _ Shared02.fact240 Shared03.fact20 Shared03.fact22 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1391 : T0Space (sp38) :=
  propLogic22 _ _ _ Shared02.fact258 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1392 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact265 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1393 : ¬(T1Space (sp7)) :=
  propLogic59 _ _ _ fact1324 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1394 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic59 _ _ _ fact1326 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1395 : ¬(T2Space (sp7)) :=
  propLogic59 _ _ _ fact1328 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1396 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic59 _ _ _ fact1330 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1397 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic59 _ _ _ fact1332 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1398 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic59 _ _ _ fact1334 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1399 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic59 _ _ _ fact1336 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1400 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic59 _ _ _ fact1338 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1401 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic59 _ _ _ fact1340 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1402 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic59 _ _ _ fact1342 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1403 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic58 _ _ _ Shared03.fact255 fact1344 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1404 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic1 _ _ _ Shared00.fact25 Shared03.fact25 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1405 : CompactSpace (sp7) :=
  propLogic58 _ _ _ Shared03.fact252 fact1404 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1406 : LocallyCompactSpace (sp7) :=
  propLogic58 _ _ _ Shared03.fact254 fact1347 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1407 : PrespectralSpace (sp7) :=
  propLogic58 _ _ _ Shared03.fact253 fact1349 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1408 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic59 _ _ _ fact1351 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1409 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic59 _ _ _ fact1353 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1410 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic59 _ _ _ fact1355 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1411 : ¬(Finite (sp7)) :=
  propLogic59 _ _ _ fact1357 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1412 : ¬(Countable (sp7)) :=
  propLogic59 _ _ _ fact1359 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1413 : ¬(FirstCountableTopology (sp7)) :=
  propLogic60 _ _ _ Shared03.fact245 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1414 : ¬(SecondCountableTopology (sp7)) :=
  propLogic59 _ _ _ fact1362 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1415 : BaireSpace (sp7) :=
  propLogic58 _ _ _ Shared03.fact249 fact1364 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1416 : T0Space (sp7) :=
  propLogic58 _ _ _ Shared03.fact257 fact1366 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1417 : ¬(TopologyByExample.TDSpace (sp46)) :=
  have _h3611 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h3612 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact265 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1418 : ¬(T1Space (sp46)) :=
  have _h3615 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h3616 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact241 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1419 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h3619 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h3620 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact231 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1420 : ¬(T2Space (sp46)) :=
  have _h3623 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h3624 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact242 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1421 : TopologyByExample.DSpace (sp46) :=
  propLogic1 _ _ _ Shared03.fact227 Shared03.fact260 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1422 : TopologyByExample.SoberSpace (sp46) :=
  propLogic1 _ _ _ Shared03.fact238 Shared03.fact258 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1423 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic0 _ _ fact1422 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp46)))
private theorem fact1424 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h3633 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h3634 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact246 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1425 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h3637 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h3638 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic79 _ _ _ _ _ Shared03.fact263 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1426 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h3641 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h3642 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact248 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1427 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h3645 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h3646 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact247 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1428 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic1 _ _ _ Shared03.fact225 Shared03.fact255 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1429 : CompactSpace (sp46) :=
  propLogic1 _ _ _ Shared03.fact221 Shared03.fact252 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1430 : LocallyCompactSpace (sp46) :=
  propLogic1 _ _ _ Shared03.fact224 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1431 : PrespectralSpace (sp46) :=
  propLogic1 _ _ _ Shared03.fact222 Shared03.fact253 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1432 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  have _h3657 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h3658 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic64 _ _ _ _ _ Shared03.fact220 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1433 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  have _h3661 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h3662 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact233 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1434 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h3665 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h3666 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact244 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1435 : ¬(Finite (sp46)) :=
  have _h3669 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h3670 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact228 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1436 : ¬(Countable (sp46)) :=
  have _h3673 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h3674 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact256 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1437 : ¬(FirstCountableTopology (sp46)) :=
  have _h3677 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic48 _ _ Shared03.fact245 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1438 : ¬(SecondCountableTopology (sp46)) :=
  have _h3680 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic48 _ _ Shared03.fact264 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1439 : BaireSpace (sp46) :=
  have _h3683 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h3684 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared03.fact218 Shared03.fact254 Shared03.fact259 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1440 : T0Space (sp46) :=
  propLogic1 _ _ _ Shared03.fact239 Shared03.fact257 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1441 : TopologyByExample.TDSpace (sp53) :=
  propLogic70 _ _ Shared02.fact236 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1442 : ¬(T1Space (sp53)) :=
  have _h3691 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1443 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h3694 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1444 : ¬(T2Space (sp53)) :=
  have _h3697 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1445 : TopologyByExample.DSpace (sp53) :=
  propLogic70 _ _ Shared02.fact254 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1446 : TopologyByExample.KCSpace TopologyByExample.ThomasPlank :=
  propLogic4 _ _ Shared02.fact234 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1447 : TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank :=
  propLogic0 _ _ fact1446 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1448 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic70 _ _ fact1447 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1449 : TopologyByExample.SoberSpace (sp53) :=
  propLogic70 _ _ Shared02.fact257 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1450 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic48 _ _ Shared02.fact232 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1451 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic71 _ _ _ Shared02.fact255 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1452 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic69 _ _ Shared02.fact238 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1453 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic69 _ _ Shared02.fact237 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1454 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic70 _ _ Shared02.fact250 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1455 : ¬(CompactSpace (sp53)) :=
  propLogic69 _ _ Shared02.fact243 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1456 : LocallyCompactSpace (sp53) :=
  propLogic70 _ _ Shared02.fact248 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1457 : PrespectralSpace (sp53) :=
  propLogic70 _ _ Shared02.fact249 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1458 : TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank :=
  propLogic4 _ _ fact1446 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1459 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic70 _ _ fact1458 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1460 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank) :=
  propLogic10 _ _ Shared02.fact243 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1461 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic69 _ _ fact1460 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1462 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h3734 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1463 : ¬(Finite TopologyByExample.ThomasPlank) :=
  propLogic5 _ _ Shared02.fact256 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1464 : ¬(Finite (sp53)) :=
  propLogic69 _ _ fact1463 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1465 : ¬(Countable (sp53)) :=
  propLogic69 _ _ Shared02.fact253 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1466 : ¬(FirstCountableTopology (sp53)) :=
  propLogic69 _ _ Shared02.fact231 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1467 : ¬(SecondCountableTopology (sp53)) :=
  propLogic69 _ _ Shared02.fact256 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1468 : BaireSpace (sp53) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1469 : T0Space (sp53) :=
  propLogic70 _ _ Shared02.fact258 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1470 : TopologyByExample.TDSpace (sp54) :=
  propLogic70 _ _ Shared02.fact236 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1471 : ¬(T1Space (sp54)) :=
  have _h3753 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1472 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h3756 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1473 : ¬(T2Space (sp54)) :=
  have _h3759 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1474 : TopologyByExample.DSpace (sp54) :=
  propLogic70 _ _ Shared02.fact254 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1475 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic70 _ _ fact1447 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1476 : TopologyByExample.SoberSpace (sp54) :=
  propLogic70 _ _ Shared02.fact257 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1477 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic69 _ _ Shared02.fact232 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1478 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic69 _ _ Shared02.fact255 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1479 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic69 _ _ Shared02.fact238 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1480 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic69 _ _ Shared02.fact237 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1481 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic70 _ _ Shared02.fact250 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1482 : CompactSpace (sp54) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1483 : LocallyCompactSpace (sp54) :=
  propLogic70 _ _ Shared02.fact248 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1484 : PrespectralSpace (sp54) :=
  propLogic70 _ _ Shared02.fact249 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1485 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic70 _ _ fact1458 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1486 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic69 _ _ fact1460 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1487 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h3788 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1488 : ¬(Finite (sp54)) :=
  propLogic69 _ _ fact1463 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1489 : ¬(Countable (sp54)) :=
  propLogic69 _ _ Shared02.fact253 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1490 : ¬(FirstCountableTopology (sp54)) :=
  propLogic69 _ _ Shared02.fact231 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1491 : ¬(SecondCountableTopology (sp54)) :=
  propLogic69 _ _ Shared02.fact256 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1492 : BaireSpace (sp54) :=
  propLogic70 _ _ Shared02.fact240 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1493 : T0Space (sp54) :=
  propLogic70 _ _ Shared02.fact258 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1494 : PrespectralSpace (sp34) :=
  propLogic1 _ _ _ Shared00.fact26 Shared03.fact253 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1495 : TopologicalSpace.NoetherianSpace (sp34) :=
  propLogic1 _ _ _ Shared00.fact23 Shared03.fact250 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1496 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic4 _ _ fact1495 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp34)))
private theorem fact1497 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic43 _ _ fact686 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1498 : ¬(T1Space (sp4)) :=
  have h3813 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3813
  have h3814 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h3814
  have h3812 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h3812
  have _h3811 : Nonempty (sp25) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact1499 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have h3819 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3819
  have h3820 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h3820
  have h3818 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h3818
  have _h3817 : Nonempty (sp25) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact1500 : ¬(T2Space (sp4)) :=
  have h3825 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3825
  have h3826 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h3826
  have h3824 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h3824
  have _h3823 : Nonempty (sp25) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact1501 : TopologyByExample.DSpace (sp4) :=
  propLogic40 _ _ fact695 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1502 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic43 _ _ fact697 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1503 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic43 _ _ fact699 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1504 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic65 _ _ fact701 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1505 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic66 _ _ _ fact703 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1506 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic43 _ _ fact705 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1507 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic43 _ _ fact707 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1508 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic43 _ _ fact709 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1509 : ¬(CompactSpace (sp4)) :=
  propLogic43 _ _ fact711 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1510 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic43 _ _ fact713 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1511 : ¬(PrespectralSpace (sp4)) :=
  propLogic43 _ _ fact715 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1512 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic43 _ _ fact717 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1513 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic43 _ _ fact719 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1514 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h3857 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3857
  have h3858 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h3858
  have h3856 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h3856
  have _h3855 : Nonempty (sp25) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1515 : ¬(Finite (sp4)) :=
  propLogic43 _ _ fact723 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1516 : ¬(Countable (sp4)) :=
  propLogic43 _ _ fact725 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1517 : FirstCountableTopology (sp4) :=
  propLogic40 _ _ fact728 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1518 : SecondCountableTopology (sp4) :=
  propLogic40 _ _ fact731 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1519 : BaireSpace (sp4) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1520 : T0Space (sp4) :=
  propLogic40 _ _ fact736 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1521 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic69 _ _ fact818 («conditional_rule.closed-extension-t-d» (X := (sp6)))
private theorem fact1522 : ¬(T1Space (sp0)) :=
  propLogic10 _ _ fact1521 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1523 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic69 _ _ fact833 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1524 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic10 _ _ fact1523 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1525 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic45 _ («conditional_rule.closed-extension-path-connected» (X := (sp6)))
private theorem fact1526 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have h3887 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3887
  have h3888 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h3888
  have h3886 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h3886
  have _h3885 : Nonempty (sp25) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp25)))
private theorem fact1527 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic48 _ _ fact1526 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp6)))
private theorem fact1528 : ¬(T2Space (sp0)) :=
  propLogic15 _ _ _ fact1525 fact1527 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1529 : TopologyByExample.DSpace (sp0) :=
  propLogic70 _ _ fact822 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1530 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic69 _ _ fact823 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1531 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic69 _ _ fact824 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1532 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic48 _ _ fact825 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1533 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic71 _ _ _ fact826 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1534 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic69 _ _ fact827 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1535 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic69 _ _ fact828 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1536 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic69 _ _ fact829 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1537 : CompactSpace (sp0) :=
  propLogic70 _ _ fact830 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1538 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic69 _ _ fact831 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1539 : ¬(PrespectralSpace (sp0)) :=
  propLogic69 _ _ fact832 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1540 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic69 _ _ fact834 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1541 : LocallyPathConnectedSpace (sp0) :=
  propLogic45 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp6)))
private theorem fact1542 : LocallyConnectedSpace (sp0) :=
  propLogic4 _ _ fact1541 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp0)))
private theorem fact1543 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic8 _ _ _ fact1542 fact1532 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp0)))
private theorem fact1544 : ¬(Finite (sp0)) :=
  propLogic69 _ _ fact836 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1545 : ¬(Countable (sp0)) :=
  propLogic69 _ _ fact837 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1546 : FirstCountableTopology (sp0) :=
  propLogic70 _ _ fact838 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1547 : SecondCountableTopology (sp0) :=
  propLogic70 _ _ fact839 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1548 : BaireSpace (sp0) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1549 : T0Space (sp0) :=
  propLogic70 _ _ fact841 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1550 : TopologyByExample.TDSpace (sp9) :=
  propLogic40 _ _ fact843 («conditional_rule.closed-extension-t-d» (X := (sp29)))
private theorem fact1551 : ¬(T1Space (sp9)) :=
  have h3939 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3939
  have h3938 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3939
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3938
  have _h3937 : Nonempty (sp29) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1552 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have h3944 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3944
  have h3943 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3944
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3943
  have _h3942 : Nonempty (sp29) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1553 : ¬(T2Space (sp9)) :=
  have h3949 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3949
  have h3948 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3949
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3948
  have _h3947 : Nonempty (sp29) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1554 : TopologyByExample.DSpace (sp9) :=
  propLogic40 _ _ fact849 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1555 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic43 _ _ fact850 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1556 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic43 _ _ fact851 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1557 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic65 _ _ fact852 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1558 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic66 _ _ _ fact853 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1559 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic43 _ _ fact854 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1560 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic43 _ _ fact855 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1561 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic43 _ _ fact857 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1562 : CompactSpace (sp9) :=
  propLogic40 _ _ fact859 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1563 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic43 _ _ fact861 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1564 : ¬(PrespectralSpace (sp9)) :=
  propLogic43 _ _ fact863 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1565 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic43 _ _ fact865 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1566 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic43 _ _ fact867 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1567 : ¬(ZeroDimensionalSpace (sp9)) :=
  have h3980 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3980
  have h3979 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3980
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3979
  have _h3978 : Nonempty (sp29) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1568 : ¬(Finite (sp9)) :=
  propLogic43 _ _ fact869 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1569 : ¬(Countable (sp9)) :=
  propLogic43 _ _ fact871 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1570 : FirstCountableTopology (sp9) :=
  propLogic40 _ _ fact873 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1571 : SecondCountableTopology (sp9) :=
  propLogic40 _ _ fact875 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1572 : BaireSpace (sp9) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1573 : T0Space (sp9) :=
  propLogic40 _ _ fact878 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1574 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic43 _ _ fact914 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1575 : ¬(T1Space (sp13)) :=
  have h3998 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3998
  have h3999 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3999
  have _h3997 : Nonempty (sp35) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1576 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have h4003 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h4003
  have h4004 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h4004
  have _h4002 : Nonempty (sp35) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1577 : ¬(T2Space (sp13)) :=
  have h4008 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h4008
  have h4009 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h4009
  have _h4007 : Nonempty (sp35) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1578 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic43 _ _ fact918 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1579 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic43 _ _ fact919 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1580 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic43 _ _ fact920 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1581 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic65 _ _ fact921 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1582 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic66 _ _ _ fact922 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1583 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic43 _ _ fact923 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1584 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic43 _ _ fact924 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1585 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic40 _ _ fact925 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1586 : ¬(CompactSpace (sp13)) :=
  propLogic43 _ _ fact926 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1587 : LocallyCompactSpace (sp13) :=
  propLogic40 _ _ fact927 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1588 : ¬(PrespectralSpace (sp13)) :=
  propLogic43 _ _ fact928 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1589 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic43 _ _ fact929 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1590 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic43 _ _ fact930 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1591 : ¬(ZeroDimensionalSpace (sp13)) :=
  have h4039 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h4039
  have h4040 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h4040
  have _h4038 : Nonempty (sp35) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1592 : ¬(Finite (sp13)) :=
  propLogic43 _ _ fact932 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1593 : ¬(Countable (sp13)) :=
  propLogic43 _ _ fact933 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1594 : FirstCountableTopology (sp13) :=
  propLogic40 _ _ fact934 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1595 : SecondCountableTopology (sp13) :=
  propLogic40 _ _ fact935 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1596 : BaireSpace (sp13) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1597 : T0Space (sp13) :=
  propLogic40 _ _ fact937 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1598 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic69 _ _ fact962 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact1599 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic69 _ _ fact966 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1600 : ¬(T1Space (sp1)) :=
  propLogic10 _ _ fact1599 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1601 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic69 _ _ fact977 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1602 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic10 _ _ fact1601 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1603 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic45 _ («conditional_rule.closed-extension-path-connected» (X := (sp17)))
private theorem fact1604 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp17)) :=
  have h4070 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h4070
  have h4071 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h4071
  have _h4069 : Nonempty (sp35) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp35)))
private theorem fact1605 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic48 _ _ fact1604 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp17)))
private theorem fact1606 : ¬(T2Space (sp1)) :=
  propLogic15 _ _ _ fact1603 fact1605 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1607 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic69 _ _ fact967 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1608 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic69 _ _ fact968 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1609 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic48 _ _ fact969 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1610 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic71 _ _ _ fact970 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1611 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic69 _ _ fact971 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1612 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic69 _ _ fact972 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1613 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic70 _ _ fact973 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1614 : CompactSpace (sp1) :=
  propLogic70 _ _ fact974 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1615 : LocallyCompactSpace (sp1) :=
  propLogic70 _ _ fact975 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1616 : ¬(PrespectralSpace (sp1)) :=
  propLogic69 _ _ fact976 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1617 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic69 _ _ fact978 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1618 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic15 _ _ _ fact1615 fact1616 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp1)))
private theorem fact1619 : ¬(Finite (sp1)) :=
  propLogic69 _ _ fact980 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1620 : ¬(Countable (sp1)) :=
  propLogic69 _ _ fact981 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1621 : FirstCountableTopology (sp1) :=
  propLogic70 _ _ fact982 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1622 : SecondCountableTopology (sp1) :=
  propLogic70 _ _ fact983 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1623 : BaireSpace (sp1) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1624 : T0Space (sp1) :=
  propLogic70 _ _ fact985 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1625 : TopologyByExample.TDSpace (sp26) :=
  propLogic40 _ _ fact640 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact1626 : ¬(T1Space (sp26)) :=
  have h4115 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h4115
  have h4116 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h4116
  have _h4114 : Nonempty (sp51) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1627 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have h4120 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h4120
  have h4121 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h4121
  have _h4119 : Nonempty (sp51) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1628 : ¬(T2Space (sp26)) :=
  have h4125 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h4125
  have h4126 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h4126
  have _h4124 : Nonempty (sp51) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1629 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic43 _ _ fact648 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1630 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic43 _ _ fact650 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1631 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic43 _ _ fact652 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1632 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic65 _ _ fact654 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1633 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic66 _ _ _ fact656 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1634 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic43 _ _ fact658 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1635 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic43 _ _ fact660 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1636 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic40 _ _ fact986 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1637 : CompactSpace (sp26) :=
  propLogic40 _ _ fact987 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1638 : LocallyCompactSpace (sp26) :=
  propLogic40 _ _ fact988 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1639 : ¬(PrespectralSpace (sp26)) :=
  propLogic43 _ _ fact665 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1640 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic43 _ _ fact667 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1641 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic43 _ _ fact669 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1642 : ¬(ZeroDimensionalSpace (sp26)) :=
  have h4156 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h4156
  have h4157 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h4157
  have _h4155 : Nonempty (sp51) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1643 : ¬(Finite (sp26)) :=
  propLogic43 _ _ fact673 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1644 : ¬(Countable (sp26)) :=
  propLogic43 _ _ fact675 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1645 : FirstCountableTopology (sp26) :=
  propLogic40 _ _ fact677 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1646 : SecondCountableTopology (sp26) :=
  propLogic40 _ _ fact679 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1647 : BaireSpace (sp26) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1648 : T0Space (sp26) :=
  propLogic40 _ _ fact683 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1649 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic43 _ _ fact989 («conditional_rule.closed-extension-t-d» (X := (sp31)))
private theorem fact1650 : ¬(T1Space (sp10)) :=
  have h4175 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h4175
  have _h4174 : Nonempty (sp31) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1651 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have h4179 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h4179
  have _h4178 : Nonempty (sp31) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1652 : ¬(T2Space (sp10)) :=
  have h4183 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h4183
  have _h4182 : Nonempty (sp31) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1653 : TopologyByExample.DSpace (sp10) :=
  propLogic40 _ _ fact993 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1654 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic43 _ _ fact994 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1655 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic43 _ _ fact995 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1656 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic65 _ _ fact996 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1657 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic66 _ _ _ fact997 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1658 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic43 _ _ fact998 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1659 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic43 _ _ fact999 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1660 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic40 _ _ fact1001 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1661 : CompactSpace (sp10) :=
  propLogic40 _ _ fact1003 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1662 : LocallyCompactSpace (sp10) :=
  propLogic40 _ _ fact1005 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1663 : ¬(PrespectralSpace (sp10)) :=
  propLogic43 _ _ fact1006 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1664 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic43 _ _ fact1007 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1665 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic43 _ _ fact1008 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1666 : ¬(ZeroDimensionalSpace (sp10)) :=
  have h4213 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h4213
  have _h4212 : Nonempty (sp31) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1667 : ¬(Finite (sp10)) :=
  propLogic43 _ _ fact1010 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1668 : ¬(Countable (sp10)) :=
  propLogic43 _ _ fact1011 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1669 : FirstCountableTopology (sp10) :=
  propLogic40 _ _ fact1012 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1670 : SecondCountableTopology (sp10) :=
  propLogic40 _ _ fact1013 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1671 : BaireSpace (sp10) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1672 : T0Space (sp10) :=
  propLogic40 _ _ fact1015 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1673 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic22 _ _ _ Shared03.fact283 Shared03.fact183 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1674 : CompactSpace (sp48) :=
  propLogic22 _ _ _ Shared03.fact279 Shared03.fact181 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1675 : LocallyCompactSpace (sp48) :=
  propLogic22 _ _ _ Shared03.fact282 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1676 : BaireSpace (sp48) :=
  have _h4234 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h4235 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic68 _ _ _ _ _ _ _ Shared03.fact274 Shared03.fact174 Shared03.fact177 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1677 : TopologyByExample.TDSpace (sp55) :=
  propLogic70 _ _ Shared03.fact276 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Telophase)))
private theorem fact1678 : ¬(T1Space (sp55)) :=
  have _h4240 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Telophase)))
private theorem fact1679 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h4243 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Telophase)))
private theorem fact1680 : ¬(T2Space (sp55)) :=
  have _h4246 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Telophase)))
private theorem fact1681 : TopologyByExample.DSpace (sp55) :=
  propLogic70 _ _ Shared03.fact286 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Telophase)))
private theorem fact1682 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic70 _ _ Shared03.fact295 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Telophase)))
private theorem fact1683 : TopologyByExample.SoberSpace (sp55) :=
  propLogic70 _ _ Shared03.fact292 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Telophase)))
private theorem fact1684 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic69 _ _ Shared03.fact272 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Telophase)))
private theorem fact1685 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic69 _ _ Shared03.fact291 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Telophase)))
private theorem fact1686 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic69 _ _ Shared03.fact271 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Telophase)))
private theorem fact1687 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic69 _ _ Shared03.fact277 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Telophase)))
private theorem fact1688 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic70 _ _ Shared03.fact283 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1689 : CompactSpace (sp55) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1690 : LocallyCompactSpace (sp55) :=
  propLogic70 _ _ Shared03.fact282 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1691 : ¬(PrespectralSpace (sp55)) :=
  propLogic69 _ _ Shared03.fact270 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Telophase)))
private theorem fact1692 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic69 _ _ Shared03.fact278 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Telophase)))
private theorem fact1693 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic69 _ _ Shared03.fact290 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Telophase)))
private theorem fact1694 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h4275 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Telophase)))
private theorem fact1695 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Telophase) :=
  propLogic20 _ _ _ Shared03.fact280 Shared03.fact284 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
private theorem fact1696 : ¬(Finite TopologyByExample.Telophase) :=
  propLogic7 _ _ _ Shared03.fact293 fact1695 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Telophase)))
private theorem fact1697 : ¬(Finite (sp55)) :=
  propLogic69 _ _ fact1696 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Telophase)))
private theorem fact1698 : ¬(Countable (sp55)) :=
  propLogic69 _ _ Shared03.fact285 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1699 : FirstCountableTopology (sp55) :=
  propLogic70 _ _ Shared03.fact288 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1700 : SecondCountableTopology (sp55) :=
  propLogic70 _ _ Shared03.fact287 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1701 : BaireSpace (sp55) :=
  propLogic70 _ _ Shared03.fact274 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Telophase)))
private theorem fact1702 : T0Space (sp55) :=
  propLogic70 _ _ Shared03.fact293 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Telophase)))
private theorem fact1703 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic43 _ _ fact1172 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact1704 : ¬(T1Space (sp5)) :=
  have h4299 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4299
  have h4298 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4299
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4298
  have h4300 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h4300
  have h4297 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h4297
  have _h4296 : Nonempty (sp28) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp28)))
private theorem fact1705 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have h4306 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4306
  have h4305 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4306
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4305
  have h4307 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h4307
  have h4304 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h4304
  have _h4303 : Nonempty (sp28) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp28)))
private theorem fact1706 : ¬(T2Space (sp5)) :=
  have h4313 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4313
  have h4312 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4313
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4312
  have h4314 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h4314
  have h4311 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h4311
  have _h4310 : Nonempty (sp28) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp28)))
private theorem fact1707 : TopologyByExample.DSpace (sp5) :=
  propLogic40 _ _ fact1177 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1708 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic43 _ _ fact1178 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1709 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic43 _ _ fact1179 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1710 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic65 _ _ fact1180 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1711 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic66 _ _ _ fact1181 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1712 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic43 _ _ fact1182 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1713 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic43 _ _ fact1183 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1714 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic43 _ _ fact1184 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1715 : CompactSpace (sp5) :=
  propLogic40 _ _ fact1185 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1716 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic43 _ _ fact1186 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1717 : ¬(PrespectralSpace (sp5)) :=
  propLogic43 _ _ fact1187 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1718 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic40 _ _ fact1190 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1719 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic43 _ _ fact1191 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1720 : ¬(ZeroDimensionalSpace (sp5)) :=
  have h4346 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4346
  have h4345 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4346
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4345
  have h4347 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h4347
  have h4344 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h4344
  have _h4343 : Nonempty (sp28) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact1721 : ¬(Finite (sp5)) :=
  propLogic43 _ _ fact1193 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1722 : Countable (sp5) :=
  propLogic40 _ _ fact1195 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1723 : FirstCountableTopology (sp5) :=
  propLogic40 _ _ fact1196 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1724 : SecondCountableTopology (sp5) :=
  propLogic40 _ _ fact1197 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1725 : BaireSpace (sp5) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1726 : T0Space (sp5) :=
  propLogic40 _ _ fact1199 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1727 : TopologyByExample.TDSpace (sp30) :=
  propLogic40 _ _ fact1200 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact1728 : ¬(T1Space (sp30)) :=
  have h4366 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4366
  have h4365 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4366
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4365
  have _h4364 : Nonempty (sp57) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp57)))
private theorem fact1729 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have h4371 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4371
  have h4370 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4371
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4370
  have _h4369 : Nonempty (sp57) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp57)))
private theorem fact1730 : ¬(T2Space (sp30)) :=
  have h4376 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4376
  have h4375 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4376
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4375
  have _h4374 : Nonempty (sp57) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp57)))
private theorem fact1731 : TopologyByExample.DSpace (sp30) :=
  propLogic40 _ _ fact1205 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1732 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic43 _ _ fact1206 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1733 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic43 _ _ fact1207 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1734 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic65 _ _ fact1208 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1735 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic66 _ _ _ fact1209 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1736 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic43 _ _ fact1210 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1737 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic43 _ _ fact1211 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1738 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic43 _ _ fact1212 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1739 : CompactSpace (sp30) :=
  propLogic40 _ _ fact1213 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1740 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic43 _ _ fact1214 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1741 : ¬(PrespectralSpace (sp30)) :=
  propLogic43 _ _ fact1215 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1742 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic40 _ _ fact1216 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1743 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic43 _ _ fact1217 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1744 : ¬(ZeroDimensionalSpace (sp30)) :=
  have h4407 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4407
  have h4406 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h4407
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h4406
  have _h4405 : Nonempty (sp57) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1745 : ¬(Finite (sp30)) :=
  propLogic43 _ _ fact1219 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1746 : Countable (sp30) :=
  propLogic40 _ _ fact1220 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1747 : FirstCountableTopology (sp30) :=
  propLogic40 _ _ fact1221 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1748 : SecondCountableTopology (sp30) :=
  propLogic40 _ _ fact1222 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1749 : BaireSpace (sp30) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1750 : T0Space (sp30) :=
  propLogic40 _ _ fact1224 («conditional_rule.closed-extension-t0» (X := (sp57)))
-- 00001110000000000000000: sum(rationals, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact1, fact3, fact5, fact7, fact9, fact12, fact13, fact15, fact17, fact19, fact21, fact22, fact23, fact24, fact26, fact28, fact30, fact32, fact34, fact36, fact38, fact40, fact41⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (112 : Nat).testBit i.val) :=
  Core.mk_realises 112 (dec_false fact1) (dec_false fact3) (dec_false fact5) (dec_false fact7) (dec_true fact9) (dec_true fact12) (dec_true fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact30) (dec_false fact32) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact41)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (112 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact43, realises8⟩
-- 00000000000101000000000: sum(real-scott, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact56, fact57, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (10240 : Nat).testBit i.val) :=
  Core.mk_realises 10240 (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_true fact56) (dec_false fact57) (dec_true fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact69, realises27⟩
-- 00000000000111000000000: sum(telophase, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact71, fact73, fact75, fact77, fact79, fact81, fact83, fact85, fact87, fact89, fact91, fact93, fact95, fact97, fact98, fact99, fact100, fact102, fact104, fact106, fact108, fact110, fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (14336 : Nat).testBit i.val) :=
  Core.mk_realises 14336 (dec_false fact71) (dec_false fact73) (dec_false fact75) (dec_false fact77) (dec_false fact79) (dec_false fact81) (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_true fact93) (dec_true fact95) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact114, realises35⟩
-- 00001000000111000000000: sum(telophase, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact116, fact118, fact120, fact122, fact124, fact126, fact128, fact130, fact132, fact134, fact136, fact138, fact140, fact142, fact143, fact144, fact145, fact147, fact149, fact151, fact153, fact155, fact157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (14352 : Nat).testBit i.val) :=
  Core.mk_realises 14352 (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_false fact122) (dec_true fact124) (dec_false fact126) (dec_false fact128) (dec_false fact130) (dec_false fact132) (dec_false fact134) (dec_false fact136) (dec_true fact138) (dec_true fact140) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_false fact153) (dec_false fact155) (dec_false fact157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact159, realises37⟩
-- 10000000000101100000000: sum(thomas-plank, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact161, fact163, fact165, fact167, fact169, fact171, fact173, fact175, fact177, fact179, fact181, fact183, fact184, fact186, fact188, fact190, fact192, fact194, fact196, fact198, fact199, fact200, fact202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (26625 : Nat).testBit i.val) :=
  Core.mk_realises 26625 (dec_true fact161) (dec_false fact163) (dec_false fact165) (dec_false fact167) (dec_false fact169) (dec_false fact171) (dec_false fact173) (dec_false fact175) (dec_false fact177) (dec_false fact179) (dec_false fact181) (dec_true fact183) (dec_false fact184) (dec_true fact186) (dec_true fact188) (dec_false fact190) (dec_false fact192) (dec_false fact194) (dec_false fact196) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26625 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact204, realises44⟩
-- 00000000000111100000000: sum(spec-reals, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (30720 : Nat).testBit i.val) :=
  Core.mk_realises 30720 (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_true fact218) (dec_true fact219) (dec_true fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30720 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact229, realises51⟩
-- 00001000000111100000000: sum(spec-reals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact230, fact231, fact233, fact235, fact237, fact239, fact241, fact243, fact245, fact247, fact249, fact251, fact253, fact255, fact257, fact259, fact261, fact263, fact265, fact267, fact268, fact269, fact271⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (30736 : Nat).testBit i.val) :=
  Core.mk_realises 30736 (dec_false fact230) (dec_false fact231) (dec_false fact233) (dec_false fact235) (dec_true fact237) (dec_false fact239) (dec_false fact241) (dec_false fact243) (dec_false fact245) (dec_false fact247) (dec_false fact249) (dec_true fact251) (dec_true fact253) (dec_true fact255) (dec_true fact257) (dec_false fact259) (dec_false fact261) (dec_false fact263) (dec_false fact265) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact271)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact273, realises53⟩
-- 00001110000000010000000: sum(rationals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) := ⟨fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (32880 : Nat).testBit i.val) :=
  Core.mk_realises 32880 (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_true fact278) (dec_true fact279) (dec_true fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32880 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact297, realises68⟩
-- 10001110000000010000000: product(misra-sparse-limit, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.TDSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) := ⟨fact302, fact304, fact307, fact309, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)) = (fun i ↦ (32881 : Nat).testBit i.val) :=
  Core.mk_realises 32881 (dec_true fact302) (dec_false fact304) (dec_false fact307) (dec_false fact309) (dec_true fact313) (dec_true fact314) (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)), inferInstance, fact332, realises69⟩
-- 00000000000111111000000: product(nat-upper-alexandrov, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) := ⟨fact70, fact72, fact74, fact76, fact78, fact80, fact82, fact84, fact86, fact88, fact90, fact92, fact94, fact96, fact333, fact335, fact334, fact101, fact103, fact105, fact107, fact109, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129024 : Nat).testBit i.val) :=
  Core.mk_realises 129024 (dec_false fact70) (dec_false fact72) (dec_false fact74) (dec_false fact76) (dec_false fact78) (dec_false fact80) (dec_false fact82) (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_true fact92) (dec_true fact94) (dec_true fact96) (dec_true fact333) (dec_true fact335) (dec_true fact334) (dec_false fact101) (dec_false fact103) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)), inferInstance, fact113, realises122⟩
-- 00001000000111111000000: product(cofinite-naturals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact115, fact117, fact119, fact121, fact123, fact125, fact127, fact129, fact131, fact133, fact135, fact137, fact139, fact141, fact336, fact338, fact337, fact146, fact148, fact150, fact152, fact154, fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129040 : Nat).testBit i.val) :=
  Core.mk_realises 129040 (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_true fact123) (dec_false fact125) (dec_false fact127) (dec_false fact129) (dec_false fact131) (dec_false fact133) (dec_false fact135) (dec_true fact137) (dec_true fact139) (dec_true fact141) (dec_true fact336) (dec_true fact338) (dec_true fact337) (dec_false fact146) (dec_false fact148) (dec_false fact150) (dec_false fact152) (dec_false fact154) (dec_false fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129040 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)), inferInstance, fact158, realises124⟩
-- 00001110000000000000100: sum(nat-top-scott, product(tangora-connected-space, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness216 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact339, fact340, fact341, fact342, fact347, fact355, fact356, fact357, fact359, fact361, fact363, fact370, fact375, fact377, fact383, fact385, fact387, fact388, fact389, fact391, fact394, fact400, fact404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises216 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048688 : Nat).testBit i.val) :=
  Core.mk_realises 1048688 (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_true fact347) (dec_true fact355) (dec_true fact356) (dec_false fact357) (dec_false fact359) (dec_false fact361) (dec_false fact363) (dec_false fact370) (dec_false fact375) (dec_false fact377) (dec_false fact383) (dec_false fact385) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact391) (dec_true fact394) (dec_false fact400) (dec_false fact404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact407, realises216⟩
-- 10001110000000000000100: product(tangora-connected-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness217 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact409, fact410, fact411, fact412, fact413, fact415, fact414, fact419, fact421, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact437, fact438, fact439, fact440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises217 : Core.studyRow ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (1048689 : Nat).testBit i.val) :=
  Core.mk_realises 1048689 (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_true fact413) (dec_true fact415) (dec_true fact414) (dec_false fact419) (dec_false fact421) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact437) (dec_true fact438) (dec_false fact439) (dec_false fact440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048689 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact441, realises217⟩
-- 11001110000000000000100: product(tangora-connected-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness218 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact442, fact443, fact444, fact445, fact346, fact354, fact353, fact446, fact358, fact360, fact362, fact369, fact374, fact376, fact382, fact384, fact386, fact447, fact448, fact390, fact393, fact399, fact403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises218 : Core.studyRow ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (1048691 : Nat).testBit i.val) :=
  Core.mk_realises 1048691 (dec_true fact442) (dec_true fact443) (dec_false fact444) (dec_false fact445) (dec_true fact346) (dec_true fact354) (dec_true fact353) (dec_false fact446) (dec_false fact358) (dec_false fact360) (dec_false fact362) (dec_false fact369) (dec_false fact374) (dec_false fact376) (dec_false fact382) (dec_false fact384) (dec_false fact386) (dec_false fact447) (dec_false fact448) (dec_false fact390) (dec_true fact393) (dec_false fact399) (dec_false fact403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow218 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048691 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact406, realises218⟩
-- 00001110000010000000100: open-extension(sum(nat-top-scott, product(tangora-connected-space, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness224 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises224 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052784 : Nat).testBit i.val) :=
  Core.mk_realises 1052784 (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_true fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_true fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_true fact469) (dec_false fact470) (dec_false fact471)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow224 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052784 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact472, realises224⟩
-- 10001110000010000000100: open-extension(product(tangora-connected-space, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness225 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises225 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1052785 : Nat).testBit i.val) :=
  Core.mk_realises 1052785 (dec_true fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_true fact477) (dec_true fact478) (dec_true fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_true fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_true fact493) (dec_false fact494) (dec_false fact495)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow225 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052785 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact496, realises225⟩
-- 00001110000000010000100: sum(nat-top-scott, tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness268 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) := ⟨fact497, fact498, fact499, fact500, fact501, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact514, fact516, fact517, fact518, fact519, fact520, fact521, fact522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises268 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)) = (fun i ↦ (1081456 : Nat).testBit i.val) :=
  Core.mk_realises 1081456 (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_true fact501) (dec_true fact503) (dec_true fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_true fact514) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_true fact520) (dec_false fact521) (dec_false fact522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow268 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)), inferInstance, fact523, realises268⟩
-- 10001110000000010000100: product(tangora-connected-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness269 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (Prop)))) := ⟨fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact543, fact547, fact548, fact551, fact552, fact553⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises269 : Core.studyRow ((TopologyByExample.Tangora) × (Prop)) = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  Core.mk_realises 1081457 (dec_true fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_true fact528) (dec_true fact529) (dec_true fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_true fact539) (dec_false fact540) (dec_false fact543) (dec_false fact547) (dec_false fact548) (dec_true fact551) (dec_false fact552) (dec_false fact553)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow269 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (Prop)), inferInstance, fact554, realises269⟩
-- 11111110000000010000100: tangora-connected-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness270 : (TopologyByExample.TDSpace TopologyByExample.Tangora) ∧ (T1Space TopologyByExample.Tangora) ∧ (TopologyByExample.KCSpace TopologyByExample.Tangora) ∧ (T2Space TopologyByExample.Tangora) ∧ (TopologyByExample.DSpace TopologyByExample.Tangora) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Tangora) ∧ (TopologyByExample.SoberSpace TopologyByExample.Tangora) ∧ (¬(AlexandrovDiscrete TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora)) ∧ (¬(CompactSpace TopologyByExample.Tangora)) ∧ (¬(LocallyCompactSpace TopologyByExample.Tangora)) ∧ (¬(PrespectralSpace TopologyByExample.Tangora)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Tangora) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Tangora)) ∧ (¬(Finite TopologyByExample.Tangora)) ∧ (¬(Countable TopologyByExample.Tangora)) ∧ (FirstCountableTopology TopologyByExample.Tangora) ∧ (¬(SecondCountableTopology TopologyByExample.Tangora)) ∧ (¬(BaireSpace TopologyByExample.Tangora)) := ⟨fact408, fact344, fact378, fact351, fact345, fact502, fact352, fact418, fact420, fact423, fact422, fact368, fact373, fact367, fact381, fact513, fact515, fact380, fact546, fact436, fact392, fact398, fact402⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises270 : Core.studyRow (TopologyByExample.Tangora) = (fun i ↦ (1081471 : Nat).testBit i.val) :=
  Core.mk_realises 1081471 (dec_true fact408) (dec_true fact344) (dec_true fact378) (dec_true fact351) (dec_true fact345) (dec_true fact502) (dec_true fact352) (dec_false fact418) (dec_false fact420) (dec_false fact423) (dec_false fact422) (dec_false fact368) (dec_false fact373) (dec_false fact367) (dec_false fact381) (dec_true fact513) (dec_false fact515) (dec_false fact380) (dec_false fact546) (dec_false fact436) (dec_true fact392) (dec_false fact398) (dec_false fact402)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow270 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081471 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Tangora), inferInstance, fact405, realises270⟩
-- 10000000000010010000100: sum(closed-ray-omega-one, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness273 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact564, fact565, fact567, fact569, fact571, fact573, fact575, fact577, fact579, fact581, fact582, fact583, fact584, fact586, fact587, fact589⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises273 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  Core.mk_realises 1085441 (dec_true fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact564) (dec_false fact565) (dec_false fact567) (dec_false fact569) (dec_false fact571) (dec_true fact573) (dec_false fact575) (dec_false fact577) (dec_true fact579) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_true fact586) (dec_false fact587) (dec_false fact589)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow273 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact591, realises273⟩
-- 00001110000010010000100: open-extension(sum(nat-top-scott, tangora-connected-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness276 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) := ⟨fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises276 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  Core.mk_realises 1085552 (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_true fact597) (dec_true fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_true fact604) (dec_false fact605) (dec_false fact606) (dec_true fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_true fact612) (dec_false fact613) (dec_false fact614)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow276 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))), inferInstance, fact615, realises276⟩
-- 10001110000010010000100: open-extension(tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness277 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) := ⟨fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises277 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Tangora)) = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  Core.mk_realises 1085553 (dec_true fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_true fact620) (dec_true fact621) (dec_true fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_true fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_true fact636) (dec_false fact637) (dec_false fact638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow277 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Tangora)), inferInstance, fact639, realises277⟩
-- 10000000000000000000110: sum(rationals, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness324 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact641, fact643, fact645, fact647, fact649, fact651, fact653, fact655, fact657, fact659, fact661, fact662, fact663, fact664, fact666, fact668, fact670, fact672, fact674, fact676, fact678, fact680, fact682⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises324 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  Core.mk_realises 3145729 (dec_true fact641) (dec_false fact643) (dec_false fact645) (dec_false fact647) (dec_false fact649) (dec_false fact651) (dec_false fact653) (dec_false fact655) (dec_false fact657) (dec_false fact659) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact666) (dec_false fact668) (dec_false fact670) (dec_false fact672) (dec_false fact674) (dec_false fact676) (dec_true fact678) (dec_true fact680) (dec_false fact682)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow324 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact684, realises324⟩
-- 00001000000000000000110: sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness325 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact686, fact688, fact690, fact692, fact695, fact697, fact699, fact701, fact703, fact705, fact707, fact709, fact711, fact713, fact715, fact717, fact719, fact721, fact723, fact725, fact728, fact731, fact733⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises325 : Core.studyRow (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  Core.mk_realises 3145744 (dec_false fact686) (dec_false fact688) (dec_false fact690) (dec_false fact692) (dec_true fact695) (dec_false fact697) (dec_false fact699) (dec_false fact701) (dec_false fact703) (dec_false fact705) (dec_false fact707) (dec_false fact709) (dec_false fact711) (dec_false fact713) (dec_false fact715) (dec_false fact717) (dec_false fact719) (dec_false fact721) (dec_false fact723) (dec_false fact725) (dec_true fact728) (dec_true fact731) (dec_false fact733)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow325 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact736, realises325⟩
-- 00001110000000000000110: sum(rationals, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness328 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact738, fact740, fact742, fact744, fact746, fact749, fact750, fact752, fact754, fact756, fact758, fact759, fact760, fact761, fact763, fact765, fact767, fact769, fact771, fact773, fact775, fact777, fact778⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises328 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  Core.mk_realises 3145840 (dec_false fact738) (dec_false fact740) (dec_false fact742) (dec_false fact744) (dec_true fact746) (dec_true fact749) (dec_true fact750) (dec_false fact752) (dec_false fact754) (dec_false fact756) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact763) (dec_false fact765) (dec_false fact767) (dec_false fact769) (dec_false fact771) (dec_false fact773) (dec_true fact775) (dec_true fact777) (dec_false fact778)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow328 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact780, realises328⟩
-- 11001110000000000000110: product(telophase, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness330 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (T1Space ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (ℚ)))) := ⟨fact781, fact782, fact783, fact784, fact693, fact786, fact785, fact787, fact788, fact789, fact790, fact708, fact710, fact712, fact714, fact716, fact718, fact791, fact792, fact724, fact726, fact729, fact793⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises330 : Core.studyRow ((TopologyByExample.Telophase) × (ℚ)) = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  Core.mk_realises 3145843 (dec_true fact781) (dec_true fact782) (dec_false fact783) (dec_false fact784) (dec_true fact693) (dec_true fact786) (dec_true fact785) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact708) (dec_false fact710) (dec_false fact712) (dec_false fact714) (dec_false fact716) (dec_false fact718) (dec_false fact791) (dec_false fact792) (dec_false fact724) (dec_true fact726) (dec_true fact729) (dec_false fact793)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow330 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (ℚ)), inferInstance, fact734, realises330⟩
-- 10000000000010000000110: open-extension(sum(rationals, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness333 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises333 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  Core.mk_realises 3149825 (dec_true fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_true fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_true fact814) (dec_true fact815) (dec_false fact816)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow333 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact817, realises333⟩
-- 00001000000010000000110: open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness334 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises334 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  Core.mk_realises 3149840 (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_true fact838) (dec_true fact839) (dec_false fact840)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow334 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact841, realises334⟩
-- 10001000000010000000110: sum(cofinite-naturals, open-extension(product(telophase, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness335 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact843, fact845, fact846, fact847, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact857, fact859, fact861, fact863, fact865, fact867, fact868, fact869, fact871, fact873, fact875, fact876⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises335 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  Core.mk_realises 3149841 (dec_true fact843) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_true fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact857) (dec_true fact859) (dec_false fact861) (dec_false fact863) (dec_false fact865) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact871) (dec_true fact873) (dec_true fact875) (dec_false fact876)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow335 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))), inferInstance, fact878, realises335⟩
-- 00001110000010000000110: open-extension(sum(rationals, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness336 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises336 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  Core.mk_realises 3149936 (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_true fact883) (dec_true fact884) (dec_true fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_true fact899) (dec_true fact900) (dec_false fact901)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow336 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact902, realises336⟩
-- 10001110000010000000110: open-extension(product(telophase, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness337 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) := ⟨fact842, fact844, fact903, fact904, fact848, fact905, fact906, fact907, fact908, fact909, fact910, fact856, fact858, fact860, fact862, fact864, fact866, fact911, fact912, fact870, fact872, fact874, fact913⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises337 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))) = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  Core.mk_realises 3149937 (dec_true fact842) (dec_false fact844) (dec_false fact903) (dec_false fact904) (dec_true fact848) (dec_true fact905) (dec_true fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact856) (dec_true fact858) (dec_false fact860) (dec_false fact862) (dec_false fact864) (dec_false fact866) (dec_false fact911) (dec_false fact912) (dec_false fact870) (dec_true fact872) (dec_true fact874) (dec_false fact913)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow337 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))), inferInstance, fact877, realises337⟩
-- 00000000000101000000110: product(real-scott, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises339 : Core.studyRow ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  Core.mk_realises 3155968 (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925) (dec_false fact926) (dec_true fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_true fact934) (dec_true fact935) (dec_false fact936)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact937, realises339⟩
-- 00000000101101000000110: sum(real-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness346 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises346 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  Core.mk_realises 3157248 (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_true fact946) (dec_false fact947) (dec_true fact948) (dec_true fact949) (dec_false fact950) (dec_true fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_true fact958) (dec_true fact959) (dec_false fact960)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow346 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact961, realises346⟩
-- 00000000000111000000110: open-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness347 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises347 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  Core.mk_realises 3160064 (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_true fact973) (dec_true fact974) (dec_true fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_true fact982) (dec_true fact983) (dec_false fact984)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow347 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact985, realises347⟩
-- 10000000000111000000110: product(telophase, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness348 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨fact640, fact642, fact644, fact646, fact648, fact650, fact652, fact654, fact656, fact658, fact660, fact986, fact987, fact988, fact665, fact667, fact669, fact671, fact673, fact675, fact677, fact679, fact681⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises348 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  Core.mk_realises 3160065 (dec_true fact640) (dec_false fact642) (dec_false fact644) (dec_false fact646) (dec_false fact648) (dec_false fact650) (dec_false fact652) (dec_false fact654) (dec_false fact656) (dec_false fact658) (dec_false fact660) (dec_true fact986) (dec_true fact987) (dec_true fact988) (dec_false fact665) (dec_false fact667) (dec_false fact669) (dec_false fact671) (dec_false fact673) (dec_false fact675) (dec_true fact677) (dec_true fact679) (dec_false fact681)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow348 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)), inferInstance, fact683, realises348⟩
-- 00001000000111000000110: sum(telophase, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness349 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1001, fact1003, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises349 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  Core.mk_realises 3160080 (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_true fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_true fact1001) (dec_true fact1003) (dec_true fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_true fact1012) (dec_true fact1013) (dec_false fact1014)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow349 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1015, realises349⟩
-- 00000000101111000000110: open-extension(sum(real-scott, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness354 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises354 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  Core.mk_realises 3161344 (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_true fact1024) (dec_false fact1025) (dec_true fact1026) (dec_true fact1027) (dec_true fact1028) (dec_true fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_true fact1036) (dec_true fact1037) (dec_false fact1038)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow354 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact1039, realises354⟩
-- 10001110000000010000110: product(erdos-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness377 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (Prop)))) := ⟨fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises377 : Core.studyRow ((TopologyByExample.ErdosSpace) × (Prop)) = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  Core.mk_realises 3178609 (dec_true fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044) (dec_true fact1045) (dec_true fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_true fact1060) (dec_true fact1061) (dec_false fact1062)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow377 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (Prop)), inferInstance, fact1063, realises377⟩
-- 00000000101101010000110: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness394 : (¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace)) ∧ (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace)) ∧ (¬(Finite TopologyByExample.RealScottSpace)) ∧ (¬(Countable TopologyByExample.RealScottSpace)) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (SecondCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(BaireSpace TopologyByExample.RealScottSpace)) := ⟨Shared02.fact227, Shared02.fact228, Shared02.fact223, Shared02.fact229, Shared02.fact219, Shared02.fact222, Shared02.fact226, Shared02.fact210, Shared02.fact225, Shared02.fact212, Shared02.fact214, Shared02.fact218, Shared02.fact216, Shared02.fact217, Shared02.fact211, Shared02.fact215, Shared02.fact224, Shared02.fact230, Shared02.fact220, Shared02.fact209, Shared02.fact221, Shared02.fact208, Shared02.fact213⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises394 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  Core.mk_realises 3190016 (dec_false Shared02.fact227) (dec_false Shared02.fact228) (dec_false Shared02.fact223) (dec_false Shared02.fact229) (dec_false Shared02.fact219) (dec_false Shared02.fact222) (dec_false Shared02.fact226) (dec_false Shared02.fact210) (dec_true Shared02.fact225) (dec_false Shared02.fact212) (dec_true Shared02.fact214) (dec_true Shared02.fact218) (dec_false Shared02.fact216) (dec_true Shared02.fact217) (dec_false Shared02.fact211) (dec_true Shared02.fact215) (dec_false Shared02.fact224) (dec_false Shared02.fact230) (dec_false Shared02.fact220) (dec_false Shared02.fact209) (dec_true Shared02.fact221) (dec_true Shared02.fact208) (dec_false Shared02.fact213)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow394 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealScottSpace), inferInstance, Shared02.fact207, realises394⟩
-- 00000000101111010000110: open-extension(real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness402 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) := ⟨fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises402 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)) = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  Core.mk_realises 3194112 (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_true fact1072) (dec_false fact1073) (dec_true fact1074) (dec_true fact1075) (dec_true fact1076) (dec_true fact1077) (dec_false fact1078) (dec_true fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_true fact1084) (dec_true fact1085) (dec_false fact1086)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow402 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)), inferInstance, fact1087, realises402⟩
-- 11111110000000010100110: rationals-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness419 : (TopologyByExample.TDSpace (ℕ → ℚ)) ∧ (T1Space (ℕ → ℚ)) ∧ (TopologyByExample.KCSpace (ℕ → ℚ)) ∧ (T2Space (ℕ → ℚ)) ∧ (TopologyByExample.DSpace (ℕ → ℚ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℚ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℚ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ))) ∧ (¬(CompactSpace (ℕ → ℚ))) ∧ (¬(LocallyCompactSpace (ℕ → ℚ))) ∧ (¬(PrespectralSpace (ℕ → ℚ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ))) ∧ (ZeroDimensionalSpace (ℕ → ℚ)) ∧ (¬(Finite (ℕ → ℚ))) ∧ (¬(Countable (ℕ → ℚ))) ∧ (FirstCountableTopology (ℕ → ℚ)) ∧ (SecondCountableTopology (ℕ → ℚ)) ∧ (¬(BaireSpace (ℕ → ℚ))) := ⟨fact1089, fact1088, fact1091, fact1090, fact1092, fact1093, fact1094, fact1100, fact1101, fact1105, fact1104, fact1106, fact1107, fact1103, fact1108, fact1109, fact1110, fact1111, fact1112, fact1114, fact1115, fact1116, fact1119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises419 : Core.studyRow (ℕ → ℚ) = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  Core.mk_realises 3309695 (dec_true fact1089) (dec_true fact1088) (dec_true fact1091) (dec_true fact1090) (dec_true fact1092) (dec_true fact1093) (dec_true fact1094) (dec_false fact1100) (dec_false fact1101) (dec_false fact1105) (dec_false fact1104) (dec_false fact1106) (dec_false fact1107) (dec_false fact1103) (dec_false fact1108) (dec_true fact1109) (dec_false fact1110) (dec_true fact1111) (dec_false fact1112) (dec_false fact1114) (dec_true fact1115) (dec_true fact1116) (dec_false fact1119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow419 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  ⟨(ℕ → ℚ), inferInstance, fact1120, realises419⟩
-- 00000000000010010001110: sum(nat-top-scott, sum(nat-upper-alexandrov, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness462 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) := ⟨fact1121, fact1122, fact1123, fact1124, fact1126, fact1128, fact1130, fact1131, fact1134, fact1136, fact1138, fact1140, fact1142, fact1144, fact1146, fact1148, fact1150, fact1151, fact1152, fact1155, fact1157, fact1160, fact1162⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises462 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  Core.mk_realises 3706880 (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1126) (dec_false fact1128) (dec_false fact1130) (dec_false fact1131) (dec_false fact1134) (dec_false fact1136) (dec_false fact1138) (dec_false fact1140) (dec_true fact1142) (dec_false fact1144) (dec_false fact1146) (dec_true fact1148) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1155) (dec_true fact1157) (dec_true fact1160) (dec_false fact1162)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow462 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1164, realises462⟩
-- 10000000000010010001110: sum(nat-upper-alexandrov, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness463 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1165, fact1166, fact1167, fact1168, fact1125, fact1127, fact1129, fact1169, fact1133, fact1135, fact1137, fact1139, fact1141, fact1143, fact1145, fact1147, fact1149, fact1170, fact1171, fact1154, fact1156, fact1159, fact1161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises463 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  Core.mk_realises 3706881 (dec_true fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1125) (dec_false fact1127) (dec_false fact1129) (dec_false fact1169) (dec_false fact1133) (dec_false fact1135) (dec_false fact1137) (dec_false fact1139) (dec_true fact1141) (dec_false fact1143) (dec_false fact1145) (dec_true fact1147) (dec_false fact1149) (dec_false fact1170) (dec_false fact1171) (dec_true fact1154) (dec_true fact1156) (dec_true fact1159) (dec_false fact1161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow463 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1163, realises463⟩
-- 00001000000010010001110: sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness464 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1172, fact1173, fact1174, fact1175, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1190, fact1191, fact1192, fact1193, fact1195, fact1196, fact1197, fact1198⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises464 : Core.studyRow ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  Core.mk_realises 3706896 (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_true fact1185) (dec_false fact1186) (dec_false fact1187) (dec_true fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_true fact1195) (dec_true fact1196) (dec_true fact1197) (dec_false fact1198)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow464 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1199, realises464⟩
-- 10001000000010010001110: sum(cofinite-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness465 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1200, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises465 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  Core.mk_realises 3706897 (dec_true fact1200) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_true fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_true fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_true fact1221) (dec_true fact1222) (dec_false fact1223)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow465 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1224, realises465⟩
-- 00001110000010010001110: sum(nat-top-scott, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness466 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1225, fact1226, fact1227, fact1228, fact1229, fact1231, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises466 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  Core.mk_realises 3706992 (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_true fact1229) (dec_true fact1231) (dec_true fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_true fact1239) (dec_false fact1240) (dec_false fact1241) (dec_true fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_true fact1246) (dec_true fact1247) (dec_true fact1248) (dec_false fact1249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow466 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1250, realises466⟩
-- 00000000000101000000001: closed-extension(sum(real-scott, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness526 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises526 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  Core.mk_realises 4204544 (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_true fact1262) (dec_false fact1263) (dec_true fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow526 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact1274, realises526⟩
-- 00000000000111000000001: sum(telophase, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness539 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1276, fact1278, fact1280, fact1282, fact1284, fact1286, fact1288, fact1290, fact1292, fact1294, fact1296, fact1298, fact1300, fact1302, fact1303, fact1304, fact1305, fact1307, fact1309, fact1311, fact1313, fact1315, fact1317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises539 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  Core.mk_realises 4208640 (dec_false fact1276) (dec_false fact1278) (dec_false fact1280) (dec_false fact1282) (dec_false fact1284) (dec_false fact1286) (dec_false fact1288) (dec_false fact1290) (dec_false fact1292) (dec_false fact1294) (dec_false fact1296) (dec_true fact1298) (dec_true fact1300) (dec_true fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1307) (dec_false fact1309) (dec_false fact1311) (dec_false fact1313) (dec_false fact1315) (dec_true fact1317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow539 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1319, realises539⟩
-- 00001110000111000000001: product(telophase, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness544 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := ⟨fact0, fact2, fact4, fact6, fact8, fact11, fact10, fact14, fact16, fact18, fact20, fact55, fact1320, fact58, fact25, fact27, fact29, fact31, fact33, fact35, fact37, fact39, fact1321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises544 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  Core.mk_realises 4208752 (dec_false fact0) (dec_false fact2) (dec_false fact4) (dec_false fact6) (dec_true fact8) (dec_true fact11) (dec_true fact10) (dec_false fact14) (dec_false fact16) (dec_false fact18) (dec_false fact20) (dec_true fact55) (dec_true fact1320) (dec_true fact58) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_false fact31) (dec_false fact33) (dec_false fact35) (dec_false fact37) (dec_false fact39) (dec_true fact1321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow544 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)), inferInstance, fact42, realises544⟩
-- 10000000000101100000001: sum(thomas-plank, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness553 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1323, fact1325, fact1327, fact1329, fact1331, fact1333, fact1335, fact1337, fact1339, fact1341, fact1343, fact1345, fact1346, fact1348, fact1350, fact1352, fact1354, fact1356, fact1358, fact1360, fact1361, fact1363, fact1365⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises553 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220929 : Nat).testBit i.val) :=
  Core.mk_realises 4220929 (dec_true fact1323) (dec_false fact1325) (dec_false fact1327) (dec_false fact1329) (dec_false fact1331) (dec_false fact1333) (dec_false fact1335) (dec_false fact1337) (dec_false fact1339) (dec_false fact1341) (dec_false fact1343) (dec_true fact1345) (dec_false fact1346) (dec_true fact1348) (dec_true fact1350) (dec_false fact1352) (dec_false fact1354) (dec_false fact1356) (dec_false fact1358) (dec_false fact1360) (dec_false fact1361) (dec_false fact1363) (dec_true fact1365)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow553 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1367, realises553⟩
-- 11001110000101100000001: product(thomas-plank, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness559 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1368, fact1369, fact1370, fact1371, fact1372, fact1374, fact1373, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises559 : Core.studyRow ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  Core.mk_realises 4221043 (dec_true fact1368) (dec_true fact1369) (dec_false fact1370) (dec_false fact1371) (dec_true fact1372) (dec_true fact1374) (dec_true fact1373) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_true fact1379) (dec_false fact1380) (dec_true fact1381) (dec_true fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_true fact1390)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow559 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1391, realises559⟩
-- 00000000000111100000001: sum(spec-reals, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness565 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises565 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  Core.mk_realises 4225024 (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_true fact1403) (dec_true fact1405) (dec_true fact1406) (dec_true fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_true fact1415)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow565 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1416, realises565⟩
-- 00001110000111100000001: product(poset-two-zeros, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness570 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) := ⟨fact1417, fact1418, fact1419, fact1420, fact1421, fact1423, fact1422, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises570 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  Core.mk_realises 4225136 (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_true fact1421) (dec_true fact1423) (dec_true fact1422) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_true fact1428) (dec_true fact1429) (dec_true fact1430) (dec_true fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_true fact1439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow570 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)), inferInstance, fact1440, realises570⟩
-- 10001110000101110000001: closed-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness641 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) := ⟨fact1441, fact1442, fact1443, fact1444, fact1445, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1459, fact1461, fact1462, fact1464, fact1465, fact1466, fact1467, fact1468⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises641 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  Core.mk_realises 4253809 (dec_true fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445) (dec_true fact1448) (dec_true fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_true fact1454) (dec_false fact1455) (dec_true fact1456) (dec_true fact1457) (dec_true fact1459) (dec_false fact1461) (dec_false fact1462) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_true fact1468)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow641 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)), inferInstance, fact1469, realises641⟩
-- 10001110000111110000001: open-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness653 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) := ⟨fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises653 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  Core.mk_realises 4257905 (dec_true fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_true fact1474) (dec_true fact1475) (dec_true fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_true fact1482) (dec_true fact1483) (dec_true fact1484) (dec_true fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_true fact1492)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow653 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)), inferInstance, fact1493, realises653⟩
-- 00000000000111111000001: product(closed-ray-omega-one, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness659 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) := ⟨fact1275, fact1277, fact1279, fact1281, fact1283, fact1285, fact1287, fact1289, fact1291, fact1293, fact1295, fact1297, fact1299, fact1301, fact1494, fact1496, fact1495, fact1306, fact1308, fact1310, fact1312, fact1314, fact1316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises659 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  Core.mk_realises 4323328 (dec_false fact1275) (dec_false fact1277) (dec_false fact1279) (dec_false fact1281) (dec_false fact1283) (dec_false fact1285) (dec_false fact1287) (dec_false fact1289) (dec_false fact1291) (dec_false fact1293) (dec_false fact1295) (dec_true fact1297) (dec_true fact1299) (dec_true fact1301) (dec_true fact1494) (dec_true fact1496) (dec_true fact1495) (dec_false fact1306) (dec_false fact1308) (dec_false fact1310) (dec_false fact1312) (dec_false fact1314) (dec_true fact1316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow659 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)), inferInstance, fact1318, realises659⟩
-- 00001110000111111000001: spec-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness664 : (¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T1Space TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T2Space TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace) ∧ (CompactSpace TopologyByExample.SpecRealSpace) ∧ (LocallyCompactSpace TopologyByExample.SpecRealSpace) ∧ (PrespectralSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace)) ∧ (¬(Finite TopologyByExample.SpecRealSpace)) ∧ (¬(Countable TopologyByExample.SpecRealSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.SpecRealSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.SpecRealSpace)) ∧ (BaireSpace TopologyByExample.SpecRealSpace) := ⟨Shared03.fact265, Shared03.fact266, Shared03.fact262, Shared03.fact267, Shared03.fact260, Shared03.fact259, Shared03.fact258, Shared03.fact246, Shared03.fact263, Shared03.fact248, Shared03.fact247, Shared03.fact255, Shared03.fact252, Shared03.fact254, Shared03.fact253, Shared03.fact251, Shared03.fact250, Shared03.fact269, Shared03.fact261, Shared03.fact256, Shared03.fact245, Shared03.fact264, Shared03.fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises664 : Core.studyRow (TopologyByExample.SpecRealSpace) = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  Core.mk_realises 4323440 (dec_false Shared03.fact265) (dec_false Shared03.fact266) (dec_false Shared03.fact262) (dec_false Shared03.fact267) (dec_true Shared03.fact260) (dec_true Shared03.fact259) (dec_true Shared03.fact258) (dec_false Shared03.fact246) (dec_false Shared03.fact263) (dec_false Shared03.fact248) (dec_false Shared03.fact247) (dec_true Shared03.fact255) (dec_true Shared03.fact252) (dec_true Shared03.fact254) (dec_true Shared03.fact253) (dec_true Shared03.fact251) (dec_true Shared03.fact250) (dec_false Shared03.fact269) (dec_false Shared03.fact261) (dec_false Shared03.fact256) (dec_false Shared03.fact245) (dec_false Shared03.fact264) (dec_true Shared03.fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow664 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SpecRealSpace), inferInstance, Shared03.fact257, realises664⟩
-- 11111110000101110100001: thomas-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness671 : (TopologyByExample.TDSpace TopologyByExample.ThomasPlank) ∧ (T1Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.ThomasPlank) ∧ (T2Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.DSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.SoberSpace TopologyByExample.ThomasPlank) ∧ (¬(AlexandrovDiscrete TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ThomasPlank)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.ThomasPlank) ∧ (¬(CompactSpace TopologyByExample.ThomasPlank)) ∧ (LocallyCompactSpace TopologyByExample.ThomasPlank) ∧ (PrespectralSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank)) ∧ (ZeroDimensionalSpace TopologyByExample.ThomasPlank) ∧ (¬(Finite TopologyByExample.ThomasPlank)) ∧ (¬(Countable TopologyByExample.ThomasPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.ThomasPlank)) ∧ (¬(SecondCountableTopology TopologyByExample.ThomasPlank)) ∧ (BaireSpace TopologyByExample.ThomasPlank) := ⟨Shared02.fact236, Shared02.fact235, fact1446, Shared02.fact234, Shared02.fact254, fact1447, Shared02.fact257, Shared02.fact232, Shared02.fact255, Shared02.fact238, Shared02.fact237, Shared02.fact250, Shared02.fact243, Shared02.fact248, Shared02.fact249, fact1458, fact1460, Shared02.fact246, fact1463, Shared02.fact253, Shared02.fact231, Shared02.fact256, Shared02.fact240⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises671 : Core.studyRow (TopologyByExample.ThomasPlank) = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  Core.mk_realises 4384895 (dec_true Shared02.fact236) (dec_true Shared02.fact235) (dec_true fact1446) (dec_true Shared02.fact234) (dec_true Shared02.fact254) (dec_true fact1447) (dec_true Shared02.fact257) (dec_false Shared02.fact232) (dec_false Shared02.fact255) (dec_false Shared02.fact238) (dec_false Shared02.fact237) (dec_true Shared02.fact250) (dec_false Shared02.fact243) (dec_true Shared02.fact248) (dec_true Shared02.fact249) (dec_true fact1458) (dec_false fact1460) (dec_true Shared02.fact246) (dec_false fact1463) (dec_false Shared02.fact253) (dec_false Shared02.fact231) (dec_false Shared02.fact256) (dec_true Shared02.fact240)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow671 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ThomasPlank), inferInstance, Shared02.fact258, realises671⟩
-- 00001000000000000000111: closed-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness890 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises890 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  Core.mk_realises 7340048 (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_true fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_true fact1517) (dec_true fact1518) (dec_true fact1519)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow890 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1520, realises890⟩
-- 00001000000010000000111: closed-extension(open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness898 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1521, fact1522, fact1524, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1523, fact1540, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises898 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  Core.mk_realises 7344144 (dec_false fact1521) (dec_false fact1522) (dec_false fact1524) (dec_false fact1528) (dec_true fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_true fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1523) (dec_false fact1540) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_true fact1546) (dec_true fact1547) (dec_true fact1548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow898 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1549, realises898⟩
-- 10001000000010000000111: closed-extension(sum(cofinite-naturals, open-extension(product(telophase, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness899 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises899 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  Core.mk_realises 7344145 (dec_true fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_true fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_true fact1570) (dec_true fact1571) (dec_true fact1572)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow899 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))), inferInstance, fact1573, realises899⟩
-- 00000000000101000000111: closed-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness903 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises903 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  Core.mk_realises 7350272 (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_true fact1585) (dec_false fact1586) (dec_true fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_true fact1594) (dec_true fact1595) (dec_true fact1596)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow903 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1597, realises903⟩
-- 00000000000111000000111: closed-extension(open-extension(product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness915 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1598, fact1600, fact1602, fact1606, fact1599, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1601, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises915 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  Core.mk_realises 7354368 (dec_false fact1598) (dec_false fact1600) (dec_false fact1602) (dec_false fact1606) (dec_false fact1599) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615) (dec_false fact1616) (dec_false fact1601) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_true fact1621) (dec_true fact1622) (dec_true fact1623)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow915 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1624, realises915⟩
-- 10000000000111000000111: closed-extension(product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness916 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises916 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  Core.mk_realises 7354369 (dec_true fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_true fact1636) (dec_true fact1637) (dec_true fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_true fact1645) (dec_true fact1646) (dec_true fact1647)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow916 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1648, realises916⟩
-- 00001000000111000000111: closed-extension(sum(telophase, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness917 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises917 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  Core.mk_realises 7354384 (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_true fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_true fact1660) (dec_true fact1661) (dec_true fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_true fact1669) (dec_true fact1670) (dec_true fact1671)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow917 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1672, realises917⟩
-- 00001110000111000000111: product(telophase, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness919 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) := ⟨fact737, fact739, fact741, fact743, fact745, fact748, fact747, fact751, fact753, fact755, fact757, fact1673, fact1674, fact1675, fact762, fact764, fact766, fact768, fact770, fact772, fact774, fact776, fact1676⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises919 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  Core.mk_realises 7354480 (dec_false fact737) (dec_false fact739) (dec_false fact741) (dec_false fact743) (dec_true fact745) (dec_true fact748) (dec_true fact747) (dec_false fact751) (dec_false fact753) (dec_false fact755) (dec_false fact757) (dec_true fact1673) (dec_true fact1674) (dec_true fact1675) (dec_false fact762) (dec_false fact764) (dec_false fact766) (dec_false fact768) (dec_false fact770) (dec_false fact772) (dec_true fact774) (dec_true fact776) (dec_true fact1676)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow919 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact779, realises919⟩
-- 10001110000111000000111: open-extension(telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness920 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) := ⟨fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1697, fact1698, fact1699, fact1700, fact1701⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises920 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Telophase)) = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  Core.mk_realises 7354481 (dec_true fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_true fact1681) (dec_true fact1682) (dec_true fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_true fact1688) (dec_true fact1689) (dec_true fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1697) (dec_false fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow920 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Telophase)), inferInstance, fact1702, realises920⟩
-- 11001110000111000000111: telophase
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness921 : (TopologyByExample.TDSpace TopologyByExample.Telophase) ∧ (T1Space TopologyByExample.Telophase) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Telophase)) ∧ (¬(T2Space TopologyByExample.Telophase)) ∧ (TopologyByExample.DSpace TopologyByExample.Telophase) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Telophase) ∧ (TopologyByExample.SoberSpace TopologyByExample.Telophase) ∧ (¬(AlexandrovDiscrete TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Telophase)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Telophase) ∧ (CompactSpace TopologyByExample.Telophase) ∧ (LocallyCompactSpace TopologyByExample.Telophase) ∧ (¬(PrespectralSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Telophase)) ∧ (¬(Finite TopologyByExample.Telophase)) ∧ (¬(Countable TopologyByExample.Telophase)) ∧ (FirstCountableTopology TopologyByExample.Telophase) ∧ (SecondCountableTopology TopologyByExample.Telophase) ∧ (BaireSpace TopologyByExample.Telophase) := ⟨Shared03.fact276, Shared03.fact275, Shared03.fact289, Shared03.fact294, Shared03.fact286, Shared03.fact295, Shared03.fact292, Shared03.fact272, Shared03.fact291, Shared03.fact271, Shared03.fact277, Shared03.fact283, Shared03.fact279, Shared03.fact282, Shared03.fact270, Shared03.fact278, Shared03.fact290, Shared03.fact296, fact1696, Shared03.fact285, Shared03.fact288, Shared03.fact287, Shared03.fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises921 : Core.studyRow (TopologyByExample.Telophase) = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  Core.mk_realises 7354483 (dec_true Shared03.fact276) (dec_true Shared03.fact275) (dec_false Shared03.fact289) (dec_false Shared03.fact294) (dec_true Shared03.fact286) (dec_true Shared03.fact295) (dec_true Shared03.fact292) (dec_false Shared03.fact272) (dec_false Shared03.fact291) (dec_false Shared03.fact271) (dec_false Shared03.fact277) (dec_true Shared03.fact283) (dec_true Shared03.fact279) (dec_true Shared03.fact282) (dec_false Shared03.fact270) (dec_false Shared03.fact278) (dec_false Shared03.fact290) (dec_false Shared03.fact296) (dec_false fact1696) (dec_false Shared03.fact285) (dec_true Shared03.fact288) (dec_true Shared03.fact287) (dec_true Shared03.fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow921 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Telophase), inferInstance, Shared03.fact293, realises921⟩
-- 00001000000010010001111: closed-extension(sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1067 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1067 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  Core.mk_realises 7901200 (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_true fact1707) (dec_false fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_true fact1715) (dec_false fact1716) (dec_false fact1717) (dec_true fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_true fact1722) (dec_true fact1723) (dec_true fact1724) (dec_true fact1725)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1067 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1726, realises1067⟩
-- 10001000000010010001111: closed-extension(sum(cofinite-naturals, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1068 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1068 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  Core.mk_realises 7901201 (dec_true fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_true fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_true fact1739) (dec_false fact1740) (dec_false fact1741) (dec_true fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_true fact1746) (dec_true fact1747) (dec_true fact1748) (dec_true fact1749)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1068 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1750, realises1068⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
