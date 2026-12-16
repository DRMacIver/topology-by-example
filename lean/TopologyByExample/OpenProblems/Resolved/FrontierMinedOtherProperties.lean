/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

import Mathlib.Topology.Order.WithTop
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Spaces.DoubleOriginPlane
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MillerCorkscrewAttachments
public import TopologyByExample.Spaces.ModifiedTelophase
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RadialMetric
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.ScatteredOmegaOneInterval
public import TopologyByExample.Spaces.SeqCompactNonUrysohn
public import TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.TopologistsSineCurveChain
public import TopologyByExample.Spaces.TwoLimitLattice
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.DeletedDiscArcs
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DoubleOriginPlaneArcs
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.WedgeAndTailProperties

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedOtherProperties`

Consolidated from 66 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp4861.lean
section _Consolidated_001

/-!
# A separable regular space that is not completely regular

Problem TBE-OP-4861 asks for a regular space that is separable but not completely regular.

The deleted rational Bernstein–Niemytzki corkscrew is such a space. Its building block is the
subspace of the Niemytzki plane consisting of the whole `x`-axis and the points of the open upper
half-plane with rational coordinates. Copies of it indexed by the integers are glued alternately
along a Bernstein set of the axis and along its complement, and an ideal end point is added at
the top. The gluing preserves regularity, the rational points of all levels form a countable dense
set, and every continuous real function takes the same value at the two ideal ends of the
undeleted corkscrew, which rules out complete regularity once the lower end is removed. The space
is moreover Hausdorff (indeed functionally Hausdorff), so the example is not a degenerate one.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4861

open TopologyByExample.S2MillerRefinements

/-- The deleted rational Bernstein–Niemytzki corkscrew is Hausdorff. -/
theorem t2Space : T2Space DeletedRatNiemytzkiCorkscrew := inferInstance

/-- There is a regular, separable space that is not completely regular. -/
theorem proved :
    TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier07RegularAndNotT35AndSeparable :=
  ⟨DeletedRatNiemytzkiCorkscrew, inferInstance, inferInstance,
    DeletedRatNiemytzkiCorkscrew.not_completelyRegularSpace, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4861

end
end _Consolidated_001

-- Source: TbeOp5152.lean
section _Consolidated_002

/-!
# TBE-OP-5152: completely normal, countably compact, not perfectly normal, not WLC

We prove the row using `LongRay ⊕ CountableCofinalityOrdinalsSpace`. Both summands are completely
normal and sequentially compact (hence countably compact), `LongRay` is not perfectly normal, and
`CountableCofinalityOrdinalsSpace` is not weakly locally compact. A short argument; not claimed
as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5152

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces

/-- TBE-OP-5152 holds: `LongRay ⊕ CountableCofinalityOrdinalsSpace` is completely normal, countably
compact, not perfectly normal, and not weakly locally compact. -/
theorem proved :
    OtherPropertiesRowMUA4x003CompletelyNormalAndNotPerfectlyNormalAndCountabH2ECEA0 := by
  refine ⟨LongRay ⊕ CountableCofinalityOrdinalsSpace, inferInstance,
    completelyNormalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    countablyCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ LongRay.not_perfectlyNormalSpace (perfectlyNormalSpace_sum_iff.1 h).1,
    fun h ↦ countableCofinalityOrdinals_not_wlc (weaklyLocallyCompactSpace_sum_iff.1 h).2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5152

end
end _Consolidated_002

-- Source: TbeOp5153.lean
section _Consolidated_003

/-!
# TBE-OP-5153: completely normal, not perfectly normal, sequentially compact, not WLC

We prove the row using `LongRay ⊕ CountableCofinalityOrdinalsSpace`. Both summands are completely
normal and sequentially compact, `LongRay` is not perfectly normal, and
`CountableCofinalityOrdinalsSpace` is not weakly locally compact. A short argument; not claimed
as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5153

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces

/-- TBE-OP-5153 holds: `LongRay ⊕ CountableCofinalityOrdinalsSpace` is completely normal, not
perfectly normal, sequentially compact, and not weakly locally compact. -/
theorem proved :
    OtherPropertiesRowMUA4x004CompletelyNormalAndNotPerfectlyNormalAndSequentHE411A6 := by
  refine ⟨LongRay ⊕ CountableCofinalityOrdinalsSpace, inferInstance,
    completelyNormalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ LongRay.not_perfectlyNormalSpace (perfectlyNormalSpace_sum_iff.1 h).1,
    seqCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ countableCofinalityOrdinals_not_wlc (weaklyLocallyCompactSpace_sum_iff.1 h).2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5153

end
end _Consolidated_003

-- Source: TbeOp5173.lean
section _Consolidated_004

/-!
# TBE-OP-5173: regular, totally disconnected, not zero-dimensional, countably compact

We prove the row using `RegularNotCompletelyRegular.SquareCorkscrew.Corkscrew`. It is regular,
`T₁`, sequentially compact (hence countably compact), and not completely regular (hence not
zero-dimensional, as every zero-dimensional `T₁` space is completely regular). We show it is
totally disconnected: every non-ideal point has saturated clopen neighbourhoods contained in at
most two adjacent layers separating it from any other point, while the two ideal ends are
separated by disjoint open neighbourhoods. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5173

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.RegularNotCompletelyRegular.SquareCorkscrew

private noncomputable def cone (α : OmegaOne) : Set (OnePoint OmegaOne) :=
  ((↑) : OmegaOne → OnePoint OmegaOne) '' Set.Iic α

private theorem isClopen_cone (α : OmegaOne) : IsClopen (cone α) := by
  have hIicComp : IsCompact (Set.Iic α) := by
    have : Set.Iic α = Set.Icc ⊥ α := by ext x; simp
    rw [this]
    exact isCompact_Icc
  have hIicOpen : IsOpen (Set.Iic α) := by
    rw [← Order.Iio_succ]
    exact isOpen_Iio
  exact ⟨(hIicComp.image OnePoint.continuous_coe).isClosed, OnePoint.isOpen_image_coe.2 hIicOpen⟩

private theorem coe_mem_cone_iff {α β : OmegaOne} :
    (β : OnePoint OmegaOne) ∈ cone α ↔ β ≤ α := by
  simp [cone, OnePoint.coe_injective.eq_iff]

private theorem infty_notMem_cone (α : OmegaOne) : (∞ : OnePoint OmegaOne) ∉ cone α := by
  rintro ⟨_, _, h⟩
  exact OnePoint.coe_ne_infty _ h

private theorem exists_clopen_onePoint_omegaOne (x y : OnePoint OmegaOne) (hxy : x ≠ y) :
    ∃ U : Set (OnePoint OmegaOne), IsClopen U ∧ x ∈ U ∧ y ∉ U := by
  induction x using OnePoint.rec with
  | coe α =>
    induction y using OnePoint.rec with
    | infty =>
      exact ⟨cone α, isClopen_cone α, coe_mem_cone_iff.2 le_rfl, infty_notMem_cone α⟩
    | coe β =>
      have hαβ : α ≠ β := fun h ↦ hxy (by rw [h])
      rcases lt_or_gt_of_ne hαβ with hlt | hgt
      · exact ⟨cone α, isClopen_cone α, coe_mem_cone_iff.2 le_rfl,
          fun h ↦ not_lt_of_ge (coe_mem_cone_iff.1 h) hlt⟩
      · exact ⟨(cone β)ᶜ, (isClopen_cone β).compl,
          fun h ↦ not_lt_of_ge (coe_mem_cone_iff.1 h) hgt,
          fun h ↦ h (coe_mem_cone_iff.2 le_rfl)⟩
  | infty =>
    induction y using OnePoint.rec with
    | infty => exact (hxy rfl).elim
    | coe β =>
      exact ⟨(cone β)ᶜ, (isClopen_cone β).compl, infty_notMem_cone β,
        fun h ↦ h (coe_mem_cone_iff.2 le_rfl)⟩

private theorem shrink_plank_clopen (y : Plank) (W : Set Plank) (hW : IsClopen W) (hyW : y ∈ W)
    (q : Corkscrew) :
    ∃ V : Set Plank, IsClopen V ∧ y ∈ V ∧ V ⊆ W ∧
      ∀ k' z, q = DoubleJones.Space.point k' z → z ∈ V → z = y := by
  rcases q with _ | _ | ⟨k', z⟩
  · exact ⟨W, hW, hyW, Set.Subset.rfl, fun _ _ h _ ↦ by cases h⟩
  · exact ⟨W, hW, hyW, Set.Subset.rfl, fun _ _ h _ ↦ by cases h⟩
  · by_cases hyz : y = z
    · refine ⟨W, hW, hyW, Set.Subset.rfl, fun _ w h _ ↦ ?_⟩
      exact ((DoubleJones.Space.point.inj h).2.symm).trans hyz.symm
    · have hval : y.val ≠ z.val := fun h ↦ hyz (Subtype.ext h)
      by_cases h1 : y.val.1 ≠ z.val.1
      · obtain ⟨A, hA, hyA, hzA⟩ := exists_clopen_onePoint_omegaOne y.val.1 z.val.1 h1
        let V : Set Plank := W ∩ {w : Plank | w.val.1 ∈ A}
        have hV : IsClopen V :=
          hW.inter (hA.preimage (continuous_fst.comp continuous_subtypeVal))
        refine ⟨V, hV, ⟨hyW, hyA⟩, Set.inter_subset_left, fun _ w hw hwV ↦ ?_⟩
        exact (hzA ((DoubleJones.Space.point.inj hw).2.symm ▸ hwV.2)).elim
      · push Not at h1
        have h2 : y.val.2 ≠ z.val.2 := fun h2 ↦ hval (Prod.ext h1 h2)
        obtain ⟨B, hB, hyB, hzB⟩ := exists_clopen_onePoint_omegaOne y.val.2 z.val.2 h2
        let V : Set Plank := W ∩ {w : Plank | w.val.2 ∈ B}
        have hV : IsClopen V :=
          hW.inter (hB.preimage (continuous_snd.comp continuous_subtypeVal))
        refine ⟨V, hV, ⟨hyW, hyB⟩, Set.inter_subset_left, fun _ w hw hwV ↦ ?_⟩
        exact (hzB ((DoubleJones.Space.point.inj hw).2.symm ▸ hwV.2)).elim

private theorem isClopen_of_bounded_layers (U : Set Corkscrew)
    (hneg : DoubleJones.Space.neg ∉ U) (hpos : DoubleJones.Space.pos ∉ U)
    (M : ℤ) (hbd : ∀ n : ℤ, |n| > M → gluing.chart n ⁻¹' U = ∅)
    (hcl : ∀ n : ℤ, IsClopen (gluing.chart n ⁻¹' U)) : IsClopen U := by
  rw [← gluing.isQuotientMap.isClopen_preimage]
  refine ⟨DoubleJones.Raw.isClosed_iff.2 ⟨fun n ↦ (hcl n).isClosed, ?_, ?_⟩,
    DoubleJones.Raw.isOpen_iff.2 ⟨fun n ↦ (hcl n).isOpen, ?_, ?_⟩⟩
  · intro _
    refine ⟨-(max M 0) - 1, fun n hn y hy ↦ ?_⟩
    have habs : |n| > M := by
      have : n ≤ -M - 1 := by omega
      rw [abs_of_neg (by omega)]
      omega
    have hmem : y ∈ gluing.chart n ⁻¹' U := hy
    rw [hbd n habs] at hmem
    exact hmem
  · intro _
    refine ⟨max M 0 + 1, fun n hn y hy ↦ ?_⟩
    have habs : |n| > M := by
      have : n ≥ M + 1 := by omega
      rw [abs_of_nonneg (by omega)]
      omega
    have hmem : y ∈ gluing.chart n ⁻¹' U := hy
    rw [hbd n habs] at hmem
    exact hmem
  · intro h
    exact (hneg h).elim
  · intro h
    exact (hpos h).elim

private theorem isClopen_pair_layers (V : Set Plank) (hV : IsClopen V) (m₁ m₂ : ℤ)
    (hpre : ∀ n : ℤ, gluing.chart n ⁻¹'
      {p : Corkscrew | ∃ w ∈ V, p = gluing.chart m₁ w ∨ p = gluing.chart m₂ w} =
      if n = m₁ ∨ n = m₂ then V else ∅) :
    IsClopen {p : Corkscrew | ∃ w ∈ V, p = gluing.chart m₁ w ∨ p = gluing.chart m₂ w} := by
  refine isClopen_of_bounded_layers _ (by rintro ⟨_, _, h | h⟩ <;> cases h)
    (by rintro ⟨_, _, h | h⟩ <;> cases h) (max |m₁| |m₂| + 1) (fun n hn ↦ ?_) fun n ↦ ?_
  · rw [hpre n]
    have : ¬(n = m₁ ∨ n = m₂) := by
      rintro (h1 | h2)
      · rw [h1] at hn
        linarith [le_max_left |m₁| |m₂|]
      · rw [h2] at hn
        linarith [le_max_right |m₁| |m₂|]
    simp [this]
  · rw [hpre n]
    split_ifs
    · exact hV
    · exact isClopen_empty

private theorem exists_clopen_point_sep (k : ℤ) (y : Plank) (q : Corkscrew)
    (hq : q ≠ DoubleJones.Space.point k y) :
    ∃ U : Set Corkscrew, IsClopen U ∧ DoubleJones.Space.point k y ∈ U ∧ q ∉ U := by
  by_cases hH : y ∈ gluing.H
  · have hy1 : y.val.1 ≠ ∞ := fun h1 ↦ y.property (Prod.ext h1 hH)
    obtain ⟨α, hα⟩ : ∃ α : OmegaOne, y.val.1 = α := by
      rcases h : y.val.1 with _ | α
      · exact (hy1 h).elim
      · exact ⟨α, rfl⟩
    let W : Set Plank := {w : Plank | w.val.1 ∈ cone α}
    have hW : IsClopen W :=
      (isClopen_cone α).preimage (continuous_fst.comp continuous_subtypeVal)
    have hWdisjK : ∀ w ∈ W, w ∉ gluing.K := fun w hw hwK ↦ by
      have : w.val.1 ∈ cone α := hw
      rw [show w.val.1 = ∞ from hwK] at this
      exact infty_notMem_cone α this
    obtain ⟨V, hV, hyV, hVW, hqV⟩ :=
      shrink_plank_clopen y W hW (by simp [W, hα, coe_mem_cone_iff]) q
    let U : Set Corkscrew :=
      {p : Corkscrew | ∃ w ∈ V, p = gluing.chart (2 * k) w ∨ p = gluing.chart (2 * k + 1) w}
    have hpre : ∀ n : ℤ, gluing.chart n ⁻¹' U =
        if n = 2 * k ∨ n = 2 * k + 1 then V else ∅ := fun n ↦ by
      ext w
      simp only [Set.mem_preimage, U, Set.mem_ofPred_eq]
      constructor
      · rintro ⟨w', hw'V, h1 | h1⟩
        · obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj h1
          have hwK : w ∉ gluing.K := hWdisjK w (hVW hw'V)
          by_cases hwH : w ∈ gluing.H
          · simp only [DoubleJones.Data.slot, hwH, ↓reduceIte] at hs
            have : n = 2 * k ∨ n = 2 * k + 1 := by omega
            simp [this, hw'V]
          · simp only [DoubleJones.Data.slot, hwH, hwK, ↓reduceIte] at hs
            simp [hs, hw'V]
        · obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj h1
          have hwK : w ∉ gluing.K := hWdisjK w (hVW hw'V)
          by_cases hwH : w ∈ gluing.H
          · simp only [DoubleJones.Data.slot, hwH, ↓reduceIte] at hs
            have : n = 2 * k ∨ n = 2 * k + 1 := by omega
            simp [this, hw'V]
          · simp only [DoubleJones.Data.slot, hwH, hwK, ↓reduceIte] at hs
            simp [hs, hw'V]
      · split_ifs with hn
        · intro hwV
          rcases hn with rfl | rfl
          · exact ⟨w, hwV, Or.inl rfl⟩
          · exact ⟨w, hwV, Or.inr rfl⟩
        · intro h; exact h.elim
    refine ⟨U, isClopen_pair_layers V hV (2 * k) (2 * k + 1) hpre,
      ⟨y, hyV, Or.inl (by simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hH])⟩, ?_⟩
    rintro ⟨w, hwV, h1 | h1⟩
    · have hwy : w = y := hqV _ w h1 hwV
      subst hwy
      exact hq (h1.trans (by simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hH]))
    · have hwy : w = y := hqV _ w h1 hwV
      subst hwy
      have hdiv : (2 * k + 1) / 2 = k := by omega
      exact hq (h1.trans (by simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hH, hdiv]))
  · by_cases hK : y ∈ gluing.K
    · have hy2 : y.val.2 ≠ ∞ := fun h2 ↦ y.property (Prod.ext hK h2)
      obtain ⟨β, hβ⟩ : ∃ β : OmegaOne, y.val.2 = β := by
        rcases h : y.val.2 with _ | β
        · exact (hy2 h).elim
        · exact ⟨β, rfl⟩
      let W : Set Plank := {w : Plank | w.val.2 ∈ cone β}
      have hW : IsClopen W :=
        (isClopen_cone β).preimage (continuous_snd.comp continuous_subtypeVal)
      have hWdisjH : ∀ w ∈ W, w ∉ gluing.H := fun w hw hwH ↦ by
        have : w.val.2 ∈ cone β := hw
        rw [show w.val.2 = ∞ from hwH] at this
        exact infty_notMem_cone β this
      obtain ⟨V, hV, hyV, hVW, hqV⟩ :=
        shrink_plank_clopen y W hW (by simp [W, hβ, coe_mem_cone_iff]) q
      let U : Set Corkscrew :=
        {p : Corkscrew | ∃ w ∈ V, p = gluing.chart (2 * k - 1) w ∨ p = gluing.chart (2 * k) w}
      have hpre : ∀ n : ℤ, gluing.chart n ⁻¹' U =
          if n = 2 * k - 1 ∨ n = 2 * k then V else ∅ := fun n ↦ by
        ext w
        simp only [Set.mem_preimage, U, Set.mem_ofPred_eq]
        constructor
        · rintro ⟨w', hw'V, h1 | h1⟩
          · obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj h1
            have hwH : w ∉ gluing.H := hWdisjH w (hVW hw'V)
            by_cases hwK : w ∈ gluing.K
            · simp only [DoubleJones.Data.slot, hwH, hwK, ↓reduceIte] at hs
              have : n = 2 * k - 1 ∨ n = 2 * k := by omega
              simp [this, hw'V]
            · simp only [DoubleJones.Data.slot, hwH, hwK, ↓reduceIte] at hs
              simp [hs, hw'V]
          · obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj h1
            have hwH : w ∉ gluing.H := hWdisjH w (hVW hw'V)
            by_cases hwK : w ∈ gluing.K
            · simp only [DoubleJones.Data.slot, hwH, hwK, ↓reduceIte] at hs
              have : n = 2 * k - 1 ∨ n = 2 * k := by omega
              simp [this, hw'V]
            · simp only [DoubleJones.Data.slot, hwH, hwK, ↓reduceIte] at hs
              simp [hs, hw'V]
        · split_ifs with hn
          · intro hwV
            rcases hn with rfl | rfl
            · exact ⟨w, hwV, Or.inl rfl⟩
            · exact ⟨w, hwV, Or.inr rfl⟩
          · intro h; exact h.elim
      have hdiv2 : (2 * k + 1) / 2 = k := by omega
      refine ⟨U, isClopen_pair_layers V hV (2 * k - 1) (2 * k) hpre,
        ⟨y, hyV, Or.inr (by simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hH, hK, hdiv2])⟩,
        ?_⟩
      rintro ⟨w, hwV, h1 | h1⟩
      · have hwy : w = y := hqV _ w h1 hwV
        subst hwy
        exact hq (h1.trans (by simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hH, hK]))
      · have hwy : w = y := hqV _ w h1 hwV
        subst hwy
        exact hq (h1.trans (by simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hH, hK, hdiv2]))
    · obtain ⟨α, hα⟩ : ∃ α : OmegaOne, y.val.1 = α := by
        rcases h : y.val.1 with _ | α
        · exact (hK h).elim
        · exact ⟨α, rfl⟩
      obtain ⟨β, hβ⟩ : ∃ β : OmegaOne, y.val.2 = β := by
        rcases h : y.val.2 with _ | β
        · exact (hH h).elim
        · exact ⟨β, rfl⟩
      let W : Set Plank := {w : Plank | w.val.1 ∈ cone α ∧ w.val.2 ∈ cone β}
      have hW : IsClopen W :=
        ((isClopen_cone α).preimage (continuous_fst.comp continuous_subtypeVal)).inter
          ((isClopen_cone β).preimage (continuous_snd.comp continuous_subtypeVal))
      have hWdisjH : ∀ w ∈ W, w ∉ gluing.H := fun w hw hwH ↦ by
        have : w.val.2 ∈ cone β := hw.2
        rw [show w.val.2 = ∞ from hwH] at this
        exact infty_notMem_cone β this
      have hWdisjK : ∀ w ∈ W, w ∉ gluing.K := fun w hw hwK ↦ by
        have : w.val.1 ∈ cone α := hw.1
        rw [show w.val.1 = ∞ from hwK] at this
        exact infty_notMem_cone α this
      obtain ⟨V, hV, hyV, hVW, hqV⟩ :=
        shrink_plank_clopen y W hW (by simp [W, hα, hβ, coe_mem_cone_iff]) q
      let U : Set Corkscrew := {p : Corkscrew | ∃ w ∈ V, p = gluing.chart k w}
      have hpre : ∀ n : ℤ, gluing.chart n ⁻¹' U = if n = k then V else ∅ := fun n ↦ by
        ext w
        simp only [Set.mem_preimage, U, Set.mem_ofPred_eq]
        constructor
        · rintro ⟨w', hw'V, h1⟩
          obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj h1
          have hwH : w ∉ gluing.H := hWdisjH w (hVW hw'V)
          have hwK : w ∉ gluing.K := hWdisjK w (hVW hw'V)
          simp only [DoubleJones.Data.slot, hwH, hwK, ↓reduceIte] at hs
          simp [hs, hw'V]
        · split_ifs with hn
          · intro hwV; subst hn; exact ⟨w, hwV, rfl⟩
          · intro h; exact h.elim
      have hUcl : IsClopen U := by
        refine isClopen_of_bounded_layers U (by rintro ⟨_, _, h⟩; cases h)
          (by rintro ⟨_, _, h⟩; cases h) (|k| + 1) (fun n hn ↦ ?_) fun n ↦ ?_
        · rw [hpre n]
          have : n ≠ k := fun h ↦ by subst h; linarith
          simp [this]
        · rw [hpre n]
          split_ifs
          · exact hV
          · exact isClopen_empty
      refine ⟨U, hUcl, ⟨y, hyV, by simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hH, hK]⟩,
        ?_⟩
      rintro ⟨w, hwV, h1⟩
      have hwy : w = y := hqV _ w h1 hwV
      subst hwy
      exact hq (h1.trans (by simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hH, hK]))

private theorem totallyDisconnectedSpace_corkscrew : TotallyDisconnectedSpace Corkscrew := by
  refine ⟨fun S _ hS x hx y hy ↦ ?_⟩
  by_contra hxy
  have hnotPt : ∀ (k : ℤ) (z : Plank), DoubleJones.Space.point k z ∈ S →
      ∀ q ∈ S, q = DoubleJones.Space.point k z := by
    intro k z hmem q hqS
    by_contra hne
    obtain ⟨U, hU, hzU, hqU⟩ := exists_clopen_point_sep k z q hne
    rcases isPreconnected_iff_subset_of_disjoint.1 hS U Uᶜ hU.isOpen hU.isClosed.isOpen_compl
      (fun w _ ↦ em (w ∈ U)) (by simp) with h1 | h2
    · exact hqU (h1 hqS)
    · exact h2 hmem hzU
  rcases x with _ | _ | ⟨k, z⟩
  · rcases y with _ | _ | ⟨k, z⟩
    · exact hxy rfl
    · obtain ⟨U, V, hUo, hVo, hnegU, hposV, hUV⟩ := t2_separation hxy
      have hcov : S ⊆ U ∪ V := fun w hw ↦ by
        rcases w with _ | _ | ⟨k, z⟩
        · exact Or.inl hnegU
        · exact Or.inr hposV
        · exact (by cases hnotPt k z hw .neg hx)
      rcases isPreconnected_iff_subset_of_disjoint.1 hS U V hUo hVo hcov
        (Set.eq_empty_of_subset_empty (Set.inter_subset_right.trans
          (Set.disjoint_iff_inter_eq_empty.1 hUV).subset)) with h1 | h2
      · exact Set.disjoint_left.1 hUV (h1 hy) hposV
      · exact Set.disjoint_left.1 hUV hnegU (h2 hx)
    · exact hxy (hnotPt k z hy .neg hx)
  · rcases y with _ | _ | ⟨k, z⟩
    · obtain ⟨U, V, hUo, hVo, hposU, hnegV, hUV⟩ := t2_separation hxy
      have hcov : S ⊆ U ∪ V := fun w hw ↦ by
        rcases w with _ | _ | ⟨k, z⟩
        · exact Or.inr hnegV
        · exact Or.inl hposU
        · exact (by cases hnotPt k z hw .pos hx)
      rcases isPreconnected_iff_subset_of_disjoint.1 hS U V hUo hVo hcov
        (Set.eq_empty_of_subset_empty (Set.inter_subset_right.trans
          (Set.disjoint_iff_inter_eq_empty.1 hUV).subset)) with h1 | h2
      · exact Set.disjoint_left.1 hUV (h1 hy) hnegV
      · exact Set.disjoint_left.1 hUV hposU (h2 hx)
    · exact hxy rfl
    · exact hxy (hnotPt k z hy .pos hx)
  · exact hxy (hnotPt k z hx y hy).symm

/-- TBE-OP-5173 holds: `RegularNotCompletelyRegular.SquareCorkscrew.Corkscrew` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA4x030RegularAndTotallyDisconnectedAndNotZeroDimensioH44ECBF :=
  ⟨Corkscrew, inferInstance,
    inferInstance, inferInstance,
    totallyDisconnectedSpace_corkscrew,
    fun _ ↦ not_completelyRegularSpace inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5173

end
end _Consolidated_004

-- Source: TbeOp5179.lean
section _Consolidated_005

/-!
# TBE-OP-5179: regular, path connected, separable, not Lindelöf, weakly locally compact

We prove the row using the punctured continuum cube `{f : ContinuumCube // f ≠ fun _ ↦ 1}`. As an
open subspace of the compact Hausdorff separable space `ContinuumCube = [0, 1]^{[0, 1]}`, it is
regular, locally compact (hence weakly locally compact), and separable. Every point joins to the
constant `0` function along the straight line `t ↦ t • f` avoiding `fun _ ↦ 1`, so it is path
connected; the open cover `{f | f r ≠ 1}` (`r ∈ [0, 1]`) has no countable subcover. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5179

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

private abbrev PuncturedCube : Type :=
  {f : ContinuumCube // f ≠ fun _ ↦ (1 : unitInterval)}

private theorem isOpen_punctured :
    IsOpen ({f : ContinuumCube | f ≠ fun _ ↦ (1 : unitInterval)}) := by
  have : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  exact isClosed_singleton.isOpen_compl

private theorem pathPreconnectedSpace_punctured : PathPreconnectedSpace PuncturedCube := by
  let zeroPt : PuncturedCube := ⟨fun _ ↦ 0, fun h ↦ zero_ne_one (congrFun h 0)⟩
  have hjoin : ∀ f : PuncturedCube, Joined zeroPt f := fun f ↦ by
    have hne : ∃ r : unitInterval, f.val r ≠ 1 := by
      by_contra hall
      push Not at hall
      exact f.property (funext hall)
    obtain ⟨r₀, hr₀⟩ := hne
    have hr₀lt : (f.val r₀ : ℝ) < 1 := lt_of_le_of_ne (f.val r₀).property.2
      (fun h ↦ hr₀ (Subtype.ext h))
    refine ⟨{
      toFun := fun t ↦ ⟨fun r ↦ ⟨(t : ℝ) * (f.val r : ℝ),
        mul_nonneg t.property.1 (f.val r).property.1,
        (mul_le_mul_of_nonneg_left (f.val r).property.2 t.property.1).trans
          (by simpa using t.property.2)⟩, fun h ↦ by
        have heq : (t : ℝ) * (f.val r₀ : ℝ) = 1 :=
          congrArg Subtype.val (congrFun h r₀)
        have hle : (t : ℝ) * (f.val r₀ : ℝ) ≤ (f.val r₀ : ℝ) := by
          have := mul_le_mul_of_nonneg_right t.property.2 (f.val r₀).property.1
          simpa using this
        linarith⟩
      continuous_toFun := by
        refine Continuous.subtype_mk (continuous_pi fun r ↦ ?_) _
        exact (continuous_subtypeVal.mul continuous_const).subtype_mk _
      source' := Subtype.ext (funext fun r ↦ Subtype.ext (by simp [zeroPt]))
      target' := Subtype.ext (funext fun r ↦ Subtype.ext (by simp)) }⟩
  exact ⟨fun x y ↦ (hjoin x).symm.trans (hjoin y)⟩

private theorem separableSpace_punctured : TopologicalSpace.SeparableSpace PuncturedCube := by
  have : TopologicalSpace.SeparableSpace ContinuumCube := ContinuumCube.separableSpace
  obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense ContinuumCube
  refine ⟨⟨Subtype.val ⁻¹' D, hDcnt.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hUo
  obtain ⟨x, hx⟩ := hUne
  have hWopen : IsOpen (V ∩ {f : ContinuumCube | f ≠ fun _ ↦ (1 : unitInterval)}) :=
    hVo.inter isOpen_punctured
  obtain ⟨y, hyW, hyD⟩ := hDdense.inter_open_nonempty _ hWopen ⟨x.val, hx, x.property⟩
  exact ⟨⟨y, hyW.2⟩, hyW.1, hyD⟩

private theorem not_lindelofSpace_punctured : ¬LindelofSpace PuncturedCube := by
  intro hL
  let U : unitInterval → Set PuncturedCube := fun r ↦ {f | f.val r ≠ 1}
  have hUo : ∀ r : unitInterval, IsOpen (U r) := fun r ↦
    isClosed_singleton.isOpen_compl.preimage ((continuous_apply r).comp continuous_subtypeVal)
  have hcov : (Set.univ : Set PuncturedCube) ⊆ ⋃ r : unitInterval, U r := fun f _ ↦ by
    by_contra h
    exact f.property (funext fun r ↦ by
      by_contra hne
      exact h (Set.mem_iUnion.2 ⟨r, hne⟩))
  obtain ⟨S, hScnt, hScov⟩ := isLindelof_univ.elim_countable_subcover U hUo hcov
  have hne : ∃ r₀ : unitInterval, r₀ ∉ S := by
    by_contra h
    push Not at h
    have hIcnt : (Set.univ : Set unitInterval).Countable := hScnt.mono fun r _ ↦ h r
    have hIle : Cardinal.mk unitInterval ≤ Cardinal.aleph0 :=
      Cardinal.mk_le_aleph0_iff.2 (Set.countable_univ_iff.1 hIcnt)
    rw [Cardinal.mk_Icc_real zero_lt_one] at hIle
    exact not_lt_of_ge hIle Cardinal.aleph0_lt_continuum
  obtain ⟨r₀, hr₀⟩ := hne
  classical
  let g : ContinuumCube := fun r ↦ if r = r₀ then 0 else 1
  have hgne : g ≠ fun _ ↦ (1 : unitInterval) := fun h ↦ by
    have := congrFun h r₀
    simp [g] at this
  obtain ⟨r, hrS, hgr⟩ := Set.mem_iUnion₂.1 (hScov (Set.mem_univ ⟨g, hgne⟩))
  have hrr₀ : r ≠ r₀ := fun h ↦ hr₀ (h ▸ hrS)
  exact hgr (by simp [g, hrr₀])

/-- TBE-OP-5179 holds: the punctured continuum cube `{f : ContinuumCube // f ≠ fun _ ↦ 1}`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x038RegularAndPathConnectedAndSeparableAndNotLindelHFA04BF := by
  have : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  have : LocallyCompactSpace PuncturedCube := isOpen_punctured.locallyCompactSpace
  exact ⟨PuncturedCube, inferInstance,
    not_lindelofSpace_punctured,
    pathPreconnectedSpace_punctured,
    inferInstance,
    separableSpace_punctured,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5179

end
end _Consolidated_005

-- Source: TbeOp5186.lean
section _Consolidated_006

/-!
# TBE-OP-5186: Hausdorff, not Urysohn, not locally connected, countably compact

We prove the row using `ClosedTopologistsSineCurve ⊕ SeqCompactNonUrysohnHausdorff`. Both
summands are Hausdorff and countably compact, `ClosedTopologistsSineCurve` is not locally
connected, and `SeqCompactNonUrysohnHausdorff` is not Urysohn. A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5186

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces

/-- TBE-OP-5186 holds: `ClosedTopologistsSineCurve ⊕ SeqCompactNonUrysohnHausdorff` is
countably compact, not locally connected, Hausdorff, and not Urysohn. -/
theorem proved :
    OtherPropertiesRowMUA4x047T2AndNotUrysohnAndNotLocallyConnectedAndCountabHF0293C := by
  refine ⟨ClosedTopologistsSineCurve ⊕ SeqCompactNonUrysohnHausdorff, inferInstance,
    countablyCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ ClosedTopologistsSineCurve.not_locallyConnectedSpace
      (locallyConnectedSpace_sum_iff.1 h).1,
    inferInstance,
    fun h ↦ seqCompactNonUrysohnHausdorff_not_urysohn (t25Space_sum_iff.1 h).2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5186

end
end _Consolidated_006

-- Source: TbeOp5188.lean
section _Consolidated_007

/-!
# TBE-OP-5188: regular, comp normal, not perf normal, path connected, 1st cnt, Lindelöf

We prove the row using `ConnectedEberleinComb.Space`. It is a compact (hence Lindelöf and regular),
first-countable, hereditarily paracompact Hausdorff (hence completely normal) space. It is path
connected via its continuous horizontal base `[0, 1]` and vertical hairs `{t} × [0, 1]`, and it is
not perfectly normal because a compact perfectly normal space is hereditarily Lindelöf and hence
satisfies the countable chain condition. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5188

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

private theorem completelyNormalSpace_of_hereditarilyParacompactSpace {X : Type*}
    [TopologicalSpace X] [T2Space X] [HereditarilyParacompactSpace X] :
    CompletelyNormalSpace X := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  let S : Set X := (closure A ∩ closure B)ᶜ
  have hSopen : IsOpen S := (isClosed_closure.inter isClosed_closure).isOpen_compl
  have : ParacompactSpace S := HereditarilyParacompactSpace.out S
  have : NormalSpace S := inferInstance
  let A' : Set S := Subtype.val ⁻¹' closure A
  let B' : Set S := Subtype.val ⁻¹' closure B
  have hdisj : Disjoint A' B' := Set.disjoint_left.2 fun x hxA hxB ↦ x.property ⟨hxA, hxB⟩
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ := normal_separation
    (isClosed_closure.preimage continuous_subtypeVal)
    (isClosed_closure.preimage continuous_subtypeVal) hdisj
  have hAS : A ⊆ S := fun x hx ⟨_, hxB⟩ ↦ Set.disjoint_left.1 hBA hx hxB
  have hBS : B ⊆ S := fun x hx ⟨hxA, _⟩ ↦ Set.disjoint_left.1 hAB hxA hx
  refine separatedNhds_iff_disjoint.1 ⟨Subtype.val '' U, Subtype.val '' V,
    hSopen.isOpenMap_subtypeVal U hUo, hSopen.isOpenMap_subtypeVal V hVo,
    fun x hx ↦ ⟨⟨x, hAS hx⟩, hAU (subset_closure hx), rfl⟩,
    fun x hx ↦ ⟨⟨x, hBS hx⟩, hBV (subset_closure hx), rfl⟩,
    Set.disjoint_image_of_injective Subtype.val_injective hUV⟩

private theorem pathPreconnectedSpace_comb : PathPreconnectedSpace ConnectedEberleinComb.Space := by
  have hI : ∀ t : unitInterval, Joined (0 : unitInterval) t := fun t ↦
    ⟨{ toFun := fun u ↦ ⟨(u : ℝ) * (t : ℝ),
        mul_nonneg u.property.1 t.property.1,
        (mul_le_mul_of_nonneg_left t.property.2 u.property.1).trans (by simpa using u.property.2)⟩
       continuous_toFun := (continuous_subtypeVal.mul continuous_const).subtype_mk _
       source' := Subtype.ext (by simp)
       target' := Subtype.ext (by simp) }⟩
  refine ⟨fun x y ↦ ?_⟩
  have hbase : ∀ t : unitInterval, Joined (⟨0, 0⟩ : ConnectedEberleinComb.Space) ⟨t, 0⟩ := fun t ↦
    (hI t).map ConnectedEberleinComb.continuous_baseMap
  have hhair : ∀ t s : unitInterval, Joined (⟨t, 0⟩ : ConnectedEberleinComb.Space) ⟨t, s⟩ :=
    fun t s ↦ (hI s).map (ConnectedEberleinComb.continuous_hairMap t)
  exact ((hbase x.base).trans (hhair x.base x.height)).symm.trans
    ((hbase y.base).trans (hhair y.base y.height))

private theorem not_perfectlyNormalSpace_comb :
    ¬PerfectlyNormalSpace ConnectedEberleinComb.Space := fun _ ↦ by
  have : CompactSpace ConnectedEberleinComb.Space := ConnectedEberleinComb.compactSpace
  have : HereditarilyLindelofSpace ConnectedEberleinComb.Space :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  exact ConnectedEberleinComb.not_countableChainCondition
    countableChainCondition_of_hereditarilyLindelofSpace

/-- TBE-OP-5188 holds: `ConnectedEberleinComb.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x049RegularAndCompletelyNormalAndNotPerfectlyNormalHCB66CF := by
  have : CompactSpace ConnectedEberleinComb.Space := ConnectedEberleinComb.compactSpace
  have : T2Space ConnectedEberleinComb.Space := ConnectedEberleinComb.t2Space
  have : FirstCountableTopology ConnectedEberleinComb.Space :=
    ConnectedEberleinComb.firstCountableTopology
  have : HereditarilyParacompactSpace ConnectedEberleinComb.Space :=
    ConnectedEberleinComb.hereditarilyParacompactSpace
  refine ⟨ConnectedEberleinComb.Space, inferInstance,
    completelyNormalSpace_of_hereditarilyParacompactSpace,
    inferInstance, inferInstance,
    pathPreconnectedSpace_comb,
    not_perfectlyNormalSpace_comb,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5188

end
end _Consolidated_007

-- Source: TbeOp5189.lean
section _Consolidated_008

/-!
# TBE-OP-5189: comp regular, comp normal, path connected, 1st cnt, not separable, Lindelöf

We prove the row using `ConnectedEberleinComb.Space`. It is a compact (hence Lindelöf and
completely regular), first-countable, non-separable, hereditarily paracompact Hausdorff (hence
completely normal) space, and it is path connected via its continuous base and vertical hairs. A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5189

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

private theorem completelyNormalSpace_of_hereditarilyParacompactSpace {X : Type*}
    [TopologicalSpace X] [T2Space X] [HereditarilyParacompactSpace X] :
    CompletelyNormalSpace X := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  let S : Set X := (closure A ∩ closure B)ᶜ
  have hSopen : IsOpen S := (isClosed_closure.inter isClosed_closure).isOpen_compl
  have : ParacompactSpace S := HereditarilyParacompactSpace.out S
  have : NormalSpace S := inferInstance
  let A' : Set S := Subtype.val ⁻¹' closure A
  let B' : Set S := Subtype.val ⁻¹' closure B
  have hdisj : Disjoint A' B' := Set.disjoint_left.2 fun x hxA hxB ↦ x.property ⟨hxA, hxB⟩
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ := normal_separation
    (isClosed_closure.preimage continuous_subtypeVal)
    (isClosed_closure.preimage continuous_subtypeVal) hdisj
  have hAS : A ⊆ S := fun x hx ⟨_, hxB⟩ ↦ Set.disjoint_left.1 hBA hx hxB
  have hBS : B ⊆ S := fun x hx ⟨hxA, _⟩ ↦ Set.disjoint_left.1 hAB hxA hx
  refine separatedNhds_iff_disjoint.1 ⟨Subtype.val '' U, Subtype.val '' V,
    hSopen.isOpenMap_subtypeVal U hUo, hSopen.isOpenMap_subtypeVal V hVo,
    fun x hx ↦ ⟨⟨x, hAS hx⟩, hAU (subset_closure hx), rfl⟩,
    fun x hx ↦ ⟨⟨x, hBS hx⟩, hBV (subset_closure hx), rfl⟩,
    Set.disjoint_image_of_injective Subtype.val_injective hUV⟩

private theorem pathPreconnectedSpace_comb : PathPreconnectedSpace ConnectedEberleinComb.Space := by
  have hI : ∀ t : unitInterval, Joined (0 : unitInterval) t := fun t ↦
    ⟨{ toFun := fun u ↦ ⟨(u : ℝ) * (t : ℝ),
        mul_nonneg u.property.1 t.property.1,
        (mul_le_mul_of_nonneg_left t.property.2 u.property.1).trans (by simpa using u.property.2)⟩
       continuous_toFun := (continuous_subtypeVal.mul continuous_const).subtype_mk _
       source' := Subtype.ext (by simp)
       target' := Subtype.ext (by simp) }⟩
  refine ⟨fun x y ↦ ?_⟩
  have hbase : ∀ t : unitInterval, Joined (⟨0, 0⟩ : ConnectedEberleinComb.Space) ⟨t, 0⟩ := fun t ↦
    (hI t).map ConnectedEberleinComb.continuous_baseMap
  have hhair : ∀ t s : unitInterval, Joined (⟨t, 0⟩ : ConnectedEberleinComb.Space) ⟨t, s⟩ :=
    fun t s ↦ (hI s).map (ConnectedEberleinComb.continuous_hairMap t)
  exact ((hbase x.base).trans (hhair x.base x.height)).symm.trans
    ((hbase y.base).trans (hhair y.base y.height))

/-- TBE-OP-5189 holds: `ConnectedEberleinComb.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x050CompletelyRegularAndCompletelyNormalAndPathConnHA47DDE := by
  have : CompactSpace ConnectedEberleinComb.Space := ConnectedEberleinComb.compactSpace
  have : T2Space ConnectedEberleinComb.Space := ConnectedEberleinComb.t2Space
  have : FirstCountableTopology ConnectedEberleinComb.Space :=
    ConnectedEberleinComb.firstCountableTopology
  have : HereditarilyParacompactSpace ConnectedEberleinComb.Space :=
    ConnectedEberleinComb.hereditarilyParacompactSpace
  refine ⟨ConnectedEberleinComb.Space, inferInstance,
    completelyNormalSpace_of_hereditarilyParacompactSpace,
    inferInstance, inferInstance, inferInstance,
    pathPreconnectedSpace_comb,
    ConnectedEberleinComb.not_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5189

end
end _Consolidated_008

-- Source: TbeOp5190.lean
section _Consolidated_009

/-!
# TBE-OP-5190: Hausdorff, not Urysohn, not locally path connected, countably compact

We prove the row using `ClosedTopologistsSineCurve ⊕ SeqCompactNonUrysohnHausdorff`. Both
summands are Hausdorff and countably compact, `ClosedTopologistsSineCurve` is not locally
connected (hence not locally path connected), and `SeqCompactNonUrysohnHausdorff` is not Urysohn.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5190

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces

/-- TBE-OP-5190 holds: `ClosedTopologistsSineCurve ⊕ SeqCompactNonUrysohnHausdorff` is
countably compact, not locally path connected, Hausdorff, and not Urysohn. -/
theorem proved :
    OtherPropertiesRowMUA4x051T2AndNotUrysohnAndNotLocallyPathConnectedAndCouH1377C0 := by
  refine ⟨ClosedTopologistsSineCurve ⊕ SeqCompactNonUrysohnHausdorff, inferInstance,
    countablyCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ by
      have : LocallyPathConnectedSpace ClosedTopologistsSineCurve :=
        (locallyPathConnectedSpace_sum_iff.1 h).1
      exact ClosedTopologistsSineCurve.not_locallyConnectedSpace inferInstance,
    inferInstance,
    fun h ↦ seqCompactNonUrysohnHausdorff_not_urysohn (t25Space_sum_iff.1 h).2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5190

end
end _Consolidated_009

-- Source: TbeOp5191.lean
section _Consolidated_010

/-!
# TBE-OP-5191: regular, not completely normal, locally path connected, not 1st cnt, seq compact

We prove the row using `Helly.Space ⊕ CompactUncountableStar`. Both summands are regular, locally
arc connected (hence locally path connected), and sequentially compact (`Helly.Space` is compact
first countable; `CompactUncountableStar` is Eberlein compact, hence Fréchet–Urysohn, hence
sequentially compact); `Helly.Space` is not completely normal and `CompactUncountableStar` is not
first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5191

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5191 holds: `Helly.Space ⊕ CompactUncountableStar` is not completely normal, not first
countable, locally path connected, regular, and sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA5x053RegularAndNotCompletelyNormalAndLocallyPathConnHBD5457 := by
  have : LocallyInjectivelyPathConnectedSpace Helly.Space
      := Helly.locallyInjectivelyPathConnectedSpace
  have : LocallyInjectivelyPathConnectedSpace CompactUncountableStar :=
    CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have : CompactSpace CompactUncountableStar := CompactUncountableStar.compactSpace
  have : T2Space CompactUncountableStar := CompactUncountableStar.t2Space
  have : EberleinCompactSpace CompactUncountableStar :=
    CompactHausdorff.compactUncountableStar_eberleinCompact
  have : CorsonCompactSpace CompactUncountableStar := CompactHausdorff.eberleinCompact_corsonCompact
  have : FrechetUrysohnSpace CompactUncountableStar := CompactHausdorff.corsonCompact_frechetUrysohn
  have hseqStar : SeqCompactSpace CompactUncountableStar :=
    CompactHausdorff.seqCompactSpace_of_compactSpace_t2_sequentialSpace
  refine ⟨Helly.Space ⊕ CompactUncountableStar, inferInstance,
    fun h ↦ Helly.not_completelyNormalSpace (completelyNormalSpace_sum_iff.1 h).1,
    fun h ↦ CompactHausdorff.compactUncountableStar_not_firstCountable
      (firstCountableTopology_sum_iff.1 h).2,
    locallyPathConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    regularSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    seqCompactSpace_sum_iff.2 ⟨inferInstance, hseqStar⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5191

end
end _Consolidated_010

-- Source: TbeOp5192.lean
section _Consolidated_011

/-!
# TBE-OP-5192: connected, not path conn, not loc conn, not sep, Lindelöf, not compact, WLC

We prove the row using `AlexandroffSquare × TopologistsSineCurveChain.Space`. Both factors are
connected and weakly locally compact; `AlexandroffSquare` is compact, not locally connected, and
fails the countable chain condition (hence is not separable); `TopologistsSineCurveChain.Space` is
Lindelöf (being second countable), not compact, and not path connected. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5192

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.Spaces

/-- TBE-OP-5192 holds: `AlexandroffSquare × TopologistsSineCurveChain.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x054ConnectedAndNotPathConnectedAndNotLocallyConnecHAA2E6C := by
  have : FixedPointProperty TopologistsSineCurveChain.Space := TopologistsSineCurveChain.fixedPoint
  have : PreconnectedSpace TopologistsSineCurveChain.Space :=
    PolishSpaces.fixedPointProperty_preconnected
  have : Nonempty TopologistsSineCurveChain.Space := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact TopologistsSineCurveChain.not_compact inferInstance
  have : CompactSpace AlexandroffSquare := AlexandroffSquare.compactSpace
  have : LindelofSpace (AlexandroffSquare × TopologistsSineCurveChain.Space) :=
    lindelofSpace_prod_of_compactSpace_left
  refine ⟨AlexandroffSquare × TopologistsSineCurveChain.Space, inferInstance,
    fun h ↦ TopologistsSineCurveChain.not_compact (compactSpace_prod_iff.1 h).2,
    inferInstance,
    inferInstance,
    fun h ↦ AlexandroffSquare.not_locallyConnectedSpace (locallyConnectedSpace_prod_iff.1 h).1,
    fun h ↦ TopologistsSineCurveChain.not_pathPreconnectedSpace
      (pathPreconnectedSpace_prod_iff.1 h).2,
    fun h ↦ by
      have : TopologicalSpace.SeparableSpace AlexandroffSquare :=
        separableSpace_of_prod_left (Y := TopologistsSineCurveChain.Space)
      exact AlexandroffSquare.not_countableChainCondition
        countableChainCondition_of_separableSpace,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5192

end
end _Consolidated_011

-- Source: TbeOp5195.lean
section _Consolidated_012

/-!
# TBE-OP-5195: not regular, normal, connected, not path connected, countably compact, not WLC

We prove the row using `ScatteredOmegaOneInterval`. It is already known to be normal, connected,
scattered (hence neither regular nor path connected, as it is nontrivial and connected), and
countably compact. We show by transfinite induction on the ordinal level bound that every compact
subset is countable, whereas every neighbourhood of `(0, 1)` contains an uncountable subset of
level `0`, so the space is not weakly locally compact. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5195

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

private theorem isOpen_level_lt (α : OmegaOne) :
    IsOpen {p : ScatteredOmegaOneInterval | p.level < α} := by
  rw [ScatteredOmegaOneInterval.isOpen_iff]
  exact ⟨fun _ _ _ h hβα ↦ hβα.trans h,
    fun _ _ h _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ _ hβα ↦ hβα.trans h⟩⟩

private theorem isOpen_topSlice_union (T : Set ScatteredOmegaOneInterval) (β : OmegaOne)
    (hT : ∀ p ∈ T, p.level = β) (W : Set unitInterval) (hW : IsOpen W)
    (hTW : ∀ p ∈ T, p.coord ∈ W) :
    IsOpen (T ∪ {p : ScatteredOmegaOneInterval | p.coord ∈ W ∧ p.level < β}) := by
  rw [ScatteredOmegaOneInterval.isOpen_iff]
  refine ⟨fun t α γ hp hγα ↦ ?_, fun t α hp _ ↦ ?_⟩
  · rcases hp with hp | ⟨htW, hαβ⟩
    · exact Or.inr ⟨hTW ⟨t, α⟩ hp, hT ⟨t, α⟩ hp ▸ hγα⟩
    · exact Or.inr ⟨htW, hγα.trans hαβ⟩
  · rcases hp with hp | ⟨htW, hαβ⟩
    · exact ⟨W, hW, hTW ⟨t, α⟩ hp, fun s hs γ hγα ↦ Or.inr ⟨hs, hT ⟨t, α⟩ hp ▸ hγα⟩⟩
    · exact ⟨W, hW, htW, fun s hs γ hγα ↦ Or.inr ⟨hs, hγα.trans hαβ⟩⟩

private theorem countable_of_isCompact_lt :
    ∀ α : OmegaOne, ∀ K : Set ScatteredOmegaOneInterval,
      IsCompact K → (∀ p ∈ K, p.level < α) → K.Countable := by
  intro α
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro K hK hlt
    by_cases hsucc : ∃ β : OmegaOne, α = Order.succ β
    · rcases hsucc with ⟨β, rfl⟩
      have hle : ∀ p ∈ K, p.level ≤ β := fun p hp ↦ Order.lt_succ_iff.1 (hlt p hp)
      let T : Set ScatteredOmegaOneInterval := {p ∈ K | p.level = β}
      have hTfin : T.Finite := by
        let cov : Option T → Set ScatteredOmegaOneInterval
          | none => {p | p.level < β}
          | some q => {q.val} ∪ {p | p.level < β}
        have hcovOpen : ∀ i, IsOpen (cov i) := by
          rintro (_ | ⟨⟨t, γ⟩, hq⟩)
          · exact isOpen_level_lt β
          · have hγβ : γ = β := hq.2
            subst hγβ
            simpa [cov] using ScatteredOmegaOneInterval.isOpen_singleton_union_lt t γ
        have hKsub : K ⊆ ⋃ i, cov i := fun p hp ↦ by
          rcases lt_or_eq_of_le (hle p hp) with h | h
          · exact Set.mem_iUnion.2 ⟨none, h⟩
          · exact Set.mem_iUnion.2 ⟨some ⟨p, hp, h⟩, Or.inl rfl⟩
        obtain ⟨F, hF⟩ := hK.elim_finite_subcover cov hcovOpen hKsub
        have hTsub : T ⊆ (fun i : Option T ↦ Option.elim' (⟨0, ⊥⟩ : ScatteredOmegaOneInterval)
            Subtype.val i) '' (F : Set (Option T)) := by
          intro p hp
          obtain ⟨i, hiF, hpi⟩ := Set.mem_iUnion₂.1 (hF hp.1)
          rcases i with _ | ⟨q, hq⟩
          · have hlt' : p.level < β := hpi
            exact (lt_irrefl β (hp.2 ▸ hlt')).elim
          · rcases hpi with rfl | hpi
            · exact ⟨some ⟨p, hp⟩, hiF, rfl⟩
            · have hlt' : p.level < β := hpi
              exact (lt_irrefl β (hp.2 ▸ hlt')).elim
        exact (F.finite_toSet.image _).subset hTsub
      let coords : Set unitInterval := (fun p : ScatteredOmegaOneInterval ↦ p.coord) '' T
      have hcoordsFin : coords.Finite := hTfin.image _
      let W (n : ℕ) : Set unitInterval := ⋃ t ∈ coords, Metric.ball t (1 / ((n : ℝ) + 1))
      let U (n : ℕ) : Set ScatteredOmegaOneInterval :=
        T ∪ {p | p.coord ∈ W n ∧ p.level < β}
      have hUopen (n : ℕ) : IsOpen (U n) :=
        isOpen_topSlice_union T β (fun _ hp ↦ hp.2) (W n)
          (isOpen_biUnion fun _ _ ↦ Metric.isOpen_ball)
          fun p hp ↦ Set.mem_iUnion₂.2 ⟨p.coord, ⟨p, hp, rfl⟩,
            Metric.mem_ball_self (by positivity)⟩
      have hKdiffCnt (n : ℕ) : (K \ U n).Countable := by
        refine ih β (Order.lt_succ β) (K \ U n) (hK.diff (hUopen n)) fun p hp ↦ ?_
        rcases lt_or_eq_of_le (hle p hp.1) with h | h
        · exact h
        · exact (hp.2 (Or.inl ⟨hp.1, h⟩)).elim
      let B : Set ScatteredOmegaOneInterval :=
        {p | p.coord ∈ coords ∧ p.level ≤ β}
      have hBcnt : B.Countable := by
        have hIic : (Set.Iic β).Countable := by
          have hlt' : (Set.Iio (Order.succ β)).Countable := OmegaOne.countable_Iio _
          exact hlt'.mono fun γ (hγ : γ ≤ β) ↦ (Order.lt_succ_iff.2 hγ : γ < Order.succ β)
        have hprod : (coords ×ˢ Set.Iic β).Countable := hcoordsFin.countable.prod hIic
        have hBsub : B ⊆ (fun q : unitInterval × OmegaOne ↦
            (⟨q.1, q.2⟩ : ScatteredOmegaOneInterval)) '' (coords ×ˢ Set.Iic β) :=
          fun p hp ↦ ⟨(p.coord, p.level), hp, rfl⟩
        exact (hprod.image _).mono hBsub
      have hKsub : K ⊆ (⋃ n : ℕ, K \ U n) ∪ B := by
        intro p hp
        by_cases hmem : ∀ n : ℕ, p ∈ U n
        · right
          refine ⟨?_, hle p hp⟩
          by_cases hpT : p ∈ T
          · exact ⟨p, hpT, rfl⟩
          · have hclose : p.coord ∈ closure coords := by
              rw [Metric.mem_closure_iff]
              intro ε hε
              obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
              rcases hmem n with hT' | ⟨hWn, _⟩
              · exact (hpT hT').elim
              · obtain ⟨t, ht, hdt⟩ := Set.mem_iUnion₂.1 hWn
                exact ⟨t, ht, lt_trans hdt hn⟩
            rwa [hcoordsFin.isClosed.closure_eq] at hclose
        · push Not at hmem
          obtain ⟨n, hn⟩ := hmem
          exact Or.inl (Set.mem_iUnion.2 ⟨n, hp, hn⟩)
      exact ((Set.countable_iUnion hKdiffCnt).union hBcnt).mono hKsub
    · have hKsub : K ⊆ ⋃ β : {β : OmegaOne // β < α},
          {p : ScatteredOmegaOneInterval | p.level < β.val} := by
        intro p hp
        have hltp : p.level < α := hlt p hp
        have hsuccLt : Order.succ p.level < α := by
          rcases lt_or_eq_of_le (Order.succ_le_of_lt hltp) with h | h
          · exact h
          · exact (hsucc ⟨p.level, h.symm⟩).elim
        exact Set.mem_iUnion.2 ⟨⟨Order.succ p.level, hsuccLt⟩, Order.lt_succ p.level⟩
      obtain ⟨F, hF⟩ := hK.elim_finite_subcover
        (fun β : {β : OmegaOne // β < α} ↦ {p : ScatteredOmegaOneInterval | p.level < β.val})
        (fun β ↦ isOpen_level_lt β.val) hKsub
      rcases F.eq_empty_or_nonempty with rfl | hFne
      · have hKemp : K = ∅ := Set.eq_empty_of_subset_empty (by simpa using hF)
        exact hKemp ▸ Set.countable_empty
      · let m := F.sup' hFne Subtype.val
        have hmLt : m < α := by
          rw [Finset.sup'_lt_iff]
          exact fun β _ ↦ β.property
        refine ih m hmLt K hK fun p hp ↦ ?_
        obtain ⟨β, hβF, hpβ⟩ := Set.mem_iUnion₂.1 (hF hp)
        exact lt_of_lt_of_le hpβ (Finset.le_sup' Subtype.val hβF)

private theorem continuous_coord :
    Continuous (fun p : ScatteredOmegaOneInterval ↦ p.coord) := by
  rw [continuous_def]
  intro V hV
  rw [ScatteredOmegaOneInterval.isOpen_iff]
  exact ⟨fun _ _ _ hp _ ↦ hp, fun t _ hp _ ↦ ⟨V, hV, hp, fun _ hs _ _ ↦ hs⟩⟩

private theorem countable_of_isCompact {K : Set ScatteredOmegaOneInterval} (hK : IsCompact K) :
    K.Countable := by
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover
    (fun α : OmegaOne ↦ {p : ScatteredOmegaOneInterval | p.level < α})
    isOpen_level_lt (fun p _ ↦ Set.mem_iUnion.2 ⟨Order.succ p.level, Order.lt_succ p.level⟩)
  let α₀ : OmegaOne := F.sup id
  refine countable_of_isCompact_lt (Order.succ α₀) K hK fun p hp ↦ ?_
  obtain ⟨α, hαF, hpα⟩ := Set.mem_iUnion₂.1 (hF hp)
  exact lt_of_lt_of_le hpα ((Finset.le_sup (f := id) hαF).trans (Order.le_succ α₀))

private theorem not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace ScatteredOmegaOneInterval := by
  intro h
  obtain ⟨K, hK, hKnhd⟩ := h.exists_compact_mem_nhds ⟨0, Order.succ ⊥⟩
  obtain ⟨U, hUK, hUopen, hmem⟩ := mem_nhds_iff.1 hKnhd
  obtain ⟨V, hVopen, h0V, hVsub⟩ := (ScatteredOmegaOneInterval.isOpen_iff.1 hUopen).2
    0 (Order.succ ⊥) hmem (Order.lt_succ ⊥)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hVopen 0 h0V
  have hKcnt : K.Countable := countable_of_isCompact hK
  let δ : ℝ := min (ε / 2) (1 / 2)
  have hδ : 0 < δ := lt_min (half_pos hε) (by norm_num)
  let f : Set.Icc (0 : ℝ) δ → ScatteredOmegaOneInterval := fun x ↦
    ⟨⟨x.val, x.property.1, (x.property.2.trans (min_le_right _ _)).trans (by norm_num)⟩, ⊥⟩
  have hf_inj : Function.Injective f := fun a b hab ↦
    Subtype.ext (congrArg (fun p : ScatteredOmegaOneInterval ↦ (p.coord : ℝ)) hab)
  have hf_mem : ∀ x, f x ∈ K := fun x ↦ by
    apply hUK
    refine hVsub (f x).coord (hball ?_) ⊥ (Order.lt_succ ⊥)
    change dist (x.val : ℝ) 0 < ε
    rw [Real.dist_eq, sub_zero, abs_of_nonneg x.property.1]
    exact lt_of_le_of_lt (x.property.2.trans (min_le_left _ _)) (half_lt_self hε)
  have hIccCnt : (Set.Icc (0 : ℝ) δ).Countable := by
    have : Countable K := hKcnt.to_subtype
    have : Countable (Set.Icc (0 : ℝ) δ) :=
      Function.Injective.countable (f := fun x ↦ (⟨f x, hf_mem x⟩ : K))
        fun a b hab ↦ hf_inj (congrArg Subtype.val hab)
    exact Set.countable_coe_iff.1 this
  have hle : Cardinal.mk (Set.Icc (0 : ℝ) δ) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.2 hIccCnt.to_subtype
  rw [Cardinal.mk_Icc_real hδ] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum

private theorem not_pathPreconnectedSpace :
    ¬PathPreconnectedSpace ScatteredOmegaOneInterval := fun h ↦ by
  obtain ⟨γ⟩ := h.joined (⟨0, ⊥⟩ : ScatteredOmegaOneInterval) ⟨1, ⊥⟩
  have hcomp : IsCompact (Set.range γ) := isCompact_range γ.continuous
  have hcnt : (Set.range (fun t : unitInterval ↦ ((γ t).coord : ℝ))).Countable := by
    have h1 : (Set.range γ).Countable := countable_of_isCompact hcomp
    exact (h1.image fun p : ScatteredOmegaOneInterval ↦ (p.coord : ℝ)).mono
      (by rintro _ ⟨t, rfl⟩; exact ⟨γ t, ⟨t, rfl⟩, rfl⟩)
  have hconn : IsPreconnected (Set.range (fun t : unitInterval ↦ ((γ t).coord : ℝ))) :=
    isPreconnected_range (continuous_subtypeVal.comp (continuous_coord.comp γ.continuous))
  have hsub : Set.Icc (0 : ℝ) 1 ⊆ Set.range (fun t : unitInterval ↦ ((γ t).coord : ℝ)) := by
    have h0 : (0 : ℝ) ∈ Set.range (fun t : unitInterval ↦ ((γ t).coord : ℝ)) :=
      ⟨0, by simp [γ.source]⟩
    have h1 : (1 : ℝ) ∈ Set.range (fun t : unitInterval ↦ ((γ t).coord : ℝ)) :=
      ⟨1, by simp [γ.target]⟩
    exact hconn.Icc_subset h0 h1
  have hle : Cardinal.mk (Set.Icc (0 : ℝ) 1) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.2 (hcnt.mono hsub).to_subtype
  rw [Cardinal.mk_Icc_real zero_lt_one] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum

private theorem not_regularSpace : ¬RegularSpace ScatteredOmegaOneInterval := fun _ ↦ by
  have hopen : IsOpen ({⟨0, ⊥⟩} : Set ScatteredOmegaOneInterval) := by
    simpa using ScatteredOmegaOneInterval.isOpen_singleton_union_lt 0 ⊥
  obtain ⟨F, ⟨hFnhd, hFcl⟩, hFsub⟩ :=
    (closed_nhds_basis (⟨0, ⊥⟩ : ScatteredOmegaOneInterval)).mem_iff.1 (hopen.mem_nhds rfl)
  have hFnot : (⟨0, Order.succ ⊥⟩ : ScatteredOmegaOneInterval) ∉ F := fun h ↦ by
    have := congrArg (fun p : ScatteredOmegaOneInterval ↦ p.level) (hFsub h)
    exact (Order.lt_succ ⊥).ne' this
  have hmem : (⟨0, ⊥⟩ : ScatteredOmegaOneInterval) ∈ Fᶜ :=
    (ScatteredOmegaOneInterval.isOpen_iff.1 hFcl.isOpen_compl).1 0 (Order.succ ⊥) ⊥ hFnot
      (Order.lt_succ ⊥)
  exact hmem (mem_of_mem_nhds hFnhd)

/-- TBE-OP-5195 holds: `ScatteredOmegaOneInterval` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x058NotRegularAndNormalAndConnectedAndNotPathConnecHFB69D6 :=
  ⟨ScatteredOmegaOneInterval, inferInstance,
    ScatteredOmegaOneInterval.preconnectedSpace,
    ScatteredOmegaOneInterval.countablyCompactSpace,
    ScatteredOmegaOneInterval.normalSpace,
    not_pathPreconnectedSpace,
    not_regularSpace,
    not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5195

end
end _Consolidated_012

-- Source: TbeOp5196.lean
section _Consolidated_013

/-!
# TBE-OP-5196: completely regular, locally path connected, not 1st countable, not Lindelöf, seq comp

We prove the row using `LongRay ⊕ CompactUncountableStar`. Both summands are completely regular,
locally arc connected (hence locally path connected), and sequentially compact; `LongRay` is
countably compact and not compact (hence not Lindelöf), and `CompactUncountableStar` is not first
countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5196

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5196 holds: `LongRay ⊕ CompactUncountableStar` is completely regular, not first
countable, not Lindelöf, locally path connected, and sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA5x059CompletelyRegularAndLocallyPathConnectedAndNotFH5E38E1 := by
  have : LocallyInjectivelyPathConnectedSpace LongRay
      := LongRay.locallyInjectivelyPathConnectedSpace
  have : LocallyInjectivelyPathConnectedSpace CompactUncountableStar :=
    CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have : CompactSpace CompactUncountableStar := CompactUncountableStar.compactSpace
  have : T2Space CompactUncountableStar := CompactUncountableStar.t2Space
  have : EberleinCompactSpace CompactUncountableStar :=
    CompactHausdorff.compactUncountableStar_eberleinCompact
  have : CorsonCompactSpace CompactUncountableStar := CompactHausdorff.eberleinCompact_corsonCompact
  have : FrechetUrysohnSpace CompactUncountableStar := CompactHausdorff.corsonCompact_frechetUrysohn
  have hseqStar : SeqCompactSpace CompactUncountableStar :=
    CompactHausdorff.seqCompactSpace_of_compactSpace_t2_sequentialSpace
  refine ⟨LongRay ⊕ CompactUncountableStar, inferInstance,
    completelyRegularSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ CompactHausdorff.compactUncountableStar_not_firstCountable
      (firstCountableTopology_sum_iff.1 h).2,
    fun h ↦ by
      have : LindelofSpace LongRay := (lindelofSpace_sum_iff.1 h).1
      have : ParacompactSpace LongRay := paracompactSpace_of_regularSpace_of_lindelofSpace
      exact LongRay.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace,
    locallyPathConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    seqCompactSpace_sum_iff.2 ⟨inferInstance, hseqStar⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5196

end
end _Consolidated_013

-- Source: TbeOp5202.lean
section _Consolidated_014

/-!
# TBE-OP-5202: T1, connected, separable, not Lindelöf, countably compact, weakly locally compact

We prove the row using `FRCofinite`, obtained by gluing `CofiniteTopology ℝ` to
`FranklinRajagopalan` along `ℕ` (identifying `nat n` with `(n : ℝ)`). The cofinite line is a dense
open compact connected separable subspace, so `FRCofinite` is connected and separable; every tower
index `i` has the open compact neighbourhood `ℝ ∪ f '' downSet i`, giving weak local compactness;
the space is a union of two sequentially compact images, hence countably compact; it is `T₁`; and
the open cover `{ℝ ∪ inr '' Iic i}` has no countable subcover. A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5202

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

private inductive FRCofinite : Type
  | real : _root_.CofiniteTopology ℝ → FRCofinite
  | idx : FranklinRajagopalan.Index → FRCofinite

namespace FRCofinite

private def ofFR : FranklinRajagopalan → FRCofinite
  | Sum.inl n => .real (_root_.CofiniteTopology.of (n : ℝ))
  | Sum.inr i => .idx i

private instance : TopologicalSpace FRCofinite where
  IsOpen U := IsOpen (real ⁻¹' U) ∧ IsOpen (ofFR ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, isOpen_univ⟩
  isOpen_inter _ _ h₁ h₂ := ⟨h₁.1.inter h₂.1, h₁.2.inter h₂.2⟩
  isOpen_sUnion S hS :=
    ⟨by rw [Set.preimage_sUnion]; exact isOpen_biUnion fun U hU ↦ (hS U hU).1,
     by rw [Set.preimage_sUnion]; exact isOpen_biUnion fun U hU ↦ (hS U hU).2⟩

private theorem continuous_real : Continuous real := continuous_def.2 fun _ hU ↦ hU.1

private theorem continuous_ofFR : Continuous ofFR := continuous_def.2 fun _ hU ↦ hU.2

private theorem real_injective : Function.Injective real := fun _ _ h ↦ by cases h; rfl

private theorem ofFR_injective : Function.Injective ofFR := by
  intro a b hab
  rcases a with m | i <;> rcases b with n | j
  · simp only [ofFR, real.injEq] at hab
    have hmn : (m : ℝ) = (n : ℝ) := congrArg _root_.CofiniteTopology.of.symm hab
    exact congrArg Sum.inl (Nat.cast_injective hmn)
  · simp [ofFR] at hab
  · simp [ofFR] at hab
  · simp only [ofFR, idx.injEq] at hab
    exact congrArg Sum.inr hab

private theorem t1Space : T1Space FRCofinite := by
  refine ⟨fun p ↦ ?_⟩
  rw [← isOpen_compl_iff]
  refine ⟨?_, ?_⟩
  · rcases p with r | i
    · have heq : real ⁻¹' ({real r}ᶜ : Set FRCofinite) = {r}ᶜ := by
        ext x; simp [real_injective.eq_iff]
      rw [heq]
      exact isClosed_singleton.isOpen_compl
    · have heq : real ⁻¹' ({idx i}ᶜ : Set FRCofinite) = Set.univ := by ext x; simp
      rw [heq]
      exact isOpen_univ
  · have hsub : (ofFR ⁻¹' ({p} : Set FRCofinite)).Subsingleton := fun a ha b hb ↦
      ofFR_injective (ha.trans hb.symm)
    rw [Set.preimage_compl]
    exact hsub.finite.isClosed.isOpen_compl

private theorem denseRange_real : DenseRange real := by
  rw [DenseRange, dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨p, hpU⟩ := hUne
  rcases p with r | i
  · exact ⟨real r, hpU, ⟨r, rfl⟩⟩
  · have hi : FranklinRajagopalan.index i ∈ ofFR ⁻¹' U := hpU
    obtain ⟨q, hqU, ⟨n, rfl⟩⟩ :=
      FranklinRajagopalan.dense_range_nat.inter_open_nonempty _ hUo.2 ⟨_, hi⟩
    exact ⟨real (_root_.CofiniteTopology.of (n : ℝ)), hqU, ⟨_, rfl⟩⟩

private theorem preconnectedSpace : PreconnectedSpace FRCofinite :=
  denseRange_real.preconnectedSpace continuous_real

private theorem separableSpace : TopologicalSpace.SeparableSpace FRCofinite :=
  have : TopologicalSpace.SeparableSpace (_root_.CofiniteTopology ℝ) := CofiniteReal.separableSpace
  denseRange_real.separableSpace continuous_real

private theorem seqCompactSpace : SeqCompactSpace FRCofinite := by
  have : SeqCompactSpace (_root_.CofiniteTopology ℝ) := CofiniteReal.seqCompactSpace
  have h1 : IsSeqCompact (Set.range real) :=
    isSeqCompact_univ.image continuous_real.seqContinuous |> fun h ↦ by simpa using h
  have h2 : IsSeqCompact (Set.range ofFR) :=
    isSeqCompact_univ.image continuous_ofFR.seqContinuous |> fun h ↦ by simpa using h
  have huniv : (Set.univ : Set FRCofinite) = Set.range real ∪ Set.range ofFR := by
    ext p
    rcases p with r | i
    · exact ⟨fun _ ↦ Or.inl ⟨r, rfl⟩, fun _ ↦ trivial⟩
    · exact ⟨fun _ ↦ Or.inr ⟨FranklinRajagopalan.index i, rfl⟩, fun _ ↦ trivial⟩
  rw [seqCompactSpace_iff, huniv]
  exact h1.union h2

private noncomputable def openPatch (i : FranklinRajagopalan.Index) : Set FRCofinite :=
  Set.range real ∪ ofFR '' FranklinRajagopalan.downSet i

private theorem ofFR_preimage_range_real :
    ofFR ⁻¹' Set.range real = Set.range FranklinRajagopalan.nat := by
  ext x
  rcases x with n | j
  · exact ⟨fun _ ↦ ⟨n, rfl⟩, fun _ ↦ ⟨_root_.CofiniteTopology.of (n : ℝ), rfl⟩⟩
  · constructor
    · rintro ⟨_, h⟩; cases h
    · rintro ⟨_, h⟩; cases h

private theorem isOpen_openPatch (i : FranklinRajagopalan.Index) : IsOpen (openPatch i) := by
  refine ⟨?_, ?_⟩
  · have heq : real ⁻¹' openPatch i = Set.univ := by
      ext r; simp [openPatch]
    rw [heq]
    exact isOpen_univ
  · rw [openPatch, Set.preimage_union, ofFR_preimage_range_real, ofFR_injective.preimage_image]
    exact FranklinRajagopalan.isOpen_range_nat.union (FranklinRajagopalan.isOpen_downSet i)

private theorem isCompact_openPatch (i : FranklinRajagopalan.Index) : IsCompact (openPatch i) :=
  (isCompact_range continuous_real).union
    ((FranklinRajagopalan.isCompact_downSet i).image continuous_ofFR)

private theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace FRCofinite := by
  refine ⟨fun p ↦ ?_⟩
  rcases p with r | i
  · have hopen : IsOpen (Set.range real) := by
      refine ⟨?_, ?_⟩
      · have heq : real ⁻¹' Set.range real = Set.univ := by ext x; simp
        rw [heq]
        exact isOpen_univ
      · rw [ofFR_preimage_range_real]
        exact FranklinRajagopalan.isOpen_range_nat
    exact ⟨Set.range real, isCompact_range continuous_real, hopen.mem_nhds ⟨r, rfl⟩⟩
  · exact ⟨openPatch i, isCompact_openPatch i,
      (isOpen_openPatch i).mem_nhds
        (Or.inr ⟨FranklinRajagopalan.index i, FranklinRajagopalan.index_mem_downSet_self i, rfl⟩)⟩

private theorem not_lindelofSpace : ¬LindelofSpace FRCofinite := by
  intro hL
  obtain ⟨i₀⟩ := (inferInstance : Nonempty FranklinRajagopalan.Index)
  have hcov : (Set.univ : Set FRCofinite) ⊆ ⋃ i : FranklinRajagopalan.Index, openPatch i := by
    intro p _
    rcases p with r | i
    · exact Set.mem_iUnion.2 ⟨i₀, Or.inl ⟨r, rfl⟩⟩
    · exact Set.mem_iUnion.2 ⟨i, Or.inr ⟨FranklinRajagopalan.index i,
        FranklinRajagopalan.index_mem_downSet_self i, rfl⟩⟩
  obtain ⟨S, hScnt, hScov⟩ :=
    isLindelof_univ.elim_countable_subcover openPatch isOpen_openPatch hcov
  have hcomp : IsCompact (closure (FranklinRajagopalan.index '' S)) :=
    FranklinRajagopalan.isCompact_closure_image_index hScnt
  obtain ⟨α, hα⟩ := FranklinRajagopalan.exists_forall_le_of_isCompact hcomp
  obtain ⟨j₀, hj₀⟩ := exists_gt α
  obtain ⟨i, hiS, hj₀i⟩ := Set.mem_iUnion₂.1 (hScov (Set.mem_univ (idx j₀)))
  rcases hj₀i with ⟨_, h⟩ | ⟨y, hy, hyj⟩
  · cases h
  · have hy' : y = FranklinRajagopalan.index j₀ := ofFR_injective hyj
    have hj₀le : j₀ ≤ i := FranklinRajagopalan.index_mem_downSet.1 (hy' ▸ hy)
    have hile : i ≤ α := hα i (subset_closure ⟨i, hiS, rfl⟩)
    exact not_lt_of_ge (hj₀le.trans hile) hj₀

end FRCofinite

/-- TBE-OP-5202 holds: `FRCofinite` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x067T1AndConnectedAndSeparableAndNotLindelofAndCounH9646D6 := by
  have : SeqCompactSpace FRCofinite := FRCofinite.seqCompactSpace
  exact ⟨FRCofinite, inferInstance,
    FRCofinite.preconnectedSpace,
    inferInstance,
    FRCofinite.not_lindelofSpace,
    FRCofinite.separableSpace,
    FRCofinite.t1Space,
    FRCofinite.weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5202

end
end _Consolidated_014

-- Source: TbeOp5214.lean
section _Consolidated_015

/-!
# TBE-OP-5214: connected, not path conn, 1st cnt, not 2nd cnt, sep, Lindelöf, not compact, WLC

We prove the row using `Helly.Space × TopologistsSineCurveChain.Space`. Both factors are connected,
first countable, separable, and weakly locally compact; `Helly.Space` is compact and not
hereditarily separable (hence not second countable), while `TopologistsSineCurveChain.Space` is
Lindelöf, not compact, and not path connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5214

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.Spaces

/-- TBE-OP-5214 holds: `Helly.Space × TopologistsSineCurveChain.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x083ConnectedAndNotPathConnectedAndFirstCountableAnHFDF924 := by
  have : FixedPointProperty TopologistsSineCurveChain.Space := TopologistsSineCurveChain.fixedPoint
  have : PreconnectedSpace TopologistsSineCurveChain.Space :=
    PolishSpaces.fixedPointProperty_preconnected
  have : Nonempty TopologistsSineCurveChain.Space := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact TopologistsSineCurveChain.not_compact inferInstance
  have : InjectivelyPathConnectedSpace Helly.Space := Helly.injectivelyPathConnectedSpace
  have : LindelofSpace (Helly.Space × TopologistsSineCurveChain.Space) :=
    lindelofSpace_prod_of_compactSpace_left
  have hnot2 : ¬SecondCountableTopology Helly.Space := fun _ ↦
    CompactHausdorff.helly_not_hereditarilySeparable ⟨fun _ ↦ inferInstance⟩
  refine ⟨Helly.Space × TopologistsSineCurveChain.Space, inferInstance,
    fun h ↦ TopologistsSineCurveChain.not_compact (compactSpace_prod_iff.1 h).2,
    inferInstance,
    inferInstance,
    inferInstance,
    fun h ↦ TopologistsSineCurveChain.not_pathPreconnectedSpace
      (pathPreconnectedSpace_prod_iff.1 h).2,
    fun h ↦ hnot2 (secondCountableTopology_of_prod_left (Y := TopologistsSineCurveChain.Space)),
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5214

end
end _Consolidated_015

-- Source: TbeOp5215.lean
section _Consolidated_016

/-!
# TBE-OP-5215: T₀, completely normal, not connected, loc conn, not LPC, not 2nd cnt, sep, σ-compact

We prove the row using `OpenExtension BernsteinPlane.carrier ⊕ Butterfly`. Both summands are T₀,
completely normal, locally connected, separable, and σ-compact; the sum is disconnected,
`OpenExtension BernsteinPlane.carrier` is not locally path connected, and `Butterfly` is not second
countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5215

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5215 holds: `OpenExtension BernsteinPlane.carrier ⊕ Butterfly` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x084T0AndCompletelyNormalAndNotConnectedAndLocallyCH75A8F4 := by
  have : LocallyConnectedSpace BernsteinPlane.carrier := BernsteinPlane.locallyConnectedSpace
  have hBnotLPC : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have : RegularSpace Butterfly := Butterfly.regularSpace
  have : HereditarilyLindelofSpace Butterfly := Butterfly.hereditarilyLindelofSpace
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have : TopologicalSpace.SeparableSpace Butterfly := Butterfly.separableSpace
  have : SigmaCompactSpace Butterfly := Butterfly.sigmaCompactSpace
  have : T0Space (OpenExtension BernsteinPlane.carrier) :=
    OpenExtension.t0Space_iff.2 inferInstance
  have : CompletelyNormalSpace (OpenExtension BernsteinPlane.carrier) :=
    OpenExtension.completelyNormalSpace_iff.2 inferInstance
  have : LocallyConnectedSpace (OpenExtension BernsteinPlane.carrier) :=
    OpenExtension.locallyConnectedSpace_iff.2 inferInstance
  have : TopologicalSpace.SeparableSpace (OpenExtension BernsteinPlane.carrier) :=
    OpenExtension.separableSpace_iff.2 inferInstance
  refine ⟨OpenExtension BernsteinPlane.carrier ⊕ Butterfly, inferInstance,
    completelyNormalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    not_preconnectedSpace_sum,
    locallyConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ hBnotLPC (OpenExtension.locallyPathConnectedSpace_iff.1
      (locallyPathConnectedSpace_sum_iff.1 h).1),
    fun h ↦ Butterfly.not_secondCountableTopology (secondCountableTopology_sum_iff.1 h).2,
    inferInstance,
    sigmaCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    t0Space_sum_iff.2 ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5215

end
end _Consolidated_016

-- Source: TbeOp5216.lean
section _Consolidated_017

/-!
# TBE-OP-5216: Normal, connected, locally connected, countably compact, not path-connected, not WLC

`TBE-OP-5216` asks for a normal, connected, locally connected, countably compact space that is
neither path-connected nor weakly locally compact.

We prove the row using `X = (ℕ → LongRay) × LexicographicSquare`, a short argument (not claimed
as new). `LongRay` is ω-bounded, connected, locally connected, first countable, and non-compact, so
`ℕ → LongRay` is ω-bounded, connected, locally connected, and not weakly locally compact. Taking
the product with the compact, connected, locally connected, first countable, non-path-connected
`LexicographicSquare` preserves all positive properties and breaks path-connectedness. Normality
follows by the same coordinatewise-interleaving argument as for `ω₁^ℕ` in `OmegaOnePower.lean`,
embedding `X` into the compact Hausdorff space `(ℕ → WithTop LongRay) × LexicographicSquare`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5216

open Filter Set Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

private theorem longRay_omegaBounded :
    ∀ s : Set LongRay, s.Countable → IsCompact (closure s) := by
  intro s hs
  obtain ⟨b, hb⟩ := LongRay.bddAbove_of_countable hs
  have hsub : closure s ⊆ Icc (⊥ : LongRay) b :=
    closure_minimal (fun x hx ↦ ⟨bot_le, hb hx⟩) isClosed_Icc
  exact isCompact_Icc.of_isClosed_subset isClosed_closure hsub

private theorem exists_gt_and_forall_gt_longRay (d : LongRay) (x : ℕ → LongRay) :
    ∃ b : LongRay, d < b ∧ ∀ i, x i < b := by
  have hc : (insert d (range x)).Countable := (countable_range x).insert d
  obtain ⟨u, hu⟩ := LongRay.bddAbove_of_countable hc
  obtain ⟨b, hub⟩ := exists_gt u
  refine ⟨b, lt_of_le_of_lt (hu (mem_insert _ _)) hub, fun i ↦ ?_⟩
  exact lt_of_le_of_lt (hu (mem_insert_of_mem _ ⟨i, rfl⟩)) hub

private theorem locallyConnectedSpace_pi_nat_longRay : LocallyConnectedSpace (ℕ → LongRay) := by
  have : LocallyConnectedSpace LongRay := locallyConnectedSpace_of_orderTopology
  refine ⟨fun x ↦ ⟨fun U ↦ ⟨fun hU ↦ ?_, ?_⟩⟩⟩
  · rw [nhds_pi, Filter.mem_pi'] at hU
    obtain ⟨I, t, ht, hIt⟩ := hU
    have hV : ∀ i ∈ I, ∃ V, (IsOpen V ∧ x i ∈ V ∧ IsConnected V) ∧ V ⊆ t i := fun i _ ↦
      (LocallyConnectedSpace.open_connected_basis (x i)).mem_iff.1 (ht i)
    classical
    choose V hVprop hVt using hV
    let W : ℕ → Set LongRay := fun i ↦ if hi : i ∈ I then V i hi else univ
    have hWc : ∀ i, IsPreconnected (W i) := fun i ↦ by
      by_cases hi : i ∈ I
      · simp only [W, dite_eq_left hi]
        exact (hVprop i hi).2.2.isPreconnected
      · simp only [W, dite_eq_right hi]
        exact isPreconnected_univ
    have hxW : x ∈ univ.pi W := fun i _ ↦ by
      by_cases hi : i ∈ I
      · simp only [W, dite_eq_left hi]
        exact (hVprop i hi).2.1
      · simp only [W, dite_eq_right hi]
        trivial
    refine ⟨univ.pi W, ⟨?_, hxW, ⟨x, hxW⟩, isPreconnected_univ_pi hWc⟩, ?_⟩
    · have heq : (univ : Set ℕ).pi W = (I : Set ℕ).pi W := by
        ext y
        simp only [Set.mem_pi, mem_univ, true_implies, Finset.mem_coe]
        refine ⟨fun h i _ ↦ h i, fun h i ↦ ?_⟩
        by_cases hi : i ∈ I
        · exact h i hi
        · simp only [W, dite_eq_right hi]
          trivial
      rw [heq]
      refine isOpen_set_pi I.finite_toSet fun i hi ↦ ?_
      have hi' : i ∈ I := Finset.mem_coe.1 hi
      simp only [W, dite_eq_left hi']
      exact (hVprop i hi').1
    · intro y hy
      refine hIt fun i hi ↦ ?_
      have hi' : i ∈ I := Finset.mem_coe.1 hi
      refine hVt i hi' ?_
      have := hy i (mem_univ i)
      simp only [W, dite_eq_left hi'] at this
      exact this
  · rintro ⟨V, ⟨hVo, hxV, _⟩, hVU⟩
    exact Filter.mem_of_superset (hVo.mem_nhds hxV) hVU

private theorem exists_mem_inter_of_mem_closure
    {A B : Set ((ℕ → LongRay) × LexicographicSquare)} (hA : IsClosed A) (hB : IsClosed B)
    {p : (ℕ → WithTop LongRay) × LexicographicSquare}
    (hpA : p ∈ closure ((fun z : (ℕ → LongRay) × LexicographicSquare ↦
      (fun i ↦ (z.1 i : WithTop LongRay), z.2)) '' A))
    (hpB : p ∈ closure ((fun z : (ℕ → LongRay) × LexicographicSquare ↦
      (fun i ↦ (z.1 i : WithTop LongRay), z.2)) '' B)) : (A ∩ B).Nonempty := by
  classical
  choose V hV using fun c : LongRay ↦ (𝓝 c).exists_antitone_basis
  obtain ⟨W, hW⟩ := (𝓝 p.2).exists_antitone_basis
  let N : ℕ → LongRay → Set ((ℕ → WithTop LongRay) × LexicographicSquare) := fun n δ ↦
    ((Iio n).pi fun i ↦
      if h : p.1 i = ⊤ then Ioi (δ : WithTop LongRay) else (↑) '' V ((p.1 i).untop h) n) ×ˢ W n
  have hN : ∀ n δ, N n δ ∈ 𝓝 p := fun n δ ↦ by
    have hN1 : ((Iio n).pi fun i ↦
        if h : p.1 i = ⊤ then Ioi (δ : WithTop LongRay)
        else (↑) '' V ((p.1 i).untop h) n) ∈ 𝓝 p.1 :=
      set_pi_mem_nhds (finite_Iio n) fun i _ ↦ by
        split_ifs with h
        · rw [h]
          exact Ioi_mem_nhds (WithTop.coe_lt_top δ)
        · have := image_mem_map (m := ((↑) : LongRay → WithTop LongRay))
            ((hV ((p.1 i).untop h)).mem n)
          rwa [← WithTop.nhds_coe, WithTop.coe_untop] at this
    rw [nhds_prod_eq]
    exact Filter.prod_mem_prod hN1 (hW.mem n)
  have hpt : ∀ n δ, ∃ z ∈ (if Even n then A else B),
      (fun i ↦ (z.1 i : WithTop LongRay), z.2) ∈ N n δ := by
    intro n δ
    split_ifs
    · obtain ⟨_, hN', z, hz, rfl⟩ := mem_closure_iff_nhds.1 hpA _ (hN n δ)
      exact ⟨z, hz, hN'⟩
    · obtain ⟨_, hN', z, hz, rfl⟩ := mem_closure_iff_nhds.1 hpB _ (hN n δ)
      exact ⟨z, hz, hN'⟩
  choose pt hptC hptN using hpt
  choose bnd hbnd₁ hbnd₂ using exists_gt_and_forall_gt_longRay
  let δ : ℕ → LongRay := fun n ↦ Nat.rec ⊥ (fun n d ↦ bnd d (pt n d).1) n
  have hδ_succ : ∀ n, δ (n + 1) = bnd (δ n) (pt n (δ n)).1 := fun _ ↦ rfl
  let z : ℕ → (ℕ → LongRay) × LexicographicSquare := fun n ↦ pt n (δ n)
  have hδ : StrictMono δ := strictMono_nat_of_lt_succ fun n ↦ hδ_succ n ▸ hbnd₁ _ _
  have hlim : Tendsto δ atTop (𝓝 (⨆ n, δ n)) :=
    tendsto_atTop_ciSup hδ.monotone (LongRay.bddAbove_of_countable (countable_range δ))
  let q : ℕ → LongRay := fun i ↦ if h : p.1 i = ⊤ then ⨆ n, δ n else (p.1 i).untop h
  have hz1 : Tendsto (fun n ↦ (z n).1) atTop (𝓝 q) := by
    rw [tendsto_pi_nhds]
    intro i
    by_cases h : p.1 i = ⊤
    · have hq : q i = ⨆ n, δ n := dite_eq_left h
      rw [hq]
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlim
        (hlim.comp (tendsto_add_atTop_nat 1)) ?_ (.of_forall fun n ↦ (hbnd₂ _ _ i).le)
      filter_upwards [eventually_gt_atTop i] with n hn
      have := (hptN n (δ n)).1 i hn
      dsimp only at this
      rw [dite_eq_left h] at this
      exact (WithTop.coe_lt_coe.1 this).le
    · have hq : q i = (p.1 i).untop h := dite_eq_right h
      rw [hq, (hV _).tendsto_right_iff]
      intro k _
      filter_upwards [eventually_gt_atTop i, eventually_ge_atTop k] with n hn hkn
      have := (hptN n (δ n)).1 i hn
      dsimp only at this
      rw [dite_eq_right h] at this
      obtain ⟨y, hy, hyx⟩ := this
      obtain rfl := WithTop.coe_injective hyx
      exact (hV _).antitone hkn hy
  have hz2 : Tendsto (fun n ↦ (z n).2) atTop (𝓝 p.2) := by
    rw [hW.tendsto_right_iff]
    intro k _
    filter_upwards [eventually_ge_atTop k] with n hkn
    exact hW.antitone hkn (hptN n (δ n)).2
  have hz : Tendsto z atTop (𝓝 (q, p.2)) := hz1.prodMk_nhds hz2
  refine ⟨(q, p.2), hA.mem_of_tendsto (b := atTop) (hz.comp (f := fun k ↦ 2 * k) ?_)
    (.of_forall fun k ↦ ?_), hB.mem_of_tendsto (b := atTop) (hz.comp (f := fun k ↦ 2 * k + 1) ?_)
    (.of_forall fun k ↦ ?_)⟩
  · exact StrictMono.tendsto_atTop fun a b h ↦ by omega
  · simpa [even_two_mul] using hptC (2 * k) (δ (2 * k))
  · exact StrictMono.tendsto_atTop fun a b h ↦ by omega
  · simpa [Nat.not_even_two_mul_add_one] using hptC (2 * k + 1) (δ (2 * k + 1))

private theorem normalSpace_witness : NormalSpace ((ℕ → LongRay) × LexicographicSquare) :=
  Continuous.normalSpace_of_disjoint_closure_image
    (f := fun z : (ℕ → LongRay) × LexicographicSquare ↦
      (fun i ↦ (z.1 i : WithTop LongRay), z.2))
    ((continuous_pi fun i ↦ WithTop.continuous_coe.comp (continuous_apply i)).comp
      continuous_fst |>.prodMk continuous_snd)
    fun _ _ hs ht hst ↦ Set.disjoint_left.2 fun _ hps hpt ↦
      (exists_mem_inter_of_mem_closure hs ht hps hpt).ne_empty hst.inter_eq

/-- TBE-OP-5216 holds: `(ℕ → LongRay) × LexicographicSquare` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x085NormalAndConnectedAndNotPathConnectedAndLocallyH899754 := by
  have hω : ∀ s : Set ((ℕ → LongRay) × LexicographicSquare),
      s.Countable → IsCompact (closure s) := by
    intro s hs
    have hK : IsCompact (closure (Prod.fst '' s)) :=
      omegaBounded_pi_nat longRay_omegaBounded _ (hs.image Prod.fst)
    refine (hK.prod isCompact_univ).of_isClosed_subset isClosed_closure ?_
    exact closure_minimal (fun z hz ↦ ⟨subset_closure ⟨z, hz, rfl⟩, mem_univ _⟩)
      (isClosed_closure.prod isClosed_univ)
  have : CountablyCompactSpace ((ℕ → LongRay) × LexicographicSquare) :=
    countablyCompactSpace_of_omegaBounded hω
  have : LocallyConnectedSpace (ℕ → LongRay) := locallyConnectedSpace_pi_nat_longRay
  have : LocallyConnectedSpace ((ℕ → LongRay) × LexicographicSquare) := inferInstance
  have : NormalSpace ((ℕ → LongRay) × LexicographicSquare) := normalSpace_witness
  have hnotWLC : ¬WeaklyLocallyCompactSpace (ℕ → LongRay) :=
    weaklyLocallyCompactSpace_pi_nat_iff.not.2 LongRay.not_compactSpace
  refine ⟨(ℕ → LongRay) × LexicographicSquare, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance,
    fun h ↦ LexicographicSquare.not_pathPreconnectedSpace (pathPreconnectedSpace_prod_iff.1 h).2,
    fun h ↦ hnotWLC (weaklyLocallyCompactSpace_prod_iff.1 h).1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5216

end
end _Consolidated_017

-- Source: TbeOp5221.lean
section _Consolidated_018

/-!
# TBE-OP-5221: T₀, completely normal, not path conn, loc conn, not LPC, not 2nd cnt, sep, σ-compact

We prove the row using `OpenExtension BernsteinPlane.carrier ⊕ Butterfly`. Both summands are T₀,
completely normal, locally connected, separable, and σ-compact; the sum is not path connected,
`OpenExtension BernsteinPlane.carrier` is not locally path connected, and `Butterfly` is not second
countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5221

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5221 holds: `OpenExtension BernsteinPlane.carrier ⊕ Butterfly` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x092T0AndCompletelyNormalAndNotPathConnectedAndLocaHBE83CC := by
  have : LocallyConnectedSpace BernsteinPlane.carrier := BernsteinPlane.locallyConnectedSpace
  have hBnotLPC : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have : RegularSpace Butterfly := Butterfly.regularSpace
  have : HereditarilyLindelofSpace Butterfly := Butterfly.hereditarilyLindelofSpace
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have : TopologicalSpace.SeparableSpace Butterfly := Butterfly.separableSpace
  have : SigmaCompactSpace Butterfly := Butterfly.sigmaCompactSpace
  have : T0Space (OpenExtension BernsteinPlane.carrier) :=
    OpenExtension.t0Space_iff.2 inferInstance
  have : CompletelyNormalSpace (OpenExtension BernsteinPlane.carrier) :=
    OpenExtension.completelyNormalSpace_iff.2 inferInstance
  have : LocallyConnectedSpace (OpenExtension BernsteinPlane.carrier) :=
    OpenExtension.locallyConnectedSpace_iff.2 inferInstance
  have : TopologicalSpace.SeparableSpace (OpenExtension BernsteinPlane.carrier) :=
    OpenExtension.separableSpace_iff.2 inferInstance
  refine ⟨OpenExtension BernsteinPlane.carrier ⊕ Butterfly, inferInstance,
    completelyNormalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    locallyConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ hBnotLPC (OpenExtension.locallyPathConnectedSpace_iff.1
      (locallyPathConnectedSpace_sum_iff.1 h).1),
    not_pathPreconnectedSpace_sum,
    fun h ↦ Butterfly.not_secondCountableTopology (secondCountableTopology_sum_iff.1 h).2,
    inferInstance,
    sigmaCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    t0Space_sum_iff.2 ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5221

end
end _Consolidated_018

-- Source: TbeOp5223.lean
section _Consolidated_019

/-!
# TBE-OP-5223: conn, loc conn, not LPC, 1st cnt, not 2nd cnt, sep, Lindelöf, not compact, WLC

We prove the row using `Gao.Space × Helly.Space`. Both factors are connected, locally connected,
first countable, separable, and weakly locally compact; `Gao.Space` is Lindelöf (being second
countable), not compact (not countably metacompact), and not locally path connected, while
`Helly.Space` is compact and not hereditarily separable (hence not second countable). A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5223

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5223 holds: `Gao.Space × Helly.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA9x094ConnectedAndLocallyConnectedAndNotLocallyPathCoH791BBF := by
  have : InjectivelyPathConnectedSpace Helly.Space := Helly.injectivelyPathConnectedSpace
  have : LocallyInjectivelyPathConnectedSpace Helly.Space
      := Helly.locallyInjectivelyPathConnectedSpace
  have : LocallyConnectedSpace Gao.Space :=
    locallyConnectedSpace_iff_connected_subsets.2 fun x s hs ↦ by
      obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.1 hs
      exact ⟨U, hUo.mem_nhds hxU,
        (PreirreducibleSpace.isPreirreducible_univ.open_subset hUo
          (Set.subset_univ _)).isPreconnected, hUs⟩
  have : LindelofSpace (Gao.Space × Helly.Space) := lindelofSpace_prod_of_compactSpace
  have hnot2 : ¬SecondCountableTopology Helly.Space := fun _ ↦
    CompactHausdorff.helly_not_hereditarilySeparable ⟨fun _ ↦ inferInstance⟩
  have hnotComp : ¬CompactSpace Gao.Space := fun _ ↦
    Gao.not_countablyMetacompactSpace inferInstance
  refine ⟨Gao.Space × Helly.Space, inferInstance,
    fun h ↦ hnotComp (compactSpace_prod_iff.1 h).1,
    inferInstance,
    inferInstance,
    inferInstance,
    inferInstance,
    fun h ↦ Gao.not_locallyPathConnectedSpace (locallyPathConnectedSpace_prod_iff.1 h).1,
    fun h ↦ hnot2 (secondCountableTopology_of_prod_right (X := Gao.Space)),
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5223

end
end _Consolidated_019

-- Source: TbeOp5224.lean
section _Consolidated_020

/-!
# TBE-OP-5224: regular, not connected, locally path connected, not first countable, seq compact

We prove the row using `PUnit ⊕ CompactUncountableStar`. Both summands are regular, locally path
connected, and sequentially compact; the disjoint sum is disconnected, and `CompactUncountableStar`
is not first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5224

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5224 holds: `PUnit ⊕ CompactUncountableStar` is not connected, not first countable,
locally path connected, regular, and sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA5x095RegularAndNotConnectedAndLocallyPathConnectedAnH858FDA := by
  have : LocallyInjectivelyPathConnectedSpace CompactUncountableStar :=
    CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have : CompactSpace CompactUncountableStar := CompactUncountableStar.compactSpace
  have : T2Space CompactUncountableStar := CompactUncountableStar.t2Space
  have : EberleinCompactSpace CompactUncountableStar :=
    CompactHausdorff.compactUncountableStar_eberleinCompact
  have : CorsonCompactSpace CompactUncountableStar := CompactHausdorff.eberleinCompact_corsonCompact
  have : FrechetUrysohnSpace CompactUncountableStar := CompactHausdorff.corsonCompact_frechetUrysohn
  have hseqStar : SeqCompactSpace CompactUncountableStar :=
    CompactHausdorff.seqCompactSpace_of_compactSpace_t2_sequentialSpace
  refine ⟨PUnit ⊕ CompactUncountableStar, inferInstance,
    not_preconnectedSpace_sum,
    fun h ↦ CompactHausdorff.compactUncountableStar_not_firstCountable
      (firstCountableTopology_sum_iff.1 h).2,
    locallyPathConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    regularSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    seqCompactSpace_sum_iff.2 ⟨inferInstance, hseqStar⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5224

end
end _Consolidated_020

-- Source: TbeOp5227.lean
section _Consolidated_021

/-!
# TBE-OP-5227: T2, totally disconnected, not totally separated, countably compact

We prove the row using `T2NotUrysohnSeqCompact.Pt`. It is sequentially compact (hence countably
compact), Hausdorff, and not Urysohn (hence not totally separated). We show it is totally
disconnected: every base point `(α, q)` admits clopen neighbourhoods of the form `[0, α] × U`
separating it from any other point, while the two poles are separated by their disjoint open
parity neighbourhoods. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5227

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.T2NotUrysohnSeqCompact

private theorem isClopen_old_Iic_prod {α : OmegaOne} {U : Set (OnePoint ℕ)} (hU : IsClopen U) :
    IsClopen (Pt.old '' (Set.Iic α ×ˢ U)) := by
  have hIic : IsClopen (Set.Iic α) :=
    ⟨isClosed_Iic, by rw [← Order.Iio_succ]; exact isOpen_Iio⟩
  have hprod : IsClopen (Set.Iic α ×ˢ U) := hIic.prod hU
  refine ⟨?_, isOpen_image_old hprod.isOpen⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨?_, fun i _ ↦ ⟨α, fun p hp ↦ ?_⟩⟩
  · have heq : Pt.old ⁻¹' (Pt.old '' (Set.Iic α ×ˢ U))ᶜ = (Set.Iic α ×ˢ U)ᶜ := by
      ext p; simp [old_injective.eq_iff]
    rw [heq]
    exact hprod.isClosed.isOpen_compl
  · rintro ⟨q, hq, hqp⟩
    have := old_injective hqp
    subst this
    exact not_lt_of_ge (show q.1 ≤ α from hq.1) (show α < q.1 from hp.1)

private theorem exists_clopen_nat (q r : OnePoint ℕ) (hqr : q ≠ r) :
    ∃ U : Set (OnePoint ℕ), IsClopen U ∧ q ∈ U ∧ r ∉ U := by
  induction q using OnePoint.rec with
  | coe n =>
    refine ⟨{(n : OnePoint ℕ)}, ⟨isClosed_singleton, ?_⟩, rfl, fun h ↦ hqr h.symm⟩
    simpa [Set.image_singleton] using
      OnePoint.isOpen_image_coe.2 (isOpen_discrete ({n} : Set ℕ))
  | infty =>
    induction r using OnePoint.rec with
    | infty => exact (hqr rfl).elim
    | coe m =>
      refine ⟨{(m : OnePoint ℕ)}ᶜ, ⟨?_, isClosed_singleton.isOpen_compl⟩,
        (OnePoint.coe_ne_infty m).symm, by simp⟩
      rw [isClosed_compl_iff]
      simpa [Set.image_singleton] using
        OnePoint.isOpen_image_coe.2 (isOpen_discrete ({m} : Set ℕ))

private theorem totallyDisconnectedSpace_pt : TotallyDisconnectedSpace Pt := by
  refine ⟨fun S _ hS x hx y hy ↦ ?_⟩
  by_contra hxy
  have hnotOld : ∀ (b : Base), Pt.old b ∈ S → ∀ z ∈ S, z = Pt.old b := by
    intro ⟨α, q⟩ hmem z hz
    by_contra hne
    rcases z with ⟨α', q'⟩ | i
    · by_cases hα : α ≠ α'
      · rcases lt_or_gt_of_ne hα with hlt | hgt
        · exact (by
            have hcl : IsClopen (Pt.old '' (Set.Iic α ×ˢ (Set.univ : Set (OnePoint ℕ)))) :=
              isClopen_old_Iic_prod isClopen_univ
            rcases isPreconnected_iff_subset_of_disjoint.1 hS _ _ hcl.isOpen
              hcl.isClosed.isOpen_compl (fun w _ ↦ em _) (by simp) with
              h1 | h2
            · rcases h1 hz with ⟨⟨β, r⟩, ⟨hβα, _⟩, heq⟩
              have hα'β : α' = β := congrArg Prod.fst (old_injective heq).symm
              exact not_lt_of_ge (hα'β ▸ hβα) hlt
            · exact h2 hmem ⟨(α, q), ⟨show α ≤ α from le_rfl, trivial⟩, rfl⟩)
        · exact (by
            have hcl : IsClopen (Pt.old '' (Set.Iic α' ×ˢ (Set.univ : Set (OnePoint ℕ)))) :=
              isClopen_old_Iic_prod isClopen_univ
            rcases isPreconnected_iff_subset_of_disjoint.1 hS _ _ hcl.isOpen
              hcl.isClosed.isOpen_compl (fun w _ ↦ em _) (by simp) with
              h1 | h2
            · rcases h1 hmem with ⟨⟨β, r⟩, ⟨hβα', _⟩, heq⟩
              have hαβ : α = β := congrArg Prod.fst (old_injective heq).symm
              exact not_lt_of_ge (hαβ ▸ hβα') hgt
            · exact h2 hz ⟨(α', q'), ⟨show α' ≤ α' from le_rfl, trivial⟩, rfl⟩)
      · push Not at hα
        subst hα
        have hqq' : q ≠ q' := fun h ↦ hne (by simp [h])
        obtain ⟨U, hU, hqU, hq'U⟩ := exists_clopen_nat q q' hqq'
        have hcl := isClopen_old_Iic_prod (α := α) hU
        rcases isPreconnected_iff_subset_of_disjoint.1 hS _ _ hcl.isOpen
          hcl.isClosed.isOpen_compl (fun w _ ↦ em _) (by simp) with
          h1 | h2
        · rcases h1 hz with ⟨⟨β, r⟩, ⟨_, hrU⟩, heq⟩
          have hq'r : q' = r := congrArg Prod.snd (old_injective heq).symm
          exact hq'U (hq'r ▸ hrU)
        · exact h2 hmem ⟨(α, q), ⟨show α ≤ α from le_rfl, hqU⟩, rfl⟩
    · have hcl : IsClopen (Pt.old '' (Set.Iic α ×ˢ (Set.univ : Set (OnePoint ℕ)))) :=
        isClopen_old_Iic_prod isClopen_univ
      rcases isPreconnected_iff_subset_of_disjoint.1 hS _ _ hcl.isOpen
        hcl.isClosed.isOpen_compl (fun w _ ↦ em _) (by simp) with
        h1 | h2
      · rcases h1 hz with ⟨_, _, heq⟩
        cases heq
      · exact h2 hmem ⟨(α, q), ⟨show α ≤ α from le_rfl, trivial⟩, rfl⟩
  rcases x with b | i
  · exact hxy (hnotOld b hx y hy).symm
  · rcases y with b | j
    · exact hxy (hnotOld b hy (Pt.pole i) hx)
    · have hij : i ≠ j := fun h ↦ hxy (by rw [h])
      obtain ⟨U, V, hUo, hVo, hiU, hjV, hUV⟩ := t2_separation hxy
      have hcov : S ⊆ U ∪ V := fun z hz ↦ by
        rcases z with b | k
        · exact (by cases hnotOld b hz (Pt.pole i) hx)
        · cases i <;> cases j <;> cases k
          all_goals first | exact Or.inl hiU | exact Or.inr hjV | exact (hij rfl).elim
      rcases isPreconnected_iff_subset_of_disjoint.1 hS U V hUo hVo hcov
        (Set.eq_empty_of_subset_empty (Set.inter_subset_right.trans
          (Set.disjoint_iff_inter_eq_empty.1 hUV).subset)) with h1 | h2
      · exact Set.disjoint_left.1 hUV (h1 hy) hjV
      · exact Set.disjoint_left.1 hUV hiU (h2 hx)

/-- TBE-OP-5227 holds: `T2NotUrysohnSeqCompact.Pt` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA4x099T2AndTotallyDisconnectedAndNotTotallySeparatedAHEAC8E0 := by
  refine ⟨Pt, inferInstance,
    inferInstance, inferInstance,
    totallyDisconnectedSpace_pt,
    fun _ ↦ not_t25Space inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5227

end
end _Consolidated_021

-- Source: TbeOp5233.lean
section _Consolidated_022

/-!
# TBE-OP-5233: regular, completely normal, locally path connected, not 1st cnt, not Lindelöf, WLC

We prove the row using `LongRay ⊕ CompactUncountableStar`. Both summands are regular, completely
normal, locally arc connected (hence locally path connected), and weakly locally compact;
`LongRay` is not Lindelöf and `CompactUncountableStar` is not first countable. A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5233

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5233 holds: `LongRay ⊕ CompactUncountableStar` is completely normal, not first
countable, not Lindelöf, locally path connected, regular, and weakly locally compact. -/
theorem proved :
    OtherPropertiesRowMUA6x105RegularAndCompletelyNormalAndLocallyPathConnectHCEED2C := by
  have : LocallyInjectivelyPathConnectedSpace LongRay
      := LongRay.locallyInjectivelyPathConnectedSpace
  have : LocallyInjectivelyPathConnectedSpace CompactUncountableStar :=
    CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have : CompactSpace CompactUncountableStar := CompactUncountableStar.compactSpace
  have : T2Space CompactUncountableStar := CompactUncountableStar.t2Space
  have : CompletelyNormalSpace CompactUncountableStar :=
    CompactUncountableStar.completelyNormalSpace
  refine ⟨LongRay ⊕ CompactUncountableStar, inferInstance,
    completelyNormalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ CompactHausdorff.compactUncountableStar_not_firstCountable
      (firstCountableTopology_sum_iff.1 h).2,
    fun h ↦ by
      have : LindelofSpace LongRay := (lindelofSpace_sum_iff.1 h).1
      have : ParacompactSpace LongRay := paracompactSpace_of_regularSpace_of_lindelofSpace
      exact LongRay.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace,
    locallyPathConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    regularSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    weaklyLocallyCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5233

end
end _Consolidated_022

-- Source: TbeOp5234.lean
section _Consolidated_023

/-!
# TBE-OP-5234: T1, not T2, not connected, locally connected, seq compact, not WLC

We prove the row using `SigmaProdI ⊕ CofiniteTopology ℝ`, where `SigmaProdI` is the `Σ`-product
`{f : OmegaOne → [0, 1] // {α | f α ≠ 0}.Countable}` inside `[0, 1]^{ω₁}`. Every basic cylinder
box in `SigmaProdI` is convex (hence path connected), every sequence has countable combined
support and thus a convergent subsequence, and no compact subset has nonempty interior (its
closure in `[0, 1]^{ω₁}` would contain a function of uncountable support). Taking the disjoint
sum with the sequentially compact, locally connected, `T₁` non-`T₂` space `CofiniteTopology ℝ`
yields all properties of the row. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5234

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

private abbrev SigmaProdI : Type :=
  {f : OmegaOne → unitInterval // {α : OmegaOne | f α ≠ 0}.Countable}

private noncomputable def zeroSigma : SigmaProdI :=
  ⟨fun _ ↦ 0, by simp⟩

private theorem locallyConnectedSpace_sigmaProdI : LocallyConnectedSpace SigmaProdI := by
  refine ⟨fun x ↦ ?_⟩
  let B : Set (Set SigmaProdI) :=
    {U | ∃ (F : Finset OmegaOne) (a b : OmegaOne → ℝ),
      (∀ α ∈ F, a α < (x.val α : ℝ) ∧ (x.val α : ℝ) < b α) ∧
      U = {y : SigmaProdI | ∀ α ∈ F, a α < (y.val α : ℝ) ∧ (y.val α : ℝ) < b α}}
  have hmem : ∀ U ∈ B, x ∈ U := by
    rintro U ⟨F, a, b, hF, rfl⟩
    exact hF
  have hopen : ∀ U ∈ B, IsOpen U := by
    rintro U ⟨F, a, b, _, rfl⟩
    have heq : {y : SigmaProdI | ∀ α ∈ F, a α < (y.val α : ℝ) ∧ (y.val α : ℝ) < b α} =
        ⋂ α ∈ F, {y : SigmaProdI | a α < (y.val α : ℝ) ∧ (y.val α : ℝ) < b α} := by
      ext y; simp
    rw [heq]
    refine isOpen_biInter_finset fun α _ ↦ ?_
    have hc : Continuous (fun y : SigmaProdI ↦ (y.val α : ℝ)) :=
      continuous_subtypeVal.comp ((continuous_apply α).comp continuous_subtypeVal)
    exact (isOpen_lt continuous_const hc).inter (isOpen_lt hc continuous_const)
  have hconn : ∀ U ∈ B, IsConnected U := by
    rintro U ⟨F, a, b, hF, rfl⟩
    refine ⟨⟨x, hF⟩, isPreconnected_iff_subset_of_disjoint.2 ?_⟩
    -- Even better: show U is path-connected via straight lines to x!
    have hpc : IsPathConnected
        {y : SigmaProdI | ∀ α ∈ F, a α < (y.val α : ℝ) ∧ (y.val α : ℝ) < b α} := by
      refine ⟨x, hF, fun y hy ↦ ?_⟩
      let seg : unitInterval → OmegaOne → unitInterval := fun t α ↦
        ⟨(1 - (t : ℝ)) * (x.val α : ℝ) + (t : ℝ) * (y.val α : ℝ),
          add_nonneg (mul_nonneg (sub_nonneg.2 t.property.2) (x.val α).property.1)
            (mul_nonneg t.property.1 (y.val α).property.1),
          by nlinarith [t.property.1, t.property.2, (x.val α).property.1, (x.val α).property.2,
            (y.val α).property.1, (y.val α).property.2]⟩
      let γfun : unitInterval → SigmaProdI := fun t ↦
        ⟨seg t, by
          have hsub : {α : OmegaOne | seg t α ≠ 0} ⊆
              {α | x.val α ≠ 0} ∪ {α | y.val α ≠ 0} := by
            intro α hα
            by_contra h
            have hx0' : x.val α = 0 := by
              by_contra hne; exact h (Or.inl hne)
            have hy0' : y.val α = 0 := by
              by_contra hne; exact h (Or.inr hne)
            apply hα
            apply Subtype.ext
            have hx0 : (x.val α : ℝ) = 0 := congrArg Subtype.val hx0'
            have hy0 : (y.val α : ℝ) = 0 := congrArg Subtype.val hy0'
            simp [seg, hx0, hy0]
          exact (x.property.union y.property).mono hsub⟩
      have hcont : Continuous γfun := by
        refine Continuous.subtype_mk (continuous_pi fun α ↦ Continuous.subtype_mk ?_ _) _
        exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)
      refine ⟨{
        toFun := γfun
        continuous_toFun := hcont
        source' := Subtype.ext (funext fun α ↦ Subtype.ext (by simp [γfun, seg]))
        target' := Subtype.ext (funext fun α ↦ Subtype.ext (by simp [γfun, seg])) },
        fun t α hα ↦ ?_⟩
      have hxα := hF α hα
      have hyα := hy α hα
      change a α < (1 - (t : ℝ)) * (x.val α : ℝ) + (t : ℝ) * (y.val α : ℝ) ∧
        (1 - (t : ℝ)) * (x.val α : ℝ) + (t : ℝ) * (y.val α : ℝ) < b α
      rcases eq_or_lt_of_le t.property.1 with ht0 | ht0
      · rw [← ht0]; simp [hxα]
      · rcases eq_or_lt_of_le t.property.2 with ht1 | ht1
        · rw [ht1]; simp [hyα]
        · constructor <;> nlinarith
    exact isPreconnected_iff_subset_of_disjoint.1 hpc.isConnected.isPreconnected
  have hbasis : (nhds x).HasBasis (fun U ↦ U ∈ B) id := by
    refine ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨U, hUB, hUW⟩ ↦
      Filter.mem_of_superset ((hopen U hUB).mem_nhds (hmem U hUB)) hUW⟩⟩
    rw [nhds_induced, Filter.mem_comap] at hW
    obtain ⟨V, hV, hVW⟩ := hW
    rw [nhds_pi, Filter.mem_pi'] at hV
    obtain ⟨F, t, ht, hFt⟩ := hV
    have hstep : ∀ α : OmegaOne, ∃ a b : ℝ,
        a < (x.val α : ℝ) ∧ (x.val α : ℝ) < b ∧
        ∀ r : unitInterval, a < (r : ℝ) → (r : ℝ) < b → r ∈ t α := fun α ↦ by
      obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (ht α)
      refine ⟨(x.val α : ℝ) - ε, (x.val α : ℝ) + ε, by linarith, by linarith, fun r hr1 hr2 ↦ ?_⟩
      apply hball
      change |(r : ℝ) - (x.val α : ℝ)| < ε
      rw [abs_lt]
      constructor <;> linarith
    choose a b ha hb hab using hstep
    refine ⟨{y : SigmaProdI | ∀ α ∈ F, a α < (y.val α : ℝ) ∧ (y.val α : ℝ) < b α},
      ⟨F, a, b, fun α _ ↦ ⟨ha α, hb α⟩, rfl⟩, fun y hy ↦ hVW (hFt fun α hα ↦ ?_)⟩
    exact hab α (y.val α) (hy α hα).1 (hy α hα).2
  refine ⟨fun V ↦ ⟨fun hV ↦ ?_, fun ⟨U, ⟨hUo, hxU, _⟩, hUV⟩ ↦
    Filter.mem_of_superset (hUo.mem_nhds hxU) hUV⟩⟩
  obtain ⟨U, hUB, hUV⟩ := hbasis.mem_iff.1 hV
  exact ⟨U, ⟨hopen U hUB, hmem U hUB, hconn U hUB⟩, hUV⟩

private theorem seqCompactSpace_sigmaProdI : SeqCompactSpace SigmaProdI := by
  rw [seqCompactSpace_iff]
  intro u _
  let S : Set OmegaOne := ⋃ n : ℕ, {α : OmegaOne | (u n).val α ≠ 0}
  have hScnt : S.Countable := Set.countable_iUnion fun n ↦ (u n).property
  have : Countable S := hScnt.to_subtype
  let v : ℕ → (S → unitInterval) := fun n α ↦ (u n).val α.val
  have : FirstCountableTopology (S → unitInterval) := inferInstance
  have : SeqCompactSpace (S → unitInterval) := inferInstance
  obtain ⟨g₀, -, φ, hφ, hlim⟩ :=
    (SeqCompactSpace.isSeqCompact_univ (X := S → unitInterval)) (x := v) (fun _ ↦ Set.mem_univ _)
  classical
  let g : OmegaOne → unitInterval := fun α ↦ if h : α ∈ S then g₀ ⟨α, h⟩ else 0
  have hgcnt : {α : OmegaOne | g α ≠ 0}.Countable :=
    hScnt.mono fun α hα ↦ by
      by_contra h
      exact hα (by simp [g, h])
  refine ⟨⟨g, hgcnt⟩, Set.mem_univ _, φ, hφ, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro α
  by_cases hα : α ∈ S
  · have := (tendsto_pi_nhds.1 hlim) ⟨α, hα⟩
    simpa [v, g, hα] using this
  · have hzero : ∀ k : ℕ, (u (φ k)).val α = 0 := fun k ↦ by
      by_contra hne
      exact hα (Set.mem_iUnion.2 ⟨φ k, hne⟩)
    simp [g, hα, hzero]

private theorem not_weaklyLocallyCompactSpace_sigmaProdI :
    ¬WeaklyLocallyCompactSpace SigmaProdI := by
  intro h
  obtain ⟨K, hK, hKnhd⟩ := h.exists_compact_mem_nhds zeroSigma
  rw [nhds_induced, Filter.mem_comap] at hKnhd
  obtain ⟨V, hV, hVK⟩ := hKnhd
  rw [nhds_pi, Filter.mem_pi'] at hV
  obtain ⟨F, t, ht, hFt⟩ := hV
  classical
  let f₀ : OmegaOne → unitInterval := fun α ↦ if α ∈ F then 0 else 1
  have hf₀not : ¬{α : OmegaOne | f₀ α ≠ 0}.Countable := by
    intro hcnt
    have huniv : (Set.univ : Set OmegaOne) ⊆ (F : Set OmegaOne) ∪ {α | f₀ α ≠ 0} := fun α _ ↦ by
      by_cases hα : α ∈ F
      · exact Or.inl hα
      · exact Or.inr (by simp [f₀, hα])
    have hOcnt : (Set.univ : Set OmegaOne).Countable :=
      (F.countable_toSet.union hcnt).mono huniv
    exact not_countable (Set.countable_univ_iff.1 hOcnt)
  have hKcl : IsClosed (Subtype.val '' K : Set (OmegaOne → unitInterval)) :=
    (hK.image continuous_subtypeVal).isClosed
  have hf₀cl : f₀ ∈ closure (Subtype.val '' K : Set (OmegaOne → unitInterval)) := by
    rw [mem_closure_iff_nhds]
    intro W hW
    rw [nhds_pi, Filter.mem_pi'] at hW
    obtain ⟨G, s, hs, hGs⟩ := hW
    let g : OmegaOne → unitInterval := fun α ↦ if α ∈ G \ F then 1 else 0
    have hgcnt : {α : OmegaOne | g α ≠ 0}.Countable :=
      ((G \ F : Finset OmegaOne).countable_toSet).mono fun α hα ↦ by
        by_contra h
        have h' : α ∉ G \ F := h
        apply hα
        dsimp only [g]
        split_ifs
        rfl
    have hgK : (⟨g, hgcnt⟩ : SigmaProdI) ∈ K := by
      apply hVK
      apply hFt
      intro α hα
      have hα' : α ∉ G \ F := fun h ↦ (Finset.mem_sdiff.1 h).2 hα
      have hg0 : g α = 0 := by
        dsimp only [g]
        split_ifs
        rfl
      change g α ∈ t α
      rw [hg0]
      exact mem_of_mem_nhds (ht α)
    refine ⟨g, hGs fun α hα ↦ ?_, ⟨⟨g, hgcnt⟩, hgK, rfl⟩⟩
    have hgeq : g α = f₀ α := by
      dsimp only [g, f₀]
      by_cases hαF : α ∈ F
      · have hα' : α ∉ G \ F := fun h ↦ (Finset.mem_sdiff.1 h).2 hαF
        split_ifs
        rfl
      · have hα' : α ∈ G \ F := Finset.mem_sdiff.2 ⟨hα, hαF⟩
        split_ifs
        rfl
    rw [hgeq]
    exact mem_of_mem_nhds (hs α)
  rw [hKcl.closure_eq] at hf₀cl
  rcases hf₀cl with ⟨y, -, hy⟩
  exact hf₀not (hy ▸ y.property)

/-- TBE-OP-5234 holds: `SigmaProdI ⊕ CofiniteTopology ℝ` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x106T1AndNotT2AndNotConnectedAndLocallyConnectedAndH2977DF := by
  have : Nonempty SigmaProdI := ⟨zeroSigma⟩
  have : LocallyConnectedSpace SigmaProdI := locallyConnectedSpace_sigmaProdI
  have : SeqCompactSpace SigmaProdI := seqCompactSpace_sigmaProdI
  have : LocallyPathConnectedSpace (_root_.CofiniteTopology ℝ) :=
    CofiniteReal.locallyPathConnectedSpace
  have : LocallyConnectedSpace (_root_.CofiniteTopology ℝ) := inferInstance
  have : SeqCompactSpace (_root_.CofiniteTopology ℝ) := CofiniteReal.seqCompactSpace
  refine ⟨SigmaProdI ⊕ _root_.CofiniteTopology ℝ, inferInstance,
    not_preconnectedSpace_sum,
    locallyConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    seqCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    t1Space_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ CofiniteReal.not_t2Space (t2Space_sum_iff.1 h).2,
    fun h ↦ not_weaklyLocallyCompactSpace_sigmaProdI (weaklyLocallyCompactSpace_sum_iff.1 h).1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5234

end
end _Consolidated_023

-- Source: TbeOp5241.lean
section _Consolidated_024

/-!
# TBE-OP-5241: comp normal, conn, LC, not LPC, not 2nd cnt, sep, not compact, WLC

We prove the row using `ReverseNatTail (Butterfly ⊕ BernsteinPlane.carrier)`, obtained by adjoining
a tail `ℕ` whose open sets are open subsets of the base `X` together with `X ∪ {k | k ≤ n}` and
`univ`. The base `X` is a completely normal, locally connected, separable open subspace that is
neither locally path connected (via `BernsteinPlane.carrier`) nor second countable (via
`Butterfly`). Every point lies in an open compact connected neighbourhood `X ∪ {k | k ≤ n}`, and
the tail renders the space connected, completely normal, noncompact, and weakly locally compact.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5241

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

private inductive ReverseNatTail (X : Type*) : Type _
  | inl : X → ReverseNatTail X
  | inr : ℕ → ReverseNatTail X

namespace ReverseNatTail

variable {X : Type*}

private def upTo (n : ℕ) : Set (ReverseNatTail X) :=
  {p | match p with | .inl _ => True | .inr k => k ≤ n}

private theorem mem_upTo_inl (n : ℕ) (x : X) : inl x ∈ upTo n := trivial

private theorem mem_upTo_inr {n k : ℕ} : inr k ∈ upTo (X := X) n ↔ k ≤ n := Iff.rfl

private theorem inl_injective : Function.Injective (inl : X → ReverseNatTail X) := fun _ _ h ↦ by
  cases h; rfl

private instance [TopologicalSpace X] : TopologicalSpace (ReverseNatTail X) where
  IsOpen U :=
    IsOpen (inl ⁻¹' U) ∧
    (∀ n : ℕ, inr n ∈ U → upTo n ⊆ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ Set.subset_univ _⟩
  isOpen_inter U V hU hV :=
    ⟨hU.1.inter hV.1, fun n hn ↦ Set.subset_inter (hU.2 n hn.1) (hV.2 n hn.2)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun n hn ↦ ?_⟩
    · rw [Set.preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hUS, hnU⟩ := Set.mem_sUnion.1 hn
      exact (hS U hUS).2 n hnU |>.trans (Set.subset_sUnion_of_mem hUS)

private theorem isOpen_upTo [TopologicalSpace X] (n : ℕ) : IsOpen (upTo (X := X) n) := by
  refine ⟨?_, fun m hm p hp ↦ ?_⟩
  · have : inl ⁻¹' upTo (X := X) n = Set.univ := by ext x; simp [upTo]
    rw [this]
    exact isOpen_univ
  · rcases p with x | k
    · exact mem_upTo_inl n x
    · exact mem_upTo_inr.2 (le_trans (mem_upTo_inr.1 hp) (mem_upTo_inr.1 hm))

private theorem isCompact_upTo [TopologicalSpace X] (n : ℕ) : IsCompact (upTo (X := X) n) := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hcov
  obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (hcov (mem_upTo_inr.2 le_rfl))
  exact ⟨{i}, fun p hp ↦ Set.mem_iUnion₂.2 ⟨i, Finset.mem_singleton_self i, (hUo i).2 n hi hp⟩⟩

private theorem isPreconnected_upTo [TopologicalSpace X] (n : ℕ) :
    IsPreconnected (upTo (X := X) n) := by
  refine isPreconnected_iff_subset_of_disjoint.2 fun U V hUo hVo hcov _ ↦ ?_
  rcases hcov (mem_upTo_inr.2 le_rfl) with hU | hV
  · exact Or.inl (hUo.2 n hU)
  · exact Or.inr (hVo.2 n hV)

private theorem isOpenEmbedding_inl [TopologicalSpace X] :
    Topology.IsOpenEmbedding (inl : X → ReverseNatTail X) := by
  refine .of_continuous_injective_isOpenMap (continuous_def.2 fun _ hU ↦ hU.1)
    inl_injective fun U hUo ↦ ?_
  refine ⟨by simpa [inl_injective.preimage_image] using hUo, fun n hn ↦ ?_⟩
  rcases hn with ⟨_, _, h⟩
  cases h

private theorem weaklyLocallyCompactSpace [TopologicalSpace X] :
    WeaklyLocallyCompactSpace (ReverseNatTail X) := by
  refine ⟨fun p ↦ ?_⟩
  rcases p with x | n
  · exact ⟨upTo 0, isCompact_upTo 0, (isOpen_upTo 0).mem_nhds (mem_upTo_inl 0 x)⟩
  · exact ⟨upTo n, isCompact_upTo n, (isOpen_upTo n).mem_nhds (mem_upTo_inr.2 le_rfl)⟩

private theorem not_compactSpace [TopologicalSpace X] : ¬CompactSpace (ReverseNatTail X) := by
  intro h
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover (upTo (X := X)) isOpen_upTo
    (fun p _ ↦ by
      rcases p with x | n
      · exact Set.mem_iUnion.2 ⟨0, mem_upTo_inl 0 x⟩
      · exact Set.mem_iUnion.2 ⟨n, mem_upTo_inr.2 le_rfl⟩)
  let N : ℕ := F.sup id + 1
  obtain ⟨m, hmF, hNm⟩ := Set.mem_iUnion₂.1 (hF (Set.mem_univ (inr N)))
  have hle : m ≤ F.sup id := Finset.le_sup (f := id) hmF
  have hNm' : N ≤ m := mem_upTo_inr.1 hNm
  omega

private theorem preconnectedSpace [TopologicalSpace X] : PreconnectedSpace (ReverseNatTail X) := by
  refine ⟨isPreconnected_iff_subset_of_disjoint.2 fun U V hUo hVo hcov hdisj ↦ ?_⟩
  have hdec : ∀ n : ℕ, upTo (X := X) n ⊆ U ∨ upTo (X := X) n ⊆ V := fun n ↦ by
    rcases hcov (Set.mem_univ (inr n)) with hU | hV
    · exact Or.inl (hUo.2 n hU)
    · exact Or.inr (hVo.2 n hV)
  rcases hdec 0 with hU0 | hV0
  · left
    intro p _
    rcases p with x | n
    · exact hU0 (mem_upTo_inl 0 x)
    · rcases hdec n with hUn | hVn
      · exact hUn (mem_upTo_inr.2 le_rfl)
      · exfalso
        have hmem : (inr 0 : ReverseNatTail X) ∈ Set.univ ∩ (U ∩ V) :=
          ⟨trivial, hU0 (mem_upTo_inr.2 le_rfl), hVn (mem_upTo_inr.2 (Nat.zero_le n))⟩
        rw [hdisj] at hmem
        exact hmem
  · right
    intro p _
    rcases p with x | n
    · exact hV0 (mem_upTo_inl 0 x)
    · rcases hdec n with hUn | hVn
      · exfalso
        have hmem : (inr 0 : ReverseNatTail X) ∈ Set.univ ∩ (U ∩ V) :=
          ⟨trivial, hUn (mem_upTo_inr.2 (Nat.zero_le n)), hV0 (mem_upTo_inr.2 le_rfl)⟩
        rw [hdisj] at hmem
        exact hmem
      · exact hVn (mem_upTo_inr.2 le_rfl)

private theorem locallyConnectedSpace [TopologicalSpace X] [LocallyConnectedSpace X] :
    LocallyConnectedSpace (ReverseNatTail X) := by
  refine ⟨fun p ↦ ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨U, ⟨hUo, hpU, _⟩, hUW⟩ ↦
    Filter.mem_of_superset (hUo.mem_nhds hpU) hUW⟩⟩⟩
  rcases p with x | n
  · obtain ⟨U, hUW, hUo, hxU⟩ := mem_nhds_iff.1 hW
    obtain ⟨V, ⟨hVo, hxV, hVconn⟩, hVU⟩ :=
      (LocallyConnectedSpace.open_connected_basis x).mem_iff.1 (hUo.1.mem_nhds hxU)
    exact ⟨inl '' V, ⟨isOpenEmbedding_inl.isOpenMap V hVo, ⟨x, hxV, rfl⟩,
      hVconn.image _ isOpenEmbedding_inl.continuous.continuousOn⟩,
      (Set.image_mono hVU).trans ((Set.image_preimage_subset _ _).trans hUW)⟩
  · obtain ⟨U, hUW, hUo, hnU⟩ := mem_nhds_iff.1 hW
    exact ⟨upTo n, ⟨isOpen_upTo n, mem_upTo_inr.2 le_rfl,
      ⟨⟨inr n, mem_upTo_inr.2 le_rfl⟩, isPreconnected_upTo n⟩⟩,
      (hUo.2 n hnU).trans hUW⟩

private theorem separableSpace [TopologicalSpace X] [Nonempty X]
    [TopologicalSpace.SeparableSpace X] :
    TopologicalSpace.SeparableSpace (ReverseNatTail X) := by
  obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense X
  refine ⟨⟨inl '' D, hDcnt.image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  have hpreNe : (inl ⁻¹' U).Nonempty := by
    obtain ⟨p, hpU⟩ := hUne
    rcases p with x | n
    · exact ⟨x, hpU⟩
    · obtain ⟨x⟩ := (inferInstance : Nonempty X)
      exact ⟨x, hUo.2 n hpU trivial⟩
  obtain ⟨x, hxU, hxD⟩ := hDdense.inter_open_nonempty _ hUo.1 hpreNe
  exact ⟨inl x, hxU, ⟨x, hxD, rfl⟩⟩

private theorem inr_mem_closure_of_inl [TopologicalSpace X] {A : Set (ReverseNatTail X)}
    {x : X} (hx : inl x ∈ A) (n : ℕ) : inr n ∈ closure A := by
  rw [mem_closure_iff]
  intro U hUo hnU
  exact ⟨inl x, hUo.2 n hnU trivial, hx⟩

private theorem inr_mem_closure_of_inr [TopologicalSpace X] {A : Set (ReverseNatTail X)}
    {k n : ℕ} (hk : inr k ∈ A) (hkn : k ≤ n) : inr n ∈ closure A := by
  rw [mem_closure_iff]
  intro U hUo hnU
  exact ⟨inr k, hUo.2 n hnU hkn, hk⟩

private theorem completelyNormalSpace [TopologicalSpace X] [CompletelyNormalSpace X] :
    CompletelyNormalSpace (ReverseNatTail X) := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  by_cases hA : ∃ n : ℕ, inr n ∈ A
  · obtain ⟨n, hnA⟩ := hA
    have hBemp : B = ∅ := by
      ext p
      simp only [Set.mem_empty_iff_false, iff_false]
      intro hpB
      rcases p with y | m
      · exact Set.disjoint_left.1 hBA hnA (inr_mem_closure_of_inl hpB n)
      · rcases le_total n m with hnm | hmn
        · exact Set.disjoint_left.1 hAB (inr_mem_closure_of_inr hnA hnm) hpB
        · exact Set.disjoint_left.1 hBA hnA (inr_mem_closure_of_inr hpB hmn)
    subst hBemp
    exact separatedNhds_iff_disjoint.1 ⟨Set.univ, ∅, isOpen_univ, isOpen_empty,
      Set.subset_univ _, Set.empty_subset _, disjoint_bot_right⟩
  · by_cases hB : ∃ m : ℕ, inr m ∈ B
    · obtain ⟨m, hmB⟩ := hB
      have hAemp : A = ∅ := by
        ext p
        simp only [Set.mem_empty_iff_false, iff_false]
        intro hpA
        rcases p with x | n
        · exact Set.disjoint_left.1 hAB (inr_mem_closure_of_inl hpA m) hmB
        · exact hA ⟨n, hpA⟩
      subst hAemp
      exact separatedNhds_iff_disjoint.1 ⟨∅, Set.univ, isOpen_empty, isOpen_univ,
        Set.empty_subset _, Set.subset_univ _, disjoint_bot_left⟩
    · push Not at hA hB
      have hAsub : A = inl '' (inl ⁻¹' A) := by
        ext p
        rcases p with x | n
        · simp [inl_injective.eq_iff]
        · simp [hA n]
      have hBsub : B = inl '' (inl ⁻¹' B) := by
        ext p
        rcases p with x | n
        · simp [inl_injective.eq_iff]
        · simp [hB n]
      have h1 : Disjoint (closure (inl ⁻¹' A)) (inl ⁻¹' B) :=
        Set.disjoint_left.2 fun x hx1 hx2 ↦
          Set.disjoint_left.1 hAB (isOpenEmbedding_inl.continuous.closure_preimage_subset A hx1)
            hx2
      have h2 : Disjoint (inl ⁻¹' A) (closure (inl ⁻¹' B)) :=
        Set.disjoint_left.2 fun x hx1 hx2 ↦
          Set.disjoint_left.1 hBA hx1
            (isOpenEmbedding_inl.continuous.closure_preimage_subset B hx2)
      obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
        separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal h1 h2)
      refine separatedNhds_iff_disjoint.1 ⟨inl '' U, inl '' V,
        isOpenEmbedding_inl.isOpenMap U hUo, isOpenEmbedding_inl.isOpenMap V hVo,
        hAsub ▸ Set.image_mono hAU, hBsub ▸ Set.image_mono hBV,
        Set.disjoint_image_of_injective inl_injective hUV⟩

private theorem locallyPathConnectedSpace_base [TopologicalSpace X]
    [LocallyPathConnectedSpace (ReverseNatTail X)] : LocallyPathConnectedSpace X := by
  refine ⟨fun x ↦ ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨V, ⟨hVnhd, _⟩, hVW⟩ ↦
    Filter.mem_of_superset hVnhd hVW⟩⟩⟩
  obtain ⟨U, hUW, hUo, hxU⟩ := mem_nhds_iff.1 hW
  obtain ⟨S, ⟨hSo, hSpc⟩, hSU⟩ :=
    (LocallyPathConnectedSpace.path_connected_basis (inl x)).mem_iff.1
      ((isOpenEmbedding_inl.isOpenMap U hUo).mem_nhds ⟨x, hxU, rfl⟩)
  have hxinS : inl x ∈ S := mem_of_mem_nhds hSo
  refine ⟨inl ⁻¹' S, ⟨isOpenEmbedding_inl.continuous.continuousAt hSo, ?_⟩,
    fun y hy ↦ ?_⟩
  · refine ⟨x, hxinS, fun y hy ↦ ?_⟩
    obtain ⟨γ, hγ⟩ := hSpc.joinedIn _ hxinS _ hy
    have hγin : ∀ t : unitInterval, ∃ z : X, γ t = inl z := fun t ↦ by
      obtain ⟨z, _, hz⟩ := hSU (hγ t)
      exact ⟨z, hz.symm⟩
    choose f hf using hγin
    have hfcont : Continuous f := by
      rw [isOpenEmbedding_inl.isInducing.continuous_iff]
      have : inl ∘ f = γ := funext fun t ↦ (hf t).symm
      rw [this]
      exact γ.continuous
    refine ⟨{
      toFun := f
      continuous_toFun := hfcont
      source' := inl_injective ((hf 0).symm.trans γ.source)
      target' := inl_injective ((hf 1).symm.trans γ.target) }, fun t ↦ ?_⟩
    have : inl (f t) ∈ S := (hf t) ▸ hγ t
    exact this
  · obtain ⟨z, hzU, hzy⟩ := hSU hy
    exact hUW ((inl_injective hzy) ▸ hzU)

end ReverseNatTail

/-- TBE-OP-5241 holds: `ReverseNatTail (Butterfly ⊕ BernsteinPlane.carrier)` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x113CompletelyNormalAndConnectedAndLocallyConnectedH004B13 := by
  have : Nonempty BernsteinPlane.carrier :=
    let ⟨p, hp⟩ := BernsteinPlane.isConnected_carrier.nonempty
    ⟨⟨p, hp⟩⟩
  have : LocallyConnectedSpace BernsteinPlane.carrier := BernsteinPlane.locallyConnectedSpace
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have : CompletelyNormalSpace (Butterfly ⊕ BernsteinPlane.carrier) :=
    completelyNormalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  have : LocallyConnectedSpace (Butterfly ⊕ BernsteinPlane.carrier) :=
    locallyConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  have : TopologicalSpace.SeparableSpace (Butterfly ⊕ BernsteinPlane.carrier) :=
    TopologicalSpace.separableSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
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
  refine ⟨ReverseNatTail (Butterfly ⊕ BernsteinPlane.carrier), inferInstance,
    ReverseNatTail.not_compactSpace,
    ReverseNatTail.completelyNormalSpace,
    ReverseNatTail.preconnectedSpace,
    ReverseNatTail.locallyConnectedSpace,
    fun _ ↦ by
      have : LocallyPathConnectedSpace (Butterfly ⊕ BernsteinPlane.carrier) :=
        ReverseNatTail.locallyPathConnectedSpace_base
      exact hnotLPC (locallyPathConnectedSpace_sum_iff.1 this).2,
    fun _ ↦ by
      have : SecondCountableTopology (Butterfly ⊕ BernsteinPlane.carrier) :=
        ReverseNatTail.isOpenEmbedding_inl.isInducing.secondCountableTopology
      exact Butterfly.not_secondCountableTopology (secondCountableTopology_sum_iff.1 this).1,
    ReverseNatTail.separableSpace,
    ReverseNatTail.weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5241

end
end _Consolidated_024

-- Source: TbeOp5243.lean
section _Consolidated_025

/-!
# TBE-OP-5243: T1, not Urysohn, connected, not path conn, 1st cnt, not sep, Lindelöf, not σ-compact

We prove the row using `(LineWithOrigins Bool × (ℕ → ℝ)) × LexicographicSquare`. All three factors
are T1, connected, and first countable; `LineWithOrigins Bool × (ℕ → ℝ)` is second countable hence
Lindelöf, and multiplying by the compact `LexicographicSquare` preserves Lindelöfness. The first
factor is not T2 (hence not Urysohn), the second is not σ-compact, and the third is neither
separable nor path connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5243

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5243 holds: `(LineWithOrigins Bool × (ℕ → ℝ)) × LexicographicSquare` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA8x115T1AndNotUrysohnAndConnectedAndNotPathConnectedAH9489FB := by
  have : T1Space (LineWithOrigins Bool) := LineWithOrigins.t1Space
  have : FirstCountableTopology (LineWithOrigins Bool) := LineWithOrigins.firstCountableTopology
  have : SecondCountableTopology (LineWithOrigins Bool) :=
    LineWithOrigins.secondCountableTopology
  have : PathPreconnectedSpace (LineWithOrigins Bool) := LineWithOrigins.pathPreconnectedSpace
  have : PreconnectedSpace (LineWithOrigins Bool) := inferInstance
  have hnotSigma : ¬SigmaCompactSpace (ℕ → ℝ) := fun _ ↦ by
    have : NowhereLocallyCompactSpace (ℕ → ℝ) := PolishSpaces.realPower_nowhereLocallyCompact
    have hE : IsEmpty (ℕ → ℝ) := PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_isEmpty
    exact hE.false (fun _ ↦ (0 : ℝ))
  refine ⟨(LineWithOrigins Bool × (ℕ → ℝ)) × LexicographicSquare, inferInstance,
    inferInstance, inferInstance,
    inferInstance,
    fun h ↦ LexicographicSquare.not_pathPreconnectedSpace (pathPreconnectedSpace_prod_iff.1 h).2,
    fun h ↦ LexicographicSquare.not_separableSpace
      (separableSpace_of_prod_right (X := LineWithOrigins Bool × (ℕ → ℝ))),
    fun h ↦ hnotSigma (sigmaCompactSpace_prod_iff.1 (sigmaCompactSpace_prod_iff.1 h).1).2,
    inferInstance,
    fun _ ↦ LineWithOrigins.not_t2Space (I := Bool) (t2Space_prod_iff.1 (t2Space_prod_iff.1
      (inferInstance : T2Space ((LineWithOrigins Bool × (ℕ → ℝ)) × LexicographicSquare))).1).1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5243

end
end _Consolidated_025

-- Source: TbeOp5255.lean
section _Consolidated_026

/-!
# TBE-OP-5255: a T₅, non-CC, LC, non-LPC, path-connected, non-2nd-ctbl, separable, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge ℝ (OpenExtension Butterfly))
(OpenExtension BernsteinPlane.carrier)`. All three summands are completely normal, path connected,
locally connected, separable, and weakly locally compact; `ℝ` is not countably compact,
`OpenExtension Butterfly` is not second countable, and `OpenExtension BernsteinPlane.carrier` is
not locally path connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5255

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5255 holds: the wedge of `ℝ`, `OpenExtension Butterfly`, and
`OpenExtension BernsteinPlane.carrier` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x127CompletelyNormalAndPathConnectedAndLocallyConneH7861C5 := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have hNotCC : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have := Butterfly.regularSpace
  have := Butterfly.hereditarilyLindelofSpace
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have := Butterfly.locallyInjectivelyPathConnectedSpace
  have := Butterfly.separableSpace
  have := Butterfly.not_secondCountableTopology
  have := BernsteinPlane.locallyConnectedSpace
  have hNotLPC : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  refine ⟨ClosedPointWedge (ClosedPointWedge ℝ (OpenExtension Butterfly))
    (OpenExtension BernsteinPlane.carrier), inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5255

end
end _Consolidated_026

-- Source: TbeOp5258.lean
section _Consolidated_027

/-!
# TBE-OP-5258: a completely normal, path connected, separable, non-Lindelöf, non-LPC space

We prove the row using `RightOrderOmegaOneTail BernsteinPlane.carrier`. The `ω₁` right-order tail
extension is always path connected and not Lindelöf, and preserves and reflects complete normality,
separability, and local path connectedness; the Bernstein connected set is metrizable (hence
completely normal), separable, and not locally path connected. A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5258

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5258 holds: `RightOrderOmegaOneTail BernsteinPlane.carrier` is completely normal, path
connected, separable, not Lindelöf, and not locally path connected. -/
theorem proved :
    OtherPropertiesRowMUA5x130CompletelyNormalAndPathConnectedAndNotLocallyPaH4047DC := by
  have : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  refine ⟨RightOrderOmegaOneTail BernsteinPlane.carrier, inferInstance,
    inferInstance, RightOrderOmegaOneTail.not_lindelofSpace,
    fun h ↦ this (RightOrderOmegaOneTail.locallyPathConnectedSpace_iff.1 h),
    inferInstance, rot_separableSpace_iff.2 inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5258

end
end _Consolidated_027

-- Source: TbeOp5260.lean
section _Consolidated_028

/-!
# TBE-OP-5260: a non-compact, completely normal, non-1st-ctbl, LPC, regular, WLC space

We prove the row using the disjoint sum `ℝ ⊕ CompactUncountableStar`. Both summands are regular,
completely normal, locally path connected, and weakly locally compact; `ℝ` is not compact and
`CompactUncountableStar` is not first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5260

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5260 holds: `ℝ ⊕ CompactUncountableStar` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x134RegularAndCompletelyNormalAndLocallyPathConnectHA93F0C := by
  have := CompactUncountableStar.compactSpace
  have := CompactUncountableStar.t2Space
  have := CompactUncountableStar.completelyNormalSpace
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactHausdorff.compactUncountableStar_not_firstCountable
  have := RealLine.not_compactSpace
  refine ⟨ℝ ⊕ CompactUncountableStar, inferInstance, ?_⟩
  sweep30SumTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5260

end
end _Consolidated_028

-- Source: TbeOp5262.lean
section _Consolidated_029

/-!
# TBE-OP-5262: a T₅, connected, non-1st-ctbl, non-Lindelöf, non-LC, T₁, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge LongRay CombSpace)
CompactUncountableStar`. All three summands are `T₁`, completely normal, connected, and weakly
locally compact; `LongRay` is not Lindelöf, `CombSpace` is not locally connected, and
`CompactUncountableStar` is not first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5262

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5262 holds: the wedge of `LongRay`, `CombSpace`, and `CompactUncountableStar` witnesses
the row. -/
theorem proved :
    OtherPropertiesRowMUA7x140T1AndCompletelyNormalAndConnectedAndNotLocallyCHE8BB93 := by
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have hNotLin : ¬LindelofSpace LongRay := fun _ ↦
    LongRay.not_compactSpace LindelofSpace.compactSpace
  have : HasClosedPoint CombSpace := hasClosedPoint_of_t1Space
  have := CombSpace.injectivelyPathConnectedSpace
  have := CombSpace.metrizableSpace
  have := CombSpace.not_locallyConnectedSpace
  have := CompactUncountableStar.compactSpace
  have := CompactUncountableStar.t2Space
  have := CompactUncountableStar.completelyNormalSpace
  have := CompactUncountableStar.injectivelyPathConnectedSpace
  have := CompactHausdorff.compactUncountableStar_not_firstCountable
  have : HasClosedPoint CompactUncountableStar := hasClosedPoint_of_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge LongRay CombSpace) CompactUncountableStar,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5262

end
end _Consolidated_029

-- Source: TbeOp5263.lean
section _Consolidated_030

/-!
# TBE-OP-5263: a non-compact, T₅, connected, non-1st-ctbl, non-LC, T₂, WLC space

We prove the row using `ClosedPointWedge CompactUncountableStar TopologistsSineCurveChain.Space`.
Both summands are Hausdorff, completely normal, connected, and weakly locally compact;
`CompactUncountableStar` is not first countable, while `TopologistsSineCurveChain.Space` is neither
compact nor locally connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5263

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5263 holds: `ClosedPointWedge CompactUncountableStar TopologistsSineCurveChain.Space`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x141T2AndCompletelyNormalAndConnectedAndNotLocallyCH0A1A7F := by
  have := CompactUncountableStar.compactSpace
  have := CompactUncountableStar.t2Space
  have := CompactUncountableStar.completelyNormalSpace
  have := CompactUncountableStar.injectivelyPathConnectedSpace
  have := CompactHausdorff.compactUncountableStar_not_firstCountable
  have : HasClosedPoint CompactUncountableStar := hasClosedPoint_of_t1Space
  have := Spaces.TopologistsSineCurveChain.fixedPoint
  have : PreconnectedSpace Spaces.TopologistsSineCurveChain.Space :=
    PolishSpaces.fixedPointProperty_preconnected
  have := Spaces.TopologistsSineCurveChain.not_compact
  have hNotLC : ¬LocallyConnectedSpace Spaces.TopologistsSineCurveChain.Space := fun _ ↦
    PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact
      Spaces.TopologistsSineCurveChain.not_compact Spaces.TopologistsSineCurveChain.fixedPoint
  have : Nonempty Spaces.TopologistsSineCurveChain.Space :=
    let ⟨x, _⟩ := Spaces.TopologistsSineCurveChain.fixedPoint.out id continuous_id; ⟨x⟩
  have : HasClosedPoint Spaces.TopologistsSineCurveChain.Space := hasClosedPoint_of_t1Space
  refine ⟨ClosedPointWedge CompactUncountableStar Spaces.TopologistsSineCurveChain.Space,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5263

end
end _Consolidated_030

-- Source: TbeOp5270.lean
section _Consolidated_031

/-!
# TBE-OP-5270: a non-compact, connected, non-path-connected, T₆, non-2nd-ctbl, WLC space

We prove the row using `ClosedPointWedge ℝ SplitIntervalPseudoArc.Space`. Both summands are
perfectly normal, connected, and weakly locally compact; `ℝ` is not compact, while
`SplitIntervalPseudoArc.Space` is nontrivial and totally path disconnected (hence not path
connected) and regular `T₀` non-metrizable (hence not second countable). A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5270

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5270 holds: `ClosedPointWedge ℝ SplitIntervalPseudoArc.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x148PerfectlyNormalAndConnectedAndNotPathConnectedAH5B38AA := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have : HasClosedPoint SplitIntervalPseudoArc.Space := hasClosedPoint_of_t1Space
  have := RealLine.not_compactSpace
  have hNotPC : ¬PathPreconnectedSpace SplitIntervalPseudoArc.Space := fun _ ↦
    not_subsingleton SplitIntervalPseudoArc.Space TotallyPathDisconnectedSpace.subsingleton
  have hNotSC : ¬SecondCountableTopology SplitIntervalPseudoArc.Space := fun _ ↦
    SplitIntervalPseudoArc.not_metrizableSpace
      (TopologicalSpace.metrizableSpace_of_t3_secondCountable SplitIntervalPseudoArc.Space)
  refine ⟨ClosedPointWedge ℝ SplitIntervalPseudoArc.Space, inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5270

end
end _Consolidated_031

-- Source: TbeOp5271.lean
section _Consolidated_032

/-!
# TBE-OP-5271: a non-1st-ctbl, Lindelöf, LPC, non-σ-compact, T₂, non-Urysohn space

We prove the row using `(ℕ → ℝ) ⊕ ContinuumCube ⊕ DoubleOriginPlane`. All three summands are
Hausdorff, Lindelöf, and locally path connected; `ℕ → ℝ` is not σ-compact, `ContinuumCube` is not
first countable (being compact and not sequentially compact), and `DoubleOriginPlane` is not
Urysohn (`T₂.₅`). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5271

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5271 holds: `(ℕ → ℝ) ⊕ ContinuumCube ⊕ DoubleOriginPlane` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x149T2AndNotUrysohnAndLocallyPathConnectedAndNotFirH2894D5 := by
  have hLPCReal : LocallyPathConnectedSpace (ℕ → ℝ) :=
    locallyPathConnectedSpace_pi_nat_iff.2 ⟨inferInstance, inferInstance⟩
  have hNotSigma : ¬SigmaCompactSpace (ℕ → ℝ) := fun h ↦
    RealLine.not_compactSpace (sigmaCompactSpace_pi_nat_iff.1 h)
  have := ContinuumCube.compactSpace
  have := ContinuumCube.t2Space
  have := ContinuumCube.locallyInjectivelyPathConnectedSpace
  have hNotFC : ¬FirstCountableTopology ContinuumCube := fun _ ↦
    ContinuumCube.not_seqCompactSpace inferInstance
  have := DoubleOriginPlane.t2Space
  have := DoubleOriginPlane.secondCountableTopology
  have := DoubleOriginPlane.locallyInjectivelyPathConnectedSpace
  have := DoubleOriginPlane.not_t25Space
  refine ⟨(ℕ → ℝ) ⊕ ContinuumCube ⊕ DoubleOriginPlane, inferInstance, ?_⟩
  sweep30SumTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5271

end
end _Consolidated_032

-- Source: TbeOp5272.lean
section _Consolidated_033

/-!
# TBE-OP-5272: a connected, CC, non-Lindelöf, non-LC, normal, non-path-conn, non-seq-compact space

We prove the row using `ClosedPointWedge (ClosedPointWedge LongRay PseudoArcConstruction.Space)
ContinuumCube`. All three summands are normal, connected, and countably compact; `LongRay` is not
Lindelöf, `PseudoArcConstruction.Space` is neither locally connected nor path connected, and
`ContinuumCube` is not sequentially compact. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5272

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5272 holds: the wedge of `LongRay`, `PseudoArcConstruction.Space`, and `ContinuumCube`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x150NormalAndConnectedAndNotPathConnectedAndNotLocaH4A82E8 := by
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have hNotLin : ¬LindelofSpace LongRay := fun _ ↦
    LongRay.not_compactSpace LindelofSpace.compactSpace
  have : HasClosedPoint PseudoArcConstruction.Space := hasClosedPoint_of_t1Space
  have := PseudoArcConstruction.not_locallyConnectedSpace
  have hNotPC : ¬PathPreconnectedSpace PseudoArcConstruction.Space := fun _ ↦ by
    have := PseudoArcConstruction.totallyPathDisconnectedSpace
    exact not_subsingleton PseudoArcConstruction.Space TotallyPathDisconnectedSpace.subsingleton
  have := ContinuumCube.compactSpace
  have := ContinuumCube.t2Space
  have := ContinuumCube.injectivelyPathConnectedSpace
  have := ContinuumCube.not_seqCompactSpace
  have : HasClosedPoint ContinuumCube := hasClosedPoint_of_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge LongRay PseudoArcConstruction.Space) ContinuumCube,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5272

end
end _Consolidated_033

-- Source: TbeOp5273.lean
section _Consolidated_034

/-!
# TBE-OP-5273: a T₀, T₅, countably compact, non-Lindelöf, LC, non-LPC, separable space

We prove the row using `RightOrderOmegaOneTail BernsteinPlane.carrier`. The `ω₁` right-order tail
extension is always countably compact and not Lindelöf, and preserves and reflects `T₀`, complete
normality, local connectedness, local path connectedness, and separability; the Bernstein connected
set is metrizable, separable, locally connected, and not locally path connected. A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5273

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5273 holds: `RightOrderOmegaOneTail BernsteinPlane.carrier` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x151T0AndCompletelyNormalAndLocallyConnectedAndNotLHFB1B27 := by
  have := BernsteinPlane.locallyConnectedSpace
  have hNotLPC : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  refine ⟨RightOrderOmegaOneTail BernsteinPlane.carrier, inferInstance,
    inferInstance, inferInstance, RightOrderOmegaOneTail.not_lindelofSpace,
    RightOrderOmegaOneTail.locallyConnectedSpace_iff.2 inferInstance,
    fun h ↦ hNotLPC (RightOrderOmegaOneTail.locallyPathConnectedSpace_iff.1 h),
    rot_separableSpace_iff.2 inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5273

end
end _Consolidated_034

-- Source: TbeOp5274.lean
section _Consolidated_035

/-!
# TBE-OP-5274: a countably compact, non-Lindelöf, normal, separable, T₁, non-TD, WLC space

We prove the row using `unitInterval ⊕ FranklinRajagopalan`. Both summands are `T₁`, normal,
separable, countably compact, and weakly locally compact; `FranklinRajagopalan` is regular,
countably compact, and non-compact hence not Lindelöf (as regular Lindelöf implies paracompact),
and `unitInterval` is connected and nontrivial hence not totally disconnected. A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5274

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5274 holds: `unitInterval ⊕ FranklinRajagopalan` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x152T1AndNormalAndNotTotallyDisconnectedAndSeparablHFAFDFE := by
  have hNotLin : ¬LindelofSpace FranklinRajagopalan := fun _ ↦ by
    have : ParacompactSpace FranklinRajagopalan :=
      paracompactSpace_of_regularSpace_of_lindelofSpace
    exact FranklinRajagopalan.not_compactSpace
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have hNotTD : ¬TotallyDisconnectedSpace unitInterval := fun h ↦
    not_subsingleton unitInterval
      (Set.subsingleton_univ_iff.1
        (h.isTotallyDisconnected_univ _ (Set.Subset.refl _) isPreconnected_univ))
  refine ⟨unitInterval ⊕ FranklinRajagopalan, inferInstance, ?_⟩
  sweep30SumTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5274

end
end _Consolidated_035

-- Source: TbeOp5275.lean
section _Consolidated_036

/-!
# TBE-OP-5275: a connected, 1st-ctbl, non-metrizable, non-path-connected, T₆, non-sep, T₀ space

We prove the row using `ClosedPointWedge RadialMetric SplitIntervalPseudoArc.Space`. Both summands
are `T₀`, first countable, perfectly normal, and connected; `RadialMetric` has a closed discrete
subset of cardinality at least continuum (hence is not Lindelöf, and being metrizable is not
separable), while `SplitIntervalPseudoArc.Space` is neither metrizable nor path connected. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5275

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5275 holds: `ClosedPointWedge RadialMetric SplitIntervalPseudoArc.Space` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA7x153T0AndPerfectlyNormalAndConnectedAndNotPathConneHA42841 := by
  have : HasClosedPoint RadialMetric := hasClosedPoint_of_t1Space
  have : HasClosedPoint SplitIntervalPseudoArc.Space := hasClosedPoint_of_t1Space
  have : FirstCountableTopology SplitIntervalPseudoArc.Space :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  have hNotLin : ¬LindelofSpace RadialMetric := fun _ ↦ by
    obtain ⟨s, hsc, hsd, hcard⟩ := RadialMetric.exists_closed_discrete_continuum_le
    have hct : s.Countable := hsc.isLindelof.countable_of_isDiscrete hsd
    exact Cardinal.aleph0_lt_continuum.not_ge (hcard.trans (Cardinal.mk_le_aleph0_iff.2 hct))
  have hNotSep : ¬TopologicalSpace.SeparableSpace RadialMetric := fun _ ↦ by
    have : SecondCountableTopology RadialMetric :=
      UniformSpace.secondCountable_of_separable RadialMetric
    exact hNotLin inferInstance
  have hNotPC : ¬PathPreconnectedSpace SplitIntervalPseudoArc.Space := fun _ ↦
    not_subsingleton SplitIntervalPseudoArc.Space TotallyPathDisconnectedSpace.subsingleton
  have := SplitIntervalPseudoArc.not_metrizableSpace
  refine ⟨ClosedPointWedge RadialMetric SplitIntervalPseudoArc.Space, inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5275

end
end _Consolidated_036

-- Source: TbeOp5276.lean
section _Consolidated_037

/-!
# TBE-OP-5276: a non-T₅, conn, non-1st-ctbl, non-Lindelöf, normal, non-PC, non-reg, non-sep space

We prove the row using `ClosedPointWedge (ClosedPointWedge LongRay PseudoArcConstruction.Space)
(OpenExtension ContinuumCube)`. All three summands are normal and connected; `LongRay` is neither
Lindelöf nor separable, `PseudoArcConstruction.Space` is not path connected, and
`OpenExtension ContinuumCube` is not regular, not completely normal, and not first countable. A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5276

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5276 holds: the wedge of `LongRay`, `PseudoArcConstruction.Space`, and
`OpenExtension ContinuumCube` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x154NotRegularAndNormalAndNotCompletelyNormalAndConHAD8189 := by
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have hNotLin : ¬LindelofSpace LongRay := fun _ ↦
    LongRay.not_compactSpace LindelofSpace.compactSpace
  have hNotSep : ¬TopologicalSpace.SeparableSpace LongRay := fun _ ↦
    LongRay.not_countableChainCondition countableChainCondition_of_separableSpace
  have : HasClosedPoint PseudoArcConstruction.Space := hasClosedPoint_of_t1Space
  have hNotPC : ¬PathPreconnectedSpace PseudoArcConstruction.Space := fun _ ↦ by
    have := PseudoArcConstruction.totallyPathDisconnectedSpace
    exact not_subsingleton PseudoArcConstruction.Space TotallyPathDisconnectedSpace.subsingleton
  have := ContinuumCube.compactSpace
  have := ContinuumCube.not_completelyNormalSpace
  have hNotFC : ¬FirstCountableTopology ContinuumCube := fun _ ↦
    ContinuumCube.not_seqCompactSpace inferInstance
  have := OpenExtension.not_regularSpace (X := ContinuumCube)
  refine ⟨ClosedPointWedge (ClosedPointWedge LongRay PseudoArcConstruction.Space)
    (OpenExtension ContinuumCube), inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5276

end
end _Consolidated_037

-- Source: TbeOp5277.lean
section _Consolidated_038

/-!
# TBE-OP-5277: a non-compact, non-T₅, connected, 1st-ctbl, Lindelöf, non-LC, regular, WLC space

We prove the row using `ClosedPointWedge Helly.Space TopologistsSineCurveChain.Space`. Both
summands are regular, connected, first countable, Lindelöf, and weakly locally compact;
`Helly.Space` is not completely normal, while `TopologistsSineCurveChain.Space` is neither compact
nor locally connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5277

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5277 holds: `ClosedPointWedge Helly.Space TopologistsSineCurveChain.Space` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA8x155RegularAndNotCompletelyNormalAndConnectedAndNotHDD9431 := by
  have : HasClosedPoint Helly.Space := hasClosedPoint_of_t1Space
  have := Helly.injectivelyPathConnectedSpace
  have := Helly.not_completelyNormalSpace
  have : Nonempty Spaces.TopologistsSineCurveChain.Space :=
    let ⟨x, _⟩ := Spaces.TopologistsSineCurveChain.fixedPoint.out id continuous_id; ⟨x⟩
  have : HasClosedPoint Spaces.TopologistsSineCurveChain.Space := hasClosedPoint_of_t1Space
  have := Spaces.TopologistsSineCurveChain.fixedPoint
  have : PreconnectedSpace Spaces.TopologistsSineCurveChain.Space :=
    PolishSpaces.fixedPointProperty_preconnected
  have := Spaces.TopologistsSineCurveChain.not_compact
  have hNotLC : ¬LocallyConnectedSpace Spaces.TopologistsSineCurveChain.Space := fun _ ↦
    PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact
      Spaces.TopologistsSineCurveChain.not_compact Spaces.TopologistsSineCurveChain.fixedPoint
  refine ⟨ClosedPointWedge Helly.Space Spaces.TopologistsSineCurveChain.Space, inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5277

end
end _Consolidated_038

-- Source: TbeOp5278.lean
section _Consolidated_039

/-!
# TBE-OP-5278: a CC, non-Lindelöf, LC, non-LPC, normal, path-conn, non-seq-compact, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge LongRay (OnePoint OpenLongRay))
ContinuumCube`. All three summands are normal, path connected, locally connected, countably
compact, and weakly locally compact; `LongRay` is not Lindelöf, `OnePoint OpenLongRay` is not
locally path connected, and `ContinuumCube` is not sequentially compact. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5278

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5278 holds: the wedge of `LongRay`, `OnePoint OpenLongRay`, and `ContinuumCube`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x156NormalAndPathConnectedAndLocallyConnectedAndNotH0A017D := by
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have := LongRay.locallyInjectivelyPathConnectedSpace
  have hNotLin : ¬LindelofSpace LongRay := fun _ ↦
    LongRay.not_compactSpace LindelofSpace.compactSpace
  have : T2Space (OnePoint OpenLongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have : HasClosedPoint (OnePoint OpenLongRay) := hasClosedPoint_of_t1Space
  have := LongCircle.pathPreconnectedSpace
  have := LongCircle.locallyConnectedSpace
  have := LongCircle.not_locallyPathConnectedSpace
  have := ContinuumCube.compactSpace
  have := ContinuumCube.t2Space
  have := ContinuumCube.injectivelyPathConnectedSpace
  have := ContinuumCube.locallyInjectivelyPathConnectedSpace
  have := ContinuumCube.not_seqCompactSpace
  have : HasClosedPoint ContinuumCube := hasClosedPoint_of_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge LongRay (OnePoint OpenLongRay)) ContinuumCube,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5278

end
end _Consolidated_039

-- Source: TbeOp5279.lean
section _Consolidated_040

/-!
# TBE-OP-5279: a non-T₅, non-1st-ctbl, non-Lindelöf, LC, path-conn, reg, seq-compact, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge LongRay Helly.Space)
CompactUncountableStar`. All three summands are regular, path connected, locally connected,
sequentially compact, and weakly locally compact; `LongRay` is not Lindelöf, `Helly.Space` is not
completely normal, and `CompactUncountableStar` is not first countable. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5279

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5279 holds: the wedge of `LongRay`, `Helly.Space`, and `CompactUncountableStar`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x157RegularAndNotCompletelyNormalAndPathConnectedAnHF54334 := by
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have := LongRay.locallyInjectivelyPathConnectedSpace
  have hNotLin : ¬LindelofSpace LongRay := fun _ ↦
    LongRay.not_compactSpace LindelofSpace.compactSpace
  have : HasClosedPoint Helly.Space := hasClosedPoint_of_t1Space
  have := Helly.injectivelyPathConnectedSpace
  have := Helly.locallyInjectivelyPathConnectedSpace
  have := Helly.not_completelyNormalSpace
  have := CompactUncountableStar.compactSpace
  have := CompactUncountableStar.t2Space
  have := CompactUncountableStar.injectivelyPathConnectedSpace
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactHausdorff.compactUncountableStar_eberleinCompact
  have : CorsonCompactSpace CompactUncountableStar := CompactHausdorff.eberleinCompact_corsonCompact
  have : FrechetUrysohnSpace CompactUncountableStar :=
    CompactHausdorff.corsonCompact_frechetUrysohn
  have : RadialSpace CompactUncountableStar := CompactHausdorff.frechetUrysohn_radial
  have : SeqCompactSpace CompactUncountableStar := CompactHausdorff.radial_compact_t2_seqCompact
  have := CompactHausdorff.compactUncountableStar_not_firstCountable
  have : HasClosedPoint CompactUncountableStar := hasClosedPoint_of_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge LongRay Helly.Space) CompactUncountableStar,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5279

end
end _Consolidated_040

-- Source: TbeOp5280.lean
section _Consolidated_041

/-!
# TBE-OP-5280: a non-compact, connected, 1st-ctbl, Lindelöf, non-LC, non-separable, T₁, WLC space

We prove the row using `ClosedPointWedge LexicographicSquare TopologistsSineCurveChain.Space`. Both
summands are `T₁`, connected, first countable, Lindelöf, and weakly locally compact;
`LexicographicSquare` fails CCC (hence is not separable), while `TopologistsSineCurveChain.Space`
is neither compact nor locally connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5280

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5280 holds: `ClosedPointWedge LexicographicSquare TopologistsSineCurveChain.Space`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x158T1AndConnectedAndNotLocallyConnectedAndFirstCouHFAA57D := by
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
  have hNotLC : ¬LocallyConnectedSpace Spaces.TopologistsSineCurveChain.Space := fun _ ↦
    PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact
      Spaces.TopologistsSineCurveChain.not_compact Spaces.TopologistsSineCurveChain.fixedPoint
  refine ⟨ClosedPointWedge LexicographicSquare Spaces.TopologistsSineCurveChain.Space,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5280

end
end _Consolidated_041

-- Source: TbeOp5281.lean
section _Consolidated_042

/-!
# TBE-OP-5281: a conn, non-1st-ctbl, Lindelöf, LC, non-PC, non-σ-compact, T₂, non-Urysohn space

We prove the row using `ClosedPointWedge (ClosedPointWedge (ℕ → ℝ) KirchSpace)
CompactUncountableStar`. All three summands are Hausdorff, connected, locally connected, and
Lindelöf; `ℕ → ℝ` is not σ-compact, `KirchSpace` is countable `T₁` (hence totally path
disconnected and not path connected) and not Urysohn (`T₂.₅`), and `CompactUncountableStar` is not
first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5281

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5281 holds: the wedge of `ℕ → ℝ`, `KirchSpace`, and `CompactUncountableStar` witnesses
the row. -/
theorem proved :
    OtherPropertiesRowMUA8x159T2AndNotUrysohnAndConnectedAndNotPathConnectedAH148641 := by
  have : HasClosedPoint (ℕ → ℝ) := hasClosedPoint_of_t1Space
  have hLCReal : LocallyConnectedSpace (ℕ → ℝ) :=
    locallyConnectedSpace_pi_nat_iff.2 ⟨inferInstance, inferInstance⟩
  have hNotSigma : ¬SigmaCompactSpace (ℕ → ℝ) := fun h ↦
    RealLine.not_compactSpace (sigmaCompactSpace_pi_nat_iff.1 h)
  have : HasClosedPoint KirchSpace := hasClosedPoint_of_t1Space
  have := KirchSpace.not_t25Space
  have hNotPC : ¬PathPreconnectedSpace KirchSpace := fun _ ↦ by
    have : TotallyPathDisconnectedSpace KirchSpace := TotallyPathDisconnectedSpace.of_countable
    have : Subsingleton KirchSpace := TotallyPathDisconnectedSpace.subsingleton
    exact KirchSpace.not_t25Space inferInstance
  have := CompactUncountableStar.compactSpace
  have := CompactUncountableStar.t2Space
  have := CompactUncountableStar.injectivelyPathConnectedSpace
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactHausdorff.compactUncountableStar_not_firstCountable
  have : HasClosedPoint CompactUncountableStar := hasClosedPoint_of_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge (ℕ → ℝ) KirchSpace) CompactUncountableStar,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5281

end
end _Consolidated_042

-- Source: TbeOp5283.lean
section _Consolidated_043

/-!
# TBE-OP-5283: a reg, normal, non-T₅, path-conn, LC, non-LPC, non-1st-ctbl, non-Lindelöf, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge LongRay ContinuumCube)
(OnePoint OpenLongRay)`. All three summands are regular, normal, path connected, locally connected,
and weakly locally compact; `LongRay` is not Lindelöf, `ContinuumCube` is neither completely normal
nor first countable, and `OnePoint OpenLongRay` is not locally path connected. A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5283

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5283 holds: the wedge of `LongRay`, `ContinuumCube`, and `OnePoint OpenLongRay`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA9x161RegularAndNormalAndNotCompletelyNormalAndPathCoH16DA35 := by
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have := LongRay.locallyInjectivelyPathConnectedSpace
  have hNotLin : ¬LindelofSpace LongRay := fun _ ↦
    LongRay.not_compactSpace LindelofSpace.compactSpace
  have := ContinuumCube.compactSpace
  have := ContinuumCube.t2Space
  have := ContinuumCube.injectivelyPathConnectedSpace
  have := ContinuumCube.locallyInjectivelyPathConnectedSpace
  have := ContinuumCube.not_completelyNormalSpace
  have hNotFC : ¬FirstCountableTopology ContinuumCube := fun _ ↦
    ContinuumCube.not_seqCompactSpace inferInstance
  have : HasClosedPoint ContinuumCube := hasClosedPoint_of_t1Space
  have : T2Space (OnePoint OpenLongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have : HasClosedPoint (OnePoint OpenLongRay) := hasClosedPoint_of_t1Space
  have := LongCircle.pathPreconnectedSpace
  have := LongCircle.locallyConnectedSpace
  have := LongCircle.not_locallyPathConnectedSpace
  refine ⟨ClosedPointWedge (ClosedPointWedge LongRay ContinuumCube) (OnePoint OpenLongRay),
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5283

end
end _Consolidated_043

-- Source: TbeOp5284.lean
section _Consolidated_044

/-!
# TBE-OP-5284: a T₀, non-T₁, conn, non-PC, non-LC, 1st-ctbl, non-sep, non-Lindelöf, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge LongRay PseudoArcConstruction.Space)
Prop`. All three summands are `T₀`, connected, first countable, and weakly locally compact;
`LongRay` is neither Lindelöf nor separable, `PseudoArcConstruction.Space` is neither locally
connected nor path connected, and the Sierpiński space `Prop` is not `T₁`. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5284

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5284 holds: the wedge of `LongRay`, `PseudoArcConstruction.Space`, and `Prop` witnesses
the row. -/
theorem proved :
    OtherPropertiesRowMUA9x162T0AndNotT1AndConnectedAndNotPathConnectedAndNotH7DE5CC := by
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have hNotLin : ¬LindelofSpace LongRay := fun _ ↦
    LongRay.not_compactSpace LindelofSpace.compactSpace
  have hNotSep : ¬TopologicalSpace.SeparableSpace LongRay := fun _ ↦
    LongRay.not_countableChainCondition countableChainCondition_of_separableSpace
  have : HasClosedPoint PseudoArcConstruction.Space := hasClosedPoint_of_t1Space
  have := PseudoArcConstruction.not_locallyConnectedSpace
  have hNotPC : ¬PathPreconnectedSpace PseudoArcConstruction.Space := fun _ ↦ by
    have := PseudoArcConstruction.totallyPathDisconnectedSpace
    exact not_subsingleton PseudoArcConstruction.Space TotallyPathDisconnectedSpace.subsingleton
  have := Sierpinski.pathPreconnectedSpace
  have := Sierpinski.not_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge LongRay PseudoArcConstruction.Space) Prop,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5284

end
end _Consolidated_044

-- Source: TbeOp5286.lean
section _Consolidated_045

/-!
# TBE-OP-5286: a non-T₅, connected, non-CC, 1st-ctbl, non-LC, σ-compact, T₂, WLC space

We prove the row using `ClosedPointWedge Helly.Space TopologistsSineCurveChain.Space`. Both
summands are Hausdorff, connected, first countable, σ-compact, and weakly locally compact;
`Helly.Space` is not completely normal, while `TopologistsSineCurveChain.Space` is neither locally
connected nor countably compact. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5286

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5286 holds: `ClosedPointWedge Helly.Space TopologistsSineCurveChain.Space` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA8x164T2AndNotCompletelyNormalAndConnectedAndNotLocalH5718C8 := by
  have : HasClosedPoint Helly.Space := hasClosedPoint_of_t1Space
  have := Helly.injectivelyPathConnectedSpace
  have := Helly.not_completelyNormalSpace
  have : Nonempty Spaces.TopologistsSineCurveChain.Space :=
    let ⟨x, _⟩ := Spaces.TopologistsSineCurveChain.fixedPoint.out id continuous_id; ⟨x⟩
  have : HasClosedPoint Spaces.TopologistsSineCurveChain.Space := hasClosedPoint_of_t1Space
  have := Spaces.TopologistsSineCurveChain.fixedPoint
  have : PreconnectedSpace Spaces.TopologistsSineCurveChain.Space :=
    PolishSpaces.fixedPointProperty_preconnected
  have : SigmaCompactSpace Spaces.TopologistsSineCurveChain.Space :=
    connected_locallyCompact_metrizable_sigmaCompact
  have hNotCC : ¬CountablyCompactSpace Spaces.TopologistsSineCurveChain.Space := fun _ ↦
    Spaces.TopologistsSineCurveChain.not_compact
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have hNotLC : ¬LocallyConnectedSpace Spaces.TopologistsSineCurveChain.Space := fun _ ↦
    PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact
      Spaces.TopologistsSineCurveChain.not_compact Spaces.TopologistsSineCurveChain.fixedPoint
  refine ⟨ClosedPointWedge Helly.Space Spaces.TopologistsSineCurveChain.Space, inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5286

end
end _Consolidated_045

-- Source: TbeOp5288.lean
section _Consolidated_046

/-!
# TBE-OP-5288: a T₀, T₅, LC, non-first-countable, separable, non-compact, seq-compact space

We prove the row using `RightOrderOmegaOneTail CountableBouquet`. The `ω₁` right-order tail
extension is always sequentially compact and non-compact, and preserves and reflects `T₀`, complete
normality, local connectedness, first countability, and separability; the countable bouquet of
circles is perfectly normal (hence completely normal and `T₀`), separable, locally arc connected
(hence locally connected), and not first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5288

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5288 holds: `RightOrderOmegaOneTail CountableBouquet` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x166T0AndCompletelyNormalAndLocallyConnectedAndNotFH3CC9A9 := by
  have := CountableBouquet.locallyInjectivelyPathConnectedSpace
  refine ⟨RightOrderOmegaOneTail CountableBouquet, inferInstance,
    RightOrderOmegaOneTail.not_compactSpace, inferInstance,
    fun h ↦ CountableBouquet.not_firstCountableTopology (rot_firstCountableTopology_iff.1 h),
    RightOrderOmegaOneTail.locallyConnectedSpace_iff.2 inferInstance,
    rot_separableSpace_iff.2 inferInstance, rot_seqCompactSpace, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5288

end
end _Consolidated_046

-- Source: TbeOp5289.lean
section _Consolidated_047

/-!
# TBE-OP-5289: a σ-compact, locally path connected $T_1$ space, not separable or path connected

We prove that there is a $T_1$, σ-compact, locally path connected space that is neither separable
nor path connected. The witness is the sum `X ⊕ X` of two copies of the compact uncountable star `X`
(`CompactUncountableStar`): it is compact, Hausdorff and locally arc connected, and it fails the
countable chain condition, so it is not separable. These properties pass to (and, for separability,
back from) a finite sum, and a sum of two nonempty spaces is not path connected. A short argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5289

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5289 holds: the sum of two copies of the compact uncountable star is $T_1$, σ-compact and
locally path connected, but neither separable nor path connected. -/
theorem proved :
    OtherPropertiesRowMUA5x167T1AndNotPathConnectedAndLocallyPathConnectedAndHA93020 := by
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  refine ⟨CompactUncountableStar ⊕ CompactUncountableStar, inferInstance,
    locallyPathConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    not_pathPreconnectedSpace_sum, fun h ↦ ?_,
    sigmaCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩, inferInstance⟩
  have := (TopologicalSpace.separableSpace_sum_iff.1 h).1
  exact CompactHausdorff.compactUncountableStar_not_ccc countableChainCondition_of_separableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5289

end
end _Consolidated_047

-- Source: TbeOp5291.lean
section _Consolidated_048

/-!
# TBE-OP-5291: a T₀, non-T₁, conn, non-PC, non-LC, 1st-ctbl, non-sep, non-compact, CC space

We prove the row using `ClosedPointWedge (ClosedPointWedge LongRay PseudoArcConstruction.Space)
Prop`. All three summands are `T₀`, connected, first countable, and countably compact; `LongRay`
is neither compact nor separable, `PseudoArcConstruction.Space` is neither locally connected nor
path connected, and the Sierpiński space `Prop` is not `T₁`. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5291

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5291 holds: the wedge of `LongRay`, `PseudoArcConstruction.Space`, and `Prop` witnesses
the row. -/
theorem proved :
    OtherPropertiesRowMUA9x169T0AndNotT1AndConnectedAndNotPathConnectedAndNotH06714F := by
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have := LongRay.not_compactSpace
  have hNotSep : ¬TopologicalSpace.SeparableSpace LongRay := fun _ ↦
    LongRay.not_countableChainCondition countableChainCondition_of_separableSpace
  have : HasClosedPoint PseudoArcConstruction.Space := hasClosedPoint_of_t1Space
  have := PseudoArcConstruction.not_locallyConnectedSpace
  have hNotPC : ¬PathPreconnectedSpace PseudoArcConstruction.Space := fun _ ↦ by
    have := PseudoArcConstruction.totallyPathDisconnectedSpace
    exact not_subsingleton PseudoArcConstruction.Space TotallyPathDisconnectedSpace.subsingleton
  have := Sierpinski.pathPreconnectedSpace
  have := Sierpinski.not_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge LongRay PseudoArcConstruction.Space) Prop,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5291

end
end _Consolidated_048

-- Source: TbeOp5294.lean
section _Consolidated_049

/-!
# TBE-OP-5294: a regular, countably compact, disconnected space that is not completely regular

We prove that there is a regular, countably compact space that is neither completely regular nor
connected. The witness is the sum `X ⊕ X` of two copies of the sequentially compact Tychonoff
corkscrew `X` (`SeqCompactTychonoffCorkscrew`), which is regular, sequentially compact (hence
countably compact) and not completely regular. Regularity and countable compactness pass to a finite
sum, complete regularity passes from the sum back to the summand embedded in it, and a sum of two
nonempty spaces is never connected. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5294

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces

/-- TBE-OP-5294 holds: the sum of two copies of the sequentially compact Tychonoff corkscrew is
regular, countably compact, disconnected and not completely regular. -/
theorem proved :
    OtherPropertiesRowMUA4x172RegularAndNotCompletelyRegularAndNotConnectedAnHAC2248 := by
  have hcr := seqCompactTychonoffCorkscrew_not_completelyRegular
  have : Nonempty SeqCompactTychonoffCorkscrew := by
    by_contra h
    exact hcr ⟨fun x ↦ (not_nonempty_iff.1 h).elim x⟩
  have := seqCompactTychonoffCorkscrew_regular
  have := seqCompactTychonoffCorkscrew_seqCompact
  exact ⟨SeqCompactTychonoffCorkscrew ⊕ SeqCompactTychonoffCorkscrew, inferInstance,
    fun h ↦ hcr (completelyRegularSpace_sum_iff.1 h).1, not_preconnectedSpace_sum,
    countablyCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5294

end
end _Consolidated_049

-- Source: TbeOp5296.lean
section _Consolidated_050

/-!
# TBE-OP-5296: a non-compact, non-first-countable, LPC, regular, sequentially compact space

We prove the row using `LongRay ⊕ CompactUncountableStar`. Both summands are regular, locally path
connected, and sequentially compact (`CompactUncountableStar` is Eberlein compact, hence
sequentially compact); `LongRay` is not compact and `CompactUncountableStar` is not first
countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5296

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5296 holds: `LongRay ⊕ CompactUncountableStar` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x175RegularAndLocallyPathConnectedAndNotFirstCountaHD6C27A := by
  have := LongRay.locallyInjectivelyPathConnectedSpace
  have := LongRay.not_compactSpace
  have := CompactUncountableStar.compactSpace
  have := CompactUncountableStar.t2Space
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactHausdorff.compactUncountableStar_eberleinCompact
  have : CorsonCompactSpace CompactUncountableStar := CompactHausdorff.eberleinCompact_corsonCompact
  have : FrechetUrysohnSpace CompactUncountableStar :=
    CompactHausdorff.corsonCompact_frechetUrysohn
  have : RadialSpace CompactUncountableStar := CompactHausdorff.frechetUrysohn_radial
  have : SeqCompactSpace CompactUncountableStar := CompactHausdorff.radial_compact_t2_seqCompact
  have := CompactHausdorff.compactUncountableStar_not_firstCountable
  refine ⟨LongRay ⊕ CompactUncountableStar, inferInstance, ?_⟩
  sweep30SumTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5296

end
end _Consolidated_050

-- Source: TbeOp5297.lean
section _Consolidated_051

/-!
# TBE-OP-5297: a regular, first countable, disconnected space that is not completely regular

We prove that there is a regular, first countable space that is neither completely regular nor
connected. The witness is the sum `X ⊕ X` of two copies of the deleted rational Bernstein–Niemytzki
corkscrew `X` (`DeletedRatNiemytzkiCorkscrew`), which is regular, first countable and not completely
regular. Regularity and first countability pass to a finite sum, complete regularity passes from the
sum back to the summand embedded in it, and a sum of two nonempty spaces is never connected. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5297

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces

/-- TBE-OP-5297 holds: the sum of two copies of the deleted rational Bernstein–Niemytzki corkscrew
is regular, first countable, disconnected and not completely regular. -/
theorem proved :
    OtherPropertiesRowMUA4x176RegularAndNotCompletelyRegularAndNotConnectedAnH6E1D19 := by
  have hcr := deletedRatNiemytzkiCorkscrew_not_completelyRegular
  have : Nonempty DeletedRatNiemytzkiCorkscrew := by
    by_contra h
    exact hcr ⟨fun x ↦ (not_nonempty_iff.1 h).elim x⟩
  have := deletedRatNiemytzkiCorkscrew_firstCountable
  exact ⟨DeletedRatNiemytzkiCorkscrew ⊕ DeletedRatNiemytzkiCorkscrew, inferInstance,
    fun h ↦ hcr (completelyRegularSpace_sum_iff.1 h).1, not_preconnectedSpace_sum, inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5297

end
end _Consolidated_051

-- Source: TbeOp5298.lean
section _Consolidated_052

/-!
# TBE-OP-5298: a connected, non-CC, 1st-ctbl, non-LC, non-T₆, regular, σ-compact, WLC space

We prove the row using `ClosedPointWedge Helly.Space TopologistsSineCurveChain.Space`. Both
summands are regular, connected, first countable, σ-compact, and weakly locally compact;
`Helly.Space` is not completely normal (hence not perfectly normal), while
`TopologistsSineCurveChain.Space` is neither locally connected nor countably compact. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5298

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5298 holds: `ClosedPointWedge Helly.Space TopologistsSineCurveChain.Space` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA8x177RegularAndNotPerfectlyNormalAndConnectedAndNotLH4A5548 := by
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
  have : SigmaCompactSpace Spaces.TopologistsSineCurveChain.Space :=
    connected_locallyCompact_metrizable_sigmaCompact
  have hNotCC : ¬CountablyCompactSpace Spaces.TopologistsSineCurveChain.Space := fun _ ↦
    Spaces.TopologistsSineCurveChain.not_compact
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have hNotLC : ¬LocallyConnectedSpace Spaces.TopologistsSineCurveChain.Space := fun _ ↦
    PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact
      Spaces.TopologistsSineCurveChain.not_compact Spaces.TopologistsSineCurveChain.fixedPoint
  refine ⟨ClosedPointWedge Helly.Space Spaces.TopologistsSineCurveChain.Space, inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5298

end
end _Consolidated_052

-- Source: TbeOp5300.lean
section _Consolidated_053

/-!
# TBE-OP-5300: a T₃.₅, non-T₅, PC, LC, non-LPC, non-1st-ctbl, non-σ-cmp, non-CC, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge (ClosedPointWedge ℝ LongRay)
ContinuumCube) (OnePoint OpenLongRay)`. All four summands are completely regular, path connected,
locally connected, and weakly locally compact; `ℝ` is not countably compact, `LongRay` is not
Lindelöf (hence not σ-compact), `ContinuumCube` is neither completely normal nor first countable,
and `OnePoint OpenLongRay` is not locally path connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5300

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5300 holds: the wedge of `ℝ`, `LongRay`, `ContinuumCube`, and `OnePoint OpenLongRay`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA9x179CompletelyRegularAndNotCompletelyNormalAndPathCH8A822F := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have hNotCC : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have := LongRay.locallyInjectivelyPathConnectedSpace
  have hNotSigma : ¬SigmaCompactSpace LongRay := fun _ ↦
    LongRay.not_compactSpace LindelofSpace.compactSpace
  have := ContinuumCube.compactSpace
  have := ContinuumCube.t2Space
  have := ContinuumCube.injectivelyPathConnectedSpace
  have := ContinuumCube.locallyInjectivelyPathConnectedSpace
  have := ContinuumCube.not_completelyNormalSpace
  have hNotFC : ¬FirstCountableTopology ContinuumCube := fun _ ↦
    ContinuumCube.not_seqCompactSpace inferInstance
  have : HasClosedPoint ContinuumCube := hasClosedPoint_of_t1Space
  have : T2Space (OnePoint OpenLongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have : HasClosedPoint (OnePoint OpenLongRay) := hasClosedPoint_of_t1Space
  have := LongCircle.pathPreconnectedSpace
  have := LongCircle.locallyConnectedSpace
  have := LongCircle.not_locallyPathConnectedSpace
  refine ⟨ClosedPointWedge (ClosedPointWedge (ClosedPointWedge ℝ LongRay) ContinuumCube)
    (OnePoint OpenLongRay), inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5300

end
end _Consolidated_053

-- Source: TbeOp5301.lean
section _Consolidated_054

/-!
# TBE-OP-5301: a connected, 1st-ctbl, non-Lindelöf, non-metrizable, non-path-connected, T₆, T₁ space

We prove the row using `ClosedPointWedge RadialMetric SplitIntervalPseudoArc.Space`. Both summands
are `T₁`, first countable, perfectly normal, and connected; `RadialMetric` has an uncountable
closed discrete subset (hence is not Lindelöf), while `SplitIntervalPseudoArc.Space` is neither
metrizable nor path connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5301

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5301 holds: `ClosedPointWedge RadialMetric SplitIntervalPseudoArc.Space` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA7x180T1AndPerfectlyNormalAndConnectedAndNotPathConneH16EF2D := by
  have : HasClosedPoint RadialMetric := hasClosedPoint_of_t1Space
  have : HasClosedPoint SplitIntervalPseudoArc.Space := hasClosedPoint_of_t1Space
  have : FirstCountableTopology SplitIntervalPseudoArc.Space :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  have hNotLin : ¬LindelofSpace RadialMetric := fun _ ↦ by
    obtain ⟨s, hsc, hsd, hcard⟩ := RadialMetric.exists_closed_discrete_continuum_le
    have hct : s.Countable := hsc.isLindelof.countable_of_isDiscrete hsd
    exact Cardinal.aleph0_lt_continuum.not_ge (hcard.trans (Cardinal.mk_le_aleph0_iff.2 hct))
  have hNotPC : ¬PathPreconnectedSpace SplitIntervalPseudoArc.Space := fun _ ↦
    not_subsingleton SplitIntervalPseudoArc.Space TotallyPathDisconnectedSpace.subsingleton
  have := SplitIntervalPseudoArc.not_metrizableSpace
  refine ⟨ClosedPointWedge RadialMetric SplitIntervalPseudoArc.Space, inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5301

end
end _Consolidated_054

-- Source: TbeOp5302.lean
section _Consolidated_055

/-!
# TBE-OP-5302: a T₅, path connected, non-first-countable, separable, non-Lindelöf space

We prove the row using `RightOrderOmegaOneTail CountableBouquet`. The `ω₁` right-order tail
extension is always path connected and not Lindelöf, and preserves and reflects complete normality,
first countability, and separability; the countable bouquet of circles is perfectly normal (hence
completely normal), separable, and not first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5302

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5302 holds: `RightOrderOmegaOneTail CountableBouquet` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x183CompletelyNormalAndPathConnectedAndNotFirstCounH1D2856 :=
  ⟨RightOrderOmegaOneTail CountableBouquet, inferInstance,
    inferInstance,
    fun h ↦ CountableBouquet.not_firstCountableTopology (rot_firstCountableTopology_iff.1 h),
    RightOrderOmegaOneTail.not_lindelofSpace, inferInstance,
    rot_separableSpace_iff.2 inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5302

end
end _Consolidated_055

-- Source: TbeOp5303.lean
section _Consolidated_056

/-!
# TBE-OP-5303: a conn, Lindelöf, LC, non-PC, non-sep, non-σ-compact, T₂, non-Urysohn space

We prove the row using `ClosedPointWedge (ClosedPointWedge (ℕ → ℝ) KirchSpace)
CompactUncountableStar`. All three summands are Hausdorff, connected, locally connected, and
Lindelöf; `ℕ → ℝ` is not σ-compact, `KirchSpace` is neither path connected nor Urysohn (`T₂.₅`),
and `CompactUncountableStar` fails CCC (hence is not separable). A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5303

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5303 holds: the wedge of `ℕ → ℝ`, `KirchSpace`, and `CompactUncountableStar` witnesses
the row. -/
theorem proved :
    OtherPropertiesRowMUA8x185T2AndNotUrysohnAndConnectedAndNotPathConnectedAH472BC8 := by
  have : HasClosedPoint (ℕ → ℝ) := hasClosedPoint_of_t1Space
  have hLCReal : LocallyConnectedSpace (ℕ → ℝ) :=
    locallyConnectedSpace_pi_nat_iff.2 ⟨inferInstance, inferInstance⟩
  have hNotSigma : ¬SigmaCompactSpace (ℕ → ℝ) := fun h ↦
    RealLine.not_compactSpace (sigmaCompactSpace_pi_nat_iff.1 h)
  have : HasClosedPoint KirchSpace := hasClosedPoint_of_t1Space
  have := KirchSpace.not_t25Space
  have hNotPC : ¬PathPreconnectedSpace KirchSpace := fun _ ↦ by
    have : TotallyPathDisconnectedSpace KirchSpace := TotallyPathDisconnectedSpace.of_countable
    have : Subsingleton KirchSpace := TotallyPathDisconnectedSpace.subsingleton
    exact KirchSpace.not_t25Space inferInstance
  have := CompactUncountableStar.compactSpace
  have := CompactUncountableStar.t2Space
  have := CompactUncountableStar.injectivelyPathConnectedSpace
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have hNotSep : ¬TopologicalSpace.SeparableSpace CompactUncountableStar := fun _ ↦
    CompactHausdorff.compactUncountableStar_not_ccc countableChainCondition_of_separableSpace
  have : HasClosedPoint CompactUncountableStar := hasClosedPoint_of_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge (ℕ → ℝ) KirchSpace) CompactUncountableStar,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5303

end
end _Consolidated_056

-- Source: TbeOp5305.lean
section _Consolidated_057

/-!
# TBE-OP-5305: a connected, non-CC, non-path-connected, T₆, non-2nd-ctbl, WLC space

We prove the row using `ClosedPointWedge ℝ SplitIntervalPseudoArc.Space`. Both summands are
perfectly normal, connected, and weakly locally compact; `ℝ` is paracompact and non-compact (hence
not countably compact), while `SplitIntervalPseudoArc.Space` is neither path connected nor second
countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5305

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5305 holds: `ClosedPointWedge ℝ SplitIntervalPseudoArc.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x187PerfectlyNormalAndConnectedAndNotPathConnectedAH52540F := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have : HasClosedPoint SplitIntervalPseudoArc.Space := hasClosedPoint_of_t1Space
  have hNotCC : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have hNotPC : ¬PathPreconnectedSpace SplitIntervalPseudoArc.Space := fun _ ↦
    not_subsingleton SplitIntervalPseudoArc.Space TotallyPathDisconnectedSpace.subsingleton
  have hNotSC : ¬SecondCountableTopology SplitIntervalPseudoArc.Space := fun _ ↦
    SplitIntervalPseudoArc.not_metrizableSpace
      (TopologicalSpace.metrizableSpace_of_t3_secondCountable SplitIntervalPseudoArc.Space)
  refine ⟨ClosedPointWedge ℝ SplitIntervalPseudoArc.Space, inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5305

end
end _Consolidated_057

-- Source: TbeOp5306.lean
section _Consolidated_058

/-!
# TBE-OP-5306: a connected, non-CC, normal, non-path-connected, non-T₆, separable, WLC space

We prove the row using `ClosedPointWedge Helly.Space TopologistsSineCurveChain.Space`. Both
summands are normal, connected, separable, and weakly locally compact; `Helly.Space` is not
perfectly normal, while `TopologistsSineCurveChain.Space` is neither path connected nor countably
compact. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5306

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5306 holds: `ClosedPointWedge Helly.Space TopologistsSineCurveChain.Space` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA7x189NormalAndNotPerfectlyNormalAndConnectedAndNotPaHA4D176 := by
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
  have := Spaces.TopologistsSineCurveChain.not_pathPreconnectedSpace
  have hNotCC : ¬CountablyCompactSpace Spaces.TopologistsSineCurveChain.Space := fun _ ↦
    Spaces.TopologistsSineCurveChain.not_compact
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  refine ⟨ClosedPointWedge Helly.Space Spaces.TopologistsSineCurveChain.Space, inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5306

end
end _Consolidated_058

-- Source: TbeOp5307.lean
section _Consolidated_059

/-!
# TBE-OP-5307: a conn, 1st-ctbl, Lindelöf, non-PC, non-sep, non-σ-compact, T₁, non-T₂ space

We prove the row using `ClosedPointWedge (ClosedPointWedge (ℕ → ℝ) ModifiedTelophase)
LexicographicSquare`. All three summands are `T₁`, connected, first countable, and Lindelöf;
`ℕ → ℝ` is not σ-compact, `ModifiedTelophase` is compact and non-semiregular (hence not Hausdorff)
and not path connected, and `LexicographicSquare` fails CCC (hence is not separable). A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5307

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5307 holds: the wedge of `ℕ → ℝ`, `ModifiedTelophase`, and `LexicographicSquare`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x192T1AndNotT2AndConnectedAndNotPathConnectedAndFirH5C03BB := by
  have : HasClosedPoint (ℕ → ℝ) := hasClosedPoint_of_t1Space
  have hNotSigma : ¬SigmaCompactSpace (ℕ → ℝ) := fun h ↦
    RealLine.not_compactSpace (sigmaCompactSpace_pi_nat_iff.1 h)
  have := ModifiedTelophase.compactSpace
  have := ModifiedTelophase.preconnectedSpace
  have := ModifiedTelophase.secondCountableTopology
  have := ModifiedTelophase.t1Space
  have := ModifiedTelophase.not_pathPreconnectedSpace
  have hNotT2 : ¬T2Space ModifiedTelophase := fun _ ↦
    ModifiedTelophase.not_semiregularSpace inferInstance
  have : HasClosedPoint ModifiedTelophase := hasClosedPoint_of_t1Space
  have : HasClosedPoint LexicographicSquare := hasClosedPoint_of_t1Space
  have hNotSep : ¬TopologicalSpace.SeparableSpace LexicographicSquare := fun _ ↦
    LexicographicSquare.not_countableChainCondition countableChainCondition_of_separableSpace
  refine ⟨ClosedPointWedge (ClosedPointWedge (ℕ → ℝ) ModifiedTelophase) LexicographicSquare,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5307

end
end _Consolidated_059

-- Source: TbeOp5308.lean
section _Consolidated_060

/-!
# TBE-OP-5308: no locally connected, zero-dimensional, separable space fails second countability

We disprove the existence of a locally connected, zero-dimensional, separable space that is not
second countable. In a locally connected, zero-dimensional space, every connected component is open
and contained in every open set meeting it, so the connected components form a partition into open
sets that is a basis for the topology. A countable dense subset meets every component, so there are
at most countably many components and the space is second countable. A short argument; not claimed
as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5308

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5308 is false: every locally connected, zero-dimensional, separable space is second
countable. -/
theorem disproved :
    ¬OtherPropertiesRowMUA4x194LocallyConnectedAndZeroDimensionalAndNotSecondCHF2381B := by
  rintro ⟨X, _, hLC, hNotSC, hSep, hZD⟩
  exact hNotSC secondCountableTopology_of_locallyConnected_zeroDimensional_separable

end TopologyByExample.OpenProblems.Solutions.TbeOp5308

end
end _Consolidated_060

-- Source: TbeOp5309.lean
section _Consolidated_061

/-!
# TBE-OP-5309: a first countable, Lindelöf, non-separable, non-Hausdorff, totally disconnected space

We prove the row using `TwoLimitLattice ⊕ AlexandroffDuplicateCantor.Space`. Both summands are
first countable, compact (hence Lindelöf), and totally disconnected (`TwoLimitLattice` is scattered
`T₁`; `AlexandroffDuplicateCantor.Space` is zero-dimensional `T₂`); `TwoLimitLattice` is compact
and non-normal hence not `T₂`, and `AlexandroffDuplicateCantor.Space` fails CCC hence is not
separable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5309

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5309 holds: `TwoLimitLattice ⊕ AlexandroffDuplicateCantor.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x195NotT2AndTotallyDisconnectedAndFirstCountableAndH6EA5B9 := by
  have := TwoLimitLattice.compactSpace
  have := TwoLimitLattice.t1Space
  have := TwoLimitLattice.scatteredSpace
  have : TotallyDisconnectedSpace TwoLimitLattice := ScatteredSpace.totallyDisconnectedSpace
  have hNotT2 : ¬T2Space TwoLimitLattice := fun _ ↦
    TwoLimitLattice.not_normalSpace inferInstance
  have := AlexandroffDuplicateCantor.firstCountableTopology
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  have hNotSep : ¬TopologicalSpace.SeparableSpace AlexandroffDuplicateCantor.Space := fun _ ↦
    AlexandroffDuplicateCantor.not_countableChainCondition countableChainCondition_of_separableSpace
  refine ⟨TwoLimitLattice ⊕ AlexandroffDuplicateCantor.Space, inferInstance, ?_⟩
  sweep30SumTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5309

end
end _Consolidated_061

-- Source: TbeOp5313.lean
section _Consolidated_062

/-!
# TBE-OP-5313: a T₀, non-T₁, compact, conn, non-PC, non-LC, non-sep, non-seq-compact space

We prove the row using `ClosedPointWedge (ClosedPointWedge PseudoArcConstruction.Space
ContinuumCube) (ClosedPointWedge CompactUncountableStar Prop)`. All four summands are `T₀`,
compact, and connected; `PseudoArcConstruction.Space` is neither locally connected nor path
connected, `ContinuumCube` is not sequentially compact, `CompactUncountableStar` fails CCC (hence
is not separable), and the Sierpiński space `Prop` is not `T₁`. A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5313

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5313 holds: the wedge of `PseudoArcConstruction.Space`, `ContinuumCube`,
`CompactUncountableStar`, and `Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x199T0AndNotT1AndConnectedAndNotPathConnectedAndNotH9CDE57 := by
  have : HasClosedPoint PseudoArcConstruction.Space := hasClosedPoint_of_t1Space
  have := PseudoArcConstruction.not_locallyConnectedSpace
  have hNotPC : ¬PathPreconnectedSpace PseudoArcConstruction.Space := fun _ ↦ by
    have := PseudoArcConstruction.totallyPathDisconnectedSpace
    exact not_subsingleton PseudoArcConstruction.Space TotallyPathDisconnectedSpace.subsingleton
  have := ContinuumCube.compactSpace
  have := ContinuumCube.t2Space
  have := ContinuumCube.injectivelyPathConnectedSpace
  have := ContinuumCube.not_seqCompactSpace
  have : HasClosedPoint ContinuumCube := hasClosedPoint_of_t1Space
  have := CompactUncountableStar.compactSpace
  have := CompactUncountableStar.t2Space
  have := CompactUncountableStar.injectivelyPathConnectedSpace
  have hNotSep : ¬TopologicalSpace.SeparableSpace CompactUncountableStar := fun _ ↦
    CompactHausdorff.compactUncountableStar_not_ccc countableChainCondition_of_separableSpace
  have : HasClosedPoint CompactUncountableStar := hasClosedPoint_of_t1Space
  have := Sierpinski.pathPreconnectedSpace
  have := Sierpinski.not_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge PseudoArcConstruction.Space ContinuumCube)
    (ClosedPointWedge CompactUncountableStar Prop), inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5313

end
end _Consolidated_062

-- Source: TbeOp5316.lean
section _Consolidated_063

/-!
# TBE-OP-5316: a connected, CC, non-Lindelöf, LC, non-LPC, normal, separable, WLC space

We prove the row using `RightOrderOmegaOneTail BernsteinPlane.carrier`. The `ω₁` right-order tail
extension is always ultraconnected (hence connected and normal), countably compact, weakly locally
compact, and not Lindelöf, and preserves and reflects local connectedness, local path connectedness,
and separability; the Bernstein connected set is separable, locally connected, and not locally path
connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5316

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5316 holds: `RightOrderOmegaOneTail BernsteinPlane.carrier` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x202NormalAndConnectedAndLocallyConnectedAndNotLocaHE61756 := by
  have := BernsteinPlane.locallyConnectedSpace
  have hNotLPC : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  refine ⟨RightOrderOmegaOneTail BernsteinPlane.carrier, inferInstance,
    inferInstance, inferInstance, RightOrderOmegaOneTail.not_lindelofSpace,
    RightOrderOmegaOneTail.locallyConnectedSpace_iff.2 inferInstance,
    fun h ↦ hNotLPC (RightOrderOmegaOneTail.locallyPathConnectedSpace_iff.1 h),
    inferInstance, rot_separableSpace_iff.2 inferInstance, rot_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5316

end
end _Consolidated_063

-- Source: TbeOp5318.lean
section _Consolidated_064

/-!
# TBE-OP-5318: a conn, non-1st-ctbl, Lindelöf, LC, non-PC, non-regular, separable, Urysohn space

We prove the row using `ClosedPointWedge (ClosedPointWedge ContinuumCube DeletedRadius)
BernsteinPlane.carrier`. All three summands are Urysohn (`T₂.₅`), connected, locally connected,
separable, and Lindelöf; `ContinuumCube` is not first countable, `DeletedRadius` is not
semiregular (hence not regular), and `BernsteinPlane.carrier` is nontrivial and totally path
disconnected (hence not path connected). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5318

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5318 holds: the wedge of `ContinuumCube`, `DeletedRadius`, and
`BernsteinPlane.carrier` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x204UrysohnAndNotRegularAndConnectedAndNotPathConneHDFFA3E := by
  have := ContinuumCube.compactSpace
  have := ContinuumCube.t2Space
  have := ContinuumCube.injectivelyPathConnectedSpace
  have := ContinuumCube.locallyInjectivelyPathConnectedSpace
  have := ContinuumCube.separableSpace
  have hNotFC : ¬FirstCountableTopology ContinuumCube := fun _ ↦
    ContinuumCube.not_seqCompactSpace inferInstance
  have : HasClosedPoint ContinuumCube := hasClosedPoint_of_t1Space
  have := DeletedRadius.submetrizableSpace
  have : FunctionallyHausdorffSpace DeletedRadius :=
    SubmetrizableSpace.functionallyHausdorffSpace
  have := DeletedRadius.pathPreconnectedSpace
  have := DeletedRadius.locallyInjectivelyPathConnectedSpace
  have := DeletedRadius.separableSpace
  have := DeletedRadius.hereditarilyLindelofSpace
  have hNotReg : ¬RegularSpace DeletedRadius := fun _ ↦
    DeletedRadius.not_semiregularSpace inferInstance
  have : HasClosedPoint DeletedRadius := hasClosedPoint_of_t1Space
  have := BernsteinPlane.locallyConnectedSpace
  have hNotPC : ¬PathPreconnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have : Subsingleton BernsteinPlane.carrier := TotallyPathDisconnectedSpace.subsingleton
    exact BernsteinPlane.not_sigmaCompactSpace inferInstance
  have : HasClosedPoint BernsteinPlane.carrier := hasClosedPoint_of_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge ContinuumCube DeletedRadius) BernsteinPlane.carrier,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5318

end
end _Consolidated_064

-- Source: TbeOp5319.lean
section _Consolidated_065

/-!
# TBE-OP-5319: a separable, countably compact normal $T_1$ space with a nontrivial component

We prove that there is a $T_1$, normal, separable, countably compact space that is disconnected but
not totally disconnected, and neither Lindelöf nor sequentially compact. The witness is the sum `C ⊕
F` of the continuum cube `C = [0, 1]^[0, 1]` (`ContinuumCube`) and the Franklin–Rajagopalan space
`F` (`FranklinRajagopalan`). The cube is compact, Hausdorff, separable, connected with more than one
point and not sequentially compact; the Franklin–Rajagopalan space is Hausdorff, normal, separable
and sequentially compact but not compact, so, being countably compact, not Lindelöf. Each property
passes to the sum or back to a summand, and a sum of two nonempty spaces is not connected. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5319

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- The continuum cube `[0, 1]^[0, 1]` has two distinct points. -/
private theorem continuumCube_nontrivial : Nontrivial ContinuumCube :=
  ⟨⟨fun _ ↦ 0, fun _ ↦ 1, fun h ↦ by simpa using congrFun h 0⟩⟩

/-- The continuum cube is not totally disconnected: it is connected with two points. -/
private theorem continuumCube_not_totallyDisconnected : ¬TotallyDisconnectedSpace ContinuumCube :=
  fun _ ↦ not_subsingleton_iff_nontrivial.2 continuumCube_nontrivial
    subsingleton_of_preconnected_totallyDisconnected

/-- TBE-OP-5319 holds: the sum of the continuum cube and the Franklin–Rajagopalan space is $T_1$,
normal, separable and countably compact, disconnected but not totally disconnected, and neither
Lindelöf nor sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA8x205T1AndNormalAndNotConnectedAndNotTotallyDisconneH993ED7 := by
  refine ⟨ContinuumCube ⊕ FranklinRajagopalan, inferInstance, not_preconnectedSpace_sum,
    countablyCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ ?_, normalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    TopologicalSpace.separableSpace_sum_iff.2 ⟨ContinuumCube.separableSpace, inferInstance⟩,
    fun h ↦ ContinuumCube.not_seqCompactSpace (seqCompactSpace_sum_iff.1 h).1, inferInstance,
    fun h ↦ continuumCube_not_totallyDisconnected (totallyDisconnectedSpace_sum_iff.1 h).1⟩
  have := (lindelofSpace_sum_iff.1 h).2
  exact FranklinRajagopalan.not_compactSpace LindelofSpace.compactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5319

end
end _Consolidated_065

-- Source: TbeOp5325.lean
section _Consolidated_066

/-!
# TBE-OP-5325: a non-compact, conn, 1st-ctbl, Lindelöf, non-LC, non-PC, non-sep, T₁, non-T₂ space

We prove the row using `ClosedPointWedge (ClosedPointWedge ℝ ModifiedTelophase)
LexicographicSquare`. All three summands are `T₁`, connected, first countable, and Lindelöf;
`ℝ` is not compact, `ModifiedTelophase` is not Hausdorff, not locally connected, and not path
connected, and `LexicographicSquare` fails CCC (hence is not separable). A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5325

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5325 holds: the wedge of `ℝ`, `ModifiedTelophase`, and `LexicographicSquare` witnesses
the row. -/
theorem proved :
    OtherPropertiesRowMUA9x211T1AndNotT2AndConnectedAndNotPathConnectedAndNotH25F65B := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have := RealLine.not_compactSpace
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

end TopologyByExample.OpenProblems.Solutions.TbeOp5325

end
end _Consolidated_066
