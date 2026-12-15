/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared01
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Torus
import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWRP2Antipodal
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.EuclideanEmbedding
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.IsolatedComposition
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LocalOrderHomology
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSphereRP2
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationQuotientProduct
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
private noncomputable abbrev spORWFTSK23X3T := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)
private noncomputable abbrev spXATJIRAXYPVR := (TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp2XJTKZDSUMYL := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)
private noncomputable abbrev spCINPPRKOLK2Z := (TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev spUK5C3552GAWH := (TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)
private noncomputable abbrev spPDNML5QSOAGJ := (TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)
private noncomputable abbrev spWPWSXKIWMWGF := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp4JHJW4FPOPU3 := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)
private noncomputable abbrev spLXI3XNV6OK47 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev spJ2VM5DTUEXT6 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)
private noncomputable abbrev spO62YN74RV4GC := (OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev spQQNFH3WTOXAT := (OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)
private noncomputable abbrev spICJE5LSG524I := (ℕ) × (TopologyByExample.FiniteErdosStar.Space)
private theorem factN7GG2DA2IUNS : LocallyConnectedSpace (sp4JHJW4FPOPU3) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact3YASZ362B6MH Shared01.factT6GWAKBWCPS2 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAMBQH76BDV23 : Nonempty (ℕ → unitInterval) := by
  have h5 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionHVMGW7HRRZW2 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h7 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBAT5KXUJWGJF : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := by
  have h6 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  let : Nonempty (ℕ → unitInterval) := h6
  have h8 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  let : Nonempty TopologyByExample.RationalTangentDisc := h8
  have h4 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  exact h4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h11 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWDZH25TRUVHH : Nonempty (Circle × Circle) := by
  have h12 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h12
  have h13 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h13
  have h10 : Nonempty (Circle × Circle) := inferInstance
  exact h10
private theorem factJ7NC32DAUMKL : ¬(TopologyByExample.BiconnectedSpace (sp4JHJW4FPOPU3)) :=
  have _h9 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h14 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicNACS6WE5I6RT _ _ _ Shared01.factGVDG54M2HSBO («conditional_rule.product-biconnected-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact5CCDNJZXMFMF : ¬(TopologyByExample.HasDispersionPoint (sp4JHJW4FPOPU3)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact3S6JZTEVQ45Y («conditional_rule.product-has-dispersion-point-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem factD2A7QCHD3DER : ¬(TotallyDisconnectedSpace (sp4JHJW4FPOPU3)) :=
  have _h19 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h20 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact4PWAS33EEYIX («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem factHLX2NHHH5E6H : ¬(TotallySeparatedSpace (sp4JHJW4FPOPU3)) :=
  have _h23 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h24 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factA3KCLEELXOGX («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact3FTJBCFDTEWJ : ¬(ZeroDimensionalSpace (sp4JHJW4FPOPU3)) :=
  have _h27 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h28 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDK4KPX7NILBM («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact5QLM5XSQ67RU : ¬(TopologyByExample.ScatteredSpace (sp4JHJW4FPOPU3)) :=
  have _h31 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h32 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVKMTDPX37K2W («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem factGPQDN3AU2HFD : ¬(TopologyByExample.PunctiformSpace (sp4JHJW4FPOPU3)) :=
  have _h35 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h36 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicNACS6WE5I6RT _ _ _ Shared01.factRCKFLFLUHYJY («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact2KTEZMNNMG3I : ¬(TopologyByExample.HasIsolatedPoint (sp4JHJW4FPOPU3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factH2FC6XN6EVXY («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem factOMPPSUSD52Q4 : ¬(TopologyByExample.HomogeneousSpace (sp4JHJW4FPOPU3)) :=
  propLogicNBUBIG26CRZ5 _ _ _ Shared01.factTZYV23PJA2CW Shared01.factVHFW3EPDSOZI (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp4JHJW4FPOPU3)) (h2 := h2))
private theorem factOLK2K7WCJ3LY : ¬(TopologyByExample.BihomogeneousSpace (sp4JHJW4FPOPU3)) :=
  propLogicHSOW4744KAQM _ _ factOMPPSUSD52Q4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4JHJW4FPOPU3)))
private theorem factPAY5GL7ALLTT : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4JHJW4FPOPU3)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ Shared01.factVGWCSCZ5QLU2 Shared01.factDF7VX7ZUBG7D Shared01.fact7F547BFODQ3M Shared01.factC6KVY2SGA352 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp4JHJW4FPOPU3)))
private theorem factA2KQ4FWVCMFX : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4JHJW4FPOPU3)) :=
  propLogicHSOW4744KAQM _ _ factOLK2K7WCJ3LY (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4JHJW4FPOPU3)))
private theorem factW4EZB7CKHKCP : ¬(TopologyByExample.RigidSpace (sp4JHJW4FPOPU3)) :=
  have _h49 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h50 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicNACS6WE5I6RT _ _ _ Shared01.factKJM6VXANJZGI («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem factPAHZPKBQNWXJ : ¬(∃ o : LinearOrder (sp4JHJW4FPOPU3), @OrderTopology (sp4JHJW4FPOPU3) _ o.toPreorder) :=
  have _h53 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h54 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic46MFS6NT5XIC _ _ _ _ _ Shared01.factV64C2AT5MJKR Shared01.factW23UWWG2WPIO («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact36D4ZQ4LDCWA : ¬(TopologyByExample.EmbeddableInRealLine (sp4JHJW4FPOPU3)) :=
  have _h57 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h58 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6XSIBGJM5SVG _ _ _ Shared01.factILCBUHKY26W5 Shared01.fact2B5YBP4HB263 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem factTNOCSG4F34R7 : TopologyByExample.FixedPointProperty (ℕ → unitInterval) := TopologyByExample.PolishSpaces.fixedPointProperty_hilbertCube
private theorem factVXAOASH6QJQ5 : TopologyByExample.HomeomorphismFixedPointProperty (ℕ → unitInterval) :=
  propLogic2ONNXVYZFURY _ _ factTNOCSG4F34R7 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (ℕ → unitInterval)))
private theorem fact5FLQTVUHI4SO : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.fact72APRJYHN4C3 (fun _ ↦ «conditional_rule.subsingleton-implies-rigid» (X := (ℕ → unitInterval)))
private theorem factWI4PWWGOC7AT : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → unitInterval)) :=
  propLogicPO62FX7M2V75 _ _ _ factVXAOASH6QJQ5 fact5FLQTVUHI4SO (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionADMZ2D6TFRD7 : Nonempty TopologyByExample.DiscreteRationalExtension := by
  have h67 : Nonempty TopologyByExample.DiscreteRationalExtension := inferInstance
  exact h67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionGK37OLYGYFC6 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h69 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h69
private theorem factIXXVD7FTTEC4 : ¬(PreconnectedSpace (spUK5C3552GAWH)) :=
  have _h68 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  have _h70 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factDDFOAMRJNCIJ : ¬(TopologyByExample.PathPreconnectedSpace (spUK5C3552GAWH)) :=
  have _h73 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  have _h74 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factBR6QDUO4C4RZ : ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.zeroDimensionalSpace
private theorem factK7LNAWFWXUJP : ¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_locallyCompact
private theorem fact3JMAPIVE6RST : ¬(AlexandrovDiscrete TopologyByExample.DiscreteRationalExtension) :=
  propLogicHSOW4744KAQM _ _ factK7LNAWFWXUJP (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact43HZKZDBBEGZ : ¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic4UB2S7LKD7V7 _ _ _ factBR6QDUO4C4RZ fact3JMAPIVE6RST (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factJGP4DHLGIF6T : ¬(LocallyConnectedSpace (spUK5C3552GAWH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact43HZKZDBBEGZ («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factUZIRZRBVLAD4 : ¬(TopologyByExample.BiconnectedSpace (spUK5C3552GAWH)) :=
  propLogicHSOW4744KAQM _ _ factIXXVD7FTTEC4 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spUK5C3552GAWH)))
private theorem factCQBT5SNH5PDG : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
private theorem factCCUTSNIZEVAV : ¬(TopologyByExample.HasCountableDispersionSet (spUK5C3552GAWH)) :=
  propLogicFV2LFWBCLOWO _ _ _ factCQBT5SNH5PDG («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factKXEOSKK6WXSK : ¬(TopologyByExample.HasDispersionPoint (spUK5C3552GAWH)) :=
  propLogicBTI3WTX5LYSO _ _ factCCUTSNIZEVAV (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spUK5C3552GAWH)))
private theorem factKYXLUS2GD654 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_aspherical
private theorem factG4PG3ETKXRRE : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogicBTI3WTX5LYSO _ _ factKYXLUS2GD654 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-aspherical» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact2CUEZGRXHMKW : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spUK5C3552GAWH)) :=
  propLogicFV2LFWBCLOWO _ _ _ factG4PG3ETKXRRE («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factET5LM5ULU4KS : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogicBTI3WTX5LYSO _ _ factCQBT5SNH5PDG (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factVI52C4JSNHBT : ¬(TotallyDisconnectedSpace (spUK5C3552GAWH)) :=
  propLogicFV2LFWBCLOWO _ _ _ factET5LM5ULU4KS («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factDTLY32HKDJDC : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogicBTI3WTX5LYSO _ _ factET5LM5ULU4KS (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factSSW7ERWTSJN2 : ¬(TotallySeparatedSpace (spUK5C3552GAWH)) :=
  propLogicFV2LFWBCLOWO _ _ _ factDTLY32HKDJDC («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factL4BEW6UNW4JV : ¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane) :=
  propLogicBTI3WTX5LYSO _ _ factKYXLUS2GD654 (fun _ ↦ «conditional_rule.zero-dimensional-implies-aspherical» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factTPFJZAT5OLUA : ¬(ZeroDimensionalSpace (spUK5C3552GAWH)) :=
  propLogicFV2LFWBCLOWO _ _ _ factL4BEW6UNW4JV («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factWK5ZLMDFEDYO : SecondCountableTopology TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.secondCountableTopology
private theorem factHI2DWRBBXYRO : ¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.DiscreteRationalExtension.not_sigmaCompactSpace
private theorem factI3WL4VUJ46B5 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogicNXLAYIACK4BU _ _ _ factWK5ZLMDFEDYO factHI2DWRBBXYRO (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact3PX2V53FNEDE : ¬(TopologyByExample.ScatteredSpace (spUK5C3552GAWH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factI3WL4VUJ46B5 («conditional_rule.sum-scattered» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factAS3EEBQZQMET : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DiscreteRationalExtension) := TopologyByExample.HomeoGroups.discreteRationalExtension_not_compactOpenHomeoGroup
private theorem factJ6OSIFFBLGLK : ¬(DiscreteTopology TopologyByExample.DiscreteRationalExtension) :=
  propLogicBTI3WTX5LYSO _ _ factAS3EEBQZQMET (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factIRMTHOQHN4YS : ¬(DiscreteTopology (spUK5C3552GAWH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJ6OSIFFBLGLK («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact3HIIR2AAKOTX : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane) :=
  propLogicHSOW4744KAQM _ _ factG4PG3ETKXRRE (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factHKFB3KRQE6IV : ¬(TopologyByExample.PunctiformSpace (spUK5C3552GAWH)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact3HIIR2AAKOTX («conditional_rule.sum-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factL7NNZQ4DBMAD : ¬(ContractibleSpace (spUK5C3552GAWH)) :=
  propLogicHSOW4744KAQM _ _ factDDFOAMRJNCIJ (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spUK5C3552GAWH)))
private theorem factRZOM3LMFFMR7 : ¬(TopologyByExample.FixedPointProperty (spUK5C3552GAWH)) :=
  propLogicBTI3WTX5LYSO _ _ factIXXVD7FTTEC4 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spUK5C3552GAWH)))
private theorem factKD6BU3A6Z7NF : ¬(CompactSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogicHSOW4744KAQM _ _ factHI2DWRBBXYRO (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factPXGDZM55GSV7 : ¬(CompactSpace (spUK5C3552GAWH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factKD6BU3A6Z7NF («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factT4QA2622NFHD : ¬(LocallyCompactSpace (spUK5C3552GAWH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factK7LNAWFWXUJP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factXVYD4XBLI6JL : ¬(SigmaCompactSpace (spUK5C3552GAWH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factHI2DWRBBXYRO («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factGXEGO2O6UALL : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_nowhereLocallyCompact
private theorem fact3LSO6KRIFFWX : ¬(TopologyByExample.NowhereLocallyCompactSpace (spUK5C3552GAWH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factGXEGO2O6UALL («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact64AWPQ66Z5TG : TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension := TopologyByExample.PolishSpaces.discreteRationalExtension_hasIsolatedPoint
private theorem factKFQ6HXOBV6Z5 : TopologyByExample.HasIsolatedPoint (spUK5C3552GAWH) :=
  propLogicVQRFM6QVM4GF _ _ _ fact64AWPQ66Z5TG («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factP2F63LRG7SSW : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.isCompletelyMetrizableSpace
private theorem factQIUJ2MPAJ6WQ : LindelofSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factWK5ZLMDFEDYO (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factUCWHET3YCV5S : TopologyByExample.UltraparacompactSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicILAKSUV5ZV37 _ _ _ factBR6QDUO4C4RZ factQIUJ2MPAJ6WQ (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factRZX3WWNR35MC : TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicB6XQEAJICZUX _ _ _ factP2F63LRG7SSW factUCWHET3YCV5S (fun _ _ ↦ «conditional_rule.completely-metrizable-ultraparacompact-implies-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factD4KLAPUKPJTX : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
private theorem factT6AZR2K6TSDG : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogicOVQ5B3QYRHE2 _ _ factD4KLAPUKPJTX (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionXARRASWL76A2 : Nontrivial TopologyByExample.RealProjectivePlane := by
  have h142 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  exact h142
private theorem factNE2ZDUQ65MUV : ¬(TopologyByExample.HomogeneousSpace (spUK5C3552GAWH)) :=
  have _h141 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  have _h143 : Nontrivial TopologyByExample.RealProjectivePlane := conditionXARRASWL76A2
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ factRZX3WWNR35MC factT6AZR2K6TSDG («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factSJHVQIFZ2XLH : ¬(TopologyByExample.BihomogeneousSpace (spUK5C3552GAWH)) :=
  propLogicHSOW4744KAQM _ _ factNE2ZDUQ65MUV (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spUK5C3552GAWH)))
private theorem factD5TACKORBAZ5 : TopologicalSpace.SeparableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2ONNXVYZFURY _ _ factWK5ZLMDFEDYO (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factB2Y7EOFMGUHM : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
private theorem factWCEZ64E6GAFB : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
private theorem factI3P4TJEE6JYA : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogicIRMZMUXRMMDI _ _ _ factB2Y7EOFMGUHM factWCEZ64E6GAFB (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factJK6SN7ZTLYUM : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_countableDenseHomogeneous
private theorem factWTIHO3MR4XU5 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spUK5C3552GAWH)) :=
  have _h152 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  have _h153 : Nontrivial TopologyByExample.RealProjectivePlane := conditionXARRASWL76A2
  propLogicSDI2L3E2SAZN _ _ _ _ _ _ _ _ _ _ _ factD5TACKORBAZ5 factI3P4TJEE6JYA factRZX3WWNR35MC factT6AZR2K6TSDG factJK6SN7ZTLYUM («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact3JEYA25SEC6U : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spUK5C3552GAWH)) :=
  propLogicHSOW4744KAQM _ _ factSJHVQIFZ2XLH (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spUK5C3552GAWH)))
private theorem factKDC7YVMGZMST : ¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_rigid
private theorem fact4I5DOPDBUSKP : ¬(TopologyByExample.RigidSpace (spUK5C3552GAWH)) :=
  propLogicNACS6WE5I6RT _ _ _ factKDC7YVMGZMST («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factNHMKGQC5SRHP : ¬(TopologyByExample.AsphericalSpace (spUK5C3552GAWH)) :=
  propLogicFV2LFWBCLOWO _ _ _ factKYXLUS2GD654 («conditional_rule.sum-aspherical» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJM6KWIAE7PLC : ¬(∃ o : LinearOrder (spUK5C3552GAWH), @OrderTopology (spUK5C3552GAWH) _ o.toPreorder) := by
  have h162 : (∃ o : LinearOrder (spUK5C3552GAWH), @OrderTopology (spUK5C3552GAWH) _ o.toPreorder) → (TopologyByExample.AsphericalSpace (spUK5C3552GAWH)) := by
    clear * -
    let X : Type _ := spUK5C3552GAWH
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-aspherical» (X := X) (h1 := h1) : TopologyByExample.AsphericalSpace (spUK5C3552GAWH))
    | exact («conditional_rule.linearly-orderable-implies-aspherical» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.AsphericalSpace (spUK5C3552GAWH))
  have h159 : ¬(∃ o : LinearOrder (spUK5C3552GAWH), @OrderTopology (spUK5C3552GAWH) _ o.toPreorder) := propLogicBTI3WTX5LYSO (TopologyByExample.AsphericalSpace (spUK5C3552GAWH)) (∃ o : LinearOrder (spUK5C3552GAWH), @OrderTopology (spUK5C3552GAWH) _ o.toPreorder) factNHMKGQC5SRHP h162
  exact h159
private theorem factYFUM4J7Z2WNW : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane) :=
  propLogicHSOW4744KAQM _ _ factCQBT5SNH5PDG (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factSCM5R3S5MTTP : ¬(TopologyByExample.EmbeddableInRealLine (spUK5C3552GAWH)) :=
  propLogicFV2LFWBCLOWO _ _ _ factYFUM4J7Z2WNW («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factNGJEC4ITQDTL : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_dimAtMostOne
private theorem factE2AFJY4G4PZV : ¬(TopologyByExample.DimAtMostOneSpace (spUK5C3552GAWH)) :=
  propLogicFV2LFWBCLOWO _ _ _ factNGJEC4ITQDTL («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact4HYXLAXBD65Y : TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicNA4FZDH3CX7X _ _ _ factQIUJ2MPAJ6WQ factBR6QDUO4C4RZ (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factRFLXYMZLPXYK : TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2ONNXVYZFURY _ _ fact4HYXLAXBD65Y (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factZDZWK4UHBX5S : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_finiteDimensional
private theorem fact7Z3Y7U7EDPIZ : TopologyByExample.FiniteDimensionalSpace (spUK5C3552GAWH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factRFLXYMZLPXYK factZDZWK4UHBX5S («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factYVMWXZ7A4CBQ : TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factBR6QDUO4C4RZ (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factPFAE3Y3O2ABK : TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogicOVQ5B3QYRHE2 _ _ factB2Y7EOFMGUHM (fun _ ↦ «conditional_rule.cw-complex-implies-countable-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factHDOZKQC666AF : TopologyByExample.CountableDimensionalSpace (spUK5C3552GAWH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factYVMWXZ7A4CBQ factPFAE3Y3O2ABK («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factQ3VZHWVBPFS3 : TopologyByExample.UltranormalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factUCWHET3YCV5S (fun _ ↦ «conditional_rule.ultraparacompact-implies-ultranormal» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factGCFINVDKDLGH : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2ONNXVYZFURY _ _ factQ3VZHWVBPFS3 (fun _ ↦ «conditional_rule.ultranormal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact2CTESUIWBSER : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic2ONNXVYZFURY _ _ factB2Y7EOFMGUHM (fun _ ↦ «conditional_rule.cw-complex-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factZOYD3NMA3RV4 : TopologyByExample.WeaklyInfiniteDimensionalSpace (spUK5C3552GAWH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factGCFINVDKDLGH fact2CTESUIWBSER («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact76G2R5JBCNO3 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
private theorem factAIW3RTEINXUT : WeaklyLocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic2ONNXVYZFURY _ _ factWCEZ64E6GAFB (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact6EOLLTYFCRHU : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RealProjectivePlane :=
  propLogicNA4FZDH3CX7X _ _ _ fact76G2R5JBCNO3 factAIW3RTEINXUT (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factPIS4XL3DSVI4 : TopologicalSpace.IsCompletelyMetrizableSpace (spUK5C3552GAWH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factP2F63LRG7SSW fact6EOLLTYFCRHU («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factTLARRDQ5SSYX : TopologicalSpace.SeparableSpace (spUK5C3552GAWH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factD5TACKORBAZ5 factI3P4TJEE6JYA («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h200 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h200
  have h199 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h200
    exact (inferInstance))
  exact h199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionR2NSMRIJRRFH : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h201 : Nonempty ℕ := conditionA2PR2OKYK3HD
  let : Nonempty ℕ := h201
  have h198 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h198
private theorem factS5LQQD5CIJ2K : ¬(PreconnectedSpace (spJ2VM5DTUEXT6)) :=
  have _h202 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  have _h203 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factIHVMJEBZHH6D : ¬(TopologyByExample.PathPreconnectedSpace (spJ2VM5DTUEXT6)) :=
  have _h206 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  have _h207 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factLNY4E5VIFWYJ : ¬(LocallyConnectedSpace (spJ2VM5DTUEXT6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3YB4BDHPK7TU («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factBJQD23HW3SL3 : ¬(TopologyByExample.BiconnectedSpace (spJ2VM5DTUEXT6)) :=
  propLogicHSOW4744KAQM _ _ factS5LQQD5CIJ2K (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spJ2VM5DTUEXT6)))
private theorem factQ73T3PHGTNQV : ¬(TopologyByExample.HasCountableDispersionSet (spJ2VM5DTUEXT6)) :=
  propLogicFV2LFWBCLOWO _ _ _ factCQBT5SNH5PDG («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factHQ6LZWYJOI5H : ¬(TopologyByExample.HasDispersionPoint (spJ2VM5DTUEXT6)) :=
  propLogicBTI3WTX5LYSO _ _ factQ73T3PHGTNQV (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spJ2VM5DTUEXT6)))
private theorem fact76CPB2CFXJYD : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spJ2VM5DTUEXT6)) :=
  propLogicFV2LFWBCLOWO _ _ _ factG4PG3ETKXRRE («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factONV5TCOWD2YU : ¬(TotallyDisconnectedSpace (spJ2VM5DTUEXT6)) :=
  propLogicFV2LFWBCLOWO _ _ _ factET5LM5ULU4KS («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factU6CVGIPF6UHR : ¬(TotallySeparatedSpace (spJ2VM5DTUEXT6)) :=
  propLogicFV2LFWBCLOWO _ _ _ factDTLY32HKDJDC («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factJGNF4D7JLATJ : ¬(ZeroDimensionalSpace (spJ2VM5DTUEXT6)) :=
  propLogicFV2LFWBCLOWO _ _ _ factL4BEW6UNW4JV («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact6VYQIXBR6PUX : TopologyByExample.EuclideanEmbeddable TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.euclideanEmbeddable
private theorem fact5XDUT6HHSBOU : SecondCountableTopology TopologyByExample.RealProjectivePlane :=
  propLogic2ONNXVYZFURY _ _ fact6VYQIXBR6PUX (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factIVUUPTXQET3E : ¬(Countable TopologyByExample.RealProjectivePlane) :=
  propLogicHSOW4744KAQM _ _ factCQBT5SNH5PDG (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factUYKQF3H3HR2W : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RealProjectivePlane) :=
  propLogic7P4VMALEVM6E _ _ _ fact5XDUT6HHSBOU factIVUUPTXQET3E (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact4QZ5MWLEGXLI : ¬(TopologyByExample.ScatteredSpace (spJ2VM5DTUEXT6)) :=
  propLogicFV2LFWBCLOWO _ _ _ factUYKQF3H3HR2W («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factZTF53MYVPP3I : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) := TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
private theorem factCC32IUHJH2U6 : ¬(DiscreteTopology TopologyByExample.RealProjectivePlane) :=
  propLogicHSOW4744KAQM _ _ factZTF53MYVPP3I (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact3RXT6DRUD37W : ¬(DiscreteTopology (spJ2VM5DTUEXT6)) :=
  propLogicFV2LFWBCLOWO _ _ _ factCC32IUHJH2U6 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factPRXABASIQPFX : ¬(TopologyByExample.PunctiformSpace (spJ2VM5DTUEXT6)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact3HIIR2AAKOTX («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factLDUYEAY7DOC2 : ¬(ContractibleSpace (spJ2VM5DTUEXT6)) :=
  propLogicHSOW4744KAQM _ _ factIHVMJEBZHH6D (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spJ2VM5DTUEXT6)))
private theorem factKSP6JO6CHKTQ : ¬(TopologyByExample.FixedPointProperty (spJ2VM5DTUEXT6)) :=
  propLogicBTI3WTX5LYSO _ _ factS5LQQD5CIJ2K (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spJ2VM5DTUEXT6)))
private theorem factRS7UBXXML4LV : ¬(CompactSpace (spJ2VM5DTUEXT6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDLIWOIMEYZOJ («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact4NW5TMX3M7MA : LocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogicIRMZMUXRMMDI _ _ _ factB2Y7EOFMGUHM factWCEZ64E6GAFB (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factN3PFFJNYBC34 : LocallyCompactSpace (spJ2VM5DTUEXT6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTWZUSZ2CBNCQ fact4NW5TMX3M7MA («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact6GZ3JCJDQDCW : SigmaCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic2ONNXVYZFURY _ _ factWCEZ64E6GAFB (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factJIRIROYMRXWS : SigmaCompactSpace (spJ2VM5DTUEXT6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAQ6LS4BNMSKJ fact6GZ3JCJDQDCW («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factU3TDL4UIBPOG : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectivePlane) :=
  have _h255 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogic27A7SAUGIGCQ _ _ factAIW3RTEINXUT (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact2UG6XCKMSA3U : ¬(TopologyByExample.NowhereLocallyCompactSpace (spJ2VM5DTUEXT6)) :=
  propLogicFV2LFWBCLOWO _ _ _ factU3TDL4UIBPOG («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factEI7N4TJ623IA : TopologyByExample.HasIsolatedPoint (spJ2VM5DTUEXT6) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.fact3GBY52X4JPVK («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factYET7SVEEDBSA : ¬(TopologyByExample.HomogeneousSpace (spJ2VM5DTUEXT6)) :=
  have _h261 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  have _h262 : Nontrivial TopologyByExample.RealProjectivePlane := conditionXARRASWL76A2
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ Shared01.factOSRRHYEQXR2J factT6AZR2K6TSDG («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factPBCIVJDTYNNQ : ¬(TopologyByExample.BihomogeneousSpace (spJ2VM5DTUEXT6)) :=
  propLogicHSOW4744KAQM _ _ factYET7SVEEDBSA (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spJ2VM5DTUEXT6)))
private theorem factSA5ATKWHYZSR : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spJ2VM5DTUEXT6)) :=
  propLogic2YTVE3ZYF765 _ _ _ _ _ _ _ Shared01.factKBEQPFTFIFYF fact5XDUT6HHSBOU Shared01.factAWDVYZ2Y7CAJ Shared01.fact7LYMPPBU43T3 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact6C6DDV2C25MQ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spJ2VM5DTUEXT6)) :=
  propLogicHSOW4744KAQM _ _ factPBCIVJDTYNNQ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spJ2VM5DTUEXT6)))
private theorem factQJQJBBB2W4F6 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
private theorem factNXZCGF273VWJ : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) := TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
private theorem fact6XJHGOCO2FXC : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogicNXLAYIACK4BU _ _ _ factQJQJBBB2W4F6 factNXZCGF273VWJ (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factUGZTZUBTO3MM : ¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane) :=
  propLogicBTI3WTX5LYSO _ _ fact6XJHGOCO2FXC (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factOTLPOVMMXEGD : ¬(TopologyByExample.RigidSpace (spJ2VM5DTUEXT6)) :=
  propLogicJTINVRQPEKBV _ _ _ factUGZTZUBTO3MM («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factLBMRFPPG4X2D : ¬(TopologyByExample.AsphericalSpace (spJ2VM5DTUEXT6)) :=
  propLogicFV2LFWBCLOWO _ _ _ factKYXLUS2GD654 («conditional_rule.sum-aspherical» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6NB6KSTTQQQQ : ¬(∃ o : LinearOrder (spJ2VM5DTUEXT6), @OrderTopology (spJ2VM5DTUEXT6) _ o.toPreorder) := by
  have h279 : (∃ o : LinearOrder (spJ2VM5DTUEXT6), @OrderTopology (spJ2VM5DTUEXT6) _ o.toPreorder) → (TopologyByExample.AsphericalSpace (spJ2VM5DTUEXT6)) := by
    clear * -
    let X : Type _ := spJ2VM5DTUEXT6
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-aspherical» (X := X) (h1 := h1) : TopologyByExample.AsphericalSpace (spJ2VM5DTUEXT6))
    | exact («conditional_rule.linearly-orderable-implies-aspherical» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.AsphericalSpace (spJ2VM5DTUEXT6))
  have h276 : ¬(∃ o : LinearOrder (spJ2VM5DTUEXT6), @OrderTopology (spJ2VM5DTUEXT6) _ o.toPreorder) := propLogicBTI3WTX5LYSO (TopologyByExample.AsphericalSpace (spJ2VM5DTUEXT6)) (∃ o : LinearOrder (spJ2VM5DTUEXT6), @OrderTopology (spJ2VM5DTUEXT6) _ o.toPreorder) factLBMRFPPG4X2D h279
  exact h276
private theorem factSNE53J3KPJMO : ¬(TopologyByExample.EmbeddableInRealLine (spJ2VM5DTUEXT6)) :=
  propLogicFV2LFWBCLOWO _ _ _ factYFUM4J7Z2WNW («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factKA5PG5M6HWQR : ¬(TopologyByExample.DimAtMostOneSpace (spJ2VM5DTUEXT6)) :=
  propLogicFV2LFWBCLOWO _ _ _ factNGJEC4ITQDTL («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factIUILOZV2D3VF : TopologyByExample.FiniteDimensionalSpace (spJ2VM5DTUEXT6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXLQGURAMWDRZ factZDZWK4UHBX5S («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factEY6FXVZ5D7UG : TopologyByExample.CountableDimensionalSpace (spJ2VM5DTUEXT6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factR5AVA5LCXQYV factPFAE3Y3O2ABK («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factF3S6FTBBAFEX : TopologyByExample.WeaklyInfiniteDimensionalSpace (spJ2VM5DTUEXT6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVRYZNRSDMI34 fact2CTESUIWBSER («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factVQROAXRBEF3U : TopologicalSpace.IsCompletelyMetrizableSpace (spJ2VM5DTUEXT6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXPFJ3HT7GN76 fact6EOLLTYFCRHU («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factWVRK7BHWM2QI : TopologicalSpace.SeparableSpace (spJ2VM5DTUEXT6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2D6PAETS5VQN factI3P4TJEE6JYA («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact7H52UQXH75RB : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic2ONNXVYZFURY _ _ fact76G2R5JBCNO3 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factKYFMI667HXAE : T1Space TopologyByExample.RealProjectivePlane :=
  propLogicOVQ5B3QYRHE2 _ _ fact7H52UQXH75RB (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factNXTVLQFWM762 : T1Space (spQQNFH3WTOXAT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factP72PPWU4RBKB factKYFMI667HXAE («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factCXVMT7GK722U : TopologyByExample.HasIsolatedPoint (spQQNFH3WTOXAT) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factH77ULC77DMHQ («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factJWWXJ57SNTMS : ¬(DiscreteTopology (spQQNFH3WTOXAT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPN2FTHQXD7NN («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factCIAO7WA7HSJC : ¬(Subsingleton (spQQNFH3WTOXAT)) :=
  propLogicBTI3WTX5LYSO _ _ factJWWXJ57SNTMS (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spQQNFH3WTOXAT)))
private theorem factVCVBCHGRLWDA : ¬(PreconnectedSpace (spQQNFH3WTOXAT)) :=
  propLogicDJLSPIFNL3YJ _ _ _ _ factNXTVLQFWM762 factCXVMT7GK722U factCIAO7WA7HSJC (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (spQQNFH3WTOXAT)))
private theorem factRCRPCF6PBURG : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents ((spQQNFH3WTOXAT))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2NOGPH557VSM («conditional_rule.sum-open-path-components» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factCABOLXOK436R : ¬(TopologyByExample.PathPreconnectedSpace (spQQNFH3WTOXAT)) :=
  propLogicBTI3WTX5LYSO _ _ factRCRPCF6PBURG (fun _ ↦ «conditional_rule.path-connected-implies-open-path-components» (X := (spQQNFH3WTOXAT)))
private theorem factM4RU3F5OU7QB : ¬(LocallyConnectedSpace (spQQNFH3WTOXAT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIEUOMISJKKDM («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factQEBKAH5G44OF : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spQQNFH3WTOXAT)) :=
  propLogicFV2LFWBCLOWO _ _ _ factG4PG3ETKXRRE («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact3HLBNQU2FVU3 : ¬(TopologyByExample.BiconnectedSpace (spQQNFH3WTOXAT)) :=
  propLogicNXLAYIACK4BU _ _ _ factNXTVLQFWM762 factQEBKAH5G44OF (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (spQQNFH3WTOXAT)))
private theorem fact62ILRH473MBQ : ¬(TopologyByExample.HasCountableDispersionSet (spQQNFH3WTOXAT)) :=
  propLogicFV2LFWBCLOWO _ _ _ factCQBT5SNH5PDG («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factTZAZWU4ZQVSX : ¬(TopologyByExample.HasDispersionPoint (spQQNFH3WTOXAT)) :=
  propLogicBTI3WTX5LYSO _ _ fact62ILRH473MBQ (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spQQNFH3WTOXAT)))
private theorem factVN7K4QFFWUUG : ¬(TotallyDisconnectedSpace (spQQNFH3WTOXAT)) :=
  propLogicFV2LFWBCLOWO _ _ _ factET5LM5ULU4KS («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factC4K2ECGRHN7K : ¬(TotallySeparatedSpace (spQQNFH3WTOXAT)) :=
  propLogicFV2LFWBCLOWO _ _ _ factDTLY32HKDJDC («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factCWG2MIV2574E : ¬(ZeroDimensionalSpace (spQQNFH3WTOXAT)) :=
  propLogicFV2LFWBCLOWO _ _ _ factL4BEW6UNW4JV («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factKE7QJ44OGPWO : ¬(TopologyByExample.ScatteredSpace (spQQNFH3WTOXAT)) :=
  propLogicFV2LFWBCLOWO _ _ _ factUYKQF3H3HR2W («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factXZ22WUUMFS7V : ¬(TopologyByExample.PunctiformSpace (spQQNFH3WTOXAT)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact3HIIR2AAKOTX («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factZTR6KZ67NL3M : ¬(TopologyByExample.AsphericalSpace (spQQNFH3WTOXAT)) :=
  propLogicFV2LFWBCLOWO _ _ _ factKYXLUS2GD654 («conditional_rule.sum-aspherical» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factEFF3V2BBX4B3 : ¬(ContractibleSpace (spQQNFH3WTOXAT)) :=
  propLogicBTI3WTX5LYSO _ _ factZTR6KZ67NL3M (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (spQQNFH3WTOXAT)))
private theorem factK2HROLWAYZSA : ¬(TopologyByExample.FixedPointProperty (spQQNFH3WTOXAT)) :=
  propLogicBTI3WTX5LYSO _ _ factVCVBCHGRLWDA (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spQQNFH3WTOXAT)))
private theorem factPD4L53HDUHE2 : CompactSpace (spQQNFH3WTOXAT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTLLITFECCQSB factWCEZ64E6GAFB («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factCNA3BLPNXOL3 : LocallyCompactSpace (spQQNFH3WTOXAT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factH7343SK6NUTW fact4NW5TMX3M7MA («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factC52CP6SUWW6M : SigmaCompactSpace (spQQNFH3WTOXAT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factA3X2JY4JT74H fact6GZ3JCJDQDCW («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factTRDLXKT6NZMM : ¬(TopologyByExample.NowhereLocallyCompactSpace (spQQNFH3WTOXAT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJH233TVO7HYH («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factWVESDN7SCEWW : ¬(TopologyByExample.HomogeneousSpace (spQQNFH3WTOXAT)) :=
  propLogicU2O2CJ4MUWNQ _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factH77ULC77DMHQ factCC32IUHJH2U6 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factEUSFOGJZEKXJ : ¬(TopologyByExample.BihomogeneousSpace (spQQNFH3WTOXAT)) :=
  propLogicHSOW4744KAQM _ _ factWVESDN7SCEWW (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spQQNFH3WTOXAT)))
private theorem factRYB4K2FJDUQM : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spQQNFH3WTOXAT)) :=
  propLogic2YTVE3ZYF765 _ _ _ _ _ _ _ Shared01.factYVTRC3FWFYOI fact5XDUT6HHSBOU Shared01.factMFLQE2HNUPBX Shared01.factPN2FTHQXD7NN («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factWCR7VERU7S5X : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spQQNFH3WTOXAT)) :=
  propLogicHSOW4744KAQM _ _ factEUSFOGJZEKXJ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spQQNFH3WTOXAT)))
private theorem factQIOYA2ACPZYP : ¬(TopologyByExample.RigidSpace (spQQNFH3WTOXAT)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factSYRQ2SVY3MWV («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact7SVUKCIIKWUI : ¬(∃ o : LinearOrder (spQQNFH3WTOXAT), @OrderTopology (spQQNFH3WTOXAT) _ o.toPreorder) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ Shared01.factTLLITFECCQSB factWCEZ64E6GAFB factZTF53MYVPP3I («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factPZ6RWUEK652E : ¬(TopologyByExample.EmbeddableInRealLine (spQQNFH3WTOXAT)) :=
  propLogicFV2LFWBCLOWO _ _ _ factYFUM4J7Z2WNW («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factKBGN6EBRDTX2 : ¬(TopologyByExample.DimAtMostOneSpace (spQQNFH3WTOXAT)) :=
  propLogicFV2LFWBCLOWO _ _ _ factNGJEC4ITQDTL («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factFM5TTAR5QBDK : TopologyByExample.FiniteDimensionalSpace (spQQNFH3WTOXAT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAGRDPTRTZ7RO factZDZWK4UHBX5S («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factDHATPRF52YY6 : TopologyByExample.CountableDimensionalSpace (spQQNFH3WTOXAT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKJGLG433DHP4 factPFAE3Y3O2ABK («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factCKY3NMUL4TW6 : TopologyByExample.WeaklyInfiniteDimensionalSpace (spQQNFH3WTOXAT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYXYGYFNYPN64 fact2CTESUIWBSER («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factLPZOV2YAQYST : TopologicalSpace.IsCompletelyMetrizableSpace (spQQNFH3WTOXAT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factLN4MM4DWQVO4 fact6EOLLTYFCRHU («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factBH2ZR2WLRNNJ : TopologicalSpace.SeparableSpace (spQQNFH3WTOXAT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact233J6M3KDARZ factI3P4TJEE6JYA («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factFS3PC7TRHWKF : LocallyConnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic2ONNXVYZFURY _ _ factB2Y7EOFMGUHM (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factQAKVTNRT66CY : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogicBTI3WTX5LYSO _ _ factKYXLUS2GD654 (fun _ ↦ «conditional_rule.biconnected-implies-aspherical» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factMQEUPC7NED2I : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RealProjectivePlane) :=
  propLogicBTI3WTX5LYSO _ _ factCQBT5SNH5PDG (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factS2F45YDFKYY2 : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
private theorem factIVT7L2GBGHD6 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
private theorem factGZQINBWKNT5U : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic2ONNXVYZFURY _ _ factQJQJBBB2W4F6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factOMCTDYZF7GSH : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RealProjectivePlane) :=
  propLogic7P4VMALEVM6E _ _ _ factGZQINBWKNT5U factCC32IUHJH2U6 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factXARYPQLIZTEL : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
private theorem factIJPOXKRQSJOQ : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectivePlane) := TopologyByExample.CWComplexes.realProjectivePlane_not_hSpace
private theorem factRUPGV5ZY7KHD : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane) :=
  propLogicHSOW4744KAQM _ _ factIJPOXKRQSJOQ (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factZKEDKUGDAHOB : ¬(TopologyByExample.FiniteFundamentalGroupSpace Circle) := TopologyByExample.CWManifolds.circle_not_finiteFundamentalGroup
private theorem factM35NSLEKYFDJ : ¬(TopologyByExample.BiconnectedSpace Circle) :=
  propLogicHSOW4744KAQM _ _ factZKEDKUGDAHOB (fun _ ↦ «conditional_rule.biconnected-implies-finite-fundamental-group» (X := (Circle)))
private theorem factULTHF3MU72J6 : ¬(TopologyByExample.BiconnectedSpace (Circle × Circle)) :=
  have _h387 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h388 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic2A4QOZ2YRGUV _ _ factM35NSLEKYFDJ («conditional_rule.product-biconnected-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact2DLSVGBFGUA4 : ¬(TopologyByExample.HasDispersionPoint Circle) :=
  propLogicBTI3WTX5LYSO _ _ factM35NSLEKYFDJ (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Circle)))
private theorem factWOZGQ333IQ57 : ¬(TopologyByExample.HasDispersionPoint (Circle × Circle)) :=
  propLogic2A4QOZ2YRGUV _ _ fact2DLSVGBFGUA4 («conditional_rule.product-has-dispersion-point-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact5BF4YIWU5KYP : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
private theorem fact346XHJ7BJDIW : ¬(Subsingleton Circle) :=
  have _h397 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicBTI3WTX5LYSO _ _ fact5BF4YIWU5KYP (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
private theorem factOKAXLSZNSLYC : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogicZZGHTQPGM6GV _ _ _ Shared01.factUGFSLWTW37TR fact346XHJ7BJDIW (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
private theorem factORQS34Y77UYZ : ¬(TopologyByExample.FixedPointProperty (Circle × Circle)) :=
  propLogic2A4QOZ2YRGUV _ _ factOKAXLSZNSLYC («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Circle)))
private theorem factNVYPGM7IYEMU : ¬(TopologyByExample.RigidSpace (Circle × Circle)) :=
  have _h402 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h403 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic2A4QOZ2YRGUV _ _ Shared01.fact5L5GDQRN34BW («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAGQAHKRT3GXR : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h407 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h407
private theorem factA2QPF53E4QTE : ¬(PreconnectedSpace (spXATJIRAXYPVR)) :=
  have _h406 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  have _h408 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factAVEINXJ7IPWF : ¬(TopologyByExample.PathPreconnectedSpace (spXATJIRAXYPVR)) :=
  have _h411 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  have _h412 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factEL35HJONUHEZ : ¬(LocallyConnectedSpace (spXATJIRAXYPVR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact43HZKZDBBEGZ («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factNIESJHSCUENE : ¬(TopologyByExample.BiconnectedSpace (spXATJIRAXYPVR)) :=
  propLogicHSOW4744KAQM _ _ factA2QPF53E4QTE (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spXATJIRAXYPVR)))
private theorem factGIDUE3WXGXYN : ¬(TopologyByExample.HasCountableDispersionSet (spXATJIRAXYPVR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factWYU3IXPJXOVW («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factEL4H33UUQ5WO : ¬(TopologyByExample.HasDispersionPoint (spXATJIRAXYPVR)) :=
  propLogicBTI3WTX5LYSO _ _ factGIDUE3WXGXYN (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spXATJIRAXYPVR)))
private theorem factHJ2AF5O3ZIZS : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2ONNXVYZFURY _ _ factRZX3WWNR35MC (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factSWJ34TAYEL7I : TopologyByExample.TotallyPathDisconnectedSpace (spXATJIRAXYPVR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factHJ2AF5O3ZIZS Shared01.factQTAAXH45RBMA («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact3WZQQQ2YONMJ : ¬(TotallyDisconnectedSpace (spXATJIRAXYPVR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF43IHOCOTB66 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factFLC2CLGKX7ID : ¬(TotallySeparatedSpace (spXATJIRAXYPVR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIIBV5QUCXVLR («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factT4I2O4XQCGE5 : ¬(ZeroDimensionalSpace (spXATJIRAXYPVR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact3LYQESNYS4GC («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factLPBDDEYVDB62 : ¬(TopologyByExample.ScatteredSpace (spXATJIRAXYPVR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factI3WL4VUJ46B5 («conditional_rule.sum-scattered» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact3XIYGPZUOFID : ¬(DiscreteTopology (spXATJIRAXYPVR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJ6OSIFFBLGLK («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact52EXINWODPHV : ¬(TopologyByExample.PunctiformSpace (spXATJIRAXYPVR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4KGSJ6XRSRSS («conditional_rule.sum-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factSISNTF4IPFY2 : ¬(ContractibleSpace (spXATJIRAXYPVR)) :=
  propLogicHSOW4744KAQM _ _ factAVEINXJ7IPWF (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spXATJIRAXYPVR)))
private theorem fact3SIE3SEYWCDZ : ¬(TopologyByExample.FixedPointProperty (spXATJIRAXYPVR)) :=
  propLogicBTI3WTX5LYSO _ _ factA2QPF53E4QTE (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spXATJIRAXYPVR)))
private theorem factTESPFNHO4UVT : ¬(CompactSpace (spXATJIRAXYPVR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factKD6BU3A6Z7NF («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact3MHVEEBZLXE4 : ¬(LocallyCompactSpace (spXATJIRAXYPVR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factK7LNAWFWXUJP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factAGSQLZSDMHC3 : ¬(SigmaCompactSpace (spXATJIRAXYPVR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factHI2DWRBBXYRO («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factXSB2MUN5DQXC : ¬(TopologyByExample.NowhereLocallyCompactSpace (spXATJIRAXYPVR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factGXEGO2O6UALL («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact34JTSQKPX3QX : TopologyByExample.HasIsolatedPoint (spXATJIRAXYPVR) :=
  propLogicVQRFM6QVM4GF _ _ _ fact64AWPQ66Z5TG («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4BBS3GEXIDUD : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h454 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h454
private theorem factCTOYYCRQKZ6F : ¬(TopologyByExample.HomogeneousSpace (spXATJIRAXYPVR)) :=
  have _h453 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  have _h455 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ factRZX3WWNR35MC Shared01.factVRBLL2DX3FKH («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factU5STAP4BDKQL : ¬(TopologyByExample.BihomogeneousSpace (spXATJIRAXYPVR)) :=
  propLogicHSOW4744KAQM _ _ factCTOYYCRQKZ6F (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spXATJIRAXYPVR)))
private theorem factJVMJDCOM4ZPK : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spXATJIRAXYPVR)) :=
  have _h460 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  have _h461 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogicSDI2L3E2SAZN _ _ _ _ _ _ _ _ _ _ _ factD5TACKORBAZ5 Shared01.factJCCGHPON2GYX factRZX3WWNR35MC Shared01.factVRBLL2DX3FKH factJK6SN7ZTLYUM («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factAJFG3IX2XC5J : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spXATJIRAXYPVR)) :=
  propLogicHSOW4744KAQM _ _ factU5STAP4BDKQL (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spXATJIRAXYPVR)))
private theorem factZJL4ZS2FR65C : ¬(TopologyByExample.RigidSpace (spXATJIRAXYPVR)) :=
  propLogicNACS6WE5I6RT _ _ _ factKDC7YVMGZMST («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factZWE5YNDEVPRA : SecondCountableTopology (spXATJIRAXYPVR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factWK5ZLMDFEDYO Shared01.fact2MRZEV6WOUVR («conditional_rule.sum-second-countable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factPRFCDDJVE5S4 : ¬(TopologyByExample.EmbeddableInRealLine (spXATJIRAXYPVR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRXAQ6BJROY4Q («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factO6HFVFMVNTLA : ¬(∃ o : LinearOrder (spXATJIRAXYPVR), @OrderTopology (spXATJIRAXYPVR) _ o.toPreorder) := by
  have h472 : (SecondCountableTopology (spXATJIRAXYPVR)) → (∃ o : LinearOrder (spXATJIRAXYPVR), @OrderTopology (spXATJIRAXYPVR) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spXATJIRAXYPVR)) := by
    clear * -
    let X : Type _ := spXATJIRAXYPVR
    intro h1 h2
    let : SecondCountableTopology (spXATJIRAXYPVR) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spXATJIRAXYPVR))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spXATJIRAXYPVR))
  have h467 : ¬(∃ o : LinearOrder (spXATJIRAXYPVR), @OrderTopology (spXATJIRAXYPVR) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spXATJIRAXYPVR)) (∃ o : LinearOrder (spXATJIRAXYPVR), @OrderTopology (spXATJIRAXYPVR) _ o.toPreorder) (SecondCountableTopology (spXATJIRAXYPVR)) factZWE5YNDEVPRA factPRFCDDJVE5S4 h472
  exact h467
private theorem fact65ALS33IV5XF : TopologyByExample.DimAtMostOneSpace (spXATJIRAXYPVR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact4HYXLAXBD65Y Shared01.factBC3YZJRKJS7E («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factEDDIJBZ2CM3W : TopologyByExample.FiniteDimensionalSpace (spXATJIRAXYPVR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factRFLXYMZLPXYK Shared01.fact6WIHPMQVVKFE («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5YQQVC3C3NSL : TopologyByExample.CountableDimensionalSpace (spXATJIRAXYPVR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factYVMWXZ7A4CBQ Shared01.factF3NDL6KG3L52 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factSDWJ2N6AZUNI : TopologyByExample.WeaklyInfiniteDimensionalSpace (spXATJIRAXYPVR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factGCFINVDKDLGH Shared01.factXBFVPIEDVFGX («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factP3FK3NG3QQVW : TopologicalSpace.IsCompletelyMetrizableSpace (spXATJIRAXYPVR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factP2F63LRG7SSW Shared01.fact5GTO63DFULGW («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factWJEWPPJ2KIBK : TopologicalSpace.SeparableSpace (spXATJIRAXYPVR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factD5TACKORBAZ5 Shared01.factJCCGHPON2GYX («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factFZIJLXXMG3LI : ¬(PreconnectedSpace (spLXI3XNV6OK47)) :=
  have _h486 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  have _h487 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGDL3BNUGUORY : ¬(TopologyByExample.PathPreconnectedSpace (spLXI3XNV6OK47)) :=
  have _h490 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  have _h491 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5RQ6DMB5F2BR : ¬(LocallyConnectedSpace (spLXI3XNV6OK47)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factB5MH4FFS4CP4 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factYBUXTARLM5KS : ¬(TopologyByExample.BiconnectedSpace (spLXI3XNV6OK47)) :=
  propLogicHSOW4744KAQM _ _ factFZIJLXXMG3LI (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spLXI3XNV6OK47)))
private theorem factZVMAOFFXX7TV : ¬(TopologyByExample.HasCountableDispersionSet (spLXI3XNV6OK47)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factWYU3IXPJXOVW («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factJURO6OTJSYOE : ¬(TopologyByExample.HasDispersionPoint (spLXI3XNV6OK47)) :=
  propLogicBTI3WTX5LYSO _ _ factZVMAOFFXX7TV (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spLXI3XNV6OK47)))
private theorem factEISA2CP2EJVK : TopologyByExample.TotallyPathDisconnectedSpace (spLXI3XNV6OK47) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVWOYLOAGXUM6 Shared01.factQTAAXH45RBMA («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factZC4IKDNNA52C : ¬(TotallyDisconnectedSpace (spLXI3XNV6OK47)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF43IHOCOTB66 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factLXAPVUGWESD5 : ¬(TotallySeparatedSpace (spLXI3XNV6OK47)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIIBV5QUCXVLR («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factN3WAYHDT7DHZ : ¬(ZeroDimensionalSpace (spLXI3XNV6OK47)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact3LYQESNYS4GC («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factFOZQE73RVH22 : ¬(TopologyByExample.ScatteredSpace (spLXI3XNV6OK47)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factXYW7ENE3UKXA («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factZW2PNPMTVGUX : ¬(DiscreteTopology (spLXI3XNV6OK47)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJYLW2YF76HQW («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGECWET7FEDM3 : ¬(TopologyByExample.PunctiformSpace (spLXI3XNV6OK47)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4KGSJ6XRSRSS («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGUDFXNPP4TWI : ¬(ContractibleSpace (spLXI3XNV6OK47)) :=
  propLogicHSOW4744KAQM _ _ factGDL3BNUGUORY (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spLXI3XNV6OK47)))
private theorem factUIGDJEQJWTB3 : ¬(TopologyByExample.FixedPointProperty (spLXI3XNV6OK47)) :=
  propLogicBTI3WTX5LYSO _ _ factFZIJLXXMG3LI (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spLXI3XNV6OK47)))
private theorem fact2BGOAFIOWIVP : ¬(CompactSpace (spLXI3XNV6OK47)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDLIWOIMEYZOJ («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factL4KOBJTTZILC : LocallyCompactSpace (spLXI3XNV6OK47) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTWZUSZ2CBNCQ Shared01.factWKQE63PPPEZY («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factJUVYDIUWYJLR : SigmaCompactSpace (spLXI3XNV6OK47) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAQ6LS4BNMSKJ Shared01.factRCZ5SPYXZ3A3 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factITEJVRREXXWA : ¬(TopologyByExample.NowhereLocallyCompactSpace (spLXI3XNV6OK47)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJX6DY3I26D3G («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factXRTFPYBFMCLG : TopologyByExample.HasIsolatedPoint (spLXI3XNV6OK47) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.fact3GBY52X4JPVK («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factVE7AF5VBF2NM : ¬(TopologyByExample.HomogeneousSpace (spLXI3XNV6OK47)) :=
  have _h530 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  have _h531 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ Shared01.factOSRRHYEQXR2J Shared01.factVRBLL2DX3FKH («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factMOAPKPXAE2IY : ¬(TopologyByExample.BihomogeneousSpace (spLXI3XNV6OK47)) :=
  propLogicHSOW4744KAQM _ _ factVE7AF5VBF2NM (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spLXI3XNV6OK47)))
private theorem factUZKCPBY5HPG4 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spLXI3XNV6OK47)) :=
  propLogic2YTVE3ZYF765 _ _ _ _ _ _ _ Shared01.factKBEQPFTFIFYF Shared01.fact2MRZEV6WOUVR Shared01.factAWDVYZ2Y7CAJ Shared01.fact7LYMPPBU43T3 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact4HQ443YKXTYR : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spLXI3XNV6OK47)) :=
  propLogicHSOW4744KAQM _ _ factMOAPKPXAE2IY (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spLXI3XNV6OK47)))
private theorem factE6DLZFCKCIYJ : ¬(TopologyByExample.RigidSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ Shared01.factJIVPLNBNMPM2 Shared01.factK6AOXD76NVIU (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact4YRC23EJN7GF : ¬(TopologyByExample.RigidSpace (spLXI3XNV6OK47)) :=
  propLogicJTINVRQPEKBV _ _ _ factE6DLZFCKCIYJ («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factYM6JNQMUBUKX : SecondCountableTopology (spLXI3XNV6OK47) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKBEQPFTFIFYF Shared01.fact2MRZEV6WOUVR («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factFJS3R3QIFMSV : ¬(TopologyByExample.EmbeddableInRealLine (spLXI3XNV6OK47)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRXAQ6BJROY4Q («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJNIZHRZ3MZWM : ¬(∃ o : LinearOrder (spLXI3XNV6OK47), @OrderTopology (spLXI3XNV6OK47) _ o.toPreorder) := by
  have h548 : (SecondCountableTopology (spLXI3XNV6OK47)) → (∃ o : LinearOrder (spLXI3XNV6OK47), @OrderTopology (spLXI3XNV6OK47) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spLXI3XNV6OK47)) := by
    clear * -
    let X : Type _ := spLXI3XNV6OK47
    intro h1 h2
    let : SecondCountableTopology (spLXI3XNV6OK47) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spLXI3XNV6OK47))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spLXI3XNV6OK47))
  have h543 : ¬(∃ o : LinearOrder (spLXI3XNV6OK47), @OrderTopology (spLXI3XNV6OK47) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spLXI3XNV6OK47)) (∃ o : LinearOrder (spLXI3XNV6OK47), @OrderTopology (spLXI3XNV6OK47) _ o.toPreorder) (SecondCountableTopology (spLXI3XNV6OK47)) factYM6JNQMUBUKX factFJS3R3QIFMSV h548
  exact h543
private theorem factNVH5KNJGXQTE : TopologyByExample.DimAtMostOneSpace (spLXI3XNV6OK47) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factX6PKPOXCCO2Y Shared01.factBC3YZJRKJS7E («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factDNFV3EZ6DAXE : TopologyByExample.FiniteDimensionalSpace (spLXI3XNV6OK47) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXLQGURAMWDRZ Shared01.fact6WIHPMQVVKFE («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factH2IZEDXVAIE4 : TopologyByExample.CountableDimensionalSpace (spLXI3XNV6OK47) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factR5AVA5LCXQYV Shared01.factF3NDL6KG3L52 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factDS46Y3D54G3A : TopologyByExample.WeaklyInfiniteDimensionalSpace (spLXI3XNV6OK47) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVRYZNRSDMI34 Shared01.factXBFVPIEDVFGX («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factN6S67KMQJGLD : TopologicalSpace.IsCompletelyMetrizableSpace (spLXI3XNV6OK47) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXPFJ3HT7GN76 Shared01.fact5GTO63DFULGW («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factNMMKAP6WID3I : TopologicalSpace.SeparableSpace (spLXI3XNV6OK47) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2D6PAETS5VQN Shared01.factJCCGHPON2GYX («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factW43UEXGUNY5S : T1Space (spO62YN74RV4GC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factP72PPWU4RBKB Shared01.factPADHTZG5TW3M («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGYCBMDVFTU6V : TopologyByExample.HasIsolatedPoint (spO62YN74RV4GC) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factH77ULC77DMHQ («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factV55B7YQ7ZQUM : ¬(DiscreteTopology (spO62YN74RV4GC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPN2FTHQXD7NN («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factVANJN3WGFDDZ : ¬(Subsingleton (spO62YN74RV4GC)) :=
  propLogicBTI3WTX5LYSO _ _ factV55B7YQ7ZQUM (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spO62YN74RV4GC)))
private theorem factHZJVCKH53IMA : ¬(PreconnectedSpace (spO62YN74RV4GC)) :=
  propLogicDJLSPIFNL3YJ _ _ _ _ factW43UEXGUNY5S factGYCBMDVFTU6V factVANJN3WGFDDZ (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (spO62YN74RV4GC)))
private theorem factCUMDHCZXIS2B : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents ((spO62YN74RV4GC))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2NOGPH557VSM («conditional_rule.sum-open-path-components» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact4JHKVCQHNHCW : ¬(TopologyByExample.PathPreconnectedSpace (spO62YN74RV4GC)) :=
  propLogicBTI3WTX5LYSO _ _ factCUMDHCZXIS2B (fun _ ↦ «conditional_rule.path-connected-implies-open-path-components» (X := (spO62YN74RV4GC)))
private theorem factMGMRCSQPKGHP : ¬(LocallyConnectedSpace (spO62YN74RV4GC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIEUOMISJKKDM («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact3SSA3H4TSN6L : CompactSpace (spO62YN74RV4GC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTLLITFECCQSB Shared01.factPI2Q42V52REO («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factWARFYUAHGSC5 : NormalSpace (spO62YN74RV4GC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factGXUHF4DRHWDN Shared01.factAJXA76RRHURO («conditional_rule.sum-normal» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factCUHIS3YR6WHI : ¬(Finite (OnePoint (ℕ))) :=
  propLogic65OWCPMFE6TS _ _ Shared01.fact4Z7JRZS7IMMT («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact4OZEUY3PHVQU : ¬(TopologyByExample.ContainsBetaNat ℕ) :=
  propLogic2LID34P6SCUI _ _ Shared01.factJY2G4VY62ZXB (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (ℕ)))
private theorem factUCBUHSVE6LN4 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) :=
  propLogicFMFBO3QBI4TO _ _ fact4OZEUY3PHVQU («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (ℕ)))
private theorem factEPEZFXRCLJ75 : ¬(TopologyByExample.FSpace (OnePoint (ℕ))) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ Shared01.factTLLITFECCQSB Shared01.factGFJEFCLCHGM3 factCUHIS3YR6WHI factUCBUHSVE6LN4 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (OnePoint (ℕ))) (h4 := h4))
private theorem factA3ILNJYE2JIZ : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ factEPEZFXRCLJ75 (fun _ ↦ «conditional_rule.strongly-connected-implies-f-space» (X := (OnePoint (ℕ))))
private theorem fact5PGNAVWNQGU6 : ¬(TopologyByExample.StronglyConnectedSpace (spO62YN74RV4GC)) :=
  propLogicNACS6WE5I6RT _ _ _ factA3ILNJYE2JIZ («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factRSIEM6FNC5EG : ¬(TopologyByExample.BiconnectedSpace (spO62YN74RV4GC)) :=
  propLogicSGO4Y4KIK3P4 _ _ _ _ fact3SSA3H4TSN6L factWARFYUAHGSC5 fact5PGNAVWNQGU6 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (spO62YN74RV4GC)))
private theorem factNUDCKERGDKXV : ¬(TopologyByExample.HasCountableDispersionSet (spO62YN74RV4GC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factWYU3IXPJXOVW («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factR7DDXPQ3WJBO : ¬(TopologyByExample.HasDispersionPoint (spO62YN74RV4GC)) :=
  propLogicBTI3WTX5LYSO _ _ factNUDCKERGDKXV (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spO62YN74RV4GC)))
private theorem factEEVQUTUAVURA : TopologyByExample.TotallyPathDisconnectedSpace (spO62YN74RV4GC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTLHBEMTC7YVR Shared01.factQTAAXH45RBMA («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factD6U42Q3QKOTW : ¬(TotallyDisconnectedSpace (spO62YN74RV4GC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF43IHOCOTB66 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact2EBZ5WJ3CFPJ : ¬(TotallySeparatedSpace (spO62YN74RV4GC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIIBV5QUCXVLR («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factN2KG5EQTOJW4 : ¬(ZeroDimensionalSpace (spO62YN74RV4GC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact3LYQESNYS4GC («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factCRWFZNNSH27G : ¬(TopologyByExample.ScatteredSpace (spO62YN74RV4GC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factXYW7ENE3UKXA («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factTF7J6W5BVMZC : ¬(TopologyByExample.PunctiformSpace (spO62YN74RV4GC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4KGSJ6XRSRSS («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factYHUBRCUCHC7M : ¬(ContractibleSpace (spO62YN74RV4GC)) :=
  propLogicHSOW4744KAQM _ _ fact4JHKVCQHNHCW (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spO62YN74RV4GC)))
private theorem factXKZXTNN26O4L : ¬(TopologyByExample.FixedPointProperty (spO62YN74RV4GC)) :=
  propLogicBTI3WTX5LYSO _ _ factHZJVCKH53IMA (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spO62YN74RV4GC)))
private theorem factH3BW5R4PEJFH : LocallyCompactSpace (spO62YN74RV4GC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factH7343SK6NUTW Shared01.factWKQE63PPPEZY («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factV3F4DJBNDZPU : SigmaCompactSpace (spO62YN74RV4GC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factA3X2JY4JT74H Shared01.factRCZ5SPYXZ3A3 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factDDV3J5PT7OHL : ¬(TopologyByExample.NowhereLocallyCompactSpace (spO62YN74RV4GC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJH233TVO7HYH («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factCJCJIIEDCYOE : ¬(TopologyByExample.HomogeneousSpace (spO62YN74RV4GC)) :=
  propLogicU2O2CJ4MUWNQ _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factH77ULC77DMHQ Shared01.factJYLW2YF76HQW («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factOES4THAW6GPD : ¬(TopologyByExample.BihomogeneousSpace (spO62YN74RV4GC)) :=
  propLogicHSOW4744KAQM _ _ factCJCJIIEDCYOE (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spO62YN74RV4GC)))
private theorem factPYSQHXOYZLA7 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spO62YN74RV4GC)) :=
  propLogic2YTVE3ZYF765 _ _ _ _ _ _ _ Shared01.factYVTRC3FWFYOI Shared01.fact2MRZEV6WOUVR Shared01.factMFLQE2HNUPBX Shared01.factPN2FTHQXD7NN («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factI6NJTXNUK5JT : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spO62YN74RV4GC)) :=
  propLogicHSOW4744KAQM _ _ factOES4THAW6GPD (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spO62YN74RV4GC)))
private theorem factGIF4ZFTEXNJD : ¬(TopologyByExample.RigidSpace (spO62YN74RV4GC)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factSYRQ2SVY3MWV («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact6ZCVCZ6E7HDG : ¬(∃ o : LinearOrder (spO62YN74RV4GC), @OrderTopology (spO62YN74RV4GC) _ o.toPreorder) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ Shared01.factTLLITFECCQSB Shared01.factPI2Q42V52REO Shared01.factTSXWCPEO3XPI («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factAEP2VQLF3ZLD : ¬(TopologyByExample.EmbeddableInRealLine (spO62YN74RV4GC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRXAQ6BJROY4Q («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factUU3TKQKUOA7Q : TopologyByExample.DimAtMostOneSpace (spO62YN74RV4GC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTQ6OAF7PQ67I Shared01.factBC3YZJRKJS7E («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5TOYHRM4DETK : TopologyByExample.FiniteDimensionalSpace (spO62YN74RV4GC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAGRDPTRTZ7RO Shared01.fact6WIHPMQVVKFE («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factXYBVDWI4VAJJ : TopologyByExample.CountableDimensionalSpace (spO62YN74RV4GC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKJGLG433DHP4 Shared01.factF3NDL6KG3L52 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factFDEGRXI7SGZG : TopologyByExample.WeaklyInfiniteDimensionalSpace (spO62YN74RV4GC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYXYGYFNYPN64 Shared01.factXBFVPIEDVFGX («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37DTT6G5LDF6 : TopologicalSpace.IsCompletelyMetrizableSpace (spO62YN74RV4GC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factLN4MM4DWQVO4 Shared01.fact5GTO63DFULGW («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factTCFIKWQ53SUJ : TopologicalSpace.SeparableSpace (spO62YN74RV4GC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact233J6M3KDARZ Shared01.factJCCGHPON2GYX («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factOJZXLSBYJILA : ¬(IndiscreteTopology TopologyByExample.DiscreteRationalExtension) :=
  propLogicBTI3WTX5LYSO _ _ factKD6BU3A6Z7NF (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factQ4DCTL6U6LCI : ¬(PreconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factBR6QDUO4C4RZ factOJZXLSBYJILA (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factO7LIOGTXM34C : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factBR6QDUO4C4RZ (fun _ ↦ «conditional_rule.zero-dimensional-implies-abelian-fundamental-group» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factFKSQMB23EDFD : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.DiscreteRationalExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factBR6QDUO4C4RZ (fun _ ↦ «conditional_rule.zero-dimensional-implies-trivial-first-homology» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact74MCZRZU3CK4 : TopologyByExample.AsphericalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factBR6QDUO4C4RZ (fun _ ↦ «conditional_rule.zero-dimensional-implies-aspherical» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factOUJCKARCY2W2 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_homogeneous
private theorem factKQDAOPFCFBAQ : ¬(TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.DiscreteRationalExtension)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factBR6QDUO4C4RZ factOUJCKARCY2W2 (fun h1 _ ↦ «conditional_rule.weakly-contractible-zero-dimensional-implies-homogeneous» (X := (TopologyByExample.DiscreteRationalExtension)) (h1 := h1))
private theorem factFIL4BE7XIMKN : ¬(SimplyConnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogicYBXLQPAK6EFF _ _ _ fact74MCZRZU3CK4 factKQDAOPFCFBAQ (fun _ _ ↦ «conditional_rule.simply-connected-aspherical-implies-weakly-contractible» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factCF2GL5VHCFLA : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  have _h662 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  propLogicD64B6PB763CN _ _ _ _ factO7LIOGTXM34C factFKSQMB23EDFD factFIL4BE7XIMKN (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factMHISF3PRPMHN : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogicHSOW4744KAQM _ _ factQ4DCTL6U6LCI (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact4HPRRZ7V6YQW : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DiscreteRationalExtension) :=
  propLogicBTI3WTX5LYSO _ _ factMHISF3PRPMHN (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factOEQDW6KTAC67 : TopologicalSpace.SeparableSpace TopologyByExample.DiscreteRationalExtension ∧ TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicILAKSUV5ZV37 _ _ _ factD5TACKORBAZ5 factP2F63LRG7SSW (fun _ _ ↦ «conditional_rule.conditions-imply-polish» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact225A4T2U6XSL : TotallySeparatedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicB6XQEAJICZUX _ _ _ factOEQDW6KTAC67 factUCWHET3YCV5S (fun h1 _ ↦ «conditional_rule.polish-ultraparacompact-implies-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)) (h1 := h1))
private theorem factASIKIKDDTWZF : TopologyByExample.PunctiformSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factRZX3WWNR35MC (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factPKPBE5VEWXQU : TopologyByExample.CechCompleteSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factP2F63LRG7SSW (fun _ ↦ «conditional_rule.completely-metrizable-implies-cech-complete» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact3BJNGTCKPZAL : TopologyByExample.CountableKNetwork TopologyByExample.DiscreteRationalExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factWK5ZLMDFEDYO (fun _ ↦ «conditional_rule.second-countable-implies-countable-k-network» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factKXLGX5HMHSRT : TopologyByExample.Develop.Semi TopologyByExample.DiscreteRationalExtension :=
  propLogicVXPYTCAQVOBL _ _ _ factPKPBE5VEWXQU fact3BJNGTCKPZAL (fun _ _ ↦ «conditional_rule.cech-complete-countable-k-network-implies-semimetrizable» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factX3AHS25KXL2T : TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension :=
  propLogicNA4FZDH3CX7X _ _ _ factKXLGX5HMHSRT factUCWHET3YCV5S (fun _ _ ↦ «conditional_rule.semimetrizable-ultraparacompact-implies-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factZM7ZWV5FQVRT : ¬(ContractibleSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogicHSOW4744KAQM _ _ factKQDAOPFCFBAQ (fun _ ↦ «conditional_rule.contractible-implies-weakly-contractible» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factIS5ZFM4P6HJX : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DiscreteRationalExtension) :=
  propLogicBTI3WTX5LYSO _ _ factQ4DCTL6U6LCI (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factLUM5QEHM64O6 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogicHSOW4744KAQM _ _ factOUJCKARCY2W2 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact6ZL5H27C72DM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteRationalExtension) :=
  propLogicHSOW4744KAQM _ _ factLUM5QEHM64O6 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factMUF26SFMRLME : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2ONNXVYZFURY _ _ factP2F63LRG7SSW (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact7JPOFCROQ6GP : T2Space TopologyByExample.DiscreteRationalExtension :=
  propLogic2ONNXVYZFURY _ _ factMUF26SFMRLME (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factKHW46L77OTFM : T1Space TopologyByExample.DiscreteRationalExtension :=
  propLogicOVQ5B3QYRHE2 _ _ fact7JPOFCROQ6GP (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOEK4RPK6JPCF : ∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h697 : (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) → (SecondCountableTopology TopologyByExample.DiscreteRationalExtension) → (T1Space TopologyByExample.DiscreteRationalExtension) → (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DiscreteRationalExtension
      intro h1 h2 h3
      let : ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension := h1
      let : SecondCountableTopology TopologyByExample.DiscreteRationalExtension := h2
      let : T1Space TopologyByExample.DiscreteRationalExtension := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder)
    have h690 : ∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder := propLogic2LR5MIIPGYPF (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) (SecondCountableTopology TopologyByExample.DiscreteRationalExtension) (T1Space TopologyByExample.DiscreteRationalExtension) (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) factBR6QDUO4C4RZ factWK5ZLMDFEDYO factKHW46L77OTFM h697
    exact h690
private theorem fact4QOHAIT46DSZ : TopologyByExample.EmbeddableInRealLine TopologyByExample.DiscreteRationalExtension :=
  propLogic2LR5MIIPGYPF _ _ _ _ factBR6QDUO4C4RZ factWK5ZLMDFEDYO factKHW46L77OTFM (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSP3NJSIZJDEP : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h701 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h700 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic2ONNXVYZFURY (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) Shared01.factRSWT63ZE73VV h701
    exact h700
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMCTCSG7SBOVM : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h703 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h703
private theorem factO5TFFQ6PJQ3D : ¬(PreconnectedSpace (spORWFTSK23X3T)) :=
  have _h704 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h705 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact6BHUH7ALEYJ5 : ¬(TopologyByExample.PathPreconnectedSpace (spORWFTSK23X3T)) :=
  have _h708 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h709 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factQXR47G3PRCCP : ¬(LocallyConnectedSpace (spORWFTSK23X3T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKKRTZSTH62TP («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factD3SGQVZBQQWC : ¬(TopologyByExample.BiconnectedSpace (spORWFTSK23X3T)) :=
  propLogicHSOW4744KAQM _ _ factO5TFFQ6PJQ3D (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spORWFTSK23X3T)))
private theorem factH66BBVBQFM65 : ¬(TopologyByExample.HasDispersionPoint (spORWFTSK23X3T)) :=
  propLogicBTI3WTX5LYSO _ _ factD3SGQVZBQQWC (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spORWFTSK23X3T)))
private theorem factVDAV7GE3CY5M : TopologyByExample.TotallyPathDisconnectedSpace (spORWFTSK23X3T) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCW2LSKM4JQHR factHJ2AF5O3ZIZS («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factCEEI4IBCC7QQ : ¬(TotallyDisconnectedSpace (spORWFTSK23X3T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJIUE7I6OIGDZ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact2K7SUSPPKDDW : ¬(TotallySeparatedSpace (spORWFTSK23X3T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAWRYIDTPCTX7 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factTFQANPEROYUM : ¬(ZeroDimensionalSpace (spORWFTSK23X3T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSFOY7CFT7Z7L («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factHIT4CGTXK3XQ : ¬(TopologyByExample.ScatteredSpace (spORWFTSK23X3T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEUAVOGUMJNTK («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factBBBFUJMT6XNO : ¬(DiscreteTopology (spORWFTSK23X3T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact622PVBA4SBBF («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factY4UEW77LWGTG : ¬(TopologyByExample.PunctiformSpace (spORWFTSK23X3T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSEMMC6QQEHLR («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact4FDYKOTPQNWK : TopologyByExample.HasCountableDispersionSet (spORWFTSK23X3T) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXBL5ONLQSMEH factX3AHS25KXL2T («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factKXOY3XKESYSA : ¬(ContractibleSpace (spORWFTSK23X3T)) :=
  propLogicHSOW4744KAQM _ _ fact6BHUH7ALEYJ5 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spORWFTSK23X3T)))
private theorem fact5A4WP5QULTXC : ¬(TopologyByExample.FixedPointProperty (spORWFTSK23X3T)) :=
  propLogicBTI3WTX5LYSO _ _ factO5TFFQ6PJQ3D (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spORWFTSK23X3T)))
private theorem factJZWX2HYWK7BH : ¬(CompactSpace (spORWFTSK23X3T)) :=
  propLogicEORSNBC7IGRK _ _ _ factKD6BU3A6Z7NF («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factCCUH3HWYENL4 : ¬(LocallyCompactSpace (spORWFTSK23X3T)) :=
  propLogicEORSNBC7IGRK _ _ _ factK7LNAWFWXUJP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factNPOZ4J2W3STE : ¬(SigmaCompactSpace (spORWFTSK23X3T)) :=
  propLogicEORSNBC7IGRK _ _ _ factHI2DWRBBXYRO («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factFFWPV3HJ5BQD : ¬(TopologyByExample.NowhereLocallyCompactSpace (spORWFTSK23X3T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJL2QIJHVGCFW («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factKWHOD27VPRGY : TopologyByExample.HasIsolatedPoint (spORWFTSK23X3T) :=
  propLogic6HVVHUFGWDES _ _ _ fact64AWPQ66Z5TG («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWNDK3JCD7CCY : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h748 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h748
private theorem factLRNY4OYGRFJ7 : ¬(TopologyByExample.HomogeneousSpace (spORWFTSK23X3T)) :=
  have _h749 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := conditionWNDK3JCD7CCY
  have _h750 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared01.factUV4KA7RV6MZG factRZX3WWNR35MC («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factG5CHEV4RKEWQ : ¬(TopologyByExample.BihomogeneousSpace (spORWFTSK23X3T)) :=
  propLogicHSOW4744KAQM _ _ factLRNY4OYGRFJ7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spORWFTSK23X3T)))
private theorem factYAXI3PJDL6D3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spORWFTSK23X3T)) :=
  have _h755 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := conditionWNDK3JCD7CCY
  have _h756 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  propLogicPAVYAJCRGYYI _ _ _ _ _ _ _ _ _ _ _ Shared01.factZUY77FSDSHP3 factD5TACKORBAZ5 Shared01.factUV4KA7RV6MZG factRZX3WWNR35MC Shared01.factBXU7VZ65J2CQ («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factH2DKWX2JT3WT : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spORWFTSK23X3T)) :=
  propLogicHSOW4744KAQM _ _ factG5CHEV4RKEWQ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spORWFTSK23X3T)))
private theorem fact4H4IBYUD6M4D : ¬(TopologyByExample.RigidSpace (spORWFTSK23X3T)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factKDC7YVMGZMST («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factW7E5QHLZIYWR : SecondCountableTopology (spORWFTSK23X3T) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAUU37Q44PXNP factWK5ZLMDFEDYO («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factYPONPSCYYIAP : ¬(TopologyByExample.EmbeddableInRealLine (spORWFTSK23X3T)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTPWDQDKYGIOL («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFXOF2CJE6T6S : ¬(∃ o : LinearOrder (spORWFTSK23X3T), @OrderTopology (spORWFTSK23X3T) _ o.toPreorder) := by
  have h767 : (SecondCountableTopology (spORWFTSK23X3T)) → (∃ o : LinearOrder (spORWFTSK23X3T), @OrderTopology (spORWFTSK23X3T) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spORWFTSK23X3T)) := by
    clear * -
    let X : Type _ := spORWFTSK23X3T
    intro h1 h2
    let : SecondCountableTopology (spORWFTSK23X3T) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spORWFTSK23X3T))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spORWFTSK23X3T))
  have h762 : ¬(∃ o : LinearOrder (spORWFTSK23X3T), @OrderTopology (spORWFTSK23X3T) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spORWFTSK23X3T)) (∃ o : LinearOrder (spORWFTSK23X3T), @OrderTopology (spORWFTSK23X3T) _ o.toPreorder) (SecondCountableTopology (spORWFTSK23X3T)) factW7E5QHLZIYWR factYPONPSCYYIAP h767
  exact h762
private theorem factBEP4OZTDLLIB : TopologyByExample.DimAtMostOneSpace (spORWFTSK23X3T) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHOOOQU6SHXDD fact4HYXLAXBD65Y («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factEE6NNBF37SKA : TopologyByExample.FiniteDimensionalSpace (spORWFTSK23X3T) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYFHLBKVWAXRK factRFLXYMZLPXYK («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factD4OU4YTXUNBU : TopologyByExample.CountableDimensionalSpace (spORWFTSK23X3T) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJZN4CXPUAN5L factYVMWXZ7A4CBQ («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factDIPVR45VDYAN : TopologyByExample.WeaklyInfiniteDimensionalSpace (spORWFTSK23X3T) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7B72PTGQDJF6 factGCFINVDKDLGH («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factYCDO6PWCUV5C : TopologicalSpace.IsCompletelyMetrizableSpace (spORWFTSK23X3T) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factDWUIPDWQWU43 factP2F63LRG7SSW («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factCARZ7I4R4IBF : TopologicalSpace.SeparableSpace (spORWFTSK23X3T) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZUY77FSDSHP3 factD5TACKORBAZ5 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLTEHJQAX7S7X : Nonempty TopologyByExample.MetricFan := by
  have h782 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h782
private theorem factUYG7CZDZ7MUS : ¬(PreconnectedSpace (spPDNML5QSOAGJ)) :=
  have _h781 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h783 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJSGWVU66YKFZ («conditional_rule.product-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factQVCEW6ZG7BPM : ¬(TopologyByExample.PathPreconnectedSpace (spPDNML5QSOAGJ)) :=
  have _h786 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h787 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEXRXTXKZK7VR («conditional_rule.product-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factFHSBJ2PSCUGN : ¬(LocallyConnectedSpace (spPDNML5QSOAGJ)) :=
  have _h790 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h791 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKKRTZSTH62TP («conditional_rule.product-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factYTIXBWNMZIJC : ¬(TopologyByExample.BiconnectedSpace (spPDNML5QSOAGJ)) :=
  have _h794 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h795 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicAQEP42RROULG _ _ _ Shared01.factFVQ2UWFRQART («conditional_rule.product-biconnected-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factL26PSRJTY5EU : ¬(TopologyByExample.HasDispersionPoint (spPDNML5QSOAGJ)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factBGL2FRWGATYC («conditional_rule.product-has-dispersion-point-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factRC5H7A4WCVWI : TopologyByExample.TotallyPathDisconnectedSpace (spPDNML5QSOAGJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factCW2LSKM4JQHR Shared01.factMT3BYO5IL56M (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factNSD744CU4C24 : ¬(TotallyDisconnectedSpace (spPDNML5QSOAGJ)) :=
  have _h802 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h803 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJIUE7I6OIGDZ («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factBKFH4VS4YXFX : ¬(TotallySeparatedSpace (spPDNML5QSOAGJ)) :=
  have _h806 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h807 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAWRYIDTPCTX7 («conditional_rule.product-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factWRBYKQEI443Y : ¬(ZeroDimensionalSpace (spPDNML5QSOAGJ)) :=
  have _h810 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h811 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSFOY7CFT7Z7L («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factXXFXEUNW42X5 : ¬(TopologyByExample.ScatteredSpace (spPDNML5QSOAGJ)) :=
  have _h814 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h815 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEUAVOGUMJNTK («conditional_rule.product-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factHPFDQCMGYYZT : ¬(DiscreteTopology (spPDNML5QSOAGJ)) :=
  have _h818 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicFMFBO3QBI4TO _ _ Shared01.fact622PVBA4SBBF («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact4A5HIUJWBRNY : ¬(TopologyByExample.PunctiformSpace (spPDNML5QSOAGJ)) :=
  have _h821 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h822 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicAQEP42RROULG _ _ _ Shared01.factSEMMC6QQEHLR («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factOUNJEM63JBUT : TopologyByExample.HasCountableDispersionSet (spPDNML5QSOAGJ) :=
  have _h825 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h826 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicJOZRWJ2RXML3 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factXBL5ONLQSMEH Shared01.fact25QZXQXUS6KN Shared01.factNOND76Q2SXA5 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact265ZI2KXPZCF : ¬(ContractibleSpace (spPDNML5QSOAGJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact2Q674VVHC6XT («conditional_rule.product-contractible» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factZDKKAMJHDFZY : ¬(TopologyByExample.FixedPointProperty (spPDNML5QSOAGJ)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factEIAAW5CQI56B («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factPJ7ZOU2U6BU5 : ¬(CompactSpace (spPDNML5QSOAGJ)) :=
  have _h833 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h834 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDAFX44QMVXGW («conditional_rule.product-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact42JJ3XAJ4KX4 : ¬(LocallyCompactSpace (spPDNML5QSOAGJ)) :=
  have _h837 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h838 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factTVLOJC6BEBBY («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factMIPGBDGUQFP6 : SigmaCompactSpace (spPDNML5QSOAGJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factQNTH2ULRXWBF Shared01.fact7WPSLWB3CGTB (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factCYVWSWK75ZDX : ¬(TopologyByExample.NowhereLocallyCompactSpace (spPDNML5QSOAGJ)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factJL2QIJHVGCFW Shared01.factUCKLWCRCGM3D («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factLXOVJ3VJINNM : ¬(TopologyByExample.HasIsolatedPoint (spPDNML5QSOAGJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIPLULKJNM5WK («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact6XH6HCUTDAS3 : ¬(TopologyByExample.HomogeneousSpace (spPDNML5QSOAGJ)) :=
  have _h847 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h848 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic2GX5JUZRBCA2 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factUV4KA7RV6MZG Shared01.factLQ7CJ7KOA3HM Shared01.factNOND76Q2SXA5 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factD3EPNPXKBSOG : ¬(TopologyByExample.BihomogeneousSpace (spPDNML5QSOAGJ)) :=
  propLogicHSOW4744KAQM _ _ fact6XH6HCUTDAS3 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spPDNML5QSOAGJ)))
private theorem factNILEB2LSKH4X : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spPDNML5QSOAGJ)) :=
  have _h853 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h854 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicY3T5RINM6D7D _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factUV4KA7RV6MZG Shared01.factAUU37Q44PXNP Shared01.factLQ7CJ7KOA3HM Shared01.factNOND76Q2SXA5 Shared01.factEOYQG2JCZF6E («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact6VUC4776RGJJ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spPDNML5QSOAGJ)) :=
  propLogicHSOW4744KAQM _ _ factD3EPNPXKBSOG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spPDNML5QSOAGJ)))
private theorem fact7TFTD6YLRGJR : ¬(TopologyByExample.RigidSpace (spPDNML5QSOAGJ)) :=
  have _h859 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h860 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factAGONW4SMB4EJ («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact54EQC6GWCXFP : ¬(∃ o : LinearOrder (spPDNML5QSOAGJ), @OrderTopology (spPDNML5QSOAGJ) _ o.toPreorder) :=
  have _h863 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h864 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic2MUNLGQSMBXY _ _ _ _ _ Shared01.factU7327HKGUHSV Shared01.factMVCELT3VKN66 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factGMPCGZID3J7E : ¬(TopologyByExample.EmbeddableInRealLine (spPDNML5QSOAGJ)) :=
  have _h867 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h868 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicAQEP42RROULG _ _ _ Shared01.factTPWDQDKYGIOL («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factFDET4TVBGB67 : RegularSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ Shared01.factKVG7BRSLOABO (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
private theorem fact5KW3DQKXPUCE : RegularSpace (spPDNML5QSOAGJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factHE6LE45Y37F6 factFDET4TVBGB67 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factK76M4QQF4Q2M : T1Space (spPDNML5QSOAGJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factEQH5WUTUZNOH Shared01.factXHQWLYAEVSPG (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factNCYCEGGVFYWR : TopologyByExample.DimAtMostOneSpace (spPDNML5QSOAGJ) :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ factMIPGBDGUQFP6 fact5KW3DQKXPUCE factK76M4QQF4Q2M factOUNJEM63JBUT (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (spPDNML5QSOAGJ)))
private theorem factYVDCGGUMV6ZQ : TopologyByExample.FiniteDimensionalSpace (spPDNML5QSOAGJ) :=
  propLogic2ONNXVYZFURY _ _ factNCYCEGGVFYWR (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (spPDNML5QSOAGJ)))
private theorem fact7GMIAE6FOCLQ : TopologyByExample.CountableDimensionalSpace (spPDNML5QSOAGJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factJZN4CXPUAN5L Shared01.factI7SISAFIDX6O (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factSPOCULCRADXG : NormalSpace (spPDNML5QSOAGJ) :=
  propLogicPMY47UV3FY42 _ _ _ _ _ _ _ _ _ _ _ Shared01.factU7327HKGUHSV Shared01.factHE6LE45Y37F6 Shared01.factAUU37Q44PXNP Shared01.factJLNADLPJT7CS Shared01.factG3WNNLAURYSY («conditional_rule.product-normal-compact-regular-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factRZTDXZ6CQ2SR : TopologyByExample.WeaklyInfiniteDimensionalSpace (spPDNML5QSOAGJ) :=
  propLogicIRMZMUXRMMDI _ _ _ factSPOCULCRADXG factYVDCGGUMV6ZQ (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (spPDNML5QSOAGJ)))
private theorem factPG23IGPE55TE : TopologicalSpace.IsCompletelyMetrizableSpace (spPDNML5QSOAGJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factDWUIPDWQWU43 Shared01.factXPC5LIWDRTCY (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact2IW7H36SCMMZ : TopologicalSpace.SeparableSpace (spPDNML5QSOAGJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factZUY77FSDSHP3 Shared01.factEOYQG2JCZF6E (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factBITO7B7R665H : ¬(PreconnectedSpace (spWPWSXKIWMWGF)) :=
  have _h891 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h892 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factRFFOFCLTXT4V : ¬(TopologyByExample.PathPreconnectedSpace (spWPWSXKIWMWGF)) :=
  have _h895 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h896 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factA2AU6GVHGNSO : ¬(LocallyConnectedSpace (spWPWSXKIWMWGF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKKRTZSTH62TP («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factCMK6AGDWER7L : ¬(TopologyByExample.BiconnectedSpace (spWPWSXKIWMWGF)) :=
  propLogicHSOW4744KAQM _ _ factBITO7B7R665H (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spWPWSXKIWMWGF)))
private theorem factYHSCEYU4ITBU : ¬(TopologyByExample.HasDispersionPoint (spWPWSXKIWMWGF)) :=
  propLogicBTI3WTX5LYSO _ _ factCMK6AGDWER7L (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spWPWSXKIWMWGF)))
private theorem factZM536XWHZJB5 : TopologyByExample.TotallyPathDisconnectedSpace (spWPWSXKIWMWGF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCW2LSKM4JQHR Shared01.factMT3BYO5IL56M («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factXLAHKUPFOLXZ : ¬(TotallyDisconnectedSpace (spWPWSXKIWMWGF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJIUE7I6OIGDZ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factZINR2HOFORYT : ¬(TotallySeparatedSpace (spWPWSXKIWMWGF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAWRYIDTPCTX7 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factOJHCOAPJKATS : ¬(ZeroDimensionalSpace (spWPWSXKIWMWGF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSFOY7CFT7Z7L («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact2QT7MKPLNZZT : ¬(TopologyByExample.ScatteredSpace (spWPWSXKIWMWGF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEUAVOGUMJNTK («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factPRYHVLWANW67 : ¬(DiscreteTopology (spWPWSXKIWMWGF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact622PVBA4SBBF («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factAKVPF3NM2CBW : ¬(TopologyByExample.PunctiformSpace (spWPWSXKIWMWGF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSEMMC6QQEHLR («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factV7VCMCKJLETL : TopologyByExample.HasCountableDispersionSet (spWPWSXKIWMWGF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXBL5ONLQSMEH Shared01.factMUO7PTUAENDV («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factQL6KBDZJ5YRN : ¬(ContractibleSpace (spWPWSXKIWMWGF)) :=
  propLogicHSOW4744KAQM _ _ factRFFOFCLTXT4V (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spWPWSXKIWMWGF)))
private theorem fact3GG6G6D6PPKC : ¬(TopologyByExample.FixedPointProperty (spWPWSXKIWMWGF)) :=
  propLogicBTI3WTX5LYSO _ _ factBITO7B7R665H (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spWPWSXKIWMWGF)))
private theorem factAA3KTQ445UZU : ¬(CompactSpace (spWPWSXKIWMWGF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDAFX44QMVXGW («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factDLUMI7PBOFRF : ¬(LocallyCompactSpace (spWPWSXKIWMWGF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTVLOJC6BEBBY («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factABCXZIKH74AL : SigmaCompactSpace (spWPWSXKIWMWGF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factQNTH2ULRXWBF Shared01.fact7WPSLWB3CGTB («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factWW5LGDGFTUMA : ¬(TopologyByExample.NowhereLocallyCompactSpace (spWPWSXKIWMWGF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJL2QIJHVGCFW («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factSTFTGKAMYM6Y : TopologyByExample.HasIsolatedPoint (spWPWSXKIWMWGF) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.factJWS25PER4B6G («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factBLWPKRFRQPE7 : ¬(TopologyByExample.HomogeneousSpace (spWPWSXKIWMWGF)) :=
  have _h935 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := conditionWNDK3JCD7CCY
  have _h936 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared01.factUV4KA7RV6MZG Shared01.factNOND76Q2SXA5 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factZPBJMYV5TZDL : ¬(TopologyByExample.BihomogeneousSpace (spWPWSXKIWMWGF)) :=
  propLogicHSOW4744KAQM _ _ factBLWPKRFRQPE7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spWPWSXKIWMWGF)))
private theorem factUYFM3E7AGY5D : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spWPWSXKIWMWGF)) :=
  propLogic7N7EBELGY4PW _ _ _ _ _ _ _ Shared01.factAUU37Q44PXNP Shared01.factA3NIYJQFF5WV Shared01.factOZFMTKGZF4FC Shared01.fact7WSWFO65MDNI («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factDRVPEYAWM3LI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spWPWSXKIWMWGF)) :=
  propLogicHSOW4744KAQM _ _ factZPBJMYV5TZDL (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spWPWSXKIWMWGF)))
private theorem factR47LMSPQFD7T : ¬(TopologyByExample.RigidSpace (spWPWSXKIWMWGF)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factAGONW4SMB4EJ («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact6IQMOOH27FJS : SecondCountableTopology (spWPWSXKIWMWGF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAUU37Q44PXNP Shared01.factA3NIYJQFF5WV («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact5WCMRLYBUQEV : ¬(TopologyByExample.EmbeddableInRealLine (spWPWSXKIWMWGF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTPWDQDKYGIOL («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factE7PQIOQZLFLY : ¬(∃ o : LinearOrder (spWPWSXKIWMWGF), @OrderTopology (spWPWSXKIWMWGF) _ o.toPreorder) := by
  have h951 : (SecondCountableTopology (spWPWSXKIWMWGF)) → (∃ o : LinearOrder (spWPWSXKIWMWGF), @OrderTopology (spWPWSXKIWMWGF) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spWPWSXKIWMWGF)) := by
    clear * -
    let X : Type _ := spWPWSXKIWMWGF
    intro h1 h2
    let : SecondCountableTopology (spWPWSXKIWMWGF) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spWPWSXKIWMWGF))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spWPWSXKIWMWGF))
  have h946 : ¬(∃ o : LinearOrder (spWPWSXKIWMWGF), @OrderTopology (spWPWSXKIWMWGF) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spWPWSXKIWMWGF)) (∃ o : LinearOrder (spWPWSXKIWMWGF), @OrderTopology (spWPWSXKIWMWGF) _ o.toPreorder) (SecondCountableTopology (spWPWSXKIWMWGF)) fact6IQMOOH27FJS fact5WCMRLYBUQEV h951
  exact h946
private theorem factZRTSMMAOS3R5 : TopologyByExample.DimAtMostOneSpace (spWPWSXKIWMWGF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHOOOQU6SHXDD Shared01.factYERTJNEIJGB4 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact4BQWUABXLQGR : TopologyByExample.FiniteDimensionalSpace (spWPWSXKIWMWGF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYFHLBKVWAXRK Shared01.factNHGWKSTLIPPG («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factV7CZS7H6UWQL : TopologyByExample.CountableDimensionalSpace (spWPWSXKIWMWGF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJZN4CXPUAN5L Shared01.factI7SISAFIDX6O («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factJVGBMOXRKEJX : TopologyByExample.WeaklyInfiniteDimensionalSpace (spWPWSXKIWMWGF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7B72PTGQDJF6 Shared01.factTPZJPXF2GM35 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factAIJUAQEHGTLH : TopologicalSpace.IsCompletelyMetrizableSpace (spWPWSXKIWMWGF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factDWUIPDWQWU43 Shared01.factXPC5LIWDRTCY («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factEVZEHVFA2CRT : TopologicalSpace.SeparableSpace (spWPWSXKIWMWGF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZUY77FSDSHP3 Shared01.factEOYQG2JCZF6E («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWXG2Q24YJ7C6 : Nonempty TopologyByExample.FiniteErdosStar.Space := by
  have h965 : Nonempty TopologyByExample.FiniteErdosStar.Space := ⟨TopologyByExample.FiniteErdosStar.tip⟩
  exact h965
private theorem factDYSMK4XIQ6OZ : ¬(PreconnectedSpace (spCINPPRKOLK2Z)) :=
  have _h966 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  have _h967 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factQYUAROVFEI44 : ¬(TopologyByExample.PathPreconnectedSpace (spCINPPRKOLK2Z)) :=
  have _h970 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  have _h971 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factHQLI5Y3HVDR2 : ¬(LocallyConnectedSpace (spCINPPRKOLK2Z)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factW42KB4X7ELN7 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factRFXG4AHANMXM : ¬(TopologyByExample.BiconnectedSpace (spCINPPRKOLK2Z)) :=
  propLogicHSOW4744KAQM _ _ factDYSMK4XIQ6OZ (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spCINPPRKOLK2Z)))
private theorem fact327523R4R7NX : ¬(TopologyByExample.HasCountableDispersionSet (spCINPPRKOLK2Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factWYU3IXPJXOVW («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factXQGU2X3E66CC : ¬(TopologyByExample.HasDispersionPoint (spCINPPRKOLK2Z)) :=
  propLogicBTI3WTX5LYSO _ _ fact327523R4R7NX (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spCINPPRKOLK2Z)))
private theorem factR2M4IIR43HYM : TopologyByExample.TotallyPathDisconnectedSpace (spCINPPRKOLK2Z) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factX6PWE6IA6AF2 Shared01.factQTAAXH45RBMA («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factHLSUIAPSC2JU : ¬(TotallyDisconnectedSpace (spCINPPRKOLK2Z)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factASDU3EXRFYQA («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5DURQTR2G2ZC : ¬(TotallySeparatedSpace (spCINPPRKOLK2Z)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2SZPQIRKX6WT («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factF7AL6DQOFLCF : ¬(ZeroDimensionalSpace (spCINPPRKOLK2Z)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact66KNXGPLYJV6 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factAV2LW7J3NYP2 : ¬(TopologyByExample.ScatteredSpace (spCINPPRKOLK2Z)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPGTW7FUHVHIN («conditional_rule.sum-scattered» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factWE54VG2IU7QT : ¬(DiscreteTopology (spCINPPRKOLK2Z)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUHMMPZENPUYV («conditional_rule.sum-discrete» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factRLTVUXC7HEBV : ¬(TopologyByExample.PunctiformSpace (spCINPPRKOLK2Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4KGSJ6XRSRSS («conditional_rule.sum-punctiform» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factM5HNGDGQVUFM : ¬(ContractibleSpace (spCINPPRKOLK2Z)) :=
  propLogicHSOW4744KAQM _ _ factQYUAROVFEI44 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spCINPPRKOLK2Z)))
private theorem factGVFZW2IBUXFF : ¬(TopologyByExample.FixedPointProperty (spCINPPRKOLK2Z)) :=
  propLogicBTI3WTX5LYSO _ _ factDYSMK4XIQ6OZ (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spCINPPRKOLK2Z)))
private theorem factCXO6PTEYPHSG : ¬(CompactSpace (spCINPPRKOLK2Z)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5MEEPXJ76MXA («conditional_rule.sum-compact» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factUAI6KXRL3TEK : ¬(LocallyCompactSpace (spCINPPRKOLK2Z)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAT243JXJ5H5D («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact33PLNP6HDOOD : ¬(SigmaCompactSpace (spCINPPRKOLK2Z)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factO5NCFLJJIQSD («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factUWD42TYDSR2X : ¬(TopologyByExample.NowhereLocallyCompactSpace (spCINPPRKOLK2Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJX6DY3I26D3G («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factROIOJNSAPW2R : ¬(TopologyByExample.HasIsolatedPoint (spCINPPRKOLK2Z)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.fact7MEQLDPDK73G Shared01.factW5VMAJSPKKDB («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factYI5YDNMP4NMT : ¬(TopologyByExample.HomogeneousSpace (spCINPPRKOLK2Z)) :=
  have _h1010 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  have _h1011 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicC262M67YKTE6 _ _ _ _ _ Shared01.factAT243JXJ5H5D Shared01.factWKQE63PPPEZY («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factUAWF4YYZQIYU : ¬(TopologyByExample.BihomogeneousSpace (spCINPPRKOLK2Z)) :=
  propLogicHSOW4744KAQM _ _ factYI5YDNMP4NMT (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spCINPPRKOLK2Z)))
private theorem factXDTZERNVH2XJ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spCINPPRKOLK2Z)) :=
  propLogicAJ2XE6HFWKKX _ _ _ _ _ _ _ _ _ _ Shared01.factU5X243DMUWUE Shared01.factJCCGHPON2GYX Shared01.factCWRGVNO6YHIO Shared01.factWKQE63PPPEZY Shared01.factKOVFESONC5QQ («conditional_rule.sum-nlc-lc-symmetry» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factD5JZTBZ5UFLS : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spCINPPRKOLK2Z)) :=
  propLogicHSOW4744KAQM _ _ factUAWF4YYZQIYU (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spCINPPRKOLK2Z)))
private theorem factX5I2BWSRDUOW : ¬(TopologyByExample.RigidSpace (spCINPPRKOLK2Z)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factE67OWURPS2DQ («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factWPTHBZFXCVPY : SecondCountableTopology (spCINPPRKOLK2Z) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPP64US3IJVRF Shared01.fact2MRZEV6WOUVR («conditional_rule.sum-second-countable» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact6NJRHBHDP3DY : ¬(TopologyByExample.EmbeddableInRealLine (spCINPPRKOLK2Z)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZW3QYSVWOWAB («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKZRUBMUAJY24 : ¬(∃ o : LinearOrder (spCINPPRKOLK2Z), @OrderTopology (spCINPPRKOLK2Z) _ o.toPreorder) := by
  have h1026 : (SecondCountableTopology (spCINPPRKOLK2Z)) → (∃ o : LinearOrder (spCINPPRKOLK2Z), @OrderTopology (spCINPPRKOLK2Z) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spCINPPRKOLK2Z)) := by
    clear * -
    let X : Type _ := spCINPPRKOLK2Z
    intro h1 h2
    let : SecondCountableTopology (spCINPPRKOLK2Z) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spCINPPRKOLK2Z))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spCINPPRKOLK2Z))
  have h1021 : ¬(∃ o : LinearOrder (spCINPPRKOLK2Z), @OrderTopology (spCINPPRKOLK2Z) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spCINPPRKOLK2Z)) (∃ o : LinearOrder (spCINPPRKOLK2Z), @OrderTopology (spCINPPRKOLK2Z) _ o.toPreorder) (SecondCountableTopology (spCINPPRKOLK2Z)) factWPTHBZFXCVPY fact6NJRHBHDP3DY h1026
  exact h1021
private theorem fact7LYFARQSGWZR : ¬(TopologyByExample.DimAtMostOneSpace (spCINPPRKOLK2Z)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTCBHTP2A6ZXP («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factY7ZCQEFZQ6IK : TopologyByExample.FiniteDimensionalSpace (spCINPPRKOLK2Z) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYDDB7TX3EMPY Shared01.fact6WIHPMQVVKFE («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factMZKY5NZSNADZ : TopologyByExample.CountableDimensionalSpace (spCINPPRKOLK2Z) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factRDNBMO6YDZKK Shared01.factF3NDL6KG3L52 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factYAR4AAW2MCYH : TopologyByExample.WeaklyInfiniteDimensionalSpace (spCINPPRKOLK2Z) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factF7ZVWSSOD6A3 Shared01.factXBFVPIEDVFGX («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factZP5LNPBDY6CP : TopologicalSpace.IsCompletelyMetrizableSpace (spCINPPRKOLK2Z) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factNVS6DRUNDKVS Shared01.fact5GTO63DFULGW («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factTPDG4FN7SRNZ : TopologicalSpace.SeparableSpace (spCINPPRKOLK2Z) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factU5X243DMUWUE Shared01.factJCCGHPON2GYX («conditional_rule.sum-separable» (X := (TopologyByExample.FiniteErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5XR5DXM2FTU5 : ¬(PreconnectedSpace (sp2XJTKZDSUMYL)) :=
  have _h1040 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1041 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factLES7L64PZZPR : ¬(TopologyByExample.PathPreconnectedSpace (sp2XJTKZDSUMYL)) :=
  have _h1044 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1045 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factXXAPMF7CCV4K : ¬(LocallyConnectedSpace (sp2XJTKZDSUMYL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKKRTZSTH62TP («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factS7MEXRBKBPNM : ¬(TopologyByExample.BiconnectedSpace (sp2XJTKZDSUMYL)) :=
  propLogicHSOW4744KAQM _ _ fact5XR5DXM2FTU5 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2XJTKZDSUMYL)))
private theorem fact6V42AGZTW7U6 : ¬(TopologyByExample.HasDispersionPoint (sp2XJTKZDSUMYL)) :=
  propLogicBTI3WTX5LYSO _ _ factS7MEXRBKBPNM (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2XJTKZDSUMYL)))
private theorem factJ54WPKYYDV5N : TopologyByExample.TotallyPathDisconnectedSpace (sp2XJTKZDSUMYL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCW2LSKM4JQHR Shared01.factX6PWE6IA6AF2 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factL4BCF72VRRMR : ¬(TotallyDisconnectedSpace (sp2XJTKZDSUMYL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJIUE7I6OIGDZ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factLE5S4VMB2DIC : ¬(TotallySeparatedSpace (sp2XJTKZDSUMYL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAWRYIDTPCTX7 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factDT46DZVIRE6D : ¬(ZeroDimensionalSpace (sp2XJTKZDSUMYL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSFOY7CFT7Z7L («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factEWPEYWHISM2N : ¬(TopologyByExample.ScatteredSpace (sp2XJTKZDSUMYL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEUAVOGUMJNTK («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factSDVZIGEZP7JC : ¬(DiscreteTopology (sp2XJTKZDSUMYL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact622PVBA4SBBF («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact2LXVFWOAHVL5 : ¬(TopologyByExample.PunctiformSpace (sp2XJTKZDSUMYL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSEMMC6QQEHLR («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factR7EPYTA7ORXX : TopologyByExample.HasCountableDispersionSet (sp2XJTKZDSUMYL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXBL5ONLQSMEH Shared01.factHZNGNVDXYXCB («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factZVJ2RZMHHCQS : ¬(ContractibleSpace (sp2XJTKZDSUMYL)) :=
  propLogicHSOW4744KAQM _ _ factLES7L64PZZPR (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2XJTKZDSUMYL)))
private theorem factGHZG7UGIICDN : ¬(TopologyByExample.FixedPointProperty (sp2XJTKZDSUMYL)) :=
  propLogicBTI3WTX5LYSO _ _ fact5XR5DXM2FTU5 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2XJTKZDSUMYL)))
private theorem factBDQBO2JVVPF6 : ¬(CompactSpace (sp2XJTKZDSUMYL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5MEEPXJ76MXA («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factIKFPBEHOWJGR : ¬(LocallyCompactSpace (sp2XJTKZDSUMYL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAT243JXJ5H5D («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact3RMD2TR4AKUG : ¬(SigmaCompactSpace (sp2XJTKZDSUMYL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factO5NCFLJJIQSD («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact7ZMECB7WJ5OZ : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2XJTKZDSUMYL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJL2QIJHVGCFW («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factNZS2FTSMQV6X : ¬(TopologyByExample.HasIsolatedPoint (sp2XJTKZDSUMYL)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factIPLULKJNM5WK Shared01.fact7MEQLDPDK73G («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factVMBY6HXCIIFX : ¬(TopologyByExample.HomogeneousSpace (sp2XJTKZDSUMYL)) :=
  have _h1084 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1085 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogic2LQKFKYZ43WA _ _ _ _ _ Shared01.factXMTYVT6CG4BP Shared01.factAT243JXJ5H5D («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factMFTY5BGJALKF : ¬(TopologyByExample.BihomogeneousSpace (sp2XJTKZDSUMYL)) :=
  propLogicHSOW4744KAQM _ _ factVMBY6HXCIIFX (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2XJTKZDSUMYL)))
private theorem factB45UKTBROHNJ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2XJTKZDSUMYL)) :=
  propLogicFFEJ52WUFNNL _ _ _ _ _ _ _ _ _ _ Shared01.factZUY77FSDSHP3 Shared01.factU5X243DMUWUE Shared01.factXMTYVT6CG4BP Shared01.factCWRGVNO6YHIO Shared01.factBXU7VZ65J2CQ («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factJXNDUJL3WO7J : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2XJTKZDSUMYL)) :=
  propLogicHSOW4744KAQM _ _ factMFTY5BGJALKF (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2XJTKZDSUMYL)))
private theorem fact54WFTDASJ5IK : ¬(TopologyByExample.RigidSpace (sp2XJTKZDSUMYL)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factE67OWURPS2DQ («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factYKSOTAUUJ3B4 : SecondCountableTopology (sp2XJTKZDSUMYL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAUU37Q44PXNP Shared01.factPP64US3IJVRF («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factN5YLY4OFPBG7 : ¬(TopologyByExample.EmbeddableInRealLine (sp2XJTKZDSUMYL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTPWDQDKYGIOL («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLFBOMZHE7GPC : ¬(∃ o : LinearOrder (sp2XJTKZDSUMYL), @OrderTopology (sp2XJTKZDSUMYL) _ o.toPreorder) := by
  have h1100 : (SecondCountableTopology (sp2XJTKZDSUMYL)) → (∃ o : LinearOrder (sp2XJTKZDSUMYL), @OrderTopology (sp2XJTKZDSUMYL) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2XJTKZDSUMYL)) := by
    clear * -
    let X : Type _ := sp2XJTKZDSUMYL
    intro h1 h2
    let : SecondCountableTopology (sp2XJTKZDSUMYL) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2XJTKZDSUMYL))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2XJTKZDSUMYL))
  have h1095 : ¬(∃ o : LinearOrder (sp2XJTKZDSUMYL), @OrderTopology (sp2XJTKZDSUMYL) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (sp2XJTKZDSUMYL)) (∃ o : LinearOrder (sp2XJTKZDSUMYL), @OrderTopology (sp2XJTKZDSUMYL) _ o.toPreorder) (SecondCountableTopology (sp2XJTKZDSUMYL)) factYKSOTAUUJ3B4 factN5YLY4OFPBG7 h1100
  exact h1095
private theorem factJI6A7HT6APG4 : ¬(TopologyByExample.DimAtMostOneSpace (sp2XJTKZDSUMYL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTCBHTP2A6ZXP («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factUJJ5OBTIT3FH : TopologyByExample.FiniteDimensionalSpace (sp2XJTKZDSUMYL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYFHLBKVWAXRK Shared01.factYDDB7TX3EMPY («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factTLVZSEOQAO3M : TopologyByExample.CountableDimensionalSpace (sp2XJTKZDSUMYL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJZN4CXPUAN5L Shared01.factRDNBMO6YDZKK («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factKUWERDGAA7YH : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2XJTKZDSUMYL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7B72PTGQDJF6 Shared01.factF7ZVWSSOD6A3 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact7PNAYCZGRQGV : TopologicalSpace.IsCompletelyMetrizableSpace (sp2XJTKZDSUMYL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factDWUIPDWQWU43 Shared01.factNVS6DRUNDKVS («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factGIXPQP3LSJUC : TopologicalSpace.SeparableSpace (sp2XJTKZDSUMYL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZUY77FSDSHP3 Shared01.factU5X243DMUWUE («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factPKKPJVFZ45QG : ¬(PreconnectedSpace (spICJE5LSG524I)) :=
  have _h1114 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1115 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factXTPYIX4NOJ7A («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factNUL25EIAEY56 : ¬(TopologyByExample.PathPreconnectedSpace (spICJE5LSG524I)) :=
  have _h1118 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1119 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6HBVRYYHNB2Q («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factQM65UQKGTFE5 : ¬(LocallyConnectedSpace (spICJE5LSG524I)) :=
  have _h1122 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1123 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicEORSNBC7IGRK _ _ _ Shared01.factW42KB4X7ELN7 («conditional_rule.product-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact6Z7LLAS6AFRO : ¬(TopologyByExample.BiconnectedSpace (spICJE5LSG524I)) :=
  have _h1126 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1127 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicAQEP42RROULG _ _ _ Shared01.fact46ZZDQRL7VW3 («conditional_rule.product-biconnected-factors» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factSMGBKZ2NOXD2 : ¬(TopologyByExample.HasDispersionPoint (spICJE5LSG524I)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factVPPZLQ4ICURE («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factTOOKCR556H2L : TopologyByExample.TotallyPathDisconnectedSpace (spICJE5LSG524I) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factYH63BDNP45YY Shared01.factX6PWE6IA6AF2 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factDCYOPSPOKSWG : ¬(TotallyDisconnectedSpace (spICJE5LSG524I)) :=
  have _h1134 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1135 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicEORSNBC7IGRK _ _ _ Shared01.factASDU3EXRFYQA («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factXBSOB4CW5TNO : ¬(TotallySeparatedSpace (spICJE5LSG524I)) :=
  have _h1138 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1139 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact2SZPQIRKX6WT («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact3EER3GTGWGGU : ¬(ZeroDimensionalSpace (spICJE5LSG524I)) :=
  have _h1142 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1143 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact66KNXGPLYJV6 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact4H6WKHJWFK6J : ¬(TopologyByExample.ScatteredSpace (spICJE5LSG524I)) :=
  have _h1146 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1147 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPGTW7FUHVHIN («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factETJBFFYD7EH2 : ¬(DiscreteTopology (spICJE5LSG524I)) :=
  have _h1150 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFMFBO3QBI4TO _ _ Shared01.factUHMMPZENPUYV («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factK3XBFYLIKGHF : TopologyByExample.PunctiformSpace (spICJE5LSG524I) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factNHG6CL5TYFXT Shared01.factXH76HORJJVBB (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factQAPUBWYKVGC3 : TopologyByExample.HasCountableDispersionSet (spICJE5LSG524I) :=
  have _h1155 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1156 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicGUUBEVDADQQW _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factHOXYCXMPGV2K Shared01.factUVHLNSEAZAAW Shared01.factHZNGNVDXYXCB («conditional_rule.product-cds-polish-clauses» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factPAN3BHF6GDRQ : ¬(ContractibleSpace (spICJE5LSG524I)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact4LFCQEDUHDVY («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factW6FSP5RPMH2F : ¬(TopologyByExample.FixedPointProperty (spICJE5LSG524I)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.fact5MDG3442QGXJ («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factFELN2T6G27RS : ¬(CompactSpace (spICJE5LSG524I)) :=
  have _h1163 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1164 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factPTW6Q4NVX7Q2 : ¬(LocallyCompactSpace (spICJE5LSG524I)) :=
  have _h1167 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1168 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factAT243JXJ5H5D («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact5DPXZ32MUY4U : ¬(SigmaCompactSpace (spICJE5LSG524I)) :=
  have _h1171 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1172 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicEORSNBC7IGRK _ _ _ Shared01.factO5NCFLJJIQSD («conditional_rule.product-sigma-compact» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factKV7QN6D6UNDC : TopologyByExample.NowhereLocallyCompactSpace (spICJE5LSG524I) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.factCWRGVNO6YHIO («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factHWGTQWJ366NG : ¬(TopologyByExample.HasIsolatedPoint (spICJE5LSG524I)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7MEQLDPDK73G («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact2LA37ALHMQPC : ¬(TopologyByExample.HomogeneousSpace (spICJE5LSG524I)) :=
  have _h1179 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1180 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicS3VQRUU4ERYS _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factUVHLNSEAZAAW Shared01.factDCXJMQBQF64A Shared01.factDW456WKYOPP4 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factIK7VFLWJG7ZS : ¬(TopologyByExample.BihomogeneousSpace (spICJE5LSG524I)) :=
  propLogicHSOW4744KAQM _ _ fact2LA37ALHMQPC (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spICJE5LSG524I)))
private theorem factXFUQTFCNG54B : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spICJE5LSG524I)) :=
  have _h1185 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1186 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicKNIQEDNPRVKS _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factUVHLNSEAZAAW Shared01.factDA5EWWZ2Q4L7 Shared01.factDCXJMQBQF64A Shared01.factPP64US3IJVRF Shared01.factDW456WKYOPP4 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factGUMXS26EP7RI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spICJE5LSG524I)) :=
  propLogicHSOW4744KAQM _ _ factIK7VFLWJG7ZS (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spICJE5LSG524I)))
private theorem fact2NOYDXIHSOJ6 : ¬(TopologyByExample.RigidSpace (spICJE5LSG524I)) :=
  have _h1191 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1192 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicAQEP42RROULG _ _ _ Shared01.factRHOQJCC7R4IO («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factSOUYPDZBZ5RX : SecondCountableTopology (spICJE5LSG524I) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factQKYQHGSQS6WJ Shared01.factPP64US3IJVRF (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factPYCYNJVSDMPO : ¬(TopologyByExample.EmbeddableInRealLine (spICJE5LSG524I)) :=
  have _h1198 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1199 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factZW3QYSVWOWAB («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZ4TTNYGJXYYF : ¬(∃ o : LinearOrder (spICJE5LSG524I), @OrderTopology (spICJE5LSG524I) _ o.toPreorder) := by
  have h1201 : (SecondCountableTopology (spICJE5LSG524I)) → (∃ o : LinearOrder (spICJE5LSG524I), @OrderTopology (spICJE5LSG524I) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spICJE5LSG524I)) := by
    clear * -
    let X : Type _ := spICJE5LSG524I
    intro h1 h2
    let : SecondCountableTopology (spICJE5LSG524I) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spICJE5LSG524I))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spICJE5LSG524I))
  have h1194 : ¬(∃ o : LinearOrder (spICJE5LSG524I), @OrderTopology (spICJE5LSG524I) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spICJE5LSG524I)) (∃ o : LinearOrder (spICJE5LSG524I), @OrderTopology (spICJE5LSG524I) _ o.toPreorder) (SecondCountableTopology (spICJE5LSG524I)) factSOUYPDZBZ5RX factPYCYNJVSDMPO h1201
  exact h1194
private theorem factD64MD7CUGDRW : ¬(TopologyByExample.DimAtMostOneSpace (spICJE5LSG524I)) :=
  have _h1203 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1204 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factTCBHTP2A6ZXP («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factRCNMKE4BTTLM : TopologyByExample.FiniteDimensionalSpace (spICJE5LSG524I) :=
  propLogicLLY5JY722KXE _ _ _ _ _ _ _ _ Shared01.factRSWT63ZE73VV Shared01.factYDDB7TX3EMPY («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factKCTNWYX2DIUM : TopologyByExample.CountableDimensionalSpace (spICJE5LSG524I) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factVHFYU5U3RL45 Shared01.factRDNBMO6YDZKK (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factJQBD3DDIOVD7 : TopologyByExample.WeaklyInfiniteDimensionalSpace (spICJE5LSG524I) :=
  propLogic6ZNVR5L35SKU _ _ _ Shared01.factRSWT63ZE73VV Shared01.factF7ZVWSSOD6A3 («conditional_rule.product-discrete-weakly-infinite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact5WE4WNH2TRDR : TopologicalSpace.IsCompletelyMetrizableSpace (spICJE5LSG524I) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factAYT723KE6FN7 Shared01.factNVS6DRUNDKVS (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factLZIO6NIXYXIL : TopologicalSpace.SeparableSpace (spICJE5LSG524I) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factDA5EWWZ2Q4L7 Shared01.factU5X243DMUWUE (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
-- 1110000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) := ⟨Shared01.factBYRSJ6YBSB6D, Shared01.factQOM5D3VHHOEO, factN7GG2DA2IUNS, factJ7NC32DAUMKL, fact5CCDNJZXMFMF, Shared01.factUYYZHXSH64VT, factD2A7QCHD3DER, factHLX2NHHH5E6H, fact3FTJBCFDTEWJ, fact5QLM5XSQ67RU, Shared01.factZER6KSD3R7NU, factGPQDN3AU2HFD, Shared01.fact27W5PXMBIZSC, Shared01.factSZAPN3MSKSXZ, Shared01.fact2GPUMCAZFHUL, Shared01.factOIBIUUVWZ372, Shared01.factC6KVY2SGA352, Shared01.factVGWCSCZ5QLU2, Shared01.factVHFW3EPDSOZI, fact2KTEZMNNMG3I, factOMPPSUSD52Q4, factOLK2K7WCJ3LY, factPAY5GL7ALLTT, factA2KQ4FWVCMFX, factW4EZB7CKHKCP, factPAHZPKBQNWXJ, fact36D4ZQ4LDCWA, Shared01.fact5BHZT4ZCCLQR, Shared01.fact227TS2RO7D2Q, Shared01.factPPEJT6E4V2HC, Shared01.factIEWBLJ5LCXNK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) = (fun i ↦ (131079 : Nat).testBit i.val) :=
  Core.mk_realises 131079 (dec_true Shared01.factBYRSJ6YBSB6D) (dec_true Shared01.factQOM5D3VHHOEO) (dec_true factN7GG2DA2IUNS) (dec_false factJ7NC32DAUMKL) (dec_false fact5CCDNJZXMFMF) (dec_false Shared01.factUYYZHXSH64VT) (dec_false factD2A7QCHD3DER) (dec_false factHLX2NHHH5E6H) (dec_false fact3FTJBCFDTEWJ) (dec_false fact5QLM5XSQ67RU) (dec_false Shared01.factZER6KSD3R7NU) (dec_false factGPQDN3AU2HFD) (dec_false Shared01.fact27W5PXMBIZSC) (dec_false Shared01.factSZAPN3MSKSXZ) (dec_false Shared01.fact2GPUMCAZFHUL) (dec_false Shared01.factOIBIUUVWZ372) (dec_false Shared01.factC6KVY2SGA352) (dec_true Shared01.factVGWCSCZ5QLU2) (dec_false Shared01.factVHFW3EPDSOZI) (dec_false fact2KTEZMNNMG3I) (dec_false factOMPPSUSD52Q4) (dec_false factOLK2K7WCJ3LY) (dec_false factPAY5GL7ALLTT) (dec_false factA2KQ4FWVCMFX) (dec_false factW4EZB7CKHKCP) (dec_false factPAHZPKBQNWXJ) (dec_false fact36D4ZQ4LDCWA) (dec_false Shared01.fact5BHZT4ZCCLQR) (dec_false Shared01.fact227TS2RO7D2Q) (dec_false Shared01.factPPEJT6E4V2HC) (dec_false Shared01.factIEWBLJ5LCXNK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131079 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), inferInstance, ⟨Shared01.factIMU35B2X7ZYL, Shared01.factH7W2I2XDG5SL⟩, realises13⟩
-- 1110000000000111110011100000000: hilbert-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (PreconnectedSpace (ℕ → unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval)) ∧ (LocallyConnectedSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ → unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ → unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval))) ∧ (¬(DiscreteTopology (ℕ → unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval))) ∧ (ContractibleSpace (ℕ → unitInterval)) ∧ (TopologyByExample.FixedPointProperty (ℕ → unitInterval)) ∧ (CompactSpace (ℕ → unitInterval)) ∧ (LocallyCompactSpace (ℕ → unitInterval)) ∧ (SigmaCompactSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → unitInterval)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → unitInterval)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ → unitInterval))) ∧ (¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval))) := ⟨Shared01.fact2E4V3OQD5BVD, Shared01.factU5W7F2OCOP5P, Shared01.factNQDZCFWX5QJK, Shared01.factWF6WNIWGVHHN, Shared01.factJUNXRTOEJZ5H, Shared01.factF3RVZ2P4MIDJ, Shared01.fact2KPDKFJQFP3S, Shared01.factQI3NFMB45YZB, Shared01.factKA4WW5HVOKBN, Shared01.factJ36ZVPYVQGZI, Shared01.factYWXVSCYXAMHD, Shared01.factF7PKZBPFNEF5, Shared01.factTJBMSXPZJS33, Shared01.factQDNSNCMMQRPX, factTNOCSG4F34R7, Shared01.factEL2EPMZAK7SA, Shared01.factARPEQTBSRJEB, Shared01.factYRAJRO6SDM3F, Shared01.factQ5ECNQGK56BM, Shared01.factP3LUBKOVAP6F, Shared01.factZ3XDUFZQXJA7, Shared01.factBEM2OIU6CQCM, Shared01.factGR4MK4YAUWN7, factWI4PWWGOC7AT, Shared01.fact72APRJYHN4C3, Shared01.fact4CGH4JKYOKJ2, Shared01.fact5RKWKV5355FK, Shared01.factIYGJA6MDKTFW, Shared01.factF3W4W6S3WKGI, Shared01.factO2N2KQGDDZQF, Shared01.factJLYLL7HX5NB5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (ℕ → unitInterval) = (fun i ↦ (7593991 : Nat).testBit i.val) :=
  Core.mk_realises 7593991 (dec_true Shared01.fact2E4V3OQD5BVD) (dec_true Shared01.factU5W7F2OCOP5P) (dec_true Shared01.factNQDZCFWX5QJK) (dec_false Shared01.factWF6WNIWGVHHN) (dec_false Shared01.factJUNXRTOEJZ5H) (dec_false Shared01.factF3RVZ2P4MIDJ) (dec_false Shared01.fact2KPDKFJQFP3S) (dec_false Shared01.factQI3NFMB45YZB) (dec_false Shared01.factKA4WW5HVOKBN) (dec_false Shared01.factJ36ZVPYVQGZI) (dec_false Shared01.factYWXVSCYXAMHD) (dec_false Shared01.factF7PKZBPFNEF5) (dec_false Shared01.factTJBMSXPZJS33) (dec_true Shared01.factQDNSNCMMQRPX) (dec_true factTNOCSG4F34R7) (dec_true Shared01.factEL2EPMZAK7SA) (dec_true Shared01.factARPEQTBSRJEB) (dec_true Shared01.factYRAJRO6SDM3F) (dec_false Shared01.factQ5ECNQGK56BM) (dec_false Shared01.factP3LUBKOVAP6F) (dec_true Shared01.factZ3XDUFZQXJA7) (dec_true Shared01.factBEM2OIU6CQCM) (dec_true Shared01.factGR4MK4YAUWN7) (dec_false factWI4PWWGOC7AT) (dec_false Shared01.fact72APRJYHN4C3) (dec_false Shared01.fact4CGH4JKYOKJ2) (dec_false Shared01.fact5RKWKV5355FK) (dec_false Shared01.factIYGJA6MDKTFW) (dec_false Shared01.factF3W4W6S3WKGI) (dec_false Shared01.factO2N2KQGDDZQF) (dec_false Shared01.factJLYLL7HX5NB5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7593991 : Nat).testBit i.val) :=
  ⟨(ℕ → unitInterval), inferInstance, ⟨Shared01.factOZOYN7CDL3EK, Shared01.factJXJGZP5NLAMX⟩, realises46⟩
-- 0000000000000000000100000000111: sum(discrete-rational-extension, real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (¬(PreconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨factIXXVD7FTTEC4, factDDFOAMRJNCIJ, factJGP4DHLGIF6T, factUZIRZRBVLAD4, factKXEOSKK6WXSK, fact2CUEZGRXHMKW, factVI52C4JSNHBT, factSSW7ERWTSJN2, factTPFJZAT5OLUA, fact3PX2V53FNEDE, factIRMTHOQHN4YS, factHKFB3KRQE6IV, factCCUTSNIZEVAV, factL7NNZQ4DBMAD, factRZOM3LMFFMR7, factPXGDZM55GSV7, factT4QA2622NFHD, factXVYD4XBLI6JL, fact3LSO6KRIFFWX, factKFQ6HXOBV6Z5, factNE2ZDUQ65MUV, factSJHVQIFZ2XLH, factWTIHO3MR4XU5, fact3JEYA25SEC6U, fact4I5DOPDBUSKP, factJM6KWIAE7PLC, factSCM5R3S5MTTP, factE2AFJY4G4PZV, fact7Z3Y7U7EDPIZ, factHDOZKQC666AF, factZOYD3NMA3RV4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879572480 : Nat).testBit i.val) :=
  Core.mk_realises 1879572480 (dec_false factIXXVD7FTTEC4) (dec_false factDDFOAMRJNCIJ) (dec_false factJGP4DHLGIF6T) (dec_false factUZIRZRBVLAD4) (dec_false factKXEOSKK6WXSK) (dec_false fact2CUEZGRXHMKW) (dec_false factVI52C4JSNHBT) (dec_false factSSW7ERWTSJN2) (dec_false factTPFJZAT5OLUA) (dec_false fact3PX2V53FNEDE) (dec_false factIRMTHOQHN4YS) (dec_false factHKFB3KRQE6IV) (dec_false factCCUTSNIZEVAV) (dec_false factL7NNZQ4DBMAD) (dec_false factRZOM3LMFFMR7) (dec_false factPXGDZM55GSV7) (dec_false factT4QA2622NFHD) (dec_false factXVYD4XBLI6JL) (dec_false fact3LSO6KRIFFWX) (dec_true factKFQ6HXOBV6Z5) (dec_false factNE2ZDUQ65MUV) (dec_false factSJHVQIFZ2XLH) (dec_false factWTIHO3MR4XU5) (dec_false fact3JEYA25SEC6U) (dec_false fact4I5DOPDBUSKP) (dec_false factJM6KWIAE7PLC) (dec_false factSCM5R3S5MTTP) (dec_false factE2AFJY4G4PZV) (dec_true fact7Z3Y7U7EDPIZ) (dec_true factHDOZKQC666AF) (dec_true factZOYD3NMA3RV4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879572480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨factPIS4XL3DSVI4, factTLARRDQ5SSYX⟩, realises79⟩
-- 0000000000000000110100000000111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨factS5LQQD5CIJ2K, factIHVMJEBZHH6D, factLNY4E5VIFWYJ, factBJQD23HW3SL3, factHQ6LZWYJOI5H, fact76CPB2CFXJYD, factONV5TCOWD2YU, factU6CVGIPF6UHR, factJGNF4D7JLATJ, fact4QZ5MWLEGXLI, fact3RXT6DRUD37W, factPRXABASIQPFX, factQ73T3PHGTNQV, factLDUYEAY7DOC2, factKSP6JO6CHKTQ, factRS7UBXXML4LV, factN3PFFJNYBC34, factJIRIROYMRXWS, fact2UG6XCKMSA3U, factEI7N4TJ623IA, factYET7SVEEDBSA, factPBCIVJDTYNNQ, factSA5ATKWHYZSR, fact6C6DDV2C25MQ, factOTLPOVMMXEGD, fact6NB6KSTTQQQQ, factSNE53J3KPJMO, factKA5PG5M6HWQR, factIUILOZV2D3VF, factEY6FXVZ5D7UG, factF3S6FTBBAFEX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879769088 : Nat).testBit i.val) :=
  Core.mk_realises 1879769088 (dec_false factS5LQQD5CIJ2K) (dec_false factIHVMJEBZHH6D) (dec_false factLNY4E5VIFWYJ) (dec_false factBJQD23HW3SL3) (dec_false factHQ6LZWYJOI5H) (dec_false fact76CPB2CFXJYD) (dec_false factONV5TCOWD2YU) (dec_false factU6CVGIPF6UHR) (dec_false factJGNF4D7JLATJ) (dec_false fact4QZ5MWLEGXLI) (dec_false fact3RXT6DRUD37W) (dec_false factPRXABASIQPFX) (dec_false factQ73T3PHGTNQV) (dec_false factLDUYEAY7DOC2) (dec_false factKSP6JO6CHKTQ) (dec_false factRS7UBXXML4LV) (dec_true factN3PFFJNYBC34) (dec_true factJIRIROYMRXWS) (dec_false fact2UG6XCKMSA3U) (dec_true factEI7N4TJ623IA) (dec_false factYET7SVEEDBSA) (dec_false factPBCIVJDTYNNQ) (dec_false factSA5ATKWHYZSR) (dec_false fact6C6DDV2C25MQ) (dec_false factOTLPOVMMXEGD) (dec_false fact6NB6KSTTQQQQ) (dec_false factSNE53J3KPJMO) (dec_false factKA5PG5M6HWQR) (dec_true factIUILOZV2D3VF) (dec_true factEY6FXVZ5D7UG) (dec_true factF3S6FTBBAFEX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769088 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨factVQROAXRBEF3U, factWVRK7BHWM2QI⟩, realises82⟩
-- 0000000000000001110100000000111: sum(one-point-compactification(discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨factVCVBCHGRLWDA, factCABOLXOK436R, factM4RU3F5OU7QB, fact3HLBNQU2FVU3, factTZAZWU4ZQVSX, factQEBKAH5G44OF, factVN7K4QFFWUUG, factC4K2ECGRHN7K, factCWG2MIV2574E, factKE7QJ44OGPWO, factJWWXJ57SNTMS, factXZ22WUUMFS7V, fact62ILRH473MBQ, factEFF3V2BBX4B3, factK2HROLWAYZSA, factPD4L53HDUHE2, factCNA3BLPNXOL3, factC52CP6SUWW6M, factTRDLXKT6NZMM, factCXVMT7GK722U, factWVESDN7SCEWW, factEUSFOGJZEKXJ, factRYB4K2FJDUQM, factWCR7VERU7S5X, factQIOYA2ACPZYP, fact7SVUKCIIKWUI, factPZ6RWUEK652E, factKBGN6EBRDTX2, factFM5TTAR5QBDK, factDHATPRF52YY6, factCKY3NMUL4TW6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  Core.mk_realises 1879801856 (dec_false factVCVBCHGRLWDA) (dec_false factCABOLXOK436R) (dec_false factM4RU3F5OU7QB) (dec_false fact3HLBNQU2FVU3) (dec_false factTZAZWU4ZQVSX) (dec_false factQEBKAH5G44OF) (dec_false factVN7K4QFFWUUG) (dec_false factC4K2ECGRHN7K) (dec_false factCWG2MIV2574E) (dec_false factKE7QJ44OGPWO) (dec_false factJWWXJ57SNTMS) (dec_false factXZ22WUUMFS7V) (dec_false fact62ILRH473MBQ) (dec_false factEFF3V2BBX4B3) (dec_false factK2HROLWAYZSA) (dec_true factPD4L53HDUHE2) (dec_true factCNA3BLPNXOL3) (dec_true factC52CP6SUWW6M) (dec_false factTRDLXKT6NZMM) (dec_true factCXVMT7GK722U) (dec_false factWVESDN7SCEWW) (dec_false factEUSFOGJZEKXJ) (dec_false factRYB4K2FJDUQM) (dec_false factWCR7VERU7S5X) (dec_false factQIOYA2ACPZYP) (dec_false fact7SVUKCIIKWUI) (dec_false factPZ6RWUEK652E) (dec_false factKBGN6EBRDTX2) (dec_true factFM5TTAR5QBDK) (dec_true factDHATPRF52YY6) (dec_true factCKY3NMUL4TW6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨factLPZOV2YAQYST, factBH2ZR2WLRNNJ⟩, realises84⟩
-- 1110000000000011110011100000111: real-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (PreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (LocallyConnectedSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(DiscreteTopology TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane)) ∧ (¬(ContractibleSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane) ∧ (CompactSpace TopologyByExample.RealProjectivePlane) ∧ (LocallyCompactSpace TopologyByExample.RealProjectivePlane) ∧ (SigmaCompactSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane) := ⟨factT6AZR2K6TSDG, factD4KLAPUKPJTX, factFS3PC7TRHWKF, factQAKVTNRT66CY, factMQEUPC7NED2I, factG4PG3ETKXRRE, factET5LM5ULU4KS, factDTLY32HKDJDC, factL4BEW6UNW4JV, factUYKQF3H3HR2W, factCC32IUHJH2U6, fact3HIIR2AAKOTX, factCQBT5SNH5PDG, factS2F45YDFKYY2, factIVT7L2GBGHD6, factWCEZ64E6GAFB, fact4NW5TMX3M7MA, fact6GZ3JCJDQDCW, factU3TDL4UIBPOG, factOMCTDYZF7GSH, factGZQINBWKNT5U, factQJQJBBB2W4F6, factXARYPQLIZTEL, factRUPGV5ZY7KHD, factUGZTZUBTO3MM, factZTF53MYVPP3I, factYFUM4J7Z2WNW, factNGJEC4ITQDTL, factZDZWK4UHBX5S, factPFAE3Y3O2ABK, fact2CTESUIWBSER⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow (TopologyByExample.RealProjectivePlane) = (fun i ↦ (1886633991 : Nat).testBit i.val) :=
  Core.mk_realises 1886633991 (dec_true factT6AZR2K6TSDG) (dec_true factD4KLAPUKPJTX) (dec_true factFS3PC7TRHWKF) (dec_false factQAKVTNRT66CY) (dec_false factMQEUPC7NED2I) (dec_false factG4PG3ETKXRRE) (dec_false factET5LM5ULU4KS) (dec_false factDTLY32HKDJDC) (dec_false factL4BEW6UNW4JV) (dec_false factUYKQF3H3HR2W) (dec_false factCC32IUHJH2U6) (dec_false fact3HIIR2AAKOTX) (dec_false factCQBT5SNH5PDG) (dec_false factS2F45YDFKYY2) (dec_true factIVT7L2GBGHD6) (dec_true factWCEZ64E6GAFB) (dec_true fact4NW5TMX3M7MA) (dec_true fact6GZ3JCJDQDCW) (dec_false factU3TDL4UIBPOG) (dec_false factOMCTDYZF7GSH) (dec_true factGZQINBWKNT5U) (dec_true factQJQJBBB2W4F6) (dec_true factXARYPQLIZTEL) (dec_false factRUPGV5ZY7KHD) (dec_false factUGZTZUBTO3MM) (dec_false factZTF53MYVPP3I) (dec_false factYFUM4J7Z2WNW) (dec_false factNGJEC4ITQDTL) (dec_true factZDZWK4UHBX5S) (dec_true factPFAE3Y3O2ABK) (dec_true fact2CTESUIWBSER)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1886633991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealProjectivePlane), inferInstance, ⟨fact6EOLLTYFCRHU, factI3P4TJEE6JYA⟩, realises95⟩
-- 1110000000000001110011110000111: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (PreconnectedSpace (Circle × Circle)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × Circle)) ∧ (LocallyConnectedSpace (Circle × Circle)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × Circle))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallyDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallySeparatedSpace (Circle × Circle))) ∧ (¬(ZeroDimensionalSpace (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × Circle))) ∧ (¬(DiscreteTopology (Circle × Circle))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle))) ∧ (¬(ContractibleSpace (Circle × Circle))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × Circle))) ∧ (CompactSpace (Circle × Circle)) ∧ (LocallyCompactSpace (Circle × Circle)) ∧ (SigmaCompactSpace (Circle × Circle)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × Circle))) ∧ (TopologyByExample.HomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.BihomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle)) ∧ (¬(TopologyByExample.RigidSpace (Circle × Circle))) ∧ (¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle)) := ⟨Shared01.factSWBRHVHWIERI, Shared01.fact45DKGEAFGQIT, Shared01.factT6GWAKBWCPS2, factULTHF3MU72J6, factWOZGQ333IQ57, Shared01.fact2B5YBP4HB263, Shared01.factDRA4ZUJUUJSX, Shared01.fact5VRGFYSYLL3K, Shared01.factS6JBHC3XODHW, Shared01.factAZD7WI6TNZ34, Shared01.factTKO6SGY7NYV3, Shared01.factFIKKTKG2NOAO, Shared01.factRY5MNT7XXX4Q, Shared01.factEBXGUNOK5DCE, factORQS34Y77UYZ, Shared01.factV64C2AT5MJKR, Shared01.fact7QQ5HK5UAZSX, Shared01.factENI5RDGW3OUF, Shared01.factGHHY6IK7K7G6, Shared01.factMC3XO6JGCX2M, Shared01.fact7DRDWZHCZW4H, Shared01.fact6MMBREQDE76P, Shared01.factQCDL7PMWCALG, Shared01.factAZ4INYVWLGIL, factNVYPGM7IYEMU, Shared01.factW23UWWG2WPIO, Shared01.factMUSILDZ3FJW3, Shared01.factU3BKNHRGSD2Z, Shared01.factVY23KZ7DLLLP, Shared01.fact77LN7WUJLJ3E, Shared01.factLKSMM53G3724⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow (Circle × Circle) = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  Core.mk_realises 1895006215 (dec_true Shared01.factSWBRHVHWIERI) (dec_true Shared01.fact45DKGEAFGQIT) (dec_true Shared01.factT6GWAKBWCPS2) (dec_false factULTHF3MU72J6) (dec_false factWOZGQ333IQ57) (dec_false Shared01.fact2B5YBP4HB263) (dec_false Shared01.factDRA4ZUJUUJSX) (dec_false Shared01.fact5VRGFYSYLL3K) (dec_false Shared01.factS6JBHC3XODHW) (dec_false Shared01.factAZD7WI6TNZ34) (dec_false Shared01.factTKO6SGY7NYV3) (dec_false Shared01.factFIKKTKG2NOAO) (dec_false Shared01.factRY5MNT7XXX4Q) (dec_false Shared01.factEBXGUNOK5DCE) (dec_false factORQS34Y77UYZ) (dec_true Shared01.factV64C2AT5MJKR) (dec_true Shared01.fact7QQ5HK5UAZSX) (dec_true Shared01.factENI5RDGW3OUF) (dec_false Shared01.factGHHY6IK7K7G6) (dec_false Shared01.factMC3XO6JGCX2M) (dec_true Shared01.fact7DRDWZHCZW4H) (dec_true Shared01.fact6MMBREQDE76P) (dec_true Shared01.factQCDL7PMWCALG) (dec_true Shared01.factAZ4INYVWLGIL) (dec_false factNVYPGM7IYEMU) (dec_false Shared01.factW23UWWG2WPIO) (dec_false Shared01.factMUSILDZ3FJW3) (dec_false Shared01.factU3BKNHRGSD2Z) (dec_true Shared01.factVY23KZ7DLLLP) (dec_true Shared01.fact77LN7WUJLJ3E) (dec_true Shared01.factLKSMM53G3724)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  ⟨(Circle × Circle), inferInstance, ⟨Shared01.factMKHSQ2OZ3IVM, Shared01.factJD2OTRVZU7KU⟩, realises99⟩
-- 0000010000000000000100000001111: sum(discrete-rational-extension, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(PreconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨factA2QPF53E4QTE, factAVEINXJ7IPWF, factEL35HJONUHEZ, factNIESJHSCUENE, factEL4H33UUQ5WO, factSWJ34TAYEL7I, fact3WZQQQ2YONMJ, factFLC2CLGKX7ID, factT4I2O4XQCGE5, factLPBDDEYVDB62, fact3XIYGPZUOFID, fact52EXINWODPHV, factGIDUE3WXGXYN, factSISNTF4IPFY2, fact3SIE3SEYWCDZ, factTESPFNHO4UVT, fact3MHVEEBZLXE4, factAGSQLZSDMHC3, factXSB2MUN5DQXC, fact34JTSQKPX3QX, factCTOYYCRQKZ6F, factU5STAP4BDKQL, factJVMJDCOM4ZPK, factAJFG3IX2XC5J, factZJL4ZS2FR65C, factO6HFVFMVNTLA, factPRFCDDJVE5S4, fact65ALS33IV5XF, factEDDIJBZ2CM3W, fact5YQQVC3C3NSL, factSDWJ2N6AZUNI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013790240 : Nat).testBit i.val) :=
  Core.mk_realises 2013790240 (dec_false factA2QPF53E4QTE) (dec_false factAVEINXJ7IPWF) (dec_false factEL35HJONUHEZ) (dec_false factNIESJHSCUENE) (dec_false factEL4H33UUQ5WO) (dec_true factSWJ34TAYEL7I) (dec_false fact3WZQQQ2YONMJ) (dec_false factFLC2CLGKX7ID) (dec_false factT4I2O4XQCGE5) (dec_false factLPBDDEYVDB62) (dec_false fact3XIYGPZUOFID) (dec_false fact52EXINWODPHV) (dec_false factGIDUE3WXGXYN) (dec_false factSISNTF4IPFY2) (dec_false fact3SIE3SEYWCDZ) (dec_false factTESPFNHO4UVT) (dec_false fact3MHVEEBZLXE4) (dec_false factAGSQLZSDMHC3) (dec_false factXSB2MUN5DQXC) (dec_true fact34JTSQKPX3QX) (dec_false factCTOYYCRQKZ6F) (dec_false factU5STAP4BDKQL) (dec_false factJVMJDCOM4ZPK) (dec_false factAJFG3IX2XC5J) (dec_false factZJL4ZS2FR65C) (dec_false factO6HFVFMVNTLA) (dec_false factPRFCDDJVE5S4) (dec_true fact65ALS33IV5XF) (dec_true factEDDIJBZ2CM3W) (dec_true fact5YQQVC3C3NSL) (dec_true factSDWJ2N6AZUNI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013790240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨factP3FK3NG3QQVW, factWJEWPPJ2KIBK⟩, realises127⟩
-- 0000010000000000110100000001111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨factFZIJLXXMG3LI, factGDL3BNUGUORY, fact5RQ6DMB5F2BR, factYBUXTARLM5KS, factJURO6OTJSYOE, factEISA2CP2EJVK, factZC4IKDNNA52C, factLXAPVUGWESD5, factN3WAYHDT7DHZ, factFOZQE73RVH22, factZW2PNPMTVGUX, factGECWET7FEDM3, factZVMAOFFXX7TV, factGUDFXNPP4TWI, factUIGDJEQJWTB3, fact2BGOAFIOWIVP, factL4KOBJTTZILC, factJUVYDIUWYJLR, factITEJVRREXXWA, factXRTFPYBFMCLG, factVE7AF5VBF2NM, factMOAPKPXAE2IY, factUZKCPBY5HPG4, fact4HQ443YKXTYR, fact4YRC23EJN7GF, factJNIZHRZ3MZWM, factFJS3R3QIFMSV, factNVH5KNJGXQTE, factDNFV3EZ6DAXE, factH2IZEDXVAIE4, factDS46Y3D54G3A⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  Core.mk_realises 2013986848 (dec_false factFZIJLXXMG3LI) (dec_false factGDL3BNUGUORY) (dec_false fact5RQ6DMB5F2BR) (dec_false factYBUXTARLM5KS) (dec_false factJURO6OTJSYOE) (dec_true factEISA2CP2EJVK) (dec_false factZC4IKDNNA52C) (dec_false factLXAPVUGWESD5) (dec_false factN3WAYHDT7DHZ) (dec_false factFOZQE73RVH22) (dec_false factZW2PNPMTVGUX) (dec_false factGECWET7FEDM3) (dec_false factZVMAOFFXX7TV) (dec_false factGUDFXNPP4TWI) (dec_false factUIGDJEQJWTB3) (dec_false fact2BGOAFIOWIVP) (dec_true factL4KOBJTTZILC) (dec_true factJUVYDIUWYJLR) (dec_false factITEJVRREXXWA) (dec_true factXRTFPYBFMCLG) (dec_false factVE7AF5VBF2NM) (dec_false factMOAPKPXAE2IY) (dec_false factUZKCPBY5HPG4) (dec_false fact4HQ443YKXTYR) (dec_false fact4YRC23EJN7GF) (dec_false factJNIZHRZ3MZWM) (dec_false factFJS3R3QIFMSV) (dec_true factNVH5KNJGXQTE) (dec_true factDNFV3EZ6DAXE) (dec_true factH2IZEDXVAIE4) (dec_true factDS46Y3D54G3A)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨factN6S67KMQJGLD, factNMMKAP6WID3I⟩, realises135⟩
-- 0000010000000001110100000001111: sum(one-point-compactification(discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨factHZJVCKH53IMA, fact4JHKVCQHNHCW, factMGMRCSQPKGHP, factRSIEM6FNC5EG, factR7DDXPQ3WJBO, factEEVQUTUAVURA, factD6U42Q3QKOTW, fact2EBZ5WJ3CFPJ, factN2KG5EQTOJW4, factCRWFZNNSH27G, factV55B7YQ7ZQUM, factTF7J6W5BVMZC, factNUDCKERGDKXV, factYHUBRCUCHC7M, factXKZXTNN26O4L, fact3SSA3H4TSN6L, factH3BW5R4PEJFH, factV3F4DJBNDZPU, factDDV3J5PT7OHL, factGYCBMDVFTU6V, factCJCJIIEDCYOE, factOES4THAW6GPD, factPYSQHXOYZLA7, factI6NJTXNUK5JT, factGIF4ZFTEXNJD, fact6ZCVCZ6E7HDG, factAEP2VQLF3ZLD, factUU3TKQKUOA7Q, fact5TOYHRM4DETK, factXYBVDWI4VAJJ, factFDEGRXI7SGZG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  Core.mk_realises 2014019616 (dec_false factHZJVCKH53IMA) (dec_false fact4JHKVCQHNHCW) (dec_false factMGMRCSQPKGHP) (dec_false factRSIEM6FNC5EG) (dec_false factR7DDXPQ3WJBO) (dec_true factEEVQUTUAVURA) (dec_false factD6U42Q3QKOTW) (dec_false fact2EBZ5WJ3CFPJ) (dec_false factN2KG5EQTOJW4) (dec_false factCRWFZNNSH27G) (dec_false factV55B7YQ7ZQUM) (dec_false factTF7J6W5BVMZC) (dec_false factNUDCKERGDKXV) (dec_false factYHUBRCUCHC7M) (dec_false factXKZXTNN26O4L) (dec_true fact3SSA3H4TSN6L) (dec_true factH3BW5R4PEJFH) (dec_true factV3F4DJBNDZPU) (dec_false factDDV3J5PT7OHL) (dec_true factGYCBMDVFTU6V) (dec_false factCJCJIIEDCYOE) (dec_false factOES4THAW6GPD) (dec_false factPYSQHXOYZLA7) (dec_false factI6NJTXNUK5JT) (dec_false factGIF4ZFTEXNJD) (dec_false fact6ZCVCZ6E7HDG) (dec_false factAEP2VQLF3ZLD) (dec_true factUU3TKQKUOA7Q) (dec_true fact5TOYHRM4DETK) (dec_true factXYBVDWI4VAJJ) (dec_true factFDEGRXI7SGZG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact37DTT6G5LDF6, factTCFIKWQ53SUJ⟩, realises139⟩
-- 0000011110011000000100000111111: discrete-rational-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(PreconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DiscreteRationalExtension) ∧ (TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension) ∧ (TotallySeparatedSpace TopologyByExample.DiscreteRationalExtension) ∧ (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(DiscreteTopology TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension) ∧ (¬(ContractibleSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DiscreteRationalExtension)) ∧ (¬(CompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension)) ∧ (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension) := ⟨factQ4DCTL6U6LCI, factCF2GL5VHCFLA, fact43HZKZDBBEGZ, factMHISF3PRPMHN, fact4HPRRZ7V6YQW, factHJ2AF5O3ZIZS, factRZX3WWNR35MC, fact225A4T2U6XSL, factBR6QDUO4C4RZ, factI3WL4VUJ46B5, factJ6OSIFFBLGLK, factASIKIKDDTWZF, factX3AHS25KXL2T, factZM7ZWV5FQVRT, factIS5ZFM4P6HJX, factKD6BU3A6Z7NF, factK7LNAWFWXUJP, factHI2DWRBBXYRO, factGXEGO2O6UALL, fact64AWPQ66Z5TG, factOUJCKARCY2W2, factLUM5QEHM64O6, factJK6SN7ZTLYUM, fact6ZL5H27C72DM, factKDC7YVMGZMST, factOEK4RPK6JPCF, fact4QOHAIT46DSZ, fact4HYXLAXBD65Y, factRFLXYMZLPXYK, factYVMWXZ7A4CBQ, factGCFINVDKDLGH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (TopologyByExample.DiscreteRationalExtension) = (fun i ↦ (2114460128 : Nat).testBit i.val) :=
  Core.mk_realises 2114460128 (dec_false factQ4DCTL6U6LCI) (dec_false factCF2GL5VHCFLA) (dec_false fact43HZKZDBBEGZ) (dec_false factMHISF3PRPMHN) (dec_false fact4HPRRZ7V6YQW) (dec_true factHJ2AF5O3ZIZS) (dec_true factRZX3WWNR35MC) (dec_true fact225A4T2U6XSL) (dec_true factBR6QDUO4C4RZ) (dec_false factI3WL4VUJ46B5) (dec_false factJ6OSIFFBLGLK) (dec_true factASIKIKDDTWZF) (dec_true factX3AHS25KXL2T) (dec_false factZM7ZWV5FQVRT) (dec_false factIS5ZFM4P6HJX) (dec_false factKD6BU3A6Z7NF) (dec_false factK7LNAWFWXUJP) (dec_false factHI2DWRBBXYRO) (dec_false factGXEGO2O6UALL) (dec_true fact64AWPQ66Z5TG) (dec_false factOUJCKARCY2W2) (dec_false factLUM5QEHM64O6) (dec_false factJK6SN7ZTLYUM) (dec_false fact6ZL5H27C72DM) (dec_false factKDC7YVMGZMST) (dec_true factOEK4RPK6JPCF) (dec_true fact4QOHAIT46DSZ) (dec_true fact4HYXLAXBD65Y) (dec_true factRFLXYMZLPXYK) (dec_true factYVMWXZ7A4CBQ) (dec_true factGCFINVDKDLGH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114460128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DiscreteRationalExtension), inferInstance, ⟨factP2F63LRG7SSW, factD5TACKORBAZ5⟩, realises166⟩
-- 0010011111111000110111110111111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(PreconnectedSpace ℕ)) ∧ (¬(TopologyByExample.PathPreconnectedSpace ℕ)) ∧ (LocallyConnectedSpace ℕ) ∧ (¬(TopologyByExample.BiconnectedSpace ℕ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℕ)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ℕ) ∧ (TotallyDisconnectedSpace ℕ) ∧ (TotallySeparatedSpace ℕ) ∧ (ZeroDimensionalSpace ℕ) ∧ (TopologyByExample.ScatteredSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (TopologyByExample.PunctiformSpace ℕ) ∧ (TopologyByExample.HasCountableDispersionSet ℕ) ∧ (¬(ContractibleSpace ℕ)) ∧ (¬(TopologyByExample.FixedPointProperty ℕ)) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (SigmaCompactSpace ℕ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℕ)) ∧ (TopologyByExample.HasIsolatedPoint ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (¬(TopologyByExample.RigidSpace ℕ)) ∧ (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℕ) ∧ (TopologyByExample.DimAtMostOneSpace ℕ) ∧ (TopologyByExample.FiniteDimensionalSpace ℕ) ∧ (TopologyByExample.CountableDimensionalSpace ℕ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ) := ⟨Shared01.factXTPYIX4NOJ7A, Shared01.fact6HBVRYYHNB2Q, Shared01.fact276S4DMEXZMQ, Shared01.fact46ZZDQRL7VW3, Shared01.factVPPZLQ4ICURE, Shared01.factYH63BDNP45YY, Shared01.factUVHLNSEAZAAW, Shared01.factELKY6ICUKC7W, Shared01.factBDRKDOJASCVW, Shared01.factJY2G4VY62ZXB, Shared01.factRSWT63ZE73VV, Shared01.factNHG6CL5TYFXT, Shared01.factMFQIINNMXBMT, Shared01.fact4LFCQEDUHDVY, Shared01.fact5MDG3442QGXJ, Shared01.factVFGF4EY7LHEF, Shared01.factD6VHW4RVWGLK, Shared01.factSEID3ZHK6EUD, Shared01.factDT647Q4HHE2V, Shared01.fact3S65DDYYO3GP, Shared01.factHGPMQ6ALBPPA, Shared01.factDK2VU2T23QOX, Shared01.fact5KWQUD5MS5TH, Shared01.factXOBO2ILNO2ST, Shared01.factRHOQJCC7R4IO, factSP3NJSIZJDEP, Shared01.factBT6N3LDMDCVD, Shared01.factGVG62FCSBBWY, Shared01.factKKXKMMLHL6XY, Shared01.factVHFYU5U3RL45, Shared01.factZSJIJK5E2GUL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (ℕ) = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  Core.mk_realises 2130386916 (dec_false Shared01.factXTPYIX4NOJ7A) (dec_false Shared01.fact6HBVRYYHNB2Q) (dec_true Shared01.fact276S4DMEXZMQ) (dec_false Shared01.fact46ZZDQRL7VW3) (dec_false Shared01.factVPPZLQ4ICURE) (dec_true Shared01.factYH63BDNP45YY) (dec_true Shared01.factUVHLNSEAZAAW) (dec_true Shared01.factELKY6ICUKC7W) (dec_true Shared01.factBDRKDOJASCVW) (dec_true Shared01.factJY2G4VY62ZXB) (dec_true Shared01.factRSWT63ZE73VV) (dec_true Shared01.factNHG6CL5TYFXT) (dec_true Shared01.factMFQIINNMXBMT) (dec_false Shared01.fact4LFCQEDUHDVY) (dec_false Shared01.fact5MDG3442QGXJ) (dec_false Shared01.factVFGF4EY7LHEF) (dec_true Shared01.factD6VHW4RVWGLK) (dec_true Shared01.factSEID3ZHK6EUD) (dec_false Shared01.factDT647Q4HHE2V) (dec_true Shared01.fact3S65DDYYO3GP) (dec_true Shared01.factHGPMQ6ALBPPA) (dec_true Shared01.factDK2VU2T23QOX) (dec_true Shared01.fact5KWQUD5MS5TH) (dec_true Shared01.factXOBO2ILNO2ST) (dec_false Shared01.factRHOQJCC7R4IO) (dec_true factSP3NJSIZJDEP) (dec_true Shared01.factBT6N3LDMDCVD) (dec_true Shared01.factGVG62FCSBBWY) (dec_true Shared01.factKKXKMMLHL6XY) (dec_true Shared01.factVHFYU5U3RL45) (dec_true Shared01.factZSJIJK5E2GUL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, ⟨Shared01.factAYT723KE6FN7, Shared01.factDA5EWWZ2Q4L7⟩, realises187⟩
-- 0000010000001000000100000001111: sum(arcless-hereditarily-decomposable-continuum, discrete-rational-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness199 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension))) := ⟨factO5TFFQ6PJQ3D, fact6BHUH7ALEYJ5, factQXR47G3PRCCP, factD3SGQVZBQQWC, factH66BBVBQFM65, factVDAV7GE3CY5M, factCEEI4IBCC7QQ, fact2K7SUSPPKDDW, factTFQANPEROYUM, factHIT4CGTXK3XQ, factBBBFUJMT6XNO, factY4UEW77LWGTG, fact4FDYKOTPQNWK, factKXOY3XKESYSA, fact5A4WP5QULTXC, factJZWX2HYWK7BH, factCCUH3HWYENL4, factNPOZ4J2W3STE, factFFWPV3HJ5BQD, factKWHOD27VPRGY, factLRNY4OYGRFJ7, factG5CHEV4RKEWQ, factYAXI3PJDL6D3, factH2DKWX2JT3WT, fact4H4IBYUD6M4D, factFXOF2CJE6T6S, factYPONPSCYYIAP, factBEP4OZTDLLIB, factEE6NNBF37SKA, factD4OU4YTXUNBU, factDIPVR45VDYAN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises199 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)) = (fun i ↦ (2013794336 : Nat).testBit i.val) :=
  Core.mk_realises 2013794336 (dec_false factO5TFFQ6PJQ3D) (dec_false fact6BHUH7ALEYJ5) (dec_false factQXR47G3PRCCP) (dec_false factD3SGQVZBQQWC) (dec_false factH66BBVBQFM65) (dec_true factVDAV7GE3CY5M) (dec_false factCEEI4IBCC7QQ) (dec_false fact2K7SUSPPKDDW) (dec_false factTFQANPEROYUM) (dec_false factHIT4CGTXK3XQ) (dec_false factBBBFUJMT6XNO) (dec_false factY4UEW77LWGTG) (dec_true fact4FDYKOTPQNWK) (dec_false factKXOY3XKESYSA) (dec_false fact5A4WP5QULTXC) (dec_false factJZWX2HYWK7BH) (dec_false factCCUH3HWYENL4) (dec_false factNPOZ4J2W3STE) (dec_false factFFWPV3HJ5BQD) (dec_true factKWHOD27VPRGY) (dec_false factLRNY4OYGRFJ7) (dec_false factG5CHEV4RKEWQ) (dec_false factYAXI3PJDL6D3) (dec_false factH2DKWX2JT3WT) (dec_false fact4H4IBYUD6M4D) (dec_false factFXOF2CJE6T6S) (dec_false factYPONPSCYYIAP) (dec_true factBEP4OZTDLLIB) (dec_true factEE6NNBF37SKA) (dec_true factD4OU4YTXUNBU) (dec_true factDIPVR45VDYAN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013794336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DiscreteRationalExtension)), inferInstance, ⟨factYCDO6PWCUV5C, factCARZ7I4R4IBF⟩, realises199⟩
-- 0000010000001000010000000001111: product(arcless-hereditarily-decomposable-continuum, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness201 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) := ⟨factUYG7CZDZ7MUS, factQVCEW6ZG7BPM, factFHSBJ2PSCUGN, factYTIXBWNMZIJC, factL26PSRJTY5EU, factRC5H7A4WCVWI, factNSD744CU4C24, factBKFH4VS4YXFX, factWRBYKQEI443Y, factXXFXEUNW42X5, factHPFDQCMGYYZT, fact4A5HIUJWBRNY, factOUNJEM63JBUT, fact265ZI2KXPZCF, factZDKKAMJHDFZY, factPJ7ZOU2U6BU5, fact42JJ3XAJ4KX4, factMIPGBDGUQFP6, factCYVWSWK75ZDX, factLXOVJ3VJINNM, fact6XH6HCUTDAS3, factD3EPNPXKBSOG, factNILEB2LSKH4X, fact6VUC4776RGJJ, fact7TFTD6YLRGJR, fact54EQC6GWCXFP, factGMPCGZID3J7E, factNCYCEGGVFYWR, factYVDCGGUMV6ZQ, fact7GMIAE6FOCLQ, factRZTDXZ6CQ2SR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises201 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)) = (fun i ↦ (2013401120 : Nat).testBit i.val) :=
  Core.mk_realises 2013401120 (dec_false factUYG7CZDZ7MUS) (dec_false factQVCEW6ZG7BPM) (dec_false factFHSBJ2PSCUGN) (dec_false factYTIXBWNMZIJC) (dec_false factL26PSRJTY5EU) (dec_true factRC5H7A4WCVWI) (dec_false factNSD744CU4C24) (dec_false factBKFH4VS4YXFX) (dec_false factWRBYKQEI443Y) (dec_false factXXFXEUNW42X5) (dec_false factHPFDQCMGYYZT) (dec_false fact4A5HIUJWBRNY) (dec_true factOUNJEM63JBUT) (dec_false fact265ZI2KXPZCF) (dec_false factZDKKAMJHDFZY) (dec_false factPJ7ZOU2U6BU5) (dec_false fact42JJ3XAJ4KX4) (dec_true factMIPGBDGUQFP6) (dec_false factCYVWSWK75ZDX) (dec_false factLXOVJ3VJINNM) (dec_false fact6XH6HCUTDAS3) (dec_false factD3EPNPXKBSOG) (dec_false factNILEB2LSKH4X) (dec_false fact6VUC4776RGJJ) (dec_false fact7TFTD6YLRGJR) (dec_false fact54EQC6GWCXFP) (dec_false factGMPCGZID3J7E) (dec_true factNCYCEGGVFYWR) (dec_true factYVDCGGUMV6ZQ) (dec_true fact7GMIAE6FOCLQ) (dec_true factRZTDXZ6CQ2SR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow201 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)), inferInstance, ⟨factPG23IGPE55TE, fact2IW7H36SCMMZ⟩, realises201⟩
-- 0000010000001000010100000001111: sum(arcless-hereditarily-decomposable-continuum, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness202 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) := ⟨factBITO7B7R665H, factRFFOFCLTXT4V, factA2AU6GVHGNSO, factCMK6AGDWER7L, factYHSCEYU4ITBU, factZM536XWHZJB5, factXLAHKUPFOLXZ, factZINR2HOFORYT, factOJHCOAPJKATS, fact2QT7MKPLNZZT, factPRYHVLWANW67, factAKVPF3NM2CBW, factV7VCMCKJLETL, factQL6KBDZJ5YRN, fact3GG6G6D6PPKC, factAA3KTQ445UZU, factDLUMI7PBOFRF, factABCXZIKH74AL, factWW5LGDGFTUMA, factSTFTGKAMYM6Y, factBLWPKRFRQPE7, factZPBJMYV5TZDL, factUYFM3E7AGY5D, factDRVPEYAWM3LI, factR47LMSPQFD7T, factE7PQIOQZLFLY, fact5WCMRLYBUQEV, factZRTSMMAOS3R5, fact4BQWUABXLQGR, factV7CZS7H6UWQL, factJVGBMOXRKEJX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises202 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013925408 : Nat).testBit i.val) :=
  Core.mk_realises 2013925408 (dec_false factBITO7B7R665H) (dec_false factRFFOFCLTXT4V) (dec_false factA2AU6GVHGNSO) (dec_false factCMK6AGDWER7L) (dec_false factYHSCEYU4ITBU) (dec_true factZM536XWHZJB5) (dec_false factXLAHKUPFOLXZ) (dec_false factZINR2HOFORYT) (dec_false factOJHCOAPJKATS) (dec_false fact2QT7MKPLNZZT) (dec_false factPRYHVLWANW67) (dec_false factAKVPF3NM2CBW) (dec_true factV7VCMCKJLETL) (dec_false factQL6KBDZJ5YRN) (dec_false fact3GG6G6D6PPKC) (dec_false factAA3KTQ445UZU) (dec_false factDLUMI7PBOFRF) (dec_true factABCXZIKH74AL) (dec_false factWW5LGDGFTUMA) (dec_true factSTFTGKAMYM6Y) (dec_false factBLWPKRFRQPE7) (dec_false factZPBJMYV5TZDL) (dec_false factUYFM3E7AGY5D) (dec_false factDRVPEYAWM3LI) (dec_false factR47LMSPQFD7T) (dec_false factE7PQIOQZLFLY) (dec_false fact5WCMRLYBUQEV) (dec_true factZRTSMMAOS3R5) (dec_true fact4BQWUABXLQGR) (dec_true factV7CZS7H6UWQL) (dec_true factJVGBMOXRKEJX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013925408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨factAIJUAQEHGTLH, factEVZEHVFA2CRT⟩, realises202⟩
-- 0000010000000000000000000000111: sum(finite-erdos-star, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness247 : (¬(PreconnectedSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨factDYSMK4XIQ6OZ, factQYUAROVFEI44, factHQLI5Y3HVDR2, factRFXG4AHANMXM, factXQGU2X3E66CC, factR2M4IIR43HYM, factHLSUIAPSC2JU, fact5DURQTR2G2ZC, factF7AL6DQOFLCF, factAV2LW7J3NYP2, factWE54VG2IU7QT, factRLTVUXC7HEBV, fact327523R4R7NX, factM5HNGDGQVUFM, factGVFZW2IBUXFF, factCXO6PTEYPHSG, factUAI6KXRL3TEK, fact33PLNP6HDOOD, factUWD42TYDSR2X, factROIOJNSAPW2R, factYI5YDNMP4NMT, factUAWF4YYZQIYU, factXDTZERNVH2XJ, factD5JZTBZ5UFLS, factX5I2BWSRDUOW, factKZRUBMUAJY24, fact6NJRHBHDP3DY, fact7LYFARQSGWZR, factY7ZCQEFZQ6IK, factMZKY5NZSNADZ, factYAR4AAW2MCYH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises247 : Core.studyRow ((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (1879048224 : Nat).testBit i.val) :=
  Core.mk_realises 1879048224 (dec_false factDYSMK4XIQ6OZ) (dec_false factQYUAROVFEI44) (dec_false factHQLI5Y3HVDR2) (dec_false factRFXG4AHANMXM) (dec_false factXQGU2X3E66CC) (dec_true factR2M4IIR43HYM) (dec_false factHLSUIAPSC2JU) (dec_false fact5DURQTR2G2ZC) (dec_false factF7AL6DQOFLCF) (dec_false factAV2LW7J3NYP2) (dec_false factWE54VG2IU7QT) (dec_false factRLTVUXC7HEBV) (dec_false fact327523R4R7NX) (dec_false factM5HNGDGQVUFM) (dec_false factGVFZW2IBUXFF) (dec_false factCXO6PTEYPHSG) (dec_false factUAI6KXRL3TEK) (dec_false fact33PLNP6HDOOD) (dec_false factUWD42TYDSR2X) (dec_false factROIOJNSAPW2R) (dec_false factYI5YDNMP4NMT) (dec_false factUAWF4YYZQIYU) (dec_false factXDTZERNVH2XJ) (dec_false factD5JZTBZ5UFLS) (dec_false factX5I2BWSRDUOW) (dec_false factKZRUBMUAJY24) (dec_false fact6NJRHBHDP3DY) (dec_false fact7LYFARQSGWZR) (dec_true factY7ZCQEFZQ6IK) (dec_true factMZKY5NZSNADZ) (dec_true factYAR4AAW2MCYH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow247 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879048224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FiniteErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨factZP5LNPBDY6CP, factTPDG4FN7SRNZ⟩, realises247⟩
-- 0000010000001000000000000000111: sum(arcless-hereditarily-decomposable-continuum, finite-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness250 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) := ⟨fact5XR5DXM2FTU5, factLES7L64PZZPR, factXXAPMF7CCV4K, factS7MEXRBKBPNM, fact6V42AGZTW7U6, factJ54WPKYYDV5N, factL4BCF72VRRMR, factLE5S4VMB2DIC, factDT46DZVIRE6D, factEWPEYWHISM2N, factSDVZIGEZP7JC, fact2LXVFWOAHVL5, factR7EPYTA7ORXX, factZVJ2RZMHHCQS, factGHZG7UGIICDN, factBDQBO2JVVPF6, factIKFPBEHOWJGR, fact3RMD2TR4AKUG, fact7ZMECB7WJ5OZ, factNZS2FTSMQV6X, factVMBY6HXCIIFX, factMFTY5BGJALKF, factB45UKTBROHNJ, factJXNDUJL3WO7J, fact54WFTDASJ5IK, factLFBOMZHE7GPC, factN5YLY4OFPBG7, factJI6A7HT6APG4, factUJJ5OBTIT3FH, factTLVZSEOQAO3M, factKUWERDGAA7YH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises250 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)) = (fun i ↦ (1879052320 : Nat).testBit i.val) :=
  Core.mk_realises 1879052320 (dec_false fact5XR5DXM2FTU5) (dec_false factLES7L64PZZPR) (dec_false factXXAPMF7CCV4K) (dec_false factS7MEXRBKBPNM) (dec_false fact6V42AGZTW7U6) (dec_true factJ54WPKYYDV5N) (dec_false factL4BCF72VRRMR) (dec_false factLE5S4VMB2DIC) (dec_false factDT46DZVIRE6D) (dec_false factEWPEYWHISM2N) (dec_false factSDVZIGEZP7JC) (dec_false fact2LXVFWOAHVL5) (dec_true factR7EPYTA7ORXX) (dec_false factZVJ2RZMHHCQS) (dec_false factGHZG7UGIICDN) (dec_false factBDQBO2JVVPF6) (dec_false factIKFPBEHOWJGR) (dec_false fact3RMD2TR4AKUG) (dec_false fact7ZMECB7WJ5OZ) (dec_false factNZS2FTSMQV6X) (dec_false factVMBY6HXCIIFX) (dec_false factMFTY5BGJALKF) (dec_false factB45UKTBROHNJ) (dec_false factJXNDUJL3WO7J) (dec_false fact54WFTDASJ5IK) (dec_false factLFBOMZHE7GPC) (dec_false factN5YLY4OFPBG7) (dec_false factJI6A7HT6APG4) (dec_true factUJJ5OBTIT3FH) (dec_true factTLVZSEOQAO3M) (dec_true factKUWERDGAA7YH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow250 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879052320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)), inferInstance, ⟨fact7PNAYCZGRQGV, factGIXPQP3LSJUC⟩, realises250⟩
-- 0000010000011000001000000000111: product(discrete-naturals, finite-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness257 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)), @OrderTopology ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.FiniteErdosStar.Space))) := ⟨factPKKPJVFZ45QG, factNUL25EIAEY56, factQM65UQKGTFE5, fact6Z7LLAS6AFRO, factSMGBKZ2NOXD2, factTOOKCR556H2L, factDCYOPSPOKSWG, factXBSOB4CW5TNO, fact3EER3GTGWGGU, fact4H6WKHJWFK6J, factETJBFFYD7EH2, factK3XBFYLIKGHF, factQAPUBWYKVGC3, factPAN3BHF6GDRQ, factW6FSP5RPMH2F, factFELN2T6G27RS, factPTW6Q4NVX7Q2, fact5DPXZ32MUY4U, factKV7QN6D6UNDC, factHWGTQWJ366NG, fact2LA37ALHMQPC, factIK7VFLWJG7ZS, factXFUQTFCNG54B, factGUMXS26EP7RI, fact2NOYDXIHSOJ6, factZ4TTNYGJXYYF, factPYCYNJVSDMPO, factD64MD7CUGDRW, factRCNMKE4BTTLM, factKCTNWYX2DIUM, factJQBD3DDIOVD7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises257 : Core.studyRow ((ℕ) × (TopologyByExample.FiniteErdosStar.Space)) = (fun i ↦ (1879316512 : Nat).testBit i.val) :=
  Core.mk_realises 1879316512 (dec_false factPKKPJVFZ45QG) (dec_false factNUL25EIAEY56) (dec_false factQM65UQKGTFE5) (dec_false fact6Z7LLAS6AFRO) (dec_false factSMGBKZ2NOXD2) (dec_true factTOOKCR556H2L) (dec_false factDCYOPSPOKSWG) (dec_false factXBSOB4CW5TNO) (dec_false fact3EER3GTGWGGU) (dec_false fact4H6WKHJWFK6J) (dec_false factETJBFFYD7EH2) (dec_true factK3XBFYLIKGHF) (dec_true factQAPUBWYKVGC3) (dec_false factPAN3BHF6GDRQ) (dec_false factW6FSP5RPMH2F) (dec_false factFELN2T6G27RS) (dec_false factPTW6Q4NVX7Q2) (dec_false fact5DPXZ32MUY4U) (dec_true factKV7QN6D6UNDC) (dec_false factHWGTQWJ366NG) (dec_false fact2LA37ALHMQPC) (dec_false factIK7VFLWJG7ZS) (dec_false factXFUQTFCNG54B) (dec_false factGUMXS26EP7RI) (dec_false fact2NOYDXIHSOJ6) (dec_false factZ4TTNYGJXYYF) (dec_false factPYCYNJVSDMPO) (dec_false factD64MD7CUGDRW) (dec_true factRCNMKE4BTTLM) (dec_true factKCTNWYX2DIUM) (dec_true factJQBD3DDIOVD7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879316512 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.FiniteErdosStar.Space)), inferInstance, ⟨fact5WE4WNH2TRDR, factLZIO6NIXYXIL⟩, realises257⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
