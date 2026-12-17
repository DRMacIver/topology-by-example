/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Forcing.Layer011
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Spaces.SparseTwin007
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.TinyBundle003
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.SparseTwin001
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.SparseTwin034
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.ModifiedTelophase
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.TinyBundle004
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.TopologistsSineCurveChain
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.TinyBundle021
public import TopologyByExample.Theorems.TinyBundle032
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Consolidated.Deep
public import TopologyByExample.Theorems.Consolidated.DeepPart02
public import TopologyByExample.Theorems.Consolidated.GeneralLayer011
public import TopologyByExample.Theorems.Consolidated.GeneralLayer025
public import TopologyByExample.Theorems.Consolidated.MooreLSpace
public import TopologyByExample.Theorems.Consolidated.PerfectNormal
public import TopologyByExample.Theorems.Consolidated.Sweep29
public import TopologyByExample.Theorems.Consolidated.Sweep30Part02
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.TinyBundle019
public import TopologyByExample.Theorems.TinyBundle005
public import TopologyByExample.Theorems.ForcingBaseTwin092
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
public import TopologyByExample.Theorems.RightOrderOmegaOneTail
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.WedgeAndTailProperties

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedOtherPropertiesPart02`

Consolidated from 80 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp5327.lean
section _Consolidated_001

/-!
# TBE-OP-5327: a non-T₀, non-cmp, non-T₅, conn, 1st-ctbl, Lindelöf, LPC, normal, non-sep, WLC space

We prove the row using `PointBlowUp` of `ClosedPointWedge (ClosedPointWedge ℝ Helly.Space)
(OpenExtension (WithDiscreteTopology ℝ))`. The three wedge summands are normal, connected, locally
path connected, first countable, Lindelöf, and weakly locally compact; `ℝ` is not compact,
`Helly.Space` is not completely normal, `OpenExtension (WithDiscreteTopology ℝ)` is not separable,
and `PointBlowUp` destroys `T₀` while preserving and reflecting the other properties. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5327

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5327 holds: a point blow-up of the wedge of `ℝ`, `Helly.Space`, and
`OpenExtension (WithDiscreteTopology ℝ)` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA10x213NotT0AndNormalAndNotCompletelyNormalAndConnectHA6BC03 := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have := RealLine.not_compactSpace
  have : HasClosedPoint Helly.Space := hasClosedPoint_of_t1Space
  have := Helly.injectivelyPathConnectedSpace
  have := Helly.locallyInjectivelyPathConnectedSpace
  have := Helly.not_completelyNormalSpace
  have hNotSep : ¬TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ) := fun h ↦ by
    obtain ⟨D, hDc, hDd⟩ := h.exists_countable_dense
    have hDu : D = Set.univ := by
      rw [← hDd.closure_eq, (isClosed_discrete (s := D)).closure_eq]
    exact DiscreteReals.not_countable (Set.countable_univ_iff.1 (hDu ▸ hDc))
  have : Nonempty (ClosedPointWedge (ClosedPointWedge ℝ Helly.Space)
      (OpenExtension (WithDiscreteTopology ℝ))) := nonempty_of_hasClosedPoint
  refine ⟨PointBlowUp (ClosedPointWedge (ClosedPointWedge ℝ Helly.Space)
      (OpenExtension (WithDiscreteTopology ℝ))) (Classical.arbitrary _), inferInstance, ?_⟩
  repeat' apply And.intro
  all_goals first | exact PointBlowUp.not_t0Space | sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5327

end
end _Consolidated_001

-- Source: TbeOp5329.lean
section _Consolidated_002

/-!
# TBE-OP-5329: a non-T₀, non-reg, normal, non-T₅, conn, LC, 1st-ctbl, non-sep, Lindelöf, WLC space

We prove the row using `PointBlowUp` of `ClosedPointWedge ℝ
(OpenExtension ConeLexicographicSquare)`. Both wedge summands are normal, connected, locally
connected, first countable, Lindelöf, and weakly locally compact; `ℝ` is not compact,
`OpenExtension ConeLexicographicSquare` is not regular, not completely normal, and not separable,
and `PointBlowUp` destroys `T₀` while preserving and reflecting the other properties. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5329

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5329 holds: a point blow-up of the wedge of `ℝ` and
`OpenExtension ConeLexicographicSquare` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA11x215NotT0AndNotRegularAndNormalAndNotCompletelyNorHE5D74C := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have := RealLine.not_compactSpace
  have := ConeLexicographicSquare.not_completelyNormalSpace
  have := ConeLexicographicSquare.not_separableSpace
  have := OpenExtension.not_regularSpace (X := ConeLexicographicSquare)
  have : Nonempty (ClosedPointWedge ℝ (OpenExtension ConeLexicographicSquare)) :=
    nonempty_of_hasClosedPoint
  refine ⟨PointBlowUp (ClosedPointWedge ℝ (OpenExtension ConeLexicographicSquare))
    (Classical.arbitrary _), inferInstance, ?_⟩
  repeat' apply And.intro
  all_goals first | exact PointBlowUp.not_t0Space | sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5329

end
end _Consolidated_002

-- Source: TbeOp5330.lean
section _Consolidated_003

/-!
# TBE-OP-5330: no locally path connected, zero-dimensional, Lindelöf space fails second countability

We disprove the existence of a Lindelöf, locally path connected, zero-dimensional space that is not
second countable. Every locally path connected space is locally connected, and in a locally
connected, zero-dimensional space the connected components form an open partition that is a basis
for the topology. By the Lindelöf property, this open cover has a countable subcover, so there are
at most countably many components and the space is second countable. A short argument; not claimed
as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5330

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5330 is false: every Lindelöf, locally path connected, zero-dimensional space is second
countable. -/
theorem disproved :
    ¬OtherPropertiesRowMUA4x216LocallyPathConnectedAndZeroDimensionalAndNotSecH4AA794 := by
  rintro ⟨X, _, hLin, hLPC, hNotSC, hZD⟩
  have : LocallyConnectedSpace X := inferInstance
  exact hNotSC secondCountableTopology_of_locallyConnected_zeroDimensional_lindelof

end TopologyByExample.OpenProblems.Solutions.TbeOp5330

end
end _Consolidated_003

-- Source: TbeOp5331.lean
section _Consolidated_004

/-!
# TBE-OP-5331: a non-compact, connected, 1st-ctbl, non-LPC, non-T₆, separable, T₂, WLC space

We prove the row using `ClosedPointWedge Helly.Space TopologistsSineCurveChain.Space`. Both
summands are Hausdorff, connected, first countable, separable, and weakly locally compact;
`Helly.Space` is not perfectly normal, while `TopologistsSineCurveChain.Space` is not compact and
not locally connected (hence not locally path connected). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5331

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5331 holds: `ClosedPointWedge Helly.Space TopologistsSineCurveChain.Space` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA8x217T2AndNotPerfectlyNormalAndConnectedAndNotLocallHC83F5B := by
  have : HasClosedPoint Helly.Space := hasClosedPoint_of_t1Space
  have := Helly.injectivelyPathConnectedSpace
  have hNotPN : ¬PerfectlyNormalSpace Helly.Space := fun _ ↦
    Helly.not_completelyNormalSpace inferInstance
  have : Nonempty Spaces.TopologistsSineCurveChain.Space :=
    let ⟨x, _⟩ := Spaces.TopologistsSineCurveChain.fixedPoint.out id continuous_id; ⟨x⟩
  have : HasClosedPoint Spaces.TopologistsSineCurveChain.Space := hasClosedPoint_of_t1Space
  have := Spaces.TopologistsSineCurveChain.fixedPoint
  have : PreconnectedSpace Spaces.TopologistsSineCurveChain.Space :=
    PolishSpaces.fixedPointProperty_preconnected
  have := Spaces.TopologistsSineCurveChain.not_compact
  have hNotLPC : ¬LocallyPathConnectedSpace Spaces.TopologistsSineCurveChain.Space := fun _ ↦
    PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact
      Spaces.TopologistsSineCurveChain.not_compact Spaces.TopologistsSineCurveChain.fixedPoint
  refine ⟨ClosedPointWedge Helly.Space Spaces.TopologistsSineCurveChain.Space, inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5331

end
end _Consolidated_004

-- Source: TbeOp5333.lean
section _Consolidated_005

/-!
# TBE-OP-5333: a T₀, T₅, countably compact, non-1st-ctbl, non-Lindelöf, LPC, separable space

We prove the row using `RightOrderOmegaOneTail CountableBouquet`. The `ω₁` right-order tail
extension is always countably compact and not Lindelöf, and preserves and reflects `T₀`, complete
normality, first countability, local path connectedness, and separability; the countable bouquet of
circles is perfectly normal (hence completely normal and `T₀`), separable, locally arc connected
(hence locally path connected), and not first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5333

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5333 holds: `RightOrderOmegaOneTail CountableBouquet` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x219T0AndCompletelyNormalAndLocallyPathConnectedAndHCF5FEB := by
  have := CountableBouquet.locallyInjectivelyPathConnectedSpace
  refine ⟨RightOrderOmegaOneTail CountableBouquet, inferInstance,
    inferInstance, inferInstance,
    fun h ↦ CountableBouquet.not_firstCountableTopology (rot_firstCountableTopology_iff.1 h),
    RightOrderOmegaOneTail.not_lindelofSpace,
    RightOrderOmegaOneTail.locallyPathConnectedSpace_iff.2 inferInstance,
    rot_separableSpace_iff.2 inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5333

end
end _Consolidated_005

-- Source: TbeOp5335.lean
section _Consolidated_006

/-!
# TBE-OP-5335: a first countable, non-separable, σ-compact, totally disconnected, non-Urysohn space

We prove the row using `ArensSquare ⊕ AlexandroffDuplicateCantor.Space`. Both summands are first
countable, σ-compact (`ArensSquare` is countable; `AlexandroffDuplicateCantor.Space` is compact),
and totally disconnected; `ArensSquare` is not Urysohn (`T₂.₅`) and
`AlexandroffDuplicateCantor.Space` fails CCC hence is not separable. A short argument; not claimed
as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5335

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5335 holds: `ArensSquare ⊕ AlexandroffDuplicateCantor.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x221NotUrysohnAndTotallyDisconnectedAndFirstCountabHD63D43 := by
  have := ArensSquare.not_t25Space
  have : SigmaCompactSpace ArensSquare := sigmaCompactSpace_of_countable
  have := AlexandroffDuplicateCantor.firstCountableTopology
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  have hNotSep : ¬TopologicalSpace.SeparableSpace AlexandroffDuplicateCantor.Space := fun _ ↦
    AlexandroffDuplicateCantor.not_countableChainCondition countableChainCondition_of_separableSpace
  refine ⟨ArensSquare ⊕ AlexandroffDuplicateCantor.Space, inferInstance, ?_⟩
  sweep30SumTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5335

end
end _Consolidated_006

-- Source: TbeOp5337.lean
section _Consolidated_007

/-!
# TBE-OP-5337: a non-compact, LC, non-LPC, normal, path connected, separable, seq-compact, WLC space

We prove the row using `RightOrderOmegaOneTail BernsteinPlane.carrier`. The `ω₁` right-order tail
extension is always ultraconnected (hence normal and path connected), sequentially compact, weakly
locally compact, and non-compact, and preserves and reflects local connectedness, local path
connectedness, and separability; the Bernstein connected set is separable, locally connected, and
not locally path connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5337

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5337 holds: `RightOrderOmegaOneTail BernsteinPlane.carrier` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x223NormalAndPathConnectedAndLocallyConnectedAndNotHE772D9 := by
  have := BernsteinPlane.locallyConnectedSpace
  have hNotLPC : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  refine ⟨RightOrderOmegaOneTail BernsteinPlane.carrier, inferInstance,
    RightOrderOmegaOneTail.not_compactSpace,
    RightOrderOmegaOneTail.locallyConnectedSpace_iff.2 inferInstance,
    fun h ↦ hNotLPC (RightOrderOmegaOneTail.locallyPathConnectedSpace_iff.1 h),
    inferInstance, inferInstance, rot_separableSpace_iff.2 inferInstance,
    rot_seqCompactSpace, rot_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5337

end
end _Consolidated_007

-- Source: TbeOp5338.lean
section _Consolidated_008

/-!
# TBE-OP-5338: a non-CC, 1st-ctbl, non-LC, path-conn, non-sep, σ-compact, T₁, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge ℝ CombSpace) ConeLexicographicSquare`.
All three summands are `T₁`, path connected, first countable, σ-compact, and weakly locally
compact; `ℝ` is not countably compact, `CombSpace` is not locally connected, and
`ConeLexicographicSquare` is not separable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5338

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5338 holds: the wedge of `ℝ`, `CombSpace`, and `ConeLexicographicSquare` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA8x224T1AndPathConnectedAndNotLocallyConnectedAndFirsH7E711D := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have hNotCC : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have : HasClosedPoint CombSpace := hasClosedPoint_of_t1Space
  have := CombSpace.injectivelyPathConnectedSpace
  have := CombSpace.not_locallyConnectedSpace
  have : HasClosedPoint ConeLexicographicSquare := hasClosedPoint_of_t1Space
  have := ConeLexicographicSquare.not_separableSpace
  refine ⟨ClosedPointWedge (ClosedPointWedge ℝ CombSpace) ConeLexicographicSquare,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5338

end
end _Consolidated_008

-- Source: TbeOp5339.lean
section _Consolidated_009

/-!
# TBE-OP-5339: a separable, countably compact, noncompact normal $T_1$ space, not totally separated

We prove that there is a $T_1$, normal, separable, countably compact space that is neither path
connected, totally separated, compact nor sequentially compact. The witness is the sum `C ⊕ F` of
the continuum cube `C = [0, 1]^[0, 1]` (`ContinuumCube`) and the Franklin–Rajagopalan space `F`
(`FranklinRajagopalan`). The cube is compact, Hausdorff, separable, connected with more than one
point and not sequentially compact; the Franklin–Rajagopalan space is Hausdorff, normal, separable
and sequentially compact but not compact. Each property passes to the sum or back to a summand, and
a sum of two nonempty spaces is not connected. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5339

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- The continuum cube `[0, 1]^[0, 1]` has two distinct points. -/
private theorem continuumCube_nontrivial : Nontrivial ContinuumCube :=
  ⟨⟨fun _ ↦ 0, fun _ ↦ 1, fun h ↦ by simpa using congrFun h 0⟩⟩

/-- The continuum cube is not totally disconnected: it is connected with two points. -/
private theorem continuumCube_not_totallyDisconnected : ¬TotallyDisconnectedSpace ContinuumCube :=
  fun _ ↦ not_subsingleton_iff_nontrivial.2 continuumCube_nontrivial
    subsingleton_of_preconnected_totallyDisconnected

/-- TBE-OP-5339 holds: the sum of the continuum cube and the Franklin–Rajagopalan space is $T_1$,
normal, separable and countably compact, but neither path connected, totally separated, compact nor
sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA8x225T1AndNormalAndNotPathConnectedAndNotTotallySepaH283B6F := by
  exact ⟨ContinuumCube ⊕ FranklinRajagopalan, inferInstance,
    fun h ↦ FranklinRajagopalan.not_compactSpace (compactSpace_sum_iff.1 h).2,
    countablyCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    normalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩, not_pathPreconnectedSpace_sum,
    TopologicalSpace.separableSpace_sum_iff.2 ⟨ContinuumCube.separableSpace, inferInstance⟩,
    fun h ↦ ContinuumCube.not_seqCompactSpace (seqCompactSpace_sum_iff.1 h).1, inferInstance,
    fun h ↦ continuumCube_not_totallyDisconnected
      (totallySeparatedSpace_sum_iff.1 h).1.totallyDisconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5339

end
end _Consolidated_009

-- Source: TbeOp5340.lean
section _Consolidated_010

/-!
# TBE-OP-5340: a non-T₀, non-T₃.₅, normal, non-T₅, PC, LC, 1st-ctbl, non-sep, σ-cmp, non-CC, WLC

We prove the row using `PointBlowUp` of `ClosedPointWedge ℝ
(OpenExtension ConeLexicographicSquare)`. Both wedge summands are normal, path connected, locally
connected, first countable, σ-compact, and weakly locally compact; `ℝ` is not countably compact,
`OpenExtension ConeLexicographicSquare` is not completely regular, not completely normal, and not
separable, and `PointBlowUp` destroys `T₀` while preserving and reflecting the other properties.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5340

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5340 holds: a point blow-up of the wedge of `ℝ` and
`OpenExtension ConeLexicographicSquare` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA11x226NotT0AndNotCompletelyRegularAndNormalAndNotComH4FD19A := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have hNotCC : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have := ConeLexicographicSquare.not_completelyNormalSpace
  have := ConeLexicographicSquare.not_separableSpace
  have := OpenExtension.not_completelyRegularSpace (X := ConeLexicographicSquare)
  have : Nonempty (ClosedPointWedge ℝ (OpenExtension ConeLexicographicSquare)) :=
    nonempty_of_hasClosedPoint
  refine ⟨PointBlowUp (ClosedPointWedge ℝ (OpenExtension ConeLexicographicSquare))
    (Classical.arbitrary _), inferInstance, ?_⟩
  repeat' apply And.intro
  all_goals first | exact PointBlowUp.not_t0Space | sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5340

end
end _Consolidated_010

-- Source: TbeOp5345.lean
section _Consolidated_011

/-!
# TBE-OP-5345: a non-compact, completely normal, LC, non-LPC, separable, seq-compact, T₀ space

We prove the row using `RightOrderOmegaOneTail BernsteinPlane.carrier`. The `ω₁` right-order tail
extension is always sequentially compact and non-compact, and preserves and reflects `T₀`, complete
normality, local connectedness, local path connectedness, and separability; the Bernstein connected
set is metrizable, separable, locally connected, and not locally path connected. A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5345

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5345 holds: `RightOrderOmegaOneTail BernsteinPlane.carrier` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x232T0AndCompletelyNormalAndLocallyConnectedAndNotLH9E6AC0 := by
  have := BernsteinPlane.locallyConnectedSpace
  have hNotLPC : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  refine ⟨RightOrderOmegaOneTail BernsteinPlane.carrier, inferInstance,
    RightOrderOmegaOneTail.not_compactSpace, inferInstance,
    RightOrderOmegaOneTail.locallyConnectedSpace_iff.2 inferInstance,
    fun h ↦ hNotLPC (RightOrderOmegaOneTail.locallyPathConnectedSpace_iff.1 h),
    rot_separableSpace_iff.2 inferInstance, rot_seqCompactSpace, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5345

end
end _Consolidated_011

-- Source: TbeOp5349.lean
section _Consolidated_012

/-!
# TBE-OP-5349: a conn, non-CC, 1st-ctbl, non-LC, non-PC, non-sep, σ-compact, T₁, non-T₂ space

We prove the row using `ClosedPointWedge (ClosedPointWedge ℝ ModifiedTelophase)
LexicographicSquare`. All three summands are `T₁`, connected, first countable, and σ-compact;
`ℝ` is not countably compact, `ModifiedTelophase` is not Hausdorff, not locally connected, and not
path connected, and `LexicographicSquare` fails CCC (hence is not separable). A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5349

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5349 holds: the wedge of `ℝ`, `ModifiedTelophase`, and `LexicographicSquare` witnesses
the row. -/
theorem proved :
    OtherPropertiesRowMUA9x238T1AndNotT2AndConnectedAndNotPathConnectedAndNotHA97F99 := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have hNotCC : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have := ModifiedTelophase.compactSpace
  have := ModifiedTelophase.preconnectedSpace
  have := ModifiedTelophase.secondCountableTopology
  have := ModifiedTelophase.t1Space
  have := ModifiedTelophase.not_locallyConnectedSpace
  have := ModifiedTelophase.not_pathPreconnectedSpace
  have hNotT2 : ¬T2Space ModifiedTelophase := fun _ ↦
    ModifiedTelophase.not_semiregularSpace inferInstance
  have : HasClosedPoint ModifiedTelophase := hasClosedPoint_of_t1Space
  have : HasClosedPoint LexicographicSquare := hasClosedPoint_of_t1Space
  have hNotSep : ¬TopologicalSpace.SeparableSpace LexicographicSquare := fun _ ↦
    LexicographicSquare.not_countableChainCondition countableChainCondition_of_separableSpace
  refine ⟨ClosedPointWedge (ClosedPointWedge ℝ ModifiedTelophase) LexicographicSquare,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5349

end
end _Consolidated_012

-- Source: TbeOp5353.lean
section _Consolidated_013

/-!
# TBE-OP-5353: a conn, 1st-ctbl, Lindelöf, non-PC, non-sep, non-σ-compact, T₂, non-Urysohn space

We prove the row using `ClosedPointWedge (ClosedPointWedge (ℕ → ℝ) KirchSpace)
LexicographicSquare`. All three summands are Hausdorff, connected, first countable, and Lindelöf;
`ℕ → ℝ` is not σ-compact, `KirchSpace` is neither path connected nor Urysohn (`T₂.₅`), and
`LexicographicSquare` fails CCC (hence is not separable). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5353

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5353 holds: the wedge of `ℕ → ℝ`, `KirchSpace`, and `LexicographicSquare` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA8x242T2AndNotUrysohnAndConnectedAndNotPathConnectedAH6EA13B := by
  have : HasClosedPoint (ℕ → ℝ) := hasClosedPoint_of_t1Space
  have hNotSigma : ¬SigmaCompactSpace (ℕ → ℝ) := fun h ↦
    RealLine.not_compactSpace (sigmaCompactSpace_pi_nat_iff.1 h)
  have : HasClosedPoint KirchSpace := hasClosedPoint_of_t1Space
  have := KirchSpace.not_t25Space
  have hNotPC : ¬PathPreconnectedSpace KirchSpace := fun _ ↦ by
    have : TotallyPathDisconnectedSpace KirchSpace := TotallyPathDisconnectedSpace.of_countable
    have : Subsingleton KirchSpace := TotallyPathDisconnectedSpace.subsingleton
    exact KirchSpace.not_t25Space inferInstance
  have : HasClosedPoint LexicographicSquare := hasClosedPoint_of_t1Space
  have hNotSep : ¬TopologicalSpace.SeparableSpace LexicographicSquare := fun _ ↦
    LexicographicSquare.not_countableChainCondition countableChainCondition_of_separableSpace
  refine ⟨ClosedPointWedge (ClosedPointWedge (ℕ → ℝ) KirchSpace) LexicographicSquare,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5353

end
end _Consolidated_013

-- Source: TbeOp5354.lean
section _Consolidated_014

/-!
# TBE-OP-5354: a T₀, non-T₁, non-cmp, conn, 1st-ctbl, non-LC, non-PC, non-sep, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge LexicographicSquare
TopologistsSineCurveChain.Space) Prop`. All three summands are `T₀`, connected, first countable,
and weakly locally compact; `LexicographicSquare` fails CCC (hence is not separable),
`TopologistsSineCurveChain.Space` is not compact, not locally connected, and not path connected,
and the Sierpiński space `Prop` is not `T₁`. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5354

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5354 holds: the wedge of `LexicographicSquare`, `TopologistsSineCurveChain.Space`, and
`Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA9x244T0AndNotT1AndConnectedAndNotPathConnectedAndNotH3983AE := by
  have : HasClosedPoint LexicographicSquare := hasClosedPoint_of_t1Space
  have hNotSep : ¬TopologicalSpace.SeparableSpace LexicographicSquare := fun _ ↦
    LexicographicSquare.not_countableChainCondition countableChainCondition_of_separableSpace
  have : Nonempty Spaces.TopologistsSineCurveChain.Space :=
    let ⟨x, _⟩ := Spaces.TopologistsSineCurveChain.fixedPoint.out id continuous_id; ⟨x⟩
  have : HasClosedPoint Spaces.TopologistsSineCurveChain.Space := hasClosedPoint_of_t1Space
  have := Spaces.TopologistsSineCurveChain.fixedPoint
  have : PreconnectedSpace Spaces.TopologistsSineCurveChain.Space :=
    PolishSpaces.fixedPointProperty_preconnected
  have := Spaces.TopologistsSineCurveChain.not_compact
  have := Spaces.TopologistsSineCurveChain.not_pathPreconnectedSpace
  have hNotLC : ¬LocallyConnectedSpace Spaces.TopologistsSineCurveChain.Space := fun _ ↦
    PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact
      Spaces.TopologistsSineCurveChain.not_compact Spaces.TopologistsSineCurveChain.fixedPoint
  have := Sierpinski.pathPreconnectedSpace
  have := Sierpinski.not_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge LexicographicSquare
    Spaces.TopologistsSineCurveChain.Space) Prop, inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5354

end
end _Consolidated_014

-- Source: TbeOp4831.lean
section _Consolidated_015

/-!
# A completely normal countably compact space that is not weakly locally compact

Problem TBE-OP-4831 asks for a completely normal, countably compact space that is not weakly locally
compact. Such a space exists in ZFC, and can be taken Hausdorff: the subspace of the ordinals `α ≤
ω₁ · ω` of countable cofinality, that is, `ω₁ · ω + 1` with the points `ω₁ · (n + 1)` deleted. It is
completely normal as a subspace of a linearly ordered space. It is sequentially compact (hence
countably compact), because a strictly increasing sequence of ordinals converges to its supremum,
which has countable cofinality, and a nonincreasing one is eventually constant. The point `ω₁ · ω`
has no compact neighbourhood: a compact set is closed in the ordinals, and every neighbourhood of
`ω₁ · ω` contains successor ordinals accumulating at a deleted point. See
`TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4831

open TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals

/-- **TBE-OP-4831** holds: the ordinals `α ≤ ω₁ · ω` of countable cofinality form a completely
normal (indeed Hausdorff) countably compact space that is not weakly locally
compact. -/
theorem proved :
    TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier01T5AndCountCompactAndNotWlc :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4831

end
end _Consolidated_015

-- Source: TbeOp4833.lean
section _Consolidated_016

/-!
# A completely normal sequentially compact space that is not weakly locally compact

Problem TBE-OP-4833 asks for a completely normal, sequentially compact space that is not weakly
locally compact. Such a space exists in ZFC, and can be taken Hausdorff: the subspace of the
ordinals `α ≤ ω₁ · ω` of countable cofinality, that is, `ω₁ · ω + 1` with the points `ω₁ · (n + 1)`
deleted. It is completely normal as a subspace of a linearly ordered space. It is sequentially
compact (hence countably compact), because a strictly increasing sequence of ordinals converges to
its supremum, which has countable cofinality, and a nonincreasing one is eventually constant. The
point `ω₁ · ω` has no compact neighbourhood: a compact set is closed in the ordinals, and every
neighbourhood of `ω₁ · ω` contains successor ordinals accumulating at a deleted point. See
`TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4833

open TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals

/-- **TBE-OP-4833** holds: the ordinals `α ≤ ω₁ · ω` of countable cofinality form a completely
normal (indeed Hausdorff) sequentially compact space that is not weakly locally
compact. -/
theorem proved :
    TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier03T5AndSeqCompactAndNotWlc :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4833

end
end _Consolidated_016

-- Source: TbeOp5178.lean
section _Consolidated_017

/-!
# TBE-OP-5178: normal, connected, not path connected, locally connected, separable, σ-compact

TBE-OP-5178 (`OtherPropertiesRowMUA6x037NormalAndConnectedAndNotPathConnectedAndLocallyH5D0F06`)
asks for a normal, connected, non-path-connected, locally connected, separable, `σ`-compact space.

This file proves the statement in ZFC (`proved`) using
`Deep1OtherPropsIteratedPseudoArc.IteratedPseudoArc`, the countable isometric direct limit of
compact metric stages obtained by iteratively attaching scaled pseudo-arcs along finite
`1 / 2 ^ n`-nets. It is metrizable (hence normal), connected, locally connected, separable,
`σ`-compact, and totally path disconnected (hence not path connected).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5178

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-- **TBE-OP-5178** holds in ZFC: `IteratedPseudoArc` is normal, connected, not path connected,
locally connected, separable, and `σ`-compact. -/
theorem proved :
    OtherPropertiesRowMUA6x037NormalAndConnectedAndNotPathConnectedAndLocallyH5D0F06 :=
  ⟨IteratedPseudoArc, inferInstance,
    IteratedPseudoArc.preconnectedSpace,
    IteratedPseudoArc.locallyConnectedSpace,
    inferInstance,
    IteratedPseudoArc.not_pathPreconnectedSpace,
    IteratedPseudoArc.separableSpace,
    IteratedPseudoArc.sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5178

end
end _Consolidated_017

-- Source: TbeOp5194.lean
section _Consolidated_018

/-!
# TBE-OP-5194: regular, locally connected, not locally path connected, separable, σ-compact

TBE-OP-5194 (`OtherPropertiesRowMUA5x057RegularAndLocallyConnectedAndNotLocallyPathConnH9DC603`)
asks for a regular, locally connected, non-locally-path-connected, separable, `σ`-compact space.

This file proves the statement in ZFC (`proved`) using
`Deep1OtherPropsIteratedPseudoArc.IteratedPseudoArc`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5194

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-- **TBE-OP-5194** holds in ZFC: `IteratedPseudoArc` is regular, locally connected, not locally
path connected, separable, and `σ`-compact. -/
theorem proved :
    OtherPropertiesRowMUA5x057RegularAndLocallyConnectedAndNotLocallyPathConnH9DC603 :=
  ⟨IteratedPseudoArc, inferInstance,
    IteratedPseudoArc.locallyConnectedSpace,
    IteratedPseudoArc.not_locallyPathConnectedSpace,
    inferInstance,
    IteratedPseudoArc.separableSpace,
    IteratedPseudoArc.sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5194

end
end _Consolidated_018

-- Source: TbeOp5220.lean
section _Consolidated_019

/-!
# TBE-OP-5220: completely normal, connected, not path connected, locally conn., separable, σ-compact

TBE-OP-5220 (`OtherPropertiesRowMUA6x091CompletelyNormalAndConnectedAndNotPathConnectedHEB38F3`)
asks for a completely normal, connected, non-path-connected, locally connected, separable,
`σ`-compact space.

This file proves the statement in ZFC (`proved`) using
`Deep1OtherPropsIteratedPseudoArc.IteratedPseudoArc`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5220

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-- **TBE-OP-5220** holds in ZFC: `IteratedPseudoArc` is completely normal, connected, not path
connected, locally connected, separable, and `σ`-compact. -/
theorem proved :
    OtherPropertiesRowMUA6x091CompletelyNormalAndConnectedAndNotPathConnectedHEB38F3 :=
  ⟨IteratedPseudoArc, inferInstance,
    inferInstance,
    IteratedPseudoArc.preconnectedSpace,
    IteratedPseudoArc.locallyConnectedSpace,
    IteratedPseudoArc.not_pathPreconnectedSpace,
    IteratedPseudoArc.separableSpace,
    IteratedPseudoArc.sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5220

end
end _Consolidated_019

-- Source: TbeOp5264.lean
section _Consolidated_020

/-!
# TBE-OP-5264: locally connected, not locally path connected, metrizable, σ-compact

TBE-OP-5264 (`OtherPropertiesRowMUA4x142LocallyConnectedAndNotLocallyPathConnectedAndMeH640FAB`)
asks for a locally connected, non-locally-path-connected, metrizable, `σ`-compact space.

This file proves the statement in ZFC (`proved`) using
`Deep1OtherPropsIteratedPseudoArc.IteratedPseudoArc`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5264

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-- **TBE-OP-5264** holds in ZFC: `IteratedPseudoArc` is locally connected, not locally path
connected, metrizable, and `σ`-compact. -/
theorem proved :
    OtherPropertiesRowMUA4x142LocallyConnectedAndNotLocallyPathConnectedAndMeH640FAB :=
  ⟨IteratedPseudoArc, inferInstance,
    IteratedPseudoArc.locallyConnectedSpace,
    IteratedPseudoArc.not_locallyPathConnectedSpace,
    inferInstance,
    IteratedPseudoArc.sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5264

end
end _Consolidated_020

-- Source: TbeOp5304.lean
section _Consolidated_021

/-!
# TBE-OP-5304: normal, connected, not path connected, locally connected, second countable, σ-compact

TBE-OP-5304 (`OtherPropertiesRowMUA6x186NormalAndConnectedAndNotPathConnectedAndLocallyHD28A81`)
asks for a normal, connected, non-path-connected, locally connected, second countable, `σ`-compact
space.

This file proves the statement in ZFC (`proved`) using
`Deep1OtherPropsIteratedPseudoArc.IteratedPseudoArc`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5304

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-- **TBE-OP-5304** holds in ZFC: `IteratedPseudoArc` is normal, connected, not path connected,
locally connected, second countable, and `σ`-compact. -/
theorem proved :
    OtherPropertiesRowMUA6x186NormalAndConnectedAndNotPathConnectedAndLocallyHD28A81 :=
  ⟨IteratedPseudoArc, inferInstance,
    IteratedPseudoArc.preconnectedSpace,
    IteratedPseudoArc.locallyConnectedSpace,
    inferInstance,
    IteratedPseudoArc.not_pathPreconnectedSpace,
    IteratedPseudoArc.secondCountableTopology,
    IteratedPseudoArc.sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5304

end
end _Consolidated_021

-- Source: TbeOp5163.lean
section _Consolidated_022

/-!
# TBE-OP-5163: Hausdorff, not completely regular, locally connected, countably compact

TBE-OP-5163 (`OtherPropertiesRowMUA4x018T2AndNotCompletelyRegularAndLocallyConnectedAndH5A2145`)
asks for a Hausdorff, non-completely-regular, locally connected, countably compact space.

This file proves the statement in ZFC (`proved`) using `Deep1OtherPropsSpaces.AlteredLongStrip`:
the one-point extension of `LongRay × [0, 1]` whose neighbourhoods of `∞` omit the closed cofinal
set `{(ofOmegaOne β, 0) | β : OmegaOne}`. It is Hausdorff, locally connected, sequentially compact
(hence countably compact), and not regular (hence not completely regular).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5163

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5163** holds in ZFC: `AlteredLongStrip` is Hausdorff, not completely regular,
locally connected, and countably compact. -/
theorem proved :
    OtherPropertiesRowMUA4x018T2AndNotCompletelyRegularAndLocallyConnectedAndH5A2145 :=
  ⟨AlteredLongStrip, inferInstance,
    fun h ↦ AlteredLongStrip.not_regularSpace (by have _ := h; infer_instance),
    AlteredLongStrip.countablyCompactSpace,
    AlteredLongStrip.locallyConnectedSpace,
    AlteredLongStrip.t2Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5163

end
end _Consolidated_022

-- Source: TbeOp5167.lean
section _Consolidated_023

/-!
# TBE-OP-5167: Hausdorff, not regular, locally connected, countably compact

TBE-OP-5167 (`OtherPropertiesRowMUA4x022T2AndNotRegularAndLocallyConnectedAndCountablyCompact`)
asks for a Hausdorff, non-regular, locally connected, countably compact space.

This file proves the statement in ZFC (`proved`) using `Deep1OtherPropsSpaces.AlteredLongStrip`,
the one-point extension of `LongRay × [0, 1]` whose neighbourhoods of `∞` omit the closed cofinal
set `{(ofOmegaOne β, 0) | β : OmegaOne}`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5167

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5167** holds in ZFC: `AlteredLongStrip` is Hausdorff, not regular, locally
connected, and countably compact. -/
theorem proved :
    OtherPropertiesRowMUA4x022T2AndNotRegularAndLocallyConnectedAndCountablyCompact :=
  ⟨AlteredLongStrip, inferInstance,
    AlteredLongStrip.countablyCompactSpace,
    AlteredLongStrip.locallyConnectedSpace,
    AlteredLongStrip.not_regularSpace,
    AlteredLongStrip.t2Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5167

end
end _Consolidated_023

-- Source: TbeOp5177.lean
section _Consolidated_024

/-!
# TBE-OP-5177: regular, not normal, locally path connected, sequentially compact

TBE-OP-5177 (`OtherPropertiesRowMUA4x036RegularAndNotNormalAndLocallyPathConnectedAndSeH71679C`)
asks for a regular, non-normal, locally path connected, sequentially compact space.

This file proves the statement in ZFC (`proved`) using `Deep1OtherPropsSpaces.LongConeProduct`,
the product `LongRay × OnePoint (LongRay × Ioc 0 1)`. It is completely regular (hence regular),
locally path connected, sequentially compact, and contains `OmegaOne × OnePoint OmegaOne` as a
closed subspace, so it is not normal.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5177

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5177** holds in ZFC: `LongConeProduct` is regular, not normal, locally path
connected, and sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA4x036RegularAndNotNormalAndLocallyPathConnectedAndSeH71679C :=
  ⟨LongConeProduct, inferInstance,
    LongConeOnePoint.locallyPathConnectedSpace_prod,
    LongConeOnePoint.not_normalSpace_prod,
    (by have _ := LongConeOnePoint.completelyRegularSpace_prod; infer_instance),
    LongConeOnePoint.seqCompactSpace_prod⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5177

end
end _Consolidated_024

-- Source: TbeOp5180.lean
section _Consolidated_025

/-!
# TBE-OP-5180: completely regular, not normal, locally path connected, sequentially compact

TBE-OP-5180 (`OtherPropertiesRowMUA4x039CompletelyRegularAndNotNormalAndLocallyPathConnH7D51C6`)
asks for a completely regular, non-normal, locally path connected, sequentially compact space.

This file proves the statement in ZFC (`proved`) using `Deep1OtherPropsSpaces.LongConeProduct`,
the product `LongRay × OnePoint (LongRay × Ioc 0 1)`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5180

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5180** holds in ZFC: `LongConeProduct` is completely regular, not normal, locally
path connected, and sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA4x039CompletelyRegularAndNotNormalAndLocallyPathConnH7D51C6 :=
  ⟨LongConeProduct, inferInstance,
    LongConeOnePoint.completelyRegularSpace_prod,
    LongConeOnePoint.locallyPathConnectedSpace_prod,
    LongConeOnePoint.not_normalSpace_prod,
    LongConeOnePoint.seqCompactSpace_prod⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5180

end
end _Consolidated_025

-- Source: TbeOp5201.lean
section _Consolidated_026

/-!
# TBE-OP-5201: regular, not normal, locally connected, separable, countably compact

TBE-OP-5201 (`OtherPropertiesRowMUA5x066RegularAndNotNormalAndLocallyConnectedAndSeparaHD7319C`)
asks for a regular, non-normal, locally connected, separable, countably compact space.

This file proves the statement in ZFC (`proved`) using `CubeClosure.CubeClosureProduct`, the
product `carrier × ContinuumCube` where `carrier ⊆ ContinuumCube` is the `ω₁`-closure of a
countable dense set under convex segments and sequential cluster points. Since `carrier` is a
proper dense countably compact subspace of `ContinuumCube`, `carrier × ContinuumCube` fails to be
normal by the Tamano-style non-normality theorem.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5201

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5201** holds in ZFC: `CubeClosure.CubeClosureProduct` is regular, not normal,
locally connected, separable, and countably compact. -/
theorem proved :
    OtherPropertiesRowMUA5x066RegularAndNotNormalAndLocallyConnectedAndSeparaHD7319C :=
  ⟨CubeClosure.CubeClosureProduct, inferInstance,
    CubeClosure.countablyCompactSpace_product,
    CubeClosure.locallyConnectedSpace_product,
    CubeClosure.not_normalSpace_product,
    CubeClosure.regularSpace_product,
    CubeClosure.separableSpace_product⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5201

end
end _Consolidated_026

-- Source: TbeOp5212.lean
section _Consolidated_027

/-!
# TBE-OP-5212: normal, connected, not path connected, countably compact, not seq. compact, not WLC

TBE-OP-5212 (`OtherPropertiesRowMUA6x081NormalAndConnectedAndNotPathConnectedAndCountabH9E4AAB`)
asks for a normal, connected, non-path-connected, countably compact, non-sequentially-compact,
non-weakly-locally-compact space.

This file proves the statement in ZFC (`proved`) using `LeftRayCard.NormConnSpace`, the product
`(ContinuumCube × PseudoArcConstruction.Space) × (ℕ → LeftRayCard bigCard)` where `bigCard` is a
regular cardinal strictly larger than `2 ^ #(ContinuumCube × PseudoArcConstruction.Space)`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5212

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5212** holds in ZFC: `LeftRayCard.NormConnSpace` is normal, connected, not path
connected, countably compact, not sequentially compact, and not weakly locally compact. -/
theorem proved :
    OtherPropertiesRowMUA6x081NormalAndConnectedAndNotPathConnectedAndCountabH9E4AAB :=
  ⟨LeftRayCard.NormConnSpace, inferInstance,
    LeftRayCard.preconnectedSpace_normConn,
    LeftRayCard.countablyCompactSpace_normConn,
    LeftRayCard.normalSpace_normConn,
    LeftRayCard.not_pathPreconnectedSpace_normConn,
    LeftRayCard.not_seqCompactSpace_normConn,
    LeftRayCard.not_weaklyLocallyCompactSpace_normConn⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5212

end
end _Consolidated_027

-- Source: TbeOp5254.lean
section _Consolidated_028

/-!
# TBE-OP-5254: Urysohn, totally disconnected, not totally separated, countably compact

TBE-OP-5254 (`OtherPropertiesRowMUA4x126UrysohnAndTotallyDisconnectedAndNotTotallySeparHFBC84A`)
asks for a Urysohn (`T25Space`), totally disconnected, non-totally-separated, countably compact
space.

This file proves the statement in ZFC (`proved`) using `OrdinalSquareCorkscrew.Space`, the
double-Jones corkscrew built on `DeletedOrdinalSquare`. It is scattered (hence totally
disconnected), Urysohn, countably compact, and every continuous real-valued function agrees on
its two ideal points (so it is not totally separated).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5254

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5254** holds in ZFC: `OrdinalSquareCorkscrew.Space` is Urysohn, totally
disconnected, not totally separated, and countably compact. -/
theorem proved :
    OtherPropertiesRowMUA4x126UrysohnAndTotallyDisconnectedAndNotTotallySeparHFBC84A :=
  ⟨OrdinalSquareCorkscrew.Space, inferInstance,
    OrdinalSquareCorkscrew.countablyCompactSpace,
    OrdinalSquareCorkscrew.totallyDisconnectedSpace,
    OrdinalSquareCorkscrew.not_totallySeparatedSpace,
    OrdinalSquareCorkscrew.t25Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5254

end
end _Consolidated_028

-- Source: TbeOp5268.lean
section _Consolidated_029

/-!
# TBE-OP-5268: regular, not normal, connected, separable, countably compact, weakly locally compact

TBE-OP-5268 (`OtherPropertiesRowMUA6x146RegularAndNotNormalAndConnectedAndSeparableAndCH65A47B`)
asks for a regular, non-normal, connected, separable, countably compact, weakly locally compact
space.

This file proves the statement in ZFC (`proved`) using `BetaHalfLine.BetaHalfLineProduct`, the
product `(β[0, ∞) \ {remPt}) × β[0, ∞)`. Since no nontrivial sequence in `β[0, ∞)` converges to a
remainder point `remPt`, the punctured space is countably compact, connected, separable, and
locally compact Hausdorff, and its product with `β[0, ∞)` fails to be normal by the Tamano-style
non-normality theorem.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5268

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5268** holds in ZFC: `BetaHalfLine.BetaHalfLineProduct` is regular, not normal,
connected, separable, countably compact, and weakly locally compact. -/
theorem proved :
    OtherPropertiesRowMUA6x146RegularAndNotNormalAndConnectedAndSeparableAndCH65A47B :=
  ⟨BetaHalfLine.BetaHalfLineProduct, inferInstance,
    BetaHalfLine.preconnectedSpace_product,
    BetaHalfLine.countablyCompactSpace_product,
    BetaHalfLine.not_normalSpace_product,
    inferInstance,
    BetaHalfLine.separableSpace_product,
    BetaHalfLine.weaklyLocallyCompactSpace_product⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5268

end
end _Consolidated_029

-- Source: TbeOp5295.lean
section _Consolidated_030

/-!
# TBE-OP-5295: completely regular, connected, first countable, separable, not σ-compact, WLC

TBE-OP-5295 (`OtherPropertiesRowMUA6x173CompletelyRegularAndConnectedAndFirstCountableAH41CD68`)
asks for a completely regular, connected, first countable, separable, non-`σ`-compact, weakly
locally compact space.

This file proves the statement in ZFC (`proved`) using `Deep1OtherPropsSpaces.PrueferHalfPlane`,
the Prüfer half-plane (open upper half-plane `ℝ × (0, ∞)` with boundary `ℝ × ℝ` attached via
slanted half-disk charts). It is locally compact Hausdorff (hence completely regular), connected,
first countable, separable, and contains an uncountable closed discrete subset `{(a, 0) | a : ℝ}`
so it cannot be `σ`-compact.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5295

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5295** holds in ZFC: `PrueferHalfPlane` is completely regular, connected, first
countable, separable, not `σ`-compact, and weakly locally compact. -/
theorem proved :
    OtherPropertiesRowMUA6x173CompletelyRegularAndConnectedAndFirstCountableAH41CD68 :=
  ⟨PrueferHalfPlane, inferInstance,
    PrueferHalfPlane.completelyRegularSpace,
    PrueferHalfPlane.preconnectedSpace,
    PrueferHalfPlane.firstCountableTopology,
    PrueferHalfPlane.separableSpace,
    PrueferHalfPlane.not_sigmaCompactSpace,
    PrueferHalfPlane.weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5295

end
end _Consolidated_030

-- Source: TbeOp5299.lean
section _Consolidated_031

/-!
# TBE-OP-5299: completely regular, connected, separable, not Lindelöf, countably compact, WLC

TBE-OP-5299 (`OtherPropertiesRowMUA6x178CompletelyRegularAndConnectedAndSeparableAndNotHE20DC0`)
asks for a completely regular, connected, separable, non-Lindelöf, countably compact, weakly
locally compact space.

This file proves the statement in ZFC (`proved`) using `BetaHalfLine.Punctured`, the punctured
Stone–Čech compactification `β[0, ∞) \ {remPt}`. It is locally compact Hausdorff (hence
completely regular and weakly locally compact), connected, separable, countably compact, and not
compact (hence not Lindelöf).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5299

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5299** holds in ZFC: `BetaHalfLine.Punctured` is completely regular, connected,
separable, not Lindelöf, countably compact, and weakly locally compact. -/
theorem proved :
    OtherPropertiesRowMUA6x178CompletelyRegularAndConnectedAndSeparableAndNotHE20DC0 :=
  ⟨BetaHalfLine.Punctured, inferInstance,
    inferInstance,
    BetaHalfLine.preconnectedSpace_punctured,
    BetaHalfLine.countablyCompactSpace_punctured,
    BetaHalfLine.not_lindelofSpace_punctured,
    BetaHalfLine.separableSpace_punctured,
    BetaHalfLine.weaklyLocallyCompactSpace_punctured⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5299

end
end _Consolidated_031

-- Source: TbeOp5312.lean
section _Consolidated_032

/-!
# TBE-OP-5312: Hausdorff, not regular, connected, not path conn., separable, cnt. comp., ¬seq. comp.

TBE-OP-5312 (`OtherPropertiesRowMUA7x198T2AndNotRegularAndConnectedAndNotPathConnectedAH025303`)
asks for a Hausdorff, non-regular, connected, non-path-connected, separable, countably compact,
non-sequentially-compact space.

This file proves the statement in ZFC (`proved`) using
`AlteredContinuumCube.AlteredContinuumProduct`, the product of `AlteredContinuumCube` (obtained by
declaring the `Σ`-product closed in `[0, 1]^I`) with the pseudo-arc `PseudoArcConstruction.Space`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5312

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5312** holds in ZFC: `AlteredContinuumCube.AlteredContinuumProduct` is Hausdorff,
not regular, connected, not path connected, separable, countably compact, and not sequentially
compact. -/
theorem proved :
    OtherPropertiesRowMUA7x198T2AndNotRegularAndConnectedAndNotPathConnectedAH025303 :=
  ⟨AlteredContinuumCube.AlteredContinuumProduct, inferInstance,
    AlteredContinuumCube.preconnectedSpace_product,
    AlteredContinuumCube.countablyCompactSpace_product,
    AlteredContinuumCube.not_pathPreconnectedSpace_product,
    AlteredContinuumCube.not_regularSpace_product,
    AlteredContinuumCube.separableSpace_product,
    AlteredContinuumCube.not_seqCompactSpace_product,
    (by have _ := AlteredContinuumCube.t25Space_product; infer_instance)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5312

end
end _Consolidated_032

-- Source: TbeOp5346.lean
section _Consolidated_033

/-!
# TBE-OP-5346: Urysohn, not T3.5, connected, not path conn., separable, cnt. comp., ¬seq. comp.

TBE-OP-5346 (`OtherPropertiesRowMUA7x233UrysohnAndNotCompletelyRegularAndConnectedAndNoH78013B`)
asks for a Urysohn (`T25Space`), non-completely-regular, connected, non-path-connected, separable,
countably compact, non-sequentially-compact space.

This file proves the statement in ZFC (`proved`) using
`AlteredContinuumCube.AlteredContinuumProduct`, the product of `AlteredContinuumCube` with the
pseudo-arc `PseudoArcConstruction.Space`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5346

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5346** holds in ZFC: `AlteredContinuumCube.AlteredContinuumProduct` is Urysohn,
not completely regular, connected, not path connected, separable, countably compact, and not
sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA7x233UrysohnAndNotCompletelyRegularAndConnectedAndNoH78013B :=
  ⟨AlteredContinuumCube.AlteredContinuumProduct, inferInstance,
    fun h ↦ AlteredContinuumCube.not_regularSpace_product (by have _ := h; infer_instance),
    AlteredContinuumCube.preconnectedSpace_product,
    AlteredContinuumCube.countablyCompactSpace_product,
    AlteredContinuumCube.not_pathPreconnectedSpace_product,
    AlteredContinuumCube.separableSpace_product,
    AlteredContinuumCube.not_seqCompactSpace_product,
    AlteredContinuumCube.t25Space_product⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5346

end
end _Consolidated_033

-- Source: TbeOp4824.lean
section _Consolidated_034

/-!
# A perfectly normal, non-separable Lindelöf space

Problem TBE-OP-4824 asks for a perfectly normal space that is Lindelöf but not separable. Such a
space exists in ZFC: Moore's L-space, a regular hereditarily Lindelöf non-separable topology on
the countable ordinals. Its points are the countable ordinals `β`, carried into a power of the
circle by `α ↦ (osc α β + 1) • z α` (for `α < β`), where `z` is a `ℤ`-independent family in the
circle and `osc` is Moore's oscillation of a coherent sequence of finite-to-one functions along
the lower trace of walks. Moore's oscillation theorem and Kronecker's theorem make the subspace
hereditarily Lindelöf; regular hereditarily Lindelöf spaces are perfectly normal. See the files
in `TopologyByExample.OpenProblems.Solutions.MooreLSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4824

open TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- **TBE-OP-4824** holds: Moore's L-space is perfectly normal, Lindelöf and not separable. -/
theorem proved :
    TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier04T6AndNotSeparableAndLindelof :=
  have ⟨z, hz⟩ := exists_linearIndependent_omegaOne
  exists_perfectlyNormalSpace_not_separableSpace_lindelofSpace_of z _ hz
    (oscHypothesis_of _ _ coherentFTO_coherentSeq lowerTraceAxioms) uniformKronecker

end TopologyByExample.OpenProblems.Solutions.TbeOp4824

end
end _Consolidated_034

-- Source: PerfectNormal/Faithfulness.lean
section _Consolidated_035

/-!
# Ambient faithfulness of the three perfect normality sentences

Encode the points by distinct sets and iterate the image construction for subsets and
families of subsets. Conversely every ZF set is the image of a small type. In the ambient
universe the coded topology and each covering and separation property correspond to
their usual counterparts on this type.

The final construction allows the two witnesses to belong to different positive
models. In fact, `contrasting_models` in the companion module `Nonseparable` gives
one model containing both witnesses and another excluding both.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing FrontierMined

/-! ## Coding arbitrary spaces in the ambient universe -/

open Set TopologicalSpace
open scoped Cardinal

variable {α : Type} (e : α ↪ ZFSet.{0})

/-- The image of a subset under the point coding. Iteration encodes families of sets. -/
def code : Set α ↪ ZFSet.{0} where
  toFun S := ZFSet.range fun a : S ↦ e a
  inj' := by
    intro S T h
    have aux (R : Set α) (a : α) : e a ∈ ZFSet.range (fun b : R ↦ e b) ↔ a ∈ R := by
      simp [ZFSet.mem_range]
    dsimp only at h
    exact Set.ext fun a ↦ (aux S a).symm.trans (h.symm ▸ aux T a)

theorem mem_code (S : Set α) (a : α) : e a ∈ code e S ↔ a ∈ S := by
  change e a ∈ ZFSet.range (fun b : S ↦ e b) ↔ _
  simp [ZFSet.mem_range]

theorem of_mem_code {S : Set α} {p : ZFSet.{0}} (hp : p ∈ code e S) :
    ∃ a ∈ S, e a = p := by
  obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hp
  exact ⟨a, a.property, rfl⟩

theorem forall_code (S : Set α) (P : ZFSet.{0} → Prop) :
    (∀ p ∈ code e S, P p) ↔ ∀ a ∈ S, P (e a) := by
  refine ⟨fun h a ha ↦ h _ ((mem_code e S a).mpr ha), fun h p hp ↦ ?_⟩
  obtain ⟨a, ha, rfl⟩ := of_mem_code e hp
  exact h a ha

theorem exists_code (S : Set α) (P : ZFSet.{0} → Prop) :
    (∃ p ∈ code e S, P p) ↔ ∃ a ∈ S, P (e a) := by
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨a, ha, rfl⟩ := of_mem_code e hp
    exact ⟨a, ha, h⟩
  · rintro ⟨a, ha, h⟩
    exact ⟨_, (mem_code e S a).mpr ha, h⟩

theorem code_subset (S T : Set α) : code e S ⊆ code e T ↔ S ⊆ T := by
  change (∀ p ∈ code e S, p ∈ code e T) ↔ _
  simp only [forall_code, mem_code, Set.subset_def]

theorem decode {S : Set α} {Y : ZFSet.{0}} (h : Y ⊆ code e S) :
    ∃ R ⊆ S, code e R = Y := by
  refine ⟨{a | e a ∈ Y}, fun a ha ↦ (mem_code e S a).mp (h ha), ZFSet.ext fun p ↦ ?_⟩
  constructor
  · intro hp
    obtain ⟨a, ha, rfl⟩ := of_mem_code e hp
    exact ha
  · intro hp
    obtain ⟨a, _, rfl⟩ := of_mem_code e (h hp)
    exact (mem_code e _ a).mpr hp

theorem forall_subcode (S : Set α) (P : ZFSet.{0} → Prop) :
    (∀ p, p ⊆ code e S → P p) ↔ ∀ R ⊆ S, P (code e R) := by
  refine ⟨fun h R hr ↦ h _ ((code_subset e _ _).mpr hr), fun h p hp ↦ ?_⟩
  obtain ⟨R, hr, rfl⟩ := decode e hp
  exact h R hr

theorem exists_subcode (S : Set α) (P : ZFSet.{0} → Prop) :
    (∃ p, p ⊆ code e S ∧ P p) ↔ ∃ R ⊆ S, P (code e R) := by
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨R, hr, rfl⟩ := decode e hp
    exact ⟨R, hr, h⟩
  · rintro ⟨R, hr, h⟩
    exact ⟨_, (code_subset e _ _).mpr hr, h⟩

theorem card_code (S : Set α) : ZFSet.card (code e S) = #S := by
  have h := Cardinal.mk_range_eq_of_injective (f := fun a : S ↦ e a)
    (e.injective.comp Subtype.val_injective)
  rw [← ZFSet.coe_range] at h
  change Cardinal.lift.{0, 1} #(code e S) = Cardinal.lift.{1, 0} #S at h
  rw [ZFSet.cardinalMk_coe_sort, Cardinal.lift_lift] at h
  exact Cardinal.lift_inj.mp h

theorem countable_code (S : Set α) : IsCountableIn Set.univ (code e S) ↔ S.Countable := by
  rw [isCountableIn_univ_iff, card_code, Cardinal.mk_le_aleph0_iff, countable_coe_iff]

theorem finite_code (S : Set α) :
    (∃ n ∈ ZFSet.omega, HasInjectionIn Set.univ (code e S) n) ↔ S.Finite := by
  rw [← finite_coe_iff, ← Cardinal.lt_aleph0_iff_finite]
  have aux (n : ℕ) : ZFSet.card (zfNat.{0} n) = n := by
    rw [zfNat_eq_toZFSet, Ordinal.card_toZFSet]
    simp
  constructor
  · rintro ⟨n, hn, h⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    rw [hasInjectionIn_univ_iff, card_code, aux] at h
    exact lt_of_le_of_lt h Cardinal.natCast_lt_aleph0
  · intro h
    obtain ⟨m, hm⟩ := Cardinal.lt_aleph0.mp h
    exact ⟨zfNat m, zfNat_mem_omega m, by rw [hasInjectionIn_univ_iff, card_code, aux, hm]⟩

/-- Every small Lean type can be represented by ZF sets using a well-order. -/
def points (α : Type) : α ↪ ZFSet.{0} :=
  ⟨fun a ↦ (Ordinal.typein WellOrderingRel a).toZFSet,
    Ordinal.toZFSet_injective.comp (Ordinal.typein_injective WellOrderingRel)⟩

/-- Conversely every ZF set is the image of a small Lean type. -/
theorem uncode (X : ZFSet.{0}) :
    ∃ (β : Type) (f : β ↪ ZFSet.{0}), code f Set.univ = X := by
  let u := (equivShrink X).symm
  let f : Shrink X ↪ ZFSet.{0} := ⟨fun a ↦ (u a).val, Subtype.val_injective.comp u.injective⟩
  refine ⟨_, f, ZFSet.ext fun p ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · obtain ⟨a, _, rfl⟩ := of_mem_code f h
    exact (u a).property
  · obtain ⟨a, ha⟩ := u.surjective ⟨p, h⟩
    have : f a = p := congrArg Subtype.val ha
    exact this ▸ (mem_code f Set.univ a).mpr (Set.mem_univ _)

/-- Families satisfying the coded axioms are precisely topologies. -/
theorem topology_code (O : Set (Set α)) :
    IsTopologyIn Set.univ (code e Set.univ) (code (code e) O) ↔
      ∃ t : TopologicalSpace α, O = {U | t.IsOpen U} := by
  simp only [IsTopologyIn, forall_code, exists_code, mem_code, code_subset, subset_univ,
    mem_univ, forall_const, forall_subcode]
  constructor
  · rintro ⟨hu, _, hi, hs⟩
    refine ⟨⟨(· ∈ O), hu, ?_, ?_⟩, rfl⟩
    · intro U V hU hV
      obtain ⟨W, hW, he⟩ := hi V hV U hU
      exact (show W = U ∩ V from Set.ext he) ▸ hW
    · intro S hS
      obtain ⟨W, hW, he⟩ := hs S hS
      exact (show W = ⋃₀ S from Set.ext he) ▸ hW
  · rintro ⟨t, rfl⟩
    exact ⟨t.isOpen_univ, fun _ _ ↦ trivial,
      fun U hU V hV ↦ ⟨V ∩ U, t.isOpen_inter _ _ hV hU, fun _ ↦ Iff.rfl⟩,
      fun S hS ↦ ⟨⋃₀ S, t.isOpen_sUnion S hS, fun _ ↦ Iff.rfl⟩⟩

variable [t : TopologicalSpace α]

/-- The ZF set of all open sets for a given point coding. -/
def opensCode : ZFSet.{0} := code (code e) {U | IsOpen U}

theorem separable_code :
    SeparableIn Set.univ (code e Set.univ) (opensCode e) ↔ SeparableSpace α := by
  simp only [SeparableIn, opensCode, mem_univ, true_and, exists_subcode, subset_univ,
    countable_code, forall_code, exists_code, mem_code, mem_ofPred_eq]
  constructor
  · rintro ⟨D, hd, h⟩
    refine ⟨D, hd, dense_iff_inter_open.mpr fun U hu ⟨x, hx⟩ ↦ ?_⟩
    obtain ⟨y, hy, hyu⟩ := h U hu ⟨x, hx, trivial⟩
    exact ⟨y, hyu, hy⟩
  · rintro ⟨D, hd, h⟩
    refine ⟨D, hd, fun U hu ⟨x, hx, _⟩ ↦ ?_⟩
    obtain ⟨y, hyu, hy⟩ := dense_iff_inter_open.mp h U hu ⟨x, hx⟩
    exact ⟨y, hy, hyu⟩

theorem gdelta_code :
    ClosedGdeltaIn Set.univ (code e Set.univ) (opensCode e) ↔
      ∀ S : Set α, IsClosed S → IsGδ S := by
  simp only [ClosedGdeltaIn, opensCode, mem_univ, true_and, exists_subcode,
    countable_code, forall_code, mem_code, mem_ofPred_eq, forall_const]
  constructor
  · intro h S hs
    obtain ⟨F, hf, hc, he⟩ := h Sᶜ hs.isOpen_compl
    refine ⟨F, fun _ hu ↦ hf hu, hc, ?_⟩
    ext p
    simpa only [mem_compl_iff, not_not, mem_sInter] using he p
  · intro h U hu
    obtain ⟨F, hf, hc, he⟩ := h Uᶜ hu.isClosed_compl
    refine ⟨F, fun _ hv ↦ hf _ hv, hc, fun p ↦ ?_⟩
    change p ∈ Uᶜ ↔ _
    rw [he, mem_sInter]

theorem normal_code : NormalIn (code e Set.univ) (opensCode e) ↔ NormalSpace α := by
  simp only [NormalIn, opensCode, mem_univ, forall_const, forall_code, exists_code,
    mem_code, mem_ofPred_eq]
  constructor
  · intro h
    refine ⟨fun S T hs ht hd ↦ ?_⟩
    obtain ⟨A, ha, B, hb, hA, hB, hd'⟩ :=
      h Tᶜ ht.isOpen_compl Sᶜ hs.isOpen_compl (fun p ↦ or_iff_not_imp_left.mpr
        fun hp ↦ Set.disjoint_left.mp hd (not_not.mp hp))
    exact ⟨A, B, ha, hb, fun p hp ↦ (hA p).resolve_left (fun hn ↦ hn hp),
      fun p hp ↦ (hB p).resolve_left (fun hn ↦ hn hp),
      Set.disjoint_left.mpr fun p hp hq ↦ hd' p ⟨hq, hp⟩⟩
  · intro h U hu V hv hc
    obtain ⟨A, B, ha, hb, hA, hB, hd⟩ :=
      NormalSpace.normal Vᶜ Uᶜ hv.isClosed_compl hu.isClosed_compl
        (Set.disjoint_left.mpr fun p hp hq ↦ (hc p).elim hp hq)
    exact ⟨A, ha, B, hb, fun _ ↦ or_iff_not_imp_left.mpr fun hp ↦ hA hp,
      fun _ ↦ or_iff_not_imp_left.mpr fun hp ↦ hB hp, fun _ ⟨hp, hq⟩ ↦
        Set.disjoint_left.mp hd hq hp⟩

omit t in
theorem covers_code (F : Set (Set α)) :
    Covers (code e Set.univ) (code (code e) F) ↔ Set.univ ⊆ ⋃ U ∈ F, U := by
  simp only [Covers, forall_code, exists_code, mem_code, Set.subset_def, mem_iUnion₂, exists_prop]

omit t in
theorem subcover_code (F : Set (Set α)) :
    FiniteSubcoverIn Set.univ (code e Set.univ) (code (code e) F) ↔
      ∃ G ⊆ F, G.Finite ∧ Set.univ ⊆ ⋃ U ∈ G, U := by
  simp only [FiniteSubcoverIn, mem_univ, true_and, exists_subcode, finite_code, covers_code]
  exact exists_congr fun _ ↦ and_congr_right fun _ ↦ and_comm

omit t in
/-- Pass from an unindexed subfamily to a finite set of indices of the original cover. -/
theorem finite_indices {ι : Type} {U : ι → Set α}
    (h : ∃ G ⊆ Set.range U, G.Finite ∧ Set.univ ⊆ ⋃ V ∈ G, V) :
    ∃ I : Finset ι, Set.univ ⊆ ⋃ i ∈ I, U i := by
  obtain ⟨G, hg, hfin, hc⟩ := h
  choose f hf using fun V : G ↦ hg V.property
  have : Finite G := hfin
  obtain ⟨I, hI⟩ := (Set.finite_range f).exists_finset_coe
  refine ⟨I, fun p hp ↦ ?_⟩
  obtain ⟨V, hv, hx⟩ := mem_iUnion₂.mp (hc hp)
  have hi : f ⟨V, hv⟩ ∈ (I : Set ι) := hI.symm ▸ Set.mem_range_self _
  exact mem_iUnion₂.mpr ⟨f ⟨V, hv⟩, hi, by rw [hf]; exact hx⟩

theorem compact_code :
    CompactIn Set.univ (code e Set.univ) (opensCode e) false ↔ CompactSpace α := by
  simp only [CompactIn, opensCode, mem_univ, forall_const, and_imp, forall_subcode, covers_code,
    subcover_code, Bool.false_eq_true, ite_false, ← isCompact_univ_iff]
  constructor
  · intro h
    apply isCompact_of_finite_subcover
    intro ι U hu hc
    apply finite_indices
    refine h (Set.range U) ?_ (by simpa using hc)
    rintro _ ⟨i, rfl⟩
    exact hu i
  · intro h F hf hc
    exact h.elim_finite_subcover_image (c := id) (fun _ hv ↦ hf hv) hc

theorem countablyCompact_code :
    CompactIn Set.univ (code e Set.univ) (opensCode e) true ↔ CountablyCompactSpace α := by
  simp only [CompactIn, opensCode, mem_univ, forall_const, and_imp, forall_subcode, covers_code,
    countable_code, subcover_code, ite_true, ← isCountablyCompact_univ_iff]
  constructor
  · intro h
    apply isCountablyCompact_iff_countable_open_cover.mpr
    intro U hu hc
    apply finite_indices
    refine h (Set.range U) ?_ (by simpa using hc) (Set.countable_range _)
    rintro _ ⟨i, rfl⟩
    exact hu i
  · intro h F hf hc hcount
    exact h.elim_finite_subcover_image (U := id) hcount (fun _ hv ↦ hf hv) hc

theorem base_code :
    BaseIn Set.univ (code e Set.univ) (opensCode e) ↔
      PerfectlyNormalSpace α ∧ CountablyCompactSpace α := by
  have hT : IsTopologyIn Set.univ (code e Set.univ) (opensCode e) :=
    (topology_code e _).mpr ⟨t, rfl⟩
  rw [BaseIn, normal_code, gdelta_code, countablyCompact_code]
  exact ⟨fun ⟨_, hn, hg, hc⟩ ↦ ⟨{ toNormalSpace := hn, closed_gdelta := fun {_} ↦ hg _ }, hc⟩,
    fun ⟨hp, hc⟩ ↦ ⟨hT, hp.toNormalSpace, fun _ h ↦ hp.closed_gdelta h, hc⟩⟩

/-- Decode a set and its family of opens into a small topological space. -/
theorem decode_space {X T : ZFSet.{0}} (h : IsTopologyIn Set.univ X T) :
    ∃ (β : Type) (_ : TopologicalSpace β) (f : β ↪ ZFSet.{0}),
      code f Set.univ = X ∧ opensCode f = T := by
  obtain ⟨β, f, rfl⟩ := uncode X
  have hT : T ⊆ code (code f) Set.univ := by
    intro U hu
    obtain ⟨S, _, rfl⟩ := decode f (h.2.1 U hu)
    exact (mem_code _ _ _).mpr (mem_univ _)
  obtain ⟨O, _, rfl⟩ := decode (code f) hT
  obtain ⟨t, rfl⟩ := (topology_code f O).mp h
  exact ⟨β, t, f, rfl, rfl⟩

/-- Ambient faithfulness for the noncompactness problem. -/
theorem faithful4864 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  rw [satisfies4864]
  constructor
  · rintro ⟨X, _, T, _, hb, hn⟩
    obtain ⟨β, s, f, rfl, rfl⟩ := decode_space hb.1
    obtain ⟨hp, hc⟩ := (base_code f).mp hb
    exact ⟨β, s, hp, fun h ↦ hn ((compact_code f).mpr h), hc⟩
  · rintro ⟨β, s, hp, hn, hc⟩
    let f := points β
    exact ⟨_, mem_univ _, _, mem_univ _, (base_code f).mpr ⟨hp, hc⟩,
      fun h ↦ hn ((compact_code f).mp h)⟩

/-- Ambient faithfulness for compact nonseparable spaces. -/
theorem faithful4829 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4829 ↔
      OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  rw [satisfies4829]
  constructor
  · rintro ⟨X, _, T, _, hb, hk, hn⟩
    obtain ⟨β, s, f, rfl, rfl⟩ := decode_space hb.1
    exact ⟨β, s, ((base_code f).mp hb).1, fun h ↦ hn ((separable_code f).mpr h),
      (compact_code f).mp hk⟩
  · rintro ⟨β, s, hp, hn, hk⟩
    let f := points β
    exact ⟨_, mem_univ _, _, mem_univ _, (base_code f).mpr ⟨hp, inferInstance⟩,
      (compact_code f).mpr hk, fun h ↦ hn ((separable_code f).mp h)⟩

/-- Ambient faithfulness for countably compact nonseparable spaces. -/
theorem faithful4827 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4827 ↔
      OtherPropsFrontier18T6AndNotSeparableAndCountCompact := by
  rw [satisfies4827]
  constructor
  · rintro ⟨X, _, T, _, hb, hn⟩
    obtain ⟨β, s, f, rfl, rfl⟩ := decode_space hb.1
    obtain ⟨hp, hc⟩ := (base_code f).mp hb
    exact ⟨β, s, hp, fun h ↦ hn ((separable_code f).mpr h), hc⟩
  · rintro ⟨β, s, hp, hn, hc⟩
    let f := points β
    exact ⟨_, mem_univ _, _, mem_univ _, (base_code f).mpr ⟨hp, hc⟩,
      fun h ↦ hn ((separable_code f).mp h)⟩

/-- Two positive models and a joint negative model suffice for all three certificates. -/
def certificates
    (pa : ∃ N : CTM.{0}, Satisfies N.carrier sentence4864)
    (pb : ∃ N : CTM.{0}, Satisfies N.carrier sentence4829)
    (n : ∃ N : CTM.{0}, ¬ Satisfies N.carrier sentence4864 ∧ ¬ Satisfies N.carrier sentence4829) :
    IndependentOfZFC OtherPropsFrontier10T6AndNotCompactAndCountCompact ×
    IndependentOfZFC OtherPropsFrontier23T6AndNotSeparableAndCompact ×
    IndependentOfZFC OtherPropsFrontier18T6AndNotSeparableAndCountCompact :=
  (⟨⟨sentence4864, closed4864, faithful4864, pa⟩, by obtain ⟨N, h, _⟩ := n; exact ⟨N, h⟩⟩,
   ⟨⟨sentence4829, closed4829, faithful4829, pb⟩, by obtain ⟨N, _, h⟩ := n; exact ⟨N, h⟩⟩,
   ⟨⟨sentence4827, closed4827, faithful4827, by obtain ⟨N, h⟩ := pb; exact ⟨N, positive h⟩⟩,
     by
       obtain ⟨N, ha, hb⟩ := n
       exact ⟨N, fun h ↦ (cases4827 h).elim hb ha⟩⟩)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_035

-- Source: TbeOp4834.lean
section _Consolidated_036

/-!
# A countably compact regular space that is not completely regular

Problem TBE-OP-4834 asks for a regular space that is countably compact but not completely
regular.

The corkscrew built from deleted ordinal squares `[0, ω₁]² \ {(ω₁, ω₁)}`, glued alternately along
their top and right edges and completed by two ideal ends, is regular and `T₁`, not completely
regular (every continuous real function takes the same value at the two ends), and sequentially
compact (problem TBE-OP-4869), hence countably compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4834

open RegularNotCompletelyRegular.SquareCorkscrew

/-- There is a regular, countably compact space that is not completely regular. -/
theorem proved :
    OpenProblems.FrontierMined.OtherPropsFrontier05RegularAndNotT35AndCountCompact :=
  ⟨Corkscrew, inferInstance, regularSpace, not_completelyRegularSpace,
    let _ := seqCompactSpace; inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4834

end
end _Consolidated_036

-- Source: TbeOp4868.lean
section _Consolidated_037

/-!
# A first countable regular space that is not completely regular

Problem TBE-OP-4868 asks for a regular space that is first countable but not completely regular.

The deleted rational Bernstein–Niemytzki corkscrew is such a space. It is built from the subspace
of the Niemytzki plane consisting of the whole `x`-axis and the points of the open upper
half-plane with rational coordinates: copies indexed by the integers are glued alternately along
a Bernstein set of the axis and along its complement, and an ideal end point is added at the top.
It is regular and `T₂` but not completely regular. It is first countable: the Niemytzki plane is
first countable, so is the integer-indexed sum with its two ideal ends (the ends have the
neighbourhood bases of tails), and the gluing map is closed with finite fibres, so it preserves
first countability; removing the lower end leaves an open subspace. The same space is also
separable (problem TBE-OP-4861).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4868

open TopologyByExample.S2MillerRefinements

/-- The deleted rational Bernstein–Niemytzki corkscrew is first countable. -/
theorem firstCountableTopology : FirstCountableTopology DeletedRatNiemytzkiCorkscrew :=
  inferInstance

/-- The deleted rational Bernstein–Niemytzki corkscrew is Hausdorff. -/
theorem t2Space : T2Space DeletedRatNiemytzkiCorkscrew := inferInstance

/-- There is a regular, first countable space that is not completely regular. -/
theorem proved :
    TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier15RegularAndNotT35AndC1 :=
  ⟨DeletedRatNiemytzkiCorkscrew, inferInstance, inferInstance,
    DeletedRatNiemytzkiCorkscrew.not_completelyRegularSpace, firstCountableTopology⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4868

end
end _Consolidated_037

-- Source: TbeOp4869.lean
section _Consolidated_038

/-!
# A sequentially compact regular space that is not completely regular

Problem TBE-OP-4869 asks for a regular space that is sequentially compact but not completely
regular.

Take the deleted ordinal square `[0, ω₁]² \ {(ω₁, ω₁)}`, glue copies of it indexed by the integers
alternately along their top edges `[0, ω₁) × {ω₁}` and their right edges `{ω₁} × [0, ω₁)`, and add
two ideal ends whose neighbourhoods contain all levels beyond some index (a variant of the
Tychonoff corkscrew). The result is regular and `T₁`. It is sequentially compact: the deleted
square is, since a sequence of countable ordinals cannot converge to `ω₁`, and a sequence of the
corkscrew either meets one level infinitely often or has a subsequence running off to an end.
It is not completely regular: a continuous real function on the deleted square is eventually
constant on both edges with the same value, so along the gluing every continuous real function on
the corkscrew takes the same value at the two ends, and the upper end cannot be separated from
the lower one.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4869

open RegularNotCompletelyRegular.SquareCorkscrew

/-- There is a regular, sequentially compact space that is not completely regular. -/
theorem proved :
    OpenProblems.FrontierMined.OtherPropsFrontier16RegularAndNotT35AndSeqCompact :=
  ⟨Corkscrew, inferInstance, regularSpace, not_completelyRegularSpace, seqCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4869

end
end _Consolidated_038

-- Source: TbeOp5154.lean
section _Consolidated_039

/-!
# TBE-OP-5154: a regular countably compact space, not completely regular or totally separated

We prove that some space is regular and countably compact but neither completely regular nor totally
separated. The witness is the sequentially compact Tychonoff corkscrew
(`SeqCompactTychonoffCorkscrew`), which the library shows is regular, sequentially compact (hence
countably compact) and not completely regular. Every continuous real function on it takes the same
value at its two ends; a clopen set containing one end but not the other would give a continuous
function separating them, so the space is not totally separated. A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5154

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5154 holds: the sequentially compact Tychonoff corkscrew is regular and countably compact
but neither completely regular nor totally separated. -/
theorem proved :
    OtherPropertiesRowMUA4x005RegularAndNotCompletelyRegularAndNotTotallySepaHFBE8AF := by
  have := seqCompactTychonoffCorkscrew_seqCompact
  exact ⟨SeqCompactTychonoffCorkscrew, inferInstance,
    seqCompactTychonoffCorkscrew_not_completelyRegular, inferInstance,
    seqCompactTychonoffCorkscrew_regular, seqCompactTychonoffCorkscrew_not_totallySeparatedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5154

end
end _Consolidated_039

-- Source: TbeOp5156.lean
section _Consolidated_040

/-!
# TBE-OP-5156: a regular countably compact space, not completely regular or totally disconnected

We prove that some space is regular and countably compact but neither completely regular nor totally
disconnected. The witness is the product of the sequentially compact Tychonoff corkscrew with the
unit interval. Regularity and sequential compactness (hence countable compactness) pass to the
product; complete regularity of the product would pass back to the corkscrew, which is not
completely regular; and the unit interval is a connected nondegenerate factor, so the product is not
totally disconnected. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5156

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5156 holds: the product of the sequentially compact Tychonoff corkscrew with the unit
interval is regular and countably compact but neither completely regular nor totally
disconnected. -/
theorem proved :
    OtherPropertiesRowMUA4x008RegularAndNotCompletelyRegularAndNotTotallyDiscHC1AD5B := by
  have := seqCompactTychonoffCorkscrew_nonempty
  have := seqCompactTychonoffCorkscrew_seqCompact
  have := seqCompactTychonoffCorkscrew_regular
  refine ⟨SeqCompactTychonoffCorkscrew × unitInterval, inferInstance, fun h ↦ ?_, inferInstance,
    inferInstance, fun h ↦ ?_⟩
  · exact seqCompactTychonoffCorkscrew_not_completelyRegular
      (completelyRegularSpace_prod_iff.1 h).1
  · exact unitInterval_not_totallyDisconnectedSpace
      (totallyDisconnectedSpace_of_prod_right (X := SeqCompactTychonoffCorkscrew))

end TopologyByExample.OpenProblems.Solutions.TbeOp5156

end
end _Consolidated_040

-- Source: TbeOp5160.lean
section _Consolidated_041

/-!
# TBE-OP-5160: a Lindelöf, locally path connected $T_1$ space, not separable or sequentially compact

We prove that some $T_1$ space is Lindelöf and locally path connected but neither separable nor
sequentially compact. The witness is the product of the compact uncountable star
`CompactUncountableStar` (compact, Hausdorff, locally arc connected, and not separable since it
fails the countable chain condition) with `ℝ`. The product of a compact space and a Lindelöf space
is Lindelöf, local path connectedness and $T_1$ pass to the product, a dense countable set would
project to one in the star, and sequential compactness of the product would make its image `ℝ`
sequentially compact. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5160

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5160 holds: the product of the compact uncountable star with `ℝ` is a Lindelöf, locally
path connected $T_1$ space that is neither separable nor sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA5x013T1AndLocallyPathConnectedAndNotSeparableAndLindH0E7556 := by
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactUncountableStar.nonempty
  have := CompactUncountableStar.t2Space
  exact ⟨CompactUncountableStar × ℝ, inferInstance, inferInstance, inferInstance,
    fun h ↦ compactUncountableStar_not_separableSpace (separableSpace_of_prod_left (Y := ℝ)),
    not_seqCompactSpace_prod_real, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5160

end
end _Consolidated_041

-- Source: TbeOp5162.lean
section _Consolidated_042

/-!
# TBE-OP-5162: a Lindelöf, locally path connected $T_1$ space, not completely normal or separable

We prove that some $T_1$ space is Lindelöf and locally path connected but neither completely normal
nor separable. The witness is the product of the compact uncountable star `CompactUncountableStar`
(compact, Hausdorff, locally arc connected, and not separable since it fails the countable chain
condition) with the cofinite topology on `ℝ` (compact, $T_1$, locally path connected, and not
normal). The product of two compact spaces is compact, local path connectedness and $T_1$ pass to
the product, complete normality of the product would pass to its factor the cofinite line, and a
dense countable set would project to one in the star. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5162

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5162 holds: the product of the compact uncountable star with the cofinite topology on `ℝ`
is a Lindelöf, locally path connected $T_1$ space that is neither completely normal nor
separable. -/
theorem proved :
    OtherPropertiesRowMUA5x015T1AndNotCompletelyNormalAndLocallyPathConnectedHFA0ED8 := by
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactUncountableStar.nonempty
  have := CompactUncountableStar.t2Space
  have := CofiniteReal.locallyPathConnectedSpace
  exact ⟨CompactUncountableStar × CofiniteTopology ℝ, inferInstance, fun h ↦
    cofiniteReal_not_normalSpace
      (completelyNormalSpace_of_completelyNormalSpace_prod_right
        (X := CompactUncountableStar)).toNormalSpace,
    inferInstance, inferInstance, fun h ↦ compactUncountableStar_not_separableSpace
      (separableSpace_of_prod_left (Y := CofiniteTopology ℝ)), inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5162

end
end _Consolidated_042

-- Source: TbeOp5164.lean
section _Consolidated_043

/-!
# TBE-OP-5164: a Lindelöf perfectly normal space, not compact or separable

We prove that some space is Lindelöf and perfectly normal but neither compact nor separable. The
witness is the sum of Moore's ZFC L-space `MooreZfcLSpace` (hereditarily Lindelöf, perfectly normal,
not separable) with the discrete space `ℕ`. A finite sum of Lindelöf, respectively perfectly normal,
spaces is Lindelöf, respectively perfectly normal; separability and compactness of the sum would
pass to its summands, and `ℕ` is not compact. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5164

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5164 holds: the sum of Moore's ZFC L-space with `ℕ` is Lindelöf and perfectly normal but
neither compact nor separable. -/
theorem proved :
    OtherPropertiesRowMUA4x019PerfectlyNormalAndNotSeparableAndLindelofAndNotCompact := by
  have := mooreZfcLSpace_perfectlyNormal
  have := mooreZfcLSpace_hereditarilyLindelof
  refine ⟨MooreZfcLSpace ⊕ ℕ, inferInstance, fun h ↦ ?_,
    lindelofSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    perfectlyNormalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ mooreZfcLSpace_not_separable (TopologicalSpace.separableSpace_sum_iff.1 h).1⟩
  have := (compactSpace_sum_iff.1 h).2
  exact noncompact_univ ℕ isCompact_univ

end TopologyByExample.OpenProblems.Solutions.TbeOp5164

end
end _Consolidated_043

-- Source: TbeOp5166.lean
section _Consolidated_044

/-!
# TBE-OP-5166: a Lindelöf perfectly normal space, not separable or σ-compact

We prove that some space is Lindelöf and perfectly normal but neither separable nor σ-compact. The
witness is the sum of Moore's ZFC L-space `MooreZfcLSpace` (hereditarily Lindelöf, perfectly normal,
not separable) with the Sorgenfrey line (Lindelöf, perfectly normal, not σ-compact). A finite sum of
Lindelöf, respectively perfectly normal, spaces is Lindelöf, respectively perfectly normal;
separability and σ-compactness of the sum would pass to its summands. A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5166

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1
open scoped TopologyByExample.SorgenfreyLine

/-- TBE-OP-5166 holds: the sum of Moore's ZFC L-space with the Sorgenfrey line is Lindelöf and
perfectly normal but neither separable nor σ-compact. -/
theorem proved :
    OtherPropertiesRowMUA4x021PerfectlyNormalAndNotSeparableAndLindelofAndNotH8F5961 := by
  have := mooreZfcLSpace_perfectlyNormal
  have := mooreZfcLSpace_hereditarilyLindelof
  exact ⟨MooreZfcLSpace ⊕ ℝₗ, inferInstance,
    lindelofSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    perfectlyNormalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ mooreZfcLSpace_not_separable (TopologicalSpace.separableSpace_sum_iff.1 h).1,
    fun h ↦ SorgenfreyLine.not_sigmaCompactSpace (sigmaCompactSpace_sum_iff.1 h).2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5166

end
end _Consolidated_044

-- Source: TbeOp5168.lean
section _Consolidated_045

/-!
# TBE-OP-5168: a regular separable space, neither completely regular nor sequentially compact

We prove that some space is regular and separable but neither completely regular nor sequentially
compact. The witness is the product of the deleted rational Bernstein–Niemytzki corkscrew
`DeletedRatNiemytzkiCorkscrew`, which the library shows is regular, separable and not completely
regular, with `ℝ`. Regularity and separability pass to the product, complete regularity of the
product would pass back to the corkscrew, and sequential compactness of the product would make its
image `ℝ` sequentially compact, hence compact. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5168

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5168 holds: the product of the deleted rational Bernstein–Niemytzki corkscrew with `ℝ` is
regular and separable but neither completely regular nor sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA4x023RegularAndNotCompletelyRegularAndSeparableAndNoH6EB51E := by
  have := deletedRatNiemytzkiCorkscrew_nonempty
  exact ⟨DeletedRatNiemytzkiCorkscrew × ℝ, inferInstance, fun h ↦
    deletedRatNiemytzkiCorkscrew_not_completelyRegular (completelyRegularSpace_prod_iff.1 h).1,
    inferInstance, inferInstance, not_seqCompactSpace_prod_real⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5168

end
end _Consolidated_045

-- Source: TbeOp5169.lean
section _Consolidated_046

/-!
# TBE-OP-5169: a first countable regular space, neither completely regular nor totally separated

We prove that some space is first countable and regular but neither completely regular nor totally
separated. The witness is the product of the deleted rational Bernstein–Niemytzki corkscrew
`DeletedRatNiemytzkiCorkscrew`, which the library shows is first countable, regular and not
completely regular, with `ℝ`. First countability and regularity pass to the product, complete
regularity of the product would pass back to the corkscrew, and total separation of the product
would pass to its factor `ℝ`, which is connected. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5169

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5169 holds: the product of the deleted rational Bernstein–Niemytzki corkscrew with `ℝ` is
first countable and regular but neither completely regular nor totally separated. -/
theorem proved :
    OtherPropertiesRowMUA4x024RegularAndNotCompletelyRegularAndNotTotallySepaHD2C607 := by
  have := deletedRatNiemytzkiCorkscrew_nonempty
  have := deletedRatNiemytzkiCorkscrew_firstCountable
  refine ⟨DeletedRatNiemytzkiCorkscrew × ℝ, inferInstance, fun h ↦
    deletedRatNiemytzkiCorkscrew_not_completelyRegular (completelyRegularSpace_prod_iff.1 h).1,
    inferInstance, inferInstance, fun h ↦ real_not_totallyDisconnectedSpace ?_⟩
  have := totallySeparatedSpace_of_prod_right (X := DeletedRatNiemytzkiCorkscrew) (Y := ℝ)
  infer_instance

end TopologyByExample.OpenProblems.Solutions.TbeOp5169

end
end _Consolidated_046

-- Source: TbeOp5172.lean
section _Consolidated_047

/-!
# TBE-OP-5172: a Lindelöf, locally path connected regular space, not separable or $T_0$

We prove that some space is Lindelöf, locally path connected and regular but neither separable nor
$T_0$. The witness is the product of the compact uncountable star `CompactUncountableStar` (compact,
Hausdorff, locally arc connected, and not separable since it fails the countable chain condition)
with the two-point indiscrete space. The product is compact, local path connectedness and regularity
pass to the product, a dense countable set would project to one in the star, and the two points over
a point of the star are topologically indistinguishable. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5172

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5172 holds: the product of the compact uncountable star with the two-point indiscrete
space is Lindelöf, locally path connected and regular but neither separable nor $T_0$. -/
theorem proved :
    OtherPropertiesRowMUA5x028NotT0AndRegularAndLocallyPathConnectedAndNotSepH81D864 := by
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactUncountableStar.nonempty
  have := CompactUncountableStar.t2Space
  exact ⟨CompactUncountableStar × IndiscreteBool, inferInstance, inferInstance, inferInstance,
    inferInstance, fun h ↦ compactUncountableStar_not_separableSpace
      (separableSpace_of_prod_left (Y := IndiscreteBool)), not_t0Space_prod_indiscreteBool⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5172

end
end _Consolidated_047

-- Source: TbeOp5183.lean
section _Consolidated_048

/-!
# TBE-OP-5183: a first countable regular space, neither completely regular nor separable

We prove that some space is first countable and regular but neither completely regular nor
separable. The witness is the product of the deleted rational Bernstein–Niemytzki corkscrew
`DeletedRatNiemytzkiCorkscrew` (first countable, regular, not completely regular) with the
Alexandroff duplicate of the Cantor set (compact Hausdorff, first countable, and not separable since
it fails the countable chain condition). First countability and regularity pass to the product,
while complete regularity and separability of the product would pass to the factors. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5183

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5183 holds: the product of the deleted rational Bernstein–Niemytzki corkscrew with the
Alexandroff duplicate of the Cantor set is first countable and regular but neither completely
regular nor separable. -/
theorem proved :
    OtherPropertiesRowMUA4x043RegularAndNotCompletelyRegularAndFirstCountableHE41737 := by
  have := deletedRatNiemytzkiCorkscrew_nonempty
  have := deletedRatNiemytzkiCorkscrew_firstCountable
  have : Nonempty AlexandroffDuplicateCantor.Space := AlexandroffDuplicateCantor.nonempty
  exact ⟨DeletedRatNiemytzkiCorkscrew × AlexandroffDuplicateCantor.Space, inferInstance,
    fun h ↦ deletedRatNiemytzkiCorkscrew_not_completelyRegular
      (completelyRegularSpace_prod_iff.1 h).1, inferInstance, inferInstance,
    fun h ↦ alexandroffDuplicateCantor_not_separableSpace
      (separableSpace_of_prod_right (X := DeletedRatNiemytzkiCorkscrew))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5183

end
end _Consolidated_048

-- Source: TbeOp5184.lean
section _Consolidated_049

/-!
# TBE-OP-5184: a regular separable space, neither completely regular nor first countable

We prove that some space is regular and separable but neither completely regular nor first
countable. The witness is the product of the deleted rational Bernstein–Niemytzki corkscrew
`DeletedRatNiemytzkiCorkscrew` (regular, separable, not completely regular) with the sequential fan
(countable, zero-dimensional, not first countable). Regularity and separability pass to the product,
while complete regularity and first countability of the product would pass to the factors. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5184

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5184 holds: the product of the deleted rational Bernstein–Niemytzki corkscrew with the
sequential fan is regular and separable but neither completely regular nor first countable. -/
theorem proved :
    OtherPropertiesRowMUA4x044RegularAndNotCompletelyRegularAndNotFirstCountaH78AA18 := by
  have := deletedRatNiemytzkiCorkscrew_nonempty
  have : Nonempty SequentialFan := ⟨(none : Option (ℕ × ℕ))⟩
  exact ⟨DeletedRatNiemytzkiCorkscrew × SequentialFan, inferInstance,
    fun h ↦ deletedRatNiemytzkiCorkscrew_not_completelyRegular
      (completelyRegularSpace_prod_iff.1 h).1,
    fun h ↦ SequentialFan.not_firstCountableTopology
      (firstCountableTopology_of_prod_right (X := DeletedRatNiemytzkiCorkscrew)),
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5184

end
end _Consolidated_049

-- Source: TbeOp5185.lean
section _Consolidated_050

/-!
# TBE-OP-5185: a first countable, Lindelöf, zero-dimensional space that is not completely normal

We prove that some space is first countable, Lindelöf and zero-dimensional but not completely
normal. The witness is the product of the Alexandroff duplicate of the Cantor set (compact
Hausdorff, first countable, zero-dimensional, and not separable since it fails the countable chain
condition) with the Cantor space `ℕ → Bool`. The product is a compact, first countable,
zero-dimensional space. The duplicate is not perfectly normal (a Lindelöf perfectly normal space is
hereditarily Lindelöf and so has the countable chain condition), and the Cantor space has a
nontrivial convergent sequence, so by Katětov's theorem on completely normal products the product is
not completely normal. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5185

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5185 holds: the product of the Alexandroff duplicate of the Cantor set with the Cantor
space is first countable, Lindelöf and zero-dimensional but not completely normal. -/
theorem proved :
    OtherPropertiesRowMUA4x046NotCompletelyNormalAndZeroDimensionalAndFirstCoH458E46 := by
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  exact ⟨AlexandroffDuplicateCantor.Space × (ℕ → Bool), inferInstance,
    not_completelyNormalSpace_prod alexandroffDuplicateCantor_not_perfectlyNormalSpace
      tendsto_indicator_singleton indicator_singleton_ne,
    inferInstance, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5185

end
end _Consolidated_050

-- Source: TbeOp5187.lean
section _Consolidated_051

/-!
# TBE-OP-5187: a first countable, Lindelöf, totally disconnected space, not compact or separable

We prove that some totally disconnected space is first countable and Lindelöf but neither compact
nor separable. The witness is the product of the Alexandroff duplicate of the Cantor set (compact
Hausdorff, first countable, zero-dimensional, and not separable since it fails the countable chain
condition) with the discrete space `ℕ`. The product of a compact space and a Lindelöf space is
Lindelöf; first countability and total disconnectedness pass to the product; a dense countable set
would project to one in the duplicate; and compactness of the product would make its image `ℕ`
compact. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5187

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5187 holds: the product of the Alexandroff duplicate of the Cantor set with `ℕ` is first
countable, Lindelöf and totally disconnected but neither compact nor separable. -/
theorem proved :
    OtherPropertiesRowMUA5x048TotallyDisconnectedAndFirstCountableAndNotSeparH0EDA18 := by
  have : Nonempty AlexandroffDuplicateCantor.Space := AlexandroffDuplicateCantor.nonempty
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  exact ⟨AlexandroffDuplicateCantor.Space × ℕ, inferInstance,
    not_compactSpace_prod (fun h ↦ noncompact_univ ℕ h.isCompact_univ), inferInstance,
    inferInstance, fun h ↦ alexandroffDuplicateCantor_not_separableSpace
      (separableSpace_of_prod_left (Y := ℕ)), inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5187

end
end _Consolidated_051

-- Source: TbeOp5197.lean
section _Consolidated_052

/-!
# TBE-OP-5197: a Lindelöf, locally path connected Hausdorff space, not compact or separable

We prove that some Hausdorff space is Lindelöf and locally path connected but neither compact nor
separable. The witness is the product of the compact uncountable star `CompactUncountableStar`
(compact, Hausdorff, locally arc connected, and not separable since it fails the countable chain
condition) with `ℝ`. The product of a compact space and a Lindelöf space is Lindelöf, local path
connectedness and the Hausdorff property pass to the product, a dense countable set would project to
one in the star, and compactness of the product would make its image `ℝ` compact. A short argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5197

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5197 holds: the product of the compact uncountable star with `ℝ` is a Lindelöf, locally
path connected Hausdorff space that is neither compact nor separable. -/
theorem proved :
    OtherPropertiesRowMUA5x060T2AndLocallyPathConnectedAndNotSeparableAndLindH3282F1 := by
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactUncountableStar.nonempty
  have := CompactUncountableStar.t2Space
  exact ⟨CompactUncountableStar × ℝ, inferInstance,
    not_compactSpace_prod (fun h ↦ noncompact_univ ℝ h.isCompact_univ), inferInstance,
    inferInstance,
    fun h ↦ compactUncountableStar_not_separableSpace (separableSpace_of_prod_left (Y := ℝ)),
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5197

end
end _Consolidated_052

-- Source: TbeOp5198.lean
section _Consolidated_053

/-!
# TBE-OP-5198: a first countable, σ-compact, zero-dimensional space that is not completely normal

We prove that some space is first countable, σ-compact and zero-dimensional but not completely
normal. The witness is the product of the Alexandroff duplicate of the Cantor set (compact
Hausdorff, first countable, zero-dimensional, and not separable since it fails the countable chain
condition) with the Cantor space `ℕ → Bool`. The product is a compact, first countable,
zero-dimensional space. The duplicate is not perfectly normal (a Lindelöf perfectly normal space is
hereditarily Lindelöf and so has the countable chain condition), and the Cantor space has a
nontrivial convergent sequence, so by Katětov's theorem on completely normal products the product is
not completely normal. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5198

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5198 holds: the product of the Alexandroff duplicate of the Cantor set with the Cantor
space is first countable, σ-compact and zero-dimensional but not completely normal. -/
theorem proved :
    OtherPropertiesRowMUA4x061NotCompletelyNormalAndZeroDimensionalAndFirstCoH34F989 := by
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  exact ⟨AlexandroffDuplicateCantor.Space × (ℕ → Bool), inferInstance,
    not_completelyNormalSpace_prod alexandroffDuplicateCantor_not_perfectlyNormalSpace
      tendsto_indicator_singleton indicator_singleton_ne,
    inferInstance, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5198

end
end _Consolidated_053

-- Source: TbeOp5211.lean
section _Consolidated_054

/-!
# TBE-OP-5211: a σ-compact, locally path connected $T_1$ space, not completely normal or separable

We prove that some $T_1$ space is σ-compact and locally path connected but neither completely normal
nor separable. The witness is the product of the compact uncountable star `CompactUncountableStar`
(compact, Hausdorff, locally arc connected, and not separable since it fails the countable chain
condition) with the cofinite topology on `ℝ` (compact, $T_1$, locally path connected, and not
normal). The product of two compact spaces is compact, local path connectedness and $T_1$ pass to
the product, complete normality of the product would pass to its factor the cofinite line, and a
dense countable set would project to one in the star. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5211

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5211 holds: the product of the compact uncountable star with the cofinite topology on `ℝ`
is a σ-compact, locally path connected $T_1$ space that is neither completely normal nor
separable. -/
theorem proved :
    OtherPropertiesRowMUA5x078T1AndNotCompletelyNormalAndLocallyPathConnectedH6B5BEB := by
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactUncountableStar.nonempty
  have := CompactUncountableStar.t2Space
  have := CofiniteReal.locallyPathConnectedSpace
  exact ⟨CompactUncountableStar × CofiniteTopology ℝ, inferInstance, fun h ↦
    cofiniteReal_not_normalSpace
      (completelyNormalSpace_of_completelyNormalSpace_prod_right
        (X := CompactUncountableStar)).toNormalSpace,
    inferInstance, fun h ↦ compactUncountableStar_not_separableSpace
      (separableSpace_of_prod_left (Y := CofiniteTopology ℝ)), inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5211

end
end _Consolidated_054

-- Source: TbeOp5229.lean
section _Consolidated_055

/-!
# TBE-OP-5229: a first countable, Lindelöf, zero-dimensional space, not perfectly normal or $T_0$

We prove that some space is first countable, Lindelöf and zero-dimensional but neither perfectly
normal nor $T_0$. The witness is the product of the Alexandroff duplicate of the Cantor set (compact
Hausdorff, first countable, zero-dimensional, and not separable since it fails the countable chain
condition) with the two-point indiscrete space. The product is compact, first countable and
zero-dimensional; the duplicate is not perfectly normal (a Lindelöf perfectly normal space is
hereditarily Lindelöf and so has the countable chain condition), and perfect normality of the
product would pass to it; the two points over a point of the duplicate are topologically
indistinguishable. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5229

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5229 holds: the product of the Alexandroff duplicate of the Cantor set with the two-point
indiscrete space is first countable, Lindelöf and zero-dimensional but neither perfectly normal
nor $T_0$. -/
theorem proved :
    OtherPropertiesRowMUA5x101NotT0AndNotPerfectlyNormalAndZeroDimensionalAndH03935B := by
  have : Nonempty AlexandroffDuplicateCantor.Space := AlexandroffDuplicateCantor.nonempty
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  exact ⟨AlexandroffDuplicateCantor.Space × IndiscreteBool, inferInstance, inferInstance,
    inferInstance, fun h ↦ alexandroffDuplicateCantor_not_perfectlyNormalSpace
      (perfectlyNormalSpace_of_perfectlyNormalSpace_prod_left (Y := IndiscreteBool)),
    not_t0Space_prod_indiscreteBool, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5229

end
end _Consolidated_055

-- Source: TbeOp5251.lean
section _Consolidated_056

/-!
# TBE-OP-5251: a first countable, Lindelöf, zero-dimensional space, not separable or $T_1$

We prove that some space is first countable, Lindelöf and zero-dimensional but neither separable nor
$T_1$. The witness is the product of the Alexandroff duplicate of the Cantor set (compact Hausdorff,
first countable, zero-dimensional, and not separable since it fails the countable chain condition)
with the two-point indiscrete space. The product is compact, first countable and zero-dimensional, a
dense countable set would project to one in the duplicate, and the two points over a point of the
duplicate are topologically indistinguishable, so the product is not even $T_0$. A short argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5251

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5251 holds: the product of the Alexandroff duplicate of the Cantor set with the two-point
indiscrete space is first countable, Lindelöf and zero-dimensional but neither separable nor
$T_1$. -/
theorem proved :
    OtherPropertiesRowMUA5x123NotT1AndZeroDimensionalAndFirstCountableAndNotSH6A99F3 := by
  have : Nonempty AlexandroffDuplicateCantor.Space := AlexandroffDuplicateCantor.nonempty
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  exact ⟨AlexandroffDuplicateCantor.Space × IndiscreteBool, inferInstance, inferInstance,
    inferInstance, fun h ↦ alexandroffDuplicateCantor_not_separableSpace
      (separableSpace_of_prod_left (Y := IndiscreteBool)),
    fun h ↦ not_t0Space_prod_indiscreteBool (X := AlexandroffDuplicateCantor.Space)
      inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5251

end
end _Consolidated_056

-- Source: TbeOp5256.lean
section _Consolidated_057

/-!
# TBE-OP-5256: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is $T_0$, not Hausdorff, normal, not path connected, locally
connected, not locally path connected, not separable, σ-compact, not weakly locally compact. The
witness is the sum of the cone over the lexicographic square `ConeLexicographicSquare`, the
butterfly space `Butterfly` and the Sierpiński space `Prop`. Each of them is $T_0$, normal, locally
connected and σ-compact, and a finite sum has each of these properties when every summand has it.
Each forbidden property fails for some summand, and so for the sum, since each of these properties
passes from a sum to its summands: the Sierpiński space is not Hausdorff, the cone over the
lexicographic square is neither locally path connected nor separable and the butterfly space is not
weakly locally compact. A sum of two nonempty spaces is not path connected. A short argument from
properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5256

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5256 holds: the sum of the cone over the lexicographic square, the butterfly space and
the Sierpiński space realises the row. -/
theorem proved :
    OtherPropertiesRowMUA9x128T0AndNotT2AndNormalAndNotPathConnectedAndLocallH4D295C := by
  have := ConeLexicographicSquare.not_locallyPathConnectedSpace
  have := ConeLexicographicSquare.not_separableSpace
  have := ConeLexicographicSquare.not_secondCountableTopology
  have := ConeLexicographicSquare.not_completelyNormalSpace
  have := Butterfly.not_secondCountableTopology
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have := Butterfly.not_weaklyLocallyCompactSpace
  have := Sierpinski.locallyPathConnectedSpace
  have := Sierpinski.not_t1Space
  have := Sierpinski.not_t2Space
  have := Solutions.Sweep29E2Sums.not_regularSpace
  have : ¬CompletelyRegularSpace Prop := fun _ ↦
    Solutions.Sweep29E2Sums.not_regularSpace inferInstance
  refine ⟨ConeLexicographicSquare ⊕ (Butterfly ⊕ Prop), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5256

end
end _Consolidated_057

-- Source: TbeOp5282.lean
section _Consolidated_058

/-!
# TBE-OP-5282: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is not regular, normal, not completely normal, not connected,
locally path connected, first countable, not second countable, Lindelöf, not σ-compact. The witness
is the sum of the Sierpiński square `Prop × Prop`, the butterfly space `Butterfly` and the
irrational coordinate plane `IrrationalCoordinatePlane`. Each of them is normal, locally path
connected, first countable and Lindelöf, and a finite sum has each of these properties when every
summand has it. Each forbidden property fails for some summand, and so for the sum, since each of
these properties passes from a sum to its summands: the Sierpiński square is neither regular nor
completely normal, the butterfly space is not second countable and the irrational coordinate plane
is not σ-compact. A sum of two nonempty spaces is not connected. A short argument from properties
proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5282

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5282 holds: the sum of the Sierpiński square, the butterfly space and the irrational
coordinate plane realises the row. -/
theorem proved :
    OtherPropertiesRowMUA9x160NotRegularAndNormalAndNotCompletelyNormalAndNotHEAE1E6 := by
  have := Sierpinski.locallyPathConnectedSpace
  have := Solutions.Sweep29E2Sums.square_normalSpace
  have := SierpinskiSquare.not_completelyNormalSpace
  have := Solutions.Sweep29E2Sums.square_not_t1Space
  have := Solutions.Sweep29E2Sums.square_not_regularSpace
  have : ¬T2Space (Prop × Prop) := fun _ ↦
    Solutions.Sweep29E2Sums.square_not_t1Space inferInstance
  have : ¬CompletelyRegularSpace (Prop × Prop) := fun _ ↦
    Solutions.Sweep29E2Sums.square_not_regularSpace inferInstance
  have := Butterfly.not_secondCountableTopology
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have := Butterfly.not_weaklyLocallyCompactSpace
  have := IrrationalCoordinatePlane.not_sigmaCompactSpace
  refine ⟨(Prop × Prop) ⊕ (Butterfly ⊕ IrrationalCoordinatePlane), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5282

end
end _Consolidated_058

-- Source: TbeOp5285.lean
section _Consolidated_059

/-!
# TBE-OP-5285: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is not regular, normal, not completely normal, not connected,
locally connected, first countable, not second countable, separable, Lindelöf, not σ-compact. The
witness is the sum of the Sierpiński square `Prop × Prop`, the butterfly space `Butterfly` and
Bernstein's connected set `BernsteinPlane.carrier` in the plane. Each of them is normal, locally
connected, first countable, separable and Lindelöf, and a finite sum has each of these properties
when every summand has it. Each forbidden property fails for some summand, and so for the sum, since
each of these properties passes from a sum to its summands: the Sierpiński square is neither regular
nor completely normal, the butterfly space is not second countable and Bernstein's connected set is
not σ-compact. A sum of two nonempty spaces is not connected. A short argument from properties
proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5285

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5285 holds: the sum of the Sierpiński square, the butterfly space and Bernstein's
connected set realises the row. -/
theorem proved :
    OtherPropertiesRowMUA10x163NotRegularAndNormalAndNotCompletelyNormalAndNoH33070D := by
  have := Sierpinski.locallyPathConnectedSpace
  have := Solutions.Sweep29E2Sums.square_normalSpace
  have := SierpinskiSquare.not_completelyNormalSpace
  have := Solutions.Sweep29E2Sums.square_not_t1Space
  have := Solutions.Sweep29E2Sums.square_not_regularSpace
  have : ¬T2Space (Prop × Prop) := fun _ ↦
    Solutions.Sweep29E2Sums.square_not_t1Space inferInstance
  have : ¬CompletelyRegularSpace (Prop × Prop) := fun _ ↦
    Solutions.Sweep29E2Sums.square_not_regularSpace inferInstance
  have := Butterfly.not_secondCountableTopology
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have := Butterfly.not_weaklyLocallyCompactSpace
  have := BernsteinPlane.locallyConnectedSpace
  have := BernsteinPlane.not_sigmaCompactSpace
  have := BernsteinPlane.not_weakly_locally_compact
  have : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  refine ⟨(Prop × Prop) ⊕ (Butterfly ⊕ BernsteinPlane.carrier), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5285

end
end _Consolidated_059

-- Source: TbeOp5287.lean
section _Consolidated_060

/-!
# TBE-OP-5287: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is $T_0$, not Hausdorff, completely normal, not connected,
locally connected, not locally path connected, not second countable, separable, Lindelöf. The
witness is the sum of Bernstein's connected set `BernsteinPlane.carrier` in the plane, the butterfly
space `Butterfly` and the Sierpiński space `Prop`. Each of them is $T_0$, completely normal, locally
connected, separable and Lindelöf, and a finite sum has each of these properties when every summand
has it. Each forbidden property fails for some summand, and so for the sum, since each of these
properties passes from a sum to its summands: the Sierpiński space is not Hausdorff, Bernstein's
connected set is not locally path connected and the butterfly space is not second countable. A sum
of two nonempty spaces is not connected. A short argument from properties proved in the library; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5287

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5287 holds: the sum of Bernstein's connected set, the butterfly space and the Sierpiński
space realises the row. -/
theorem proved :
    OtherPropertiesRowMUA9x165T0AndNotT2AndCompletelyNormalAndNotConnectedAndH93A595 := by
  have := BernsteinPlane.locallyConnectedSpace
  have := BernsteinPlane.not_sigmaCompactSpace
  have := BernsteinPlane.not_weakly_locally_compact
  have : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have := Butterfly.not_secondCountableTopology
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have := Butterfly.not_weaklyLocallyCompactSpace
  have := Sierpinski.locallyPathConnectedSpace
  have := Sierpinski.not_t1Space
  have := Sierpinski.not_t2Space
  have := Solutions.Sweep29E2Sums.not_regularSpace
  have : ¬CompletelyRegularSpace Prop := fun _ ↦
    Solutions.Sweep29E2Sums.not_regularSpace inferInstance
  refine ⟨BernsteinPlane.carrier ⊕ (Butterfly ⊕ Prop), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5287

end
end _Consolidated_060

-- Source: TbeOp5290.lean
section _Consolidated_061

/-!
# TBE-OP-5290: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is $T_0$, not $T_1$, normal, not completely normal, not
connected, locally connected, not locally path connected, not second countable, Lindelöf, not
σ-compact. The witness is the sum of Bernstein's connected set `BernsteinPlane.carrier` in the
plane, the cone over the lexicographic square `ConeLexicographicSquare` and the Sierpiński space
`Prop`. Each of them is $T_0$, normal, locally connected and Lindelöf, and a finite sum has each of
these properties when every summand has it. Each forbidden property fails for some summand, and so
for the sum, since each of these properties passes from a sum to its summands: the Sierpiński space
is not $T_1$, the cone over the lexicographic square is neither completely normal nor second
countable and Bernstein's connected set is neither locally path connected nor σ-compact. A sum of
two nonempty spaces is not connected. A short argument from properties proved in the library; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5290

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5290 holds: the sum of Bernstein's connected set, the cone over the lexicographic square
and the Sierpiński space realises the row. -/
theorem proved :
    OtherPropertiesRowMUA10x168T0AndNotT1AndNormalAndNotCompletelyNormalAndNoH1630CC := by
  have := BernsteinPlane.locallyConnectedSpace
  have := BernsteinPlane.not_sigmaCompactSpace
  have := BernsteinPlane.not_weakly_locally_compact
  have : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have := ConeLexicographicSquare.not_locallyPathConnectedSpace
  have := ConeLexicographicSquare.not_separableSpace
  have := ConeLexicographicSquare.not_secondCountableTopology
  have := ConeLexicographicSquare.not_completelyNormalSpace
  have := Sierpinski.locallyPathConnectedSpace
  have := Sierpinski.not_t1Space
  have := Sierpinski.not_t2Space
  have := Solutions.Sweep29E2Sums.not_regularSpace
  have : ¬CompletelyRegularSpace Prop := fun _ ↦
    Solutions.Sweep29E2Sums.not_regularSpace inferInstance
  refine ⟨BernsteinPlane.carrier ⊕ (ConeLexicographicSquare ⊕ Prop), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5290

end
end _Consolidated_061

-- Source: TbeOp5317.lean
section _Consolidated_062

/-!
# TBE-OP-5317: a disconnected space realising an open row, as a sum of open extensions

We prove that there is a space that is $T_0$, completely normal, not connected, locally connected,
not locally path connected, not first countable, separable, weakly locally compact. The witness is
the sum of the open extensions of Bernstein's connected set `BernsteinPlane.carrier` in the plane
and of the countable bouquet of circles `CountableBouquet`. The open extension $X^{\triangledown}$
of a space $X$ adjoins one point whose only neighbourhood is the whole space; it is always compact,
normal and weakly locally compact, and it is first countable, second countable, separable, $T_0$,
completely normal, locally connected or locally path connected exactly when $X$ is. Both base spaces
are completely normal, separable, locally connected and $T_0$; Bernstein's connected set is not
locally path connected (it is totally path disconnected and not discrete), and the bouquet is not
first countable. These properties pass to the open extensions and, as each passes to a finite sum
exactly when it holds for every summand, to the sum; and a sum of two nonempty spaces is not
connected. A short argument from properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5317

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5317 holds: the sum of the open extensions of Bernstein's connected set and of the
countable bouquet of circles realises the row. -/
theorem proved :
    OtherPropertiesRowMUA8x203T0AndCompletelyNormalAndNotConnectedAndLocallyCHE1A354 := by
  have := CountableBouquet.locallyInjectivelyPathConnectedSpace
  have := BernsteinPlane.locallyConnectedSpace
  have hP : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have : ¬LocallyPathConnectedSpace (OpenExtension BernsteinPlane.carrier) := fun h ↦
    hP (OpenExtension.locallyPathConnectedSpace_iff.1 h)
  have : Nonempty (OpenExtension BernsteinPlane.carrier) := ⟨OpenExtension.point⟩
  have : ¬FirstCountableTopology (OpenExtension CountableBouquet) := fun h ↦
    CountableBouquet.not_firstCountableTopology (OpenExtension.firstCountableTopology_iff.1 h)
  have : CompletelyNormalSpace (OpenExtension BernsteinPlane.carrier) :=
    OpenExtension.completelyNormalSpace_iff.2 inferInstance
  have : CompletelyNormalSpace (OpenExtension CountableBouquet) :=
    OpenExtension.completelyNormalSpace_iff.2 inferInstance
  have : Nonempty (OpenExtension CountableBouquet) := ⟨OpenExtension.point⟩
  refine ⟨OpenExtension BernsteinPlane.carrier ⊕ OpenExtension CountableBouquet, inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5317

end
end _Consolidated_062

-- Source: TbeOp5321.lean
section _Consolidated_063

/-!
# TBE-OP-5321: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is $T_0$, not $T_1$, not connected, locally connected, not
locally path connected, not first countable, separable, Lindelöf, not σ-compact. The witness is the
sum of Bernstein's connected set `BernsteinPlane.carrier` in the plane, the cofinite topology on `ℝ`
and the Sierpiński space `Prop`. Each of them is $T_0$, locally connected, separable and Lindelöf,
and a finite sum has each of these properties when every summand has it. Each forbidden property
fails for some summand, and so for the sum, since each of these properties passes from a sum to its
summands: the Sierpiński space is not $T_1$, Bernstein's connected set is neither locally path
connected nor σ-compact and the cofinite topology on `ℝ` is not first countable. A sum of two
nonempty spaces is not connected. A short argument from properties proved in the library; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5321

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5321 holds: the sum of Bernstein's connected set, the cofinite topology on `ℝ` and the
Sierpiński space realises the row. -/
theorem proved :
    OtherPropertiesRowMUA9x207T0AndNotT1AndNotConnectedAndLocallyConnectedAndH8C64C8 := by
  have := BernsteinPlane.locallyConnectedSpace
  have := BernsteinPlane.not_sigmaCompactSpace
  have := BernsteinPlane.not_weakly_locally_compact
  have : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have := CofiniteReal.not_firstCountableTopology
  have := CofiniteReal.separableSpace
  have := CofiniteReal.locallyPathConnectedSpace
  have := CofiniteReal.compactSpace
  have := Sierpinski.locallyPathConnectedSpace
  have := Sierpinski.not_t1Space
  have := Sierpinski.not_t2Space
  have := Solutions.Sweep29E2Sums.not_regularSpace
  have : ¬CompletelyRegularSpace Prop := fun _ ↦
    Solutions.Sweep29E2Sums.not_regularSpace inferInstance
  refine ⟨BernsteinPlane.carrier ⊕ ((CofiniteTopology ℝ) ⊕ Prop), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5321

end
end _Consolidated_063

-- Source: TbeOp5322.lean
section _Consolidated_064

/-!
# TBE-OP-5322: a compact, disconnected space realising an open row, as a sum of open extensions

We prove that there is a space that is $T_0$, normal, not connected, locally connected, not locally
path connected, first countable, not second countable, separable, compact. The witness is the sum of
the open extensions of Bernstein's connected set `BernsteinPlane.carrier` in the plane and of the
butterfly space `Butterfly`. The open extension $X^{\triangledown}$ of a space $X$ adjoins one point
whose only neighbourhood is the whole space; it is always compact, normal and weakly locally
compact, and it is first countable, second countable, separable, $T_0$, completely normal, locally
connected or locally path connected exactly when $X$ is. Both base spaces are first countable,
separable, locally connected and $T_0$; Bernstein's connected set is not locally path connected (it
is totally path disconnected and not discrete), and the butterfly space is not second countable.
These properties pass to the open extensions and, as each passes to a finite sum exactly when it
holds for every summand, to the sum; and a sum of two nonempty spaces is not connected. A short
argument from properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5322

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5322 holds: the sum of the open extensions of Bernstein's connected set and of the
butterfly space realises the row. -/
theorem proved :
    OtherPropertiesRowMUA9x208T0AndNormalAndNotConnectedAndLocallyConnectedAnH42FD0A := by
  have := BernsteinPlane.locallyConnectedSpace
  have hP : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have : ¬LocallyPathConnectedSpace (OpenExtension BernsteinPlane.carrier) := fun h ↦
    hP (OpenExtension.locallyPathConnectedSpace_iff.1 h)
  have : Nonempty (OpenExtension BernsteinPlane.carrier) := ⟨OpenExtension.point⟩
  have : ¬SecondCountableTopology (OpenExtension Butterfly) := fun h ↦
    Butterfly.not_secondCountableTopology (OpenExtension.secondCountableTopology_iff.1 h)
  have : Nonempty (OpenExtension Butterfly) := ⟨OpenExtension.point⟩
  refine ⟨OpenExtension BernsteinPlane.carrier ⊕ OpenExtension Butterfly, inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5322

end
end _Consolidated_064

-- Source: TbeOp5323.lean
section _Consolidated_065

/-!
# TBE-OP-5323: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is $T_0$, normal, not completely normal, not connected, locally
path connected, not first countable, not separable, σ-compact, not weakly locally compact. The
witness is the sum of the countable bouquet of circles `CountableBouquet`, the compact uncountable
star `CompactUncountableStar` and the continuum cube `ContinuumCube` $= [0, 1]^{[0, 1]}$. Each of
them is $T_0$, normal, locally path connected and σ-compact, and a finite sum has each of these
properties when every summand has it. Each forbidden property fails for some summand, and so for the
sum, since each of these properties passes from a sum to its summands: the continuum cube is not
completely normal, the countable bouquet of circles is neither first countable nor weakly locally
compact and the compact uncountable star is not separable. A sum of two nonempty spaces is not
connected. A short argument from properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5323

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5323 holds: the sum of the countable bouquet of circles, the compact uncountable star and
the continuum cube realises the row. -/
theorem proved :
    OtherPropertiesRowMUA9x209T0AndNormalAndNotCompletelyNormalAndNotConnecteH25B84B := by
  have := CountableBouquet.locallyInjectivelyPathConnectedSpace
  have := CountableBouquet.not_firstCountableTopology
  have : ¬WeaklyLocallyCompactSpace CountableBouquet := fun _ ↦
    CountableBouquet.not_firstCountableTopology
      firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactUncountableStar.completelyNormalSpace
  have := CompactHausdorff.compactUncountableStar_not_firstCountable
  have : ¬TopologicalSpace.SeparableSpace CompactUncountableStar := fun _ ↦
    CompactHausdorff.compactUncountableStar_not_ccc countableChainCondition_of_separableSpace
  have := ContinuumCube.locallyInjectivelyPathConnectedSpace
  have := ContinuumCube.not_completelyNormalSpace
  have := ContinuumCube.separableSpace
  refine ⟨CountableBouquet ⊕ (CompactUncountableStar ⊕ ContinuumCube), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5323

end
end _Consolidated_065

-- Source: TbeOp5326.lean
section _Consolidated_066

/-!
# TBE-OP-5326: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is not regular, normal, not completely normal, not connected,
locally connected, not locally path connected, not first countable, not separable, Lindelöf, not
weakly locally compact. The witness is the sum of the cone over the lexicographic square
`ConeLexicographicSquare`, the countable bouquet of circles `CountableBouquet` and the Sierpiński
space `Prop`. Each of them is normal, locally connected and Lindelöf, and a finite sum has each of
these properties when every summand has it. Each forbidden property fails for some summand, and so
for the sum, since each of these properties passes from a sum to its summands: the Sierpiński space
is not regular, the cone over the lexicographic square is neither completely normal, locally path
connected nor separable and the countable bouquet of circles is neither first countable nor weakly
locally compact. A sum of two nonempty spaces is not connected. A short argument from properties
proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5326

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5326 holds: the sum of the cone over the lexicographic square, the countable bouquet of
circles and the Sierpiński space realises the row. -/
theorem proved :
    OtherPropertiesRowMUA10x212NotRegularAndNormalAndNotCompletelyNormalAndNoHB74309 := by
  have := ConeLexicographicSquare.not_locallyPathConnectedSpace
  have := ConeLexicographicSquare.not_separableSpace
  have := ConeLexicographicSquare.not_secondCountableTopology
  have := ConeLexicographicSquare.not_completelyNormalSpace
  have := CountableBouquet.locallyInjectivelyPathConnectedSpace
  have := CountableBouquet.not_firstCountableTopology
  have : ¬WeaklyLocallyCompactSpace CountableBouquet := fun _ ↦
    CountableBouquet.not_firstCountableTopology
      firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace
  have := Sierpinski.locallyPathConnectedSpace
  have := Sierpinski.not_t1Space
  have := Sierpinski.not_t2Space
  have := Solutions.Sweep29E2Sums.not_regularSpace
  have : ¬CompletelyRegularSpace Prop := fun _ ↦
    Solutions.Sweep29E2Sums.not_regularSpace inferInstance
  refine ⟨ConeLexicographicSquare ⊕ (CountableBouquet ⊕ Prop), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5326

end
end _Consolidated_066

-- Source: TbeOp5328.lean
section _Consolidated_067

/-!
# TBE-OP-5328: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is $T_0$, not $T_1$, normal, not completely normal, not
connected, not locally connected, first countable, separable, not Lindelöf, not weakly locally
compact. The witness is the sum of the initial Franklin–Rajagopalan space
`FranklinRajagopalanInitial`, Bernstein's connected set `BernsteinPlane.carrier` in the plane and
the Sierpiński square `Prop × Prop`. Each of them is $T_0$, normal, first countable and separable,
and a finite sum has each of these properties when every summand has it. Each forbidden property
fails for some summand, and so for the sum, since each of these properties passes from a sum to its
summands: the Sierpiński square is neither $T_1$ nor completely normal, the initial
Franklin–Rajagopalan space is neither locally connected nor Lindelöf and Bernstein's connected set
is not weakly locally compact. A sum of two nonempty spaces is not connected. A short argument from
properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5328

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5328 holds: the sum of the initial Franklin–Rajagopalan space, Bernstein's connected set
and the Sierpiński square realises the row. -/
theorem proved :
    OtherPropertiesRowMUA10x214T0AndNotT1AndNormalAndNotCompletelyNormalAndNoH79242D := by
  have := FranklinRajagopalanInitial.not_lindelofSpace
  have : Nonempty FranklinRajagopalanInitial := by
    by_contra h
    have := not_nonempty_iff.1 h
    exact FranklinRajagopalanInitial.not_lindelofSpace inferInstance
  have : ¬LocallyConnectedSpace FranklinRajagopalanInitial := fun _ ↦
    FranklinRajagopalanInitial.not_perfectlyNormalSpace
      perfectlyNormalSpace_of_locallyConnected_zeroDimensional
  have := BernsteinPlane.locallyConnectedSpace
  have := BernsteinPlane.not_sigmaCompactSpace
  have := BernsteinPlane.not_weakly_locally_compact
  have : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have := Sierpinski.locallyPathConnectedSpace
  have := Solutions.Sweep29E2Sums.square_normalSpace
  have := SierpinskiSquare.not_completelyNormalSpace
  have := Solutions.Sweep29E2Sums.square_not_t1Space
  have := Solutions.Sweep29E2Sums.square_not_regularSpace
  have : ¬T2Space (Prop × Prop) := fun _ ↦
    Solutions.Sweep29E2Sums.square_not_t1Space inferInstance
  have : ¬CompletelyRegularSpace (Prop × Prop) := fun _ ↦
    Solutions.Sweep29E2Sums.square_not_regularSpace inferInstance
  refine ⟨FranklinRajagopalanInitial ⊕ (BernsteinPlane.carrier ⊕ (Prop × Prop)), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5328

end
end _Consolidated_067

-- Source: TbeOp5342.lean
section _Consolidated_068

/-!
# TBE-OP-5342: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is $T_0$, not Hausdorff, completely normal, not connected,
locally connected, not locally path connected, not first countable, Lindelöf, not weakly locally
compact. The witness is the sum of Bernstein's connected set `BernsteinPlane.carrier` in the plane,
the compact uncountable star `CompactUncountableStar` and the Sierpiński space `Prop`. Each of them
is $T_0$, completely normal, locally connected and Lindelöf, and a finite sum has each of these
properties when every summand has it. Each forbidden property fails for some summand, and so for the
sum, since each of these properties passes from a sum to its summands: the Sierpiński space is not
Hausdorff, Bernstein's connected set is neither locally path connected nor weakly locally compact
and the compact uncountable star is not first countable. A sum of two nonempty spaces is not
connected. A short argument from properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5342

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5342 holds: the sum of Bernstein's connected set, the compact uncountable star and the
Sierpiński space realises the row. -/
theorem proved :
    OtherPropertiesRowMUA9x228T0AndNotT2AndCompletelyNormalAndNotConnectedAndHF78155 := by
  have := BernsteinPlane.locallyConnectedSpace
  have := BernsteinPlane.not_sigmaCompactSpace
  have := BernsteinPlane.not_weakly_locally_compact
  have : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactUncountableStar.completelyNormalSpace
  have := CompactHausdorff.compactUncountableStar_not_firstCountable
  have : ¬TopologicalSpace.SeparableSpace CompactUncountableStar := fun _ ↦
    CompactHausdorff.compactUncountableStar_not_ccc countableChainCondition_of_separableSpace
  have := Sierpinski.locallyPathConnectedSpace
  have := Sierpinski.not_t1Space
  have := Sierpinski.not_t2Space
  have := Solutions.Sweep29E2Sums.not_regularSpace
  have : ¬CompletelyRegularSpace Prop := fun _ ↦
    Solutions.Sweep29E2Sums.not_regularSpace inferInstance
  refine ⟨BernsteinPlane.carrier ⊕ (CompactUncountableStar ⊕ Prop), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5342

end
end _Consolidated_068

-- Source: TbeOp5343.lean
section _Consolidated_069

/-!
# TBE-OP-5343: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is not completely regular, normal, not completely normal, not
path connected, locally connected, not locally path connected, not first countable, not separable,
σ-compact, not weakly locally compact. The witness is the sum of the cone over the lexicographic
square `ConeLexicographicSquare`, the countable bouquet of circles `CountableBouquet` and the
Sierpiński space `Prop`. Each of them is normal, locally connected and σ-compact, and a finite sum
has each of these properties when every summand has it. Each forbidden property fails for some
summand, and so for the sum, since each of these properties passes from a sum to its summands: the
Sierpiński space is not completely regular, the cone over the lexicographic square is neither
completely normal, locally path connected nor separable and the countable bouquet of circles is
neither first countable nor weakly locally compact. A sum of two nonempty spaces is not path
connected. A short argument from properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5343

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5343 holds: the sum of the cone over the lexicographic square, the countable bouquet of
circles and the Sierpiński space realises the row. -/
theorem proved :
    OtherPropertiesRowMUA10x229NotCompletelyRegularAndNormalAndNotCompletelyNH06CFD3 := by
  have := ConeLexicographicSquare.not_locallyPathConnectedSpace
  have := ConeLexicographicSquare.not_separableSpace
  have := ConeLexicographicSquare.not_secondCountableTopology
  have := ConeLexicographicSquare.not_completelyNormalSpace
  have := CountableBouquet.locallyInjectivelyPathConnectedSpace
  have := CountableBouquet.not_firstCountableTopology
  have : ¬WeaklyLocallyCompactSpace CountableBouquet := fun _ ↦
    CountableBouquet.not_firstCountableTopology
      firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace
  have := Sierpinski.locallyPathConnectedSpace
  have := Sierpinski.not_t1Space
  have := Sierpinski.not_t2Space
  have := Solutions.Sweep29E2Sums.not_regularSpace
  have : ¬CompletelyRegularSpace Prop := fun _ ↦
    Solutions.Sweep29E2Sums.not_regularSpace inferInstance
  refine ⟨ConeLexicographicSquare ⊕ (CountableBouquet ⊕ Prop), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5343

end
end _Consolidated_069

-- Source: TbeOp5344.lean
section _Consolidated_070

/-!
# TBE-OP-5344: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is $T_0$, not Hausdorff, normal, not completely normal, not
connected, locally connected, first countable, not separable, Lindelöf, not σ-compact. The witness
is the sum of Bernstein's connected set `BernsteinPlane.carrier` in the plane, the cone over the
lexicographic square `ConeLexicographicSquare` and the Sierpiński space `Prop`. Each of them is
$T_0$, normal, locally connected, first countable and Lindelöf, and a finite sum has each of these
properties when every summand has it. Each forbidden property fails for some summand, and so for the
sum, since each of these properties passes from a sum to its summands: the Sierpiński space is not
Hausdorff, the cone over the lexicographic square is neither completely normal nor separable and
Bernstein's connected set is not σ-compact. A sum of two nonempty spaces is not connected. A short
argument from properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5344

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5344 holds: the sum of Bernstein's connected set, the cone over the lexicographic square
and the Sierpiński space realises the row. -/
theorem proved :
    OtherPropertiesRowMUA10x231T0AndNotT2AndNormalAndNotCompletelyNormalAndNoH3204C1 := by
  have := BernsteinPlane.locallyConnectedSpace
  have := BernsteinPlane.not_sigmaCompactSpace
  have := BernsteinPlane.not_weakly_locally_compact
  have : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have := ConeLexicographicSquare.not_locallyPathConnectedSpace
  have := ConeLexicographicSquare.not_separableSpace
  have := ConeLexicographicSquare.not_secondCountableTopology
  have := ConeLexicographicSquare.not_completelyNormalSpace
  have := Sierpinski.locallyPathConnectedSpace
  have := Sierpinski.not_t1Space
  have := Sierpinski.not_t2Space
  have := Solutions.Sweep29E2Sums.not_regularSpace
  have : ¬CompletelyRegularSpace Prop := fun _ ↦
    Solutions.Sweep29E2Sums.not_regularSpace inferInstance
  refine ⟨BernsteinPlane.carrier ⊕ (ConeLexicographicSquare ⊕ Prop), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5344

end
end _Consolidated_070

-- Source: TbeOp5350.lean
section _Consolidated_071

/-!
# TBE-OP-5350: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is not completely regular, normal, not completely normal, not
connected, locally connected, not locally path connected, not second countable, separable, Lindelöf,
not σ-compact. The witness is the sum of Bernstein's connected set `BernsteinPlane.carrier` in the
plane, the butterfly space `Butterfly` and the Sierpiński square `Prop × Prop`. Each of them is
normal, locally connected, separable and Lindelöf, and a finite sum has each of these properties
when every summand has it. Each forbidden property fails for some summand, and so for the sum, since
each of these properties passes from a sum to its summands: the Sierpiński square is neither
completely regular nor completely normal, Bernstein's connected set is neither locally path
connected nor σ-compact and the butterfly space is not second countable. A sum of two nonempty
spaces is not connected. A short argument from properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5350

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5350 holds: the sum of Bernstein's connected set, the butterfly space and the Sierpiński
square realises the row. -/
theorem proved :
    OtherPropertiesRowMUA10x239NotCompletelyRegularAndNormalAndNotCompletelyNH0391EA := by
  have := BernsteinPlane.locallyConnectedSpace
  have := BernsteinPlane.not_sigmaCompactSpace
  have := BernsteinPlane.not_weakly_locally_compact
  have : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have := Butterfly.not_secondCountableTopology
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have := Butterfly.not_weaklyLocallyCompactSpace
  have := Sierpinski.locallyPathConnectedSpace
  have := Solutions.Sweep29E2Sums.square_normalSpace
  have := SierpinskiSquare.not_completelyNormalSpace
  have := Solutions.Sweep29E2Sums.square_not_t1Space
  have := Solutions.Sweep29E2Sums.square_not_regularSpace
  have : ¬T2Space (Prop × Prop) := fun _ ↦
    Solutions.Sweep29E2Sums.square_not_t1Space inferInstance
  have : ¬CompletelyRegularSpace (Prop × Prop) := fun _ ↦
    Solutions.Sweep29E2Sums.square_not_regularSpace inferInstance
  refine ⟨BernsteinPlane.carrier ⊕ (Butterfly ⊕ (Prop × Prop)), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5350

end
end _Consolidated_071

-- Source: TbeOp5351.lean
section _Consolidated_072

/-!
# TBE-OP-5351: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is $T_0$, not Hausdorff, normal, not completely normal, not path
connected, not locally connected, first countable, separable, not Lindelöf, not weakly locally
compact. The witness is the sum of the initial Franklin–Rajagopalan space
`FranklinRajagopalanInitial`, Bernstein's connected set `BernsteinPlane.carrier` in the plane and
the Sierpiński square `Prop × Prop`. Each of them is $T_0$, normal, first countable and separable,
and a finite sum has each of these properties when every summand has it. Each forbidden property
fails for some summand, and so for the sum, since each of these properties passes from a sum to its
summands: the Sierpiński square is neither Hausdorff nor completely normal, the initial
Franklin–Rajagopalan space is neither locally connected nor Lindelöf and Bernstein's connected set
is not weakly locally compact. A sum of two nonempty spaces is not path connected. A short argument
from properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5351

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5351 holds: the sum of the initial Franklin–Rajagopalan space, Bernstein's connected set
and the Sierpiński square realises the row. -/
theorem proved :
    OtherPropertiesRowMUA10x240T0AndNotT2AndNormalAndNotCompletelyNormalAndNoHB9B0C7 := by
  have := FranklinRajagopalanInitial.not_lindelofSpace
  have : Nonempty FranklinRajagopalanInitial := by
    by_contra h
    have := not_nonempty_iff.1 h
    exact FranklinRajagopalanInitial.not_lindelofSpace inferInstance
  have : ¬LocallyConnectedSpace FranklinRajagopalanInitial := fun _ ↦
    FranklinRajagopalanInitial.not_perfectlyNormalSpace
      perfectlyNormalSpace_of_locallyConnected_zeroDimensional
  have := BernsteinPlane.locallyConnectedSpace
  have := BernsteinPlane.not_sigmaCompactSpace
  have := BernsteinPlane.not_weakly_locally_compact
  have : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have := Sierpinski.locallyPathConnectedSpace
  have := Solutions.Sweep29E2Sums.square_normalSpace
  have := SierpinskiSquare.not_completelyNormalSpace
  have := Solutions.Sweep29E2Sums.square_not_t1Space
  have := Solutions.Sweep29E2Sums.square_not_regularSpace
  have : ¬T2Space (Prop × Prop) := fun _ ↦
    Solutions.Sweep29E2Sums.square_not_t1Space inferInstance
  have : ¬CompletelyRegularSpace (Prop × Prop) := fun _ ↦
    Solutions.Sweep29E2Sums.square_not_regularSpace inferInstance
  refine ⟨FranklinRajagopalanInitial ⊕ (BernsteinPlane.carrier ⊕ (Prop × Prop)), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5351

end
end _Consolidated_072

-- Source: TbeOp5352.lean
section _Consolidated_073

/-!
# TBE-OP-5352: a disconnected space realising an open row, as a sum of open extensions

We prove that there is a space that is $T_0$, completely normal, not path connected, locally
connected, not locally path connected, not first countable, separable, weakly locally compact. The
witness is the sum of the open extensions of Bernstein's connected set `BernsteinPlane.carrier` in
the plane and of the countable bouquet of circles `CountableBouquet`. The open extension
$X^{\triangledown}$ of a space $X$ adjoins one point whose only neighbourhood is the whole space; it
is always compact, normal and weakly locally compact, and it is first countable, second countable,
separable, $T_0$, completely normal, locally connected or locally path connected exactly when $X$
is. Both base spaces are completely normal, separable, locally connected and $T_0$; Bernstein's
connected set is not locally path connected (it is totally path disconnected and not discrete), and
the bouquet is not first countable. These properties pass to the open extensions and, as each passes
to a finite sum exactly when it holds for every summand, to the sum; and a sum of two nonempty
spaces is not path connected. A short argument from properties proved in the library; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5352

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5352 holds: the sum of the open extensions of Bernstein's connected set and of the
countable bouquet of circles realises the row. -/
theorem proved :
    OtherPropertiesRowMUA8x241T0AndCompletelyNormalAndNotPathConnectedAndLocaH3A7D1F := by
  have := CountableBouquet.locallyInjectivelyPathConnectedSpace
  have := BernsteinPlane.locallyConnectedSpace
  have hP : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have : ¬LocallyPathConnectedSpace (OpenExtension BernsteinPlane.carrier) := fun h ↦
    hP (OpenExtension.locallyPathConnectedSpace_iff.1 h)
  have : Nonempty (OpenExtension BernsteinPlane.carrier) := ⟨OpenExtension.point⟩
  have : ¬FirstCountableTopology (OpenExtension CountableBouquet) := fun h ↦
    CountableBouquet.not_firstCountableTopology (OpenExtension.firstCountableTopology_iff.1 h)
  have : CompletelyNormalSpace (OpenExtension BernsteinPlane.carrier) :=
    OpenExtension.completelyNormalSpace_iff.2 inferInstance
  have : CompletelyNormalSpace (OpenExtension CountableBouquet) :=
    OpenExtension.completelyNormalSpace_iff.2 inferInstance
  have : Nonempty (OpenExtension CountableBouquet) := ⟨OpenExtension.point⟩
  refine ⟨OpenExtension BernsteinPlane.carrier ⊕ OpenExtension CountableBouquet, inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5352

end
end _Consolidated_073

-- Source: TbeOp5355.lean
section _Consolidated_074

/-!
# TBE-OP-5355: a compact, disconnected space realising an open row, as a sum of open extensions

We prove that there is a space that is $T_0$, normal, not path connected, locally connected, not
locally path connected, first countable, not second countable, separable, compact. The witness is
the sum of the open extensions of Bernstein's connected set `BernsteinPlane.carrier` in the plane
and of the butterfly space `Butterfly`. The open extension $X^{\triangledown}$ of a space $X$
adjoins one point whose only neighbourhood is the whole space; it is always compact, normal and
weakly locally compact, and it is first countable, second countable, separable, $T_0$, completely
normal, locally connected or locally path connected exactly when $X$ is. Both base spaces are first
countable, separable, locally connected and $T_0$; Bernstein's connected set is not locally path
connected (it is totally path disconnected and not discrete), and the butterfly space is not second
countable. These properties pass to the open extensions and, as each passes to a finite sum exactly
when it holds for every summand, to the sum; and a sum of two nonempty spaces is not path connected.
A short argument from properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5355

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5355 holds: the sum of the open extensions of Bernstein's connected set and of the
butterfly space realises the row. -/
theorem proved :
    OtherPropertiesRowMUA9x245T0AndNormalAndNotPathConnectedAndLocallyConnectH4B3CEC := by
  have := BernsteinPlane.locallyConnectedSpace
  have hP : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have : ¬LocallyPathConnectedSpace (OpenExtension BernsteinPlane.carrier) := fun h ↦
    hP (OpenExtension.locallyPathConnectedSpace_iff.1 h)
  have : Nonempty (OpenExtension BernsteinPlane.carrier) := ⟨OpenExtension.point⟩
  have : ¬SecondCountableTopology (OpenExtension Butterfly) := fun h ↦
    Butterfly.not_secondCountableTopology (OpenExtension.secondCountableTopology_iff.1 h)
  have : Nonempty (OpenExtension Butterfly) := ⟨OpenExtension.point⟩
  refine ⟨OpenExtension BernsteinPlane.carrier ⊕ OpenExtension Butterfly, inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5355

end
end _Consolidated_074

-- Source: TbeOp5155.lean
section _Consolidated_075

/-!
# TBE-OP-5155: not regular, normal, connected, not path connected, not seq compact, WLC

We prove the row using `TopologistsSineCurveChain.Space × Prop`. The chain of topologist's sine
curves is metrizable (hence normal), connected, not path connected, not compact (hence not
sequentially compact), and locally compact; multiplying by the Sierpiński space `Prop` preserves
connectedness, normality, non-path-connectedness, non-sequential compactness, and weak local
compactness while destroying regularity. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5155

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1
open TopologyByExample.Spaces

/-- TBE-OP-5155 holds: `TopologistsSineCurveChain.Space × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x006NotRegularAndNormalAndConnectedAndNotPathConnecH16148C := by
  have : FixedPointProperty TopologistsSineCurveChain.Space := TopologistsSineCurveChain.fixedPoint
  have : PreconnectedSpace TopologistsSineCurveChain.Space :=
    PolishSpaces.fixedPointProperty_preconnected
  have : Nonempty TopologistsSineCurveChain.Space := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact TopologistsSineCurveChain.not_compact inferInstance
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have : NormalSpace (TopologistsSineCurveChain.Space × Prop) := normalSpace_prod_prop
  have hnotSeq : ¬SeqCompactSpace TopologistsSineCurveChain.Space := fun _ ↦ by
    have : ParacompactSpace TopologistsSineCurveChain.Space :=
      paracompactSpace_of_regularSpace_of_lindelofSpace
    exact TopologistsSineCurveChain.not_compact
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  refine ⟨TopologistsSineCurveChain.Space × Prop, inferInstance,
    inferInstance,
    inferInstance,
    fun h ↦ TopologistsSineCurveChain.not_pathPreconnectedSpace
      (pathPreconnectedSpace_prod_iff.1 h).1,
    not_regularSpace_prod_prop,
    fun h ↦ hnotSeq (seqCompactSpace_of_prod_left (Y := Prop)),
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5155

end
end _Consolidated_075

-- Source: TbeOp5161.lean
section _Consolidated_076

/-!
# TBE-OP-5161: completely normal, connected, not LPC, separable, not Lindelöf

We prove the row using `RightOrderOmegaOneTail BernsteinPlane.carrier`. The Bernstein plane
`BernsteinPlane.carrier` is a nonempty separable metrizable (hence completely normal) connected
space that is totally path disconnected and nontrivial, hence not locally path connected.
Attaching a right-order `ω₁` tail preserves complete normality, connectedness, separability, and
failure of local path connectedness, while destroying the Lindelöf property. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5161

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5161 holds: `RightOrderOmegaOneTail BernsteinPlane.carrier` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x014CompletelyNormalAndConnectedAndNotLocallyPathCoH5F00C1 := by
  have hne : Nonempty BernsteinPlane.carrier :=
    let ⟨p, hp⟩ := BernsteinPlane.isConnected_carrier.nonempty
    ⟨⟨p, hp⟩⟩
  have hnotLPC : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have : PreconnectedSpace BernsteinPlane.carrier :=
      isPreconnected_iff_preconnectedSpace.1 BernsteinPlane.isPreconnected_carrier
    have hpc : PathPreconnectedSpace BernsteinPlane.carrier :=
      pathPreconnectedSpace_of_locallyPathConnectedSpace
    have htot : TotallyPathDisconnectedSpace BernsteinPlane.carrier :=
      BernsteinPlane.totally_path_disconnected
    obtain ⟨p, hp, hp1⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
      {q : ℝ × ℝ | q.1 < 0} (isOpen_lt continuous_fst continuous_const) ⟨(-1, 0), by norm_num⟩
    obtain ⟨q, hq, hq1⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
      {q : ℝ × ℝ | 0 < q.1} (isOpen_lt continuous_const continuous_fst) ⟨(1, 0), by norm_num⟩
    have heq : (⟨p, hp1⟩ : BernsteinPlane.carrier) = ⟨q, hq1⟩ :=
      htot.eq_of_joined _ _ (hpc.joined _ _)
    have hpq : p.1 = q.1 := congrArg (fun x : BernsteinPlane.carrier ↦ x.val.1) heq
    have hp' : p.1 < 0 := hp
    have hq' : 0 < q.1 := hq
    linarith
  refine ⟨RightOrderOmegaOneTail BernsteinPlane.carrier, inferInstance,
    inferInstance, inferInstance,
    RightOrderOmegaOneTail.not_lindelofSpace,
    fun h ↦ hnotLPC (RightOrderOmegaOneTail.locallyPathConnectedSpace_iff.1 h),
    rot_separableSpace_of_nonempty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5161

end
end _Consolidated_076

-- Source: TbeOp5165.lean
section _Consolidated_077

/-!
# TBE-OP-5165: completely normal, connected, separable, not Lindelöf, not countably compact

We prove the row using `WedgeAt LeftRay ℝ ⊥ 0`. Both factors are connected and separable, and
gluing `LeftRay` at its closed bottom point `⊥` to `ℝ` at `0` preserves complete normality and
separability. Since `LeftRay` is a closed subspace that is not Lindelöf and `ℝ` is a closed
subspace that is not countably compact, the wedge is neither Lindelöf nor countably compact. A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5165

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5165 holds: `WedgeAt LeftRay ℝ ⊥ 0` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x020CompletelyNormalAndConnectedAndSeparableAndNotLHBCBFA6 := by
  have : PreconnectedSpace (WedgeAt LeftRay ℝ (⊥ : LeftRay) (0 : ℝ)) :=
    WedgeAt.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have hnotCC : ¬CountablyCompactSpace ℝ := fun _ ↦ by
    have : CompactSpace ℝ := compactSpace_of_paracompactSpace_of_countablyCompactSpace
    exact not_compactSpace_iff.2 ⟨NoncompactSpace.noncompact_univ⟩ this
  refine ⟨WedgeAt LeftRay ℝ (⊥ : LeftRay) (0 : ℝ), inferInstance,
    leftRayWedge_completelyNormalSpace,
    inferInstance,
    fun _ ↦ hnotCC (wedgeAt_countablyCompactSpace_right (X := LeftRay) (Y := ℝ)
      (x₀ := ⊥) (y₀ := 0)),
    fun _ ↦ LeftRay.not_lindelofSpace (wedgeAt_lindelofSpace_left (X := LeftRay) (Y := ℝ)
      (x₀ := ⊥) (y₀ := 0)),
    leftRayWedge_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5165

end
end _Consolidated_077

-- Source: TbeOp5170.lean
section _Consolidated_078

/-!
# TBE-OP-5170: not regular, normal, connected, not path connected, locally connected, not Lindelöf

We prove the row using `LongLexicographicRay × Prop`. The long lexicographic ray is linearly
orderable (hence normal and, being connected, locally connected), connected, totally path
disconnected and nontrivial (hence not path connected), and ω-bounded noncompact (hence not
Lindelöf); multiplying by `Prop` destroys regularity while preserving these properties. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5170

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5170 holds: `LongLexicographicRay × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x025NotRegularAndNormalAndConnectedAndNotPathConnecH04DDEA := by
  have : Nonempty LongLexicographicRay := LongLexicographicRayProfile.nonempty
  have : Nontrivial LongLexicographicRay := LongLexicographicRayProfile.nontrivial
  have : PreconnectedSpace LongLexicographicRay := LongLexicographicRayProfile.preconnectedSpace
  have : TotallyPathDisconnectedSpace LongLexicographicRay :=
    LongLexicographicRayProfile.totallyPathDisconnectedSpace
  have : LocallyConnectedSpace LongLexicographicRay :=
    locallyConnectedSpace_of_exists_linearOrder LongLexicographicRayProfile.linearlyOrderable
  have : CompletelyNormalSpace LongLexicographicRay := OrderTopology.completelyNormalSpace
  have : RegularSpace LongLexicographicRay := regularSpace_of_t1Space_of_normalSpace
  have : CountablyCompactSpace LongLexicographicRay :=
    countablyCompactSpace_of_omegaBounded LongLexicographicRayProfile.omegaBounded
  have : NormalSpace (LongLexicographicRay × Prop) := normalSpace_prod_prop
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have : LocallyPathConnectedSpace Prop := Sierpinski.locallyPathConnectedSpace
  have hnotPath : ¬PathPreconnectedSpace LongLexicographicRay := fun _ ↦ by
    obtain ⟨a, b, hab⟩ := exists_pair_ne LongLexicographicRay
    exact hab (TotallyPathDisconnectedSpace.eq_of_joined a b (PathPreconnectedSpace.joined a b))
  have hnotLind : ¬LindelofSpace LongLexicographicRay := fun _ ↦ by
    have : ParacompactSpace LongLexicographicRay :=
      paracompactSpace_of_regularSpace_of_lindelofSpace
    exact LongLexicographicRayProfile.not_compactSpace
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  refine ⟨LongLexicographicRay × Prop, inferInstance,
    inferInstance,
    fun h ↦ hnotLind (lindelofSpace_of_prod_left (Y := Prop)),
    inferInstance,
    inferInstance,
    fun h ↦ hnotPath (pathPreconnectedSpace_prod_iff.1 h).1,
    not_regularSpace_prod_prop⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5170

end
end _Consolidated_078

-- Source: TbeOp5175.lean
section _Consolidated_079

/-!
# TBE-OP-5175: normal, connected, not 1st cnt, separable, not Lindelöf, weakly locally compact

We prove the row using `RightOrderOmegaOneTail (CofiniteTopology ℝ)`. The cofinite real line is
compact, separable, and not first countable. Attaching a right-order `ω₁` tail yields an
ultraconnected (hence normal and connected), separable, weakly locally compact space that is
neither Lindelöf nor first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5175

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5175 holds: `RightOrderOmegaOneTail (CofiniteTopology ℝ)` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x032NormalAndConnectedAndNotFirstCountableAndSeparaH062151 := by
  have : TopologicalSpace.SeparableSpace (_root_.CofiniteTopology ℝ) := CofiniteReal.separableSpace
  have hNorm : NormalSpace (RightOrderOmegaOneTail (_root_.CofiniteTopology ℝ)) := by
    refine ⟨fun s t hs ht hst ↦ ?_⟩
    rcases Set.eq_empty_or_nonempty s with rfl | ⟨x, hx⟩
    · exact ⟨∅, Set.univ, isOpen_empty, isOpen_univ, Set.empty_subset _, Set.subset_univ _,
        disjoint_bot_left⟩
    · rcases Set.eq_empty_or_nonempty t with rfl | ⟨y, hy⟩
      · exact ⟨Set.univ, ∅, isOpen_univ, isOpen_empty, Set.subset_univ _, Set.empty_subset _,
          disjoint_bot_right⟩
      · obtain ⟨z, hzx, hzy⟩ :=
          UltraconnectedSpace.closure_inter_closure_nonempty x y
        have hz1 : z ∈ s := hs.closure_subset_iff.2 (Set.singleton_subset_iff.2 hx) hzx
        have hz2 : z ∈ t := ht.closure_subset_iff.2 (Set.singleton_subset_iff.2 hy) hzy
        exact (Set.disjoint_left.1 hst hz1 hz2).elim
  refine ⟨RightOrderOmegaOneTail (_root_.CofiniteTopology ℝ), inferInstance,
    inferInstance,
    rot_not_firstCountableTopology CofiniteReal.not_firstCountableTopology,
    RightOrderOmegaOneTail.not_lindelofSpace,
    hNorm,
    rot_separableSpace_of_nonempty,
    rot_weaklyLocallyCompactSpace_of_compact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5175

end
end _Consolidated_079

-- Source: TbeOp5193.lean
section _Consolidated_080

/-!
# TBE-OP-5193: completely normal, connected, not 1st cnt, separable, not Lindelöf

We prove the row using `WedgeAt LeftRay RealCollapseInt ⊥ star`, where `RealCollapseInt` is the
quotient of `ℝ` collapsing `ℤ` to a single point `star`. The quotient map is closed and surjective
onto a `T₁` space, so `RealCollapseInt` is completely normal, connected, separable, and (by
diagonalisation across `ℤ`) not first countable. Wedging with `LeftRay` at `⊥` preserves complete
normality, connectedness, separability, and failure of first countability, while destroying the
Lindelöf property. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5193

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

private def intSet : Set ℝ := Set.range ((↑) : ℤ → ℝ)

private theorem isClosed_intSet : IsClosed intSet := by
  rw [← isOpen_compl_iff]
  rw [Metric.isOpen_iff]
  intro x hx
  let k : ℤ := ⌊x⌋
  have h1 : (k : ℝ) < x := lt_of_le_of_ne (Int.floor_le x) (fun h ↦ hx ⟨k, h⟩)
  have h2 : x < (k : ℝ) + 1 := Int.lt_floor_add_one x
  refine ⟨min (x - k) (k + 1 - x), lt_min (by linarith) (by linarith), fun y hy ⟨m, hm⟩ ↦ ?_⟩
  rw [Metric.mem_ball, Real.dist_eq] at hy
  have hlt1 : |y - x| < x - k := lt_of_lt_of_le hy (min_le_left _ _)
  have hlt2 : |y - x| < k + 1 - x := lt_of_lt_of_le hy (min_le_right _ _)
  rw [abs_lt] at hlt1 hlt2
  have hm1 : (k : ℝ) < (m : ℝ) := by linarith
  have hm2 : (m : ℝ) < (k : ℝ) + 1 := by linarith
  have hm1' : k < m := by exact_mod_cast hm1
  have hm2' : m < k + 1 := by exact_mod_cast hm2
  omega

private inductive RealCollapseInt : Type
  | star : RealCollapseInt
  | nonint : {x : ℝ // x ∉ intSet} → RealCollapseInt

private noncomputable def q : ℝ → RealCollapseInt := fun x ↦ by
  classical
  exact if h : x ∈ intSet then .star else .nonint ⟨x, h⟩

private theorem q_eq_star_of_mem {x : ℝ} (h : x ∈ intSet) : q x = .star := by
  classical
  simp [q, h]

private theorem q_eq_nonint_of_notMem {x : ℝ} (h : x ∉ intSet) : q x = .nonint ⟨x, h⟩ := by
  classical
  simp [q, h]

private theorem q_surjective : Function.Surjective q := by
  rintro (_ | ⟨x, hx⟩)
  · exact ⟨0, q_eq_star_of_mem ⟨0, by norm_cast⟩⟩
  · exact ⟨x, q_eq_nonint_of_notMem hx⟩

private noncomputable instance : TopologicalSpace RealCollapseInt :=
  TopologicalSpace.coinduced q inferInstance

private theorem isQuotientMap_q : Topology.IsQuotientMap q := ⟨⟨rfl⟩, q_surjective⟩

private theorem continuous_q : Continuous q := isQuotientMap_q.continuous

private theorem q_preimage_star : q ⁻¹' {.star} = intSet := by
  ext x
  by_cases h : x ∈ intSet
  · simp [q_eq_star_of_mem h, h]
  · simp [q_eq_nonint_of_notMem h, h]

private theorem q_preimage_nonint (x : {x : ℝ // x ∉ intSet}) :
    q ⁻¹' {.nonint x} = {x.val} := by
  ext y
  by_cases h : y ∈ intSet
  · simp only [Set.mem_preimage, q_eq_star_of_mem h, Set.mem_singleton_iff, reduceCtorEq,
      false_iff]
    rintro rfl
    exact x.property h
  · simp [q_eq_nonint_of_notMem h, Subtype.ext_iff]

private theorem t1Space_collapse : T1Space RealCollapseInt := by
  refine ⟨fun p ↦ ?_⟩
  rw [← isQuotientMap_q.isClosed_preimage]
  cases p with
  | star =>
    rw [q_preimage_star]
    exact isClosed_intSet
  | nonint x =>
    rw [q_preimage_nonint]
    exact isClosed_singleton

private theorem isClosedMap_q : IsClosedMap q := by
  intro F hF
  rw [← isQuotientMap_q.isClosed_preimage]
  by_cases h : (F ∩ intSet).Nonempty
  · have heq : q ⁻¹' (q '' F) = F ∪ intSet := by
      ext x
      constructor
      · rintro ⟨y, hyF, hyx⟩
        by_cases hx : x ∈ intSet
        · exact Or.inr hx
        · by_cases hy : y ∈ intSet
          · simp [q, hx, hy] at hyx
          · simp only [q, hx, hy, ↓reduceDIte, RealCollapseInt.nonint.injEq, Subtype.mk.injEq]
              at hyx
            exact Or.inl (hyx ▸ hyF)
      · rintro (hxF | hxI)
        · exact ⟨x, hxF, rfl⟩
        · obtain ⟨y, hyF, hyI⟩ := h
          exact ⟨y, hyF, by simp [q, hyI, hxI]⟩
    rw [heq]
    exact hF.union isClosed_intSet
  · have heq : q ⁻¹' (q '' F) = F := by
      ext x
      constructor
      · rintro ⟨y, hyF, hyx⟩
        have hyI : y ∉ intSet := fun hyI ↦ h ⟨y, hyF, hyI⟩
        by_cases hxI : x ∈ intSet
        · simp [q, hyI, hxI] at hyx
        · simp only [q, hyI, hxI, ↓reduceDIte, RealCollapseInt.nonint.injEq, Subtype.mk.injEq]
            at hyx
          exact hyx ▸ hyF
      · intro hxF
        exact ⟨x, hxF, rfl⟩
    rw [heq]
    exact hF

private theorem completelyNormalSpace_collapse : CompletelyNormalSpace RealCollapseInt := by
  classical
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  have hA' : Disjoint (closure (q ⁻¹' A)) (q ⁻¹' B) :=
    Set.disjoint_left.2 fun x hx1 hx2 ↦
      Set.disjoint_left.1 hAB (continuous_q.closure_preimage_subset A hx1) hx2
  have hB' : Disjoint (q ⁻¹' A) (closure (q ⁻¹' B)) :=
    Set.disjoint_left.2 fun x hx1 hx2 ↦
      Set.disjoint_left.1 hBA hx1 (continuous_q.closure_preimage_subset B hx2)
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hA' hB')
  let U' : Set ℝ := if RealCollapseInt.star ∈ A then U else U \ intSet
  let V' : Set ℝ := if RealCollapseInt.star ∈ B then V else V \ intSet
  have hU'o : IsOpen U' := by
    dsimp [U']
    split_ifs
    · exact hUo
    · exact hUo.sdiff isClosed_intSet
  have hV'o : IsOpen V' := by
    dsimp [V']
    split_ifs
    · exact hVo
    · exact hVo.sdiff isClosed_intSet
  have hAU' : q ⁻¹' A ⊆ U' := by
    intro x hx
    dsimp [U']
    split_ifs with hstar
    · exact hAU hx
    · refine ⟨hAU hx, fun hxI ↦ hstar ?_⟩
      simpa [q_eq_star_of_mem hxI] using hx
  have hBV' : q ⁻¹' B ⊆ V' := by
    intro x hx
    dsimp [V']
    split_ifs with hstar
    · exact hBV hx
    · refine ⟨hBV hx, fun hxI ↦ hstar ?_⟩
      simpa [q_eq_star_of_mem hxI] using hx
  have hU'sat : q ⁻¹' (q '' U') = U' := by
    ext x
    constructor
    · rintro ⟨y, hyU', hyx⟩
      by_cases hxI : x ∈ intSet
      · by_cases hstar : RealCollapseInt.star ∈ A
        · exact hAU' (by simpa [q_eq_star_of_mem hxI] using hstar)
        · by_cases hyI : y ∈ intSet
          · simp only [U', hstar, ↓reduceIte] at hyU'
            exact (hyU'.2 hyI).elim
          · simp [q_eq_star_of_mem hxI, q_eq_nonint_of_notMem hyI] at hyx
      · by_cases hyI : y ∈ intSet
        · simp [q_eq_nonint_of_notMem hxI, q_eq_star_of_mem hyI] at hyx
        · rw [q_eq_nonint_of_notMem hxI, q_eq_nonint_of_notMem hyI] at hyx
          have : y = x := congrArg Subtype.val (RealCollapseInt.nonint.inj hyx)
          exact this ▸ hyU'
    · intro hxU'; exact ⟨x, hxU', rfl⟩
  have hV'sat : q ⁻¹' (q '' V') = V' := by
    ext x
    constructor
    · rintro ⟨y, hyV', hyx⟩
      by_cases hxI : x ∈ intSet
      · by_cases hstar : RealCollapseInt.star ∈ B
        · exact hBV' (by simpa [q_eq_star_of_mem hxI] using hstar)
        · by_cases hyI : y ∈ intSet
          · simp only [V', hstar, ↓reduceIte] at hyV'
            exact (hyV'.2 hyI).elim
          · simp [q_eq_star_of_mem hxI, q_eq_nonint_of_notMem hyI] at hyx
      · by_cases hyI : y ∈ intSet
        · simp [q_eq_nonint_of_notMem hxI, q_eq_star_of_mem hyI] at hyx
        · rw [q_eq_nonint_of_notMem hxI, q_eq_nonint_of_notMem hyI] at hyx
          have : y = x := congrArg Subtype.val (RealCollapseInt.nonint.inj hyx)
          exact this ▸ hyV'
    · intro hxV'; exact ⟨x, hxV', rfl⟩
  have hqU'o : IsOpen (q '' U') := by
    rw [← isQuotientMap_q.isOpen_preimage, hU'sat]; exact hU'o
  have hqV'o : IsOpen (q '' V') := by
    rw [← isQuotientMap_q.isOpen_preimage, hV'sat]; exact hV'o
  have hUV' : Disjoint U' V' := by
    refine Set.disjoint_left.2 fun x hxU' hxV' ↦ ?_
    have h1 : x ∈ U := by
      dsimp [U'] at hxU'
      split_ifs at hxU'
      · exact hxU'
      · exact hxU'.1
    have h2 : x ∈ V := by
      dsimp [V'] at hxV'
      split_ifs at hxV'
      · exact hxV'
      · exact hxV'.1
    exact Set.disjoint_left.1 hUV h1 h2
  refine separatedNhds_iff_disjoint.1 ⟨q '' U', q '' V', hqU'o, hqV'o, ?_, ?_, ?_⟩
  · intro p hp
    obtain ⟨x, rfl⟩ := q_surjective p
    exact ⟨x, hAU' hp, rfl⟩
  · intro p hp
    obtain ⟨x, rfl⟩ := q_surjective p
    exact ⟨x, hBV' hp, rfl⟩
  · refine Set.disjoint_left.2 fun p hpU hpV ↦ ?_
    obtain ⟨x, rfl⟩ := q_surjective p
    have hxU : x ∈ U' := hU'sat ▸ hpU
    have hxV : x ∈ V' := hV'sat ▸ hpV
    exact Set.disjoint_left.1 hUV' hxU hxV

private theorem not_firstCountableTopology_collapse :
    ¬FirstCountableTopology RealCollapseInt := by
  intro hfc
  obtain ⟨U, hU⟩ := (nhds (.star : RealCollapseInt)).exists_antitone_basis
  have hstep : ∀ n : ℕ, ∃ ε : ℝ, 0 < ε ∧ ε < 1 / 4 ∧
      Metric.ball (n : ℝ) ε ⊆ q ⁻¹' U n := fun n ↦ by
    have hqn : q (n : ℝ) = .star := q_eq_star_of_mem ⟨(n : ℤ), by norm_cast⟩
    have hnhd : q ⁻¹' U n ∈ nhds (n : ℝ) :=
      continuous_q.continuousAt (x := (n : ℝ)) (hqn ▸ hU.mem n)
    obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 hnhd
    exact ⟨min (δ / 2) (1 / 8), lt_min (half_pos hδ) (by norm_num),
      (min_le_right _ _).trans_lt (by norm_num),
      (Metric.ball_subset_ball ((min_le_left _ _).trans (half_lt_self hδ).le)).trans hball⟩
  choose ε hεpos hεlt hεsub using hstep
  let pts : Set ℝ := Set.range fun n : ℕ ↦ (n : ℝ) + ε n / 2
  have hptsClosed : IsClosed pts := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    let N : ℕ := Int.toNat (max (⌊x⌋ + 2) 0)
    let F : Set ℝ := (fun n : ℕ ↦ (n : ℝ) + ε n / 2) '' (Finset.range N : Set ℕ)
    have hFclosed : IsClosed F := ((Finset.range N).finite_toSet.image _).isClosed
    have hxF : x ∉ F := fun ⟨n, _, hn⟩ ↦ hx ⟨n, hn⟩
    refine Filter.mem_of_superset
      ((Metric.isOpen_ball.inter hFclosed.isOpen_compl).mem_nhds
        ⟨Metric.mem_ball_self (by norm_num : (0 : ℝ) < 1 / 2), hxF⟩) ?_
    rintro y ⟨hyball, hyF⟩ ⟨n, rfl⟩
    apply hyF
    refine ⟨n, Finset.mem_range.2 ?_, rfl⟩
    rw [Metric.mem_ball, Real.dist_eq] at hyball
    have h1 : |(n : ℝ) + ε n / 2 - x| < 1 / 2 := hyball
    have h2 : (n : ℝ) + ε n / 2 - x < 1 / 2 := (abs_lt.1 h1).2
    have h3 : x < (⌊x⌋ : ℝ) + 1 := Int.lt_floor_add_one x
    have h4 : 0 < ε n := hεpos n
    have h5 : ((n : ℤ) : ℝ) < ((⌊x⌋ + 2 : ℤ) : ℝ) := by push_cast; linarith
    have h6 : (n : ℤ) < ⌊x⌋ + 2 := by exact_mod_cast h5
    omega
  have hptsDisj : Disjoint pts intSet := by
    refine Set.disjoint_left.2 ?_
    rintro _ ⟨n, rfl⟩ ⟨m, hm⟩
    have h1 : 0 < ε n := hεpos n
    have h2 : ε n < 1 / 4 := hεlt n
    have hm1 : ((n : ℤ) : ℝ) < (m : ℝ) := by push_cast; linarith
    have hm2 : (m : ℝ) < ((n + 1 : ℤ) : ℝ) := by push_cast; linarith
    have hm1' : (n : ℤ) < m := by exact_mod_cast hm1
    have hm2' : m < (n : ℤ) + 1 := by exact_mod_cast hm2
    omega
  let W : Set RealCollapseInt := q '' ptsᶜ
  have hWpre : q ⁻¹' W = ptsᶜ := by
    ext x
    constructor
    · rintro ⟨y, hy, hyx⟩
      by_cases hxI : x ∈ intSet
      · exact Set.disjoint_right.1 hptsDisj hxI
      · by_cases hyI : y ∈ intSet
        · simp [q_eq_nonint_of_notMem hxI, q_eq_star_of_mem hyI] at hyx
        · rw [q_eq_nonint_of_notMem hxI, q_eq_nonint_of_notMem hyI] at hyx
          have : y = x := congrArg Subtype.val (RealCollapseInt.nonint.inj hyx)
          exact this ▸ hy
    · intro hx; exact ⟨x, hx, rfl⟩
  have hWopen : IsOpen W := by
    rw [← isQuotientMap_q.isOpen_preimage, hWpre]
    exact hptsClosed.isOpen_compl
  have hstarW : RealCollapseInt.star ∈ W :=
    ⟨0, Set.disjoint_right.1 hptsDisj ⟨0, by norm_num⟩, q_eq_star_of_mem ⟨0, by norm_num⟩⟩
  obtain ⟨n, hn⟩ := hU.mem_iff.1 (hWopen.mem_nhds hstarW)
  have hptU : q ((n : ℝ) + ε n / 2) ∈ U n := by
    apply hεsub n
    rw [Metric.mem_ball, Real.dist_eq]
    have h1 : 0 < ε n := hεpos n
    rw [add_sub_cancel_left, abs_of_pos (half_pos h1)]
    linarith
  have hptW : (n : ℝ) + ε n / 2 ∈ q ⁻¹' W := hn hptU
  rw [hWpre] at hptW
  exact hptW ⟨n, rfl⟩

/-- TBE-OP-5193 holds: `WedgeAt LeftRay RealCollapseInt ⊥ star` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x055CompletelyNormalAndConnectedAndNotFirstCountablHCC34AF := by
  have : T1Space RealCollapseInt := t1Space_collapse
  have : CompletelyNormalSpace RealCollapseInt := completelyNormalSpace_collapse
  have : PreconnectedSpace RealCollapseInt :=
    ⟨by
      rw [← q_surjective.range_eq]
      exact isPreconnected_range continuous_q⟩
  have : TopologicalSpace.SeparableSpace RealCollapseInt :=
    q_surjective.denseRange.separableSpace continuous_q
  refine ⟨WedgeAt LeftRay RealCollapseInt (⊥ : LeftRay) RealCollapseInt.star, inferInstance,
    leftRayWedge_completelyNormalSpace,
    WedgeAt.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    fun _ ↦ not_firstCountableTopology_collapse
      (leftRayWedge_firstCountableTopology_right (Y := RealCollapseInt)
        (y₀ := RealCollapseInt.star)),
    fun _ ↦ LeftRay.not_lindelofSpace
      (wedgeAt_lindelofSpace_left (X := LeftRay) (Y := RealCollapseInt)
        (x₀ := ⊥) (y₀ := RealCollapseInt.star)),
    leftRayWedge_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5193

end
end _Consolidated_080
