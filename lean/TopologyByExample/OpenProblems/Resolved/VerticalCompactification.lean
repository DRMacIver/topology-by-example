/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.FrontierMined.Questions
import Mathlib.Tactic.FunProp
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Metrizable.Urysohn
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SparseTwin007
import all TopologyByExample.Theorems.SigmaCompactPathlessRudin

/-!
# Compactifying a locally path connected witness

TBE-OP-5252 is equivalent to TBE-OP-5013. Taking the one-point compactification of
the original Hausdorff witness could destroy local path connectedness at infinity.
Instead we first multiply by the half-open interval (0, 1]. Vertical paths now go
to infinity as their heights tend to zero. Enlarging a compact set by all points
above it gives another compact set, so these paths also work in arbitrarily small
neighbourhoods of infinity.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open scoped OnePoint unitInterval

namespace TopologyByExample.OpenProblems.Resolved
namespace VerticalCompactification

private abbrev J := ↥(Ioi (0 : I))

variable {X : Type}

private noncomputable def column (x : X) (t : I) : OnePoint (X × J) :=
  if h : 0 < t then OnePoint.some (x, (⟨t, h⟩ : J)) else ∞

private theorem column_pos (x : X) (t : J) :
    column x t.val = OnePoint.some (x, t) := by
  have h : 0 < t.val := t.property
  simp [column, h]

variable [TopologicalSpace X]

private theorem continuous_column [T2Space X] (x : X) : Continuous (column x) := by
  let f : J → OnePoint (X × J) := fun u ↦ OnePoint.some (x, u)
  have he (D : Set (OnePoint (X × J))) (hd : ∞ ∉ D) :
      column x ⁻¹' D = Subtype.val '' (f ⁻¹' D) := by
    ext t
    constructor
    · intro ht
      change column x t ∈ D at ht
      by_cases hp : 0 < t
      · refine ⟨⟨t, hp⟩, ?_, rfl⟩
        change OnePoint.some (x, (⟨t, hp⟩ : J)) ∈ D
        rw [← column_pos]
        exact ht
      · exact (hd (by simpa [column, hp] using ht)).elim
    · rintro ⟨s, hs, rfl⟩
      change column x s.val ∈ D
      rw [column_pos]
      exact hs
  refine continuous_def.mpr fun U hu ↦ ?_
  by_cases h : ∞ ∈ U
  · have hc := ((OnePoint.isOpen_iff_of_mem h).mp hu).2
    have hcl : IsClosedEmbedding (Prod.mk x : J → X × J) := by
      refine ⟨isEmbedding_prodMkRight x, ?_⟩
      have hr : range (Prod.mk x : J → X × J) = Prod.fst ⁻¹' {x} := by
        ext ⟨a, b⟩
        simp [eq_comm]
      rw [hr]
      exact isClosed_singleton.preimage continuous_fst
    rw [← isClosed_compl_iff, ← preimage_compl, he Uᶜ (not_not.mpr h)]
    have hk : IsCompact (f ⁻¹' Uᶜ) := hcl.isCompact_preimage hc
    exact (hk.image continuous_subtypeVal).isClosed
  · rw [he U h]
    have hf : Continuous f :=
      OnePoint.continuous_coe.comp (continuous_const.prodMk continuous_id)
    exact isOpen_Ioi.isOpenMap_subtypeVal _ (hu.preimage hf)

private theorem locallyPathConnected [T2Space X] [LocallyPathConnectedSpace X] :
    LocallyPathConnectedSpace (OnePoint (X × J)) := by
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : LocallyPathConnectedSpace J := isOpen_Ioi.locallyPathConnectedSpace
  refine locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr fun x U hu hx ↦ ?_
  induction x using OnePoint.rec with
  | coe v =>
    rw [OnePoint.nhds_coe_eq, Filter.mem_map]
    have hv : v ∈ OnePoint.some ⁻¹' U := hx
    refine Filter.mem_of_superset
      (pathComponentIn_mem_nhds ((hu.preimage OnePoint.continuous_coe).mem_nhds hv)) ?_
    intro y hy
    exact (JoinedIn.map hy OnePoint.continuous_coe.continuousOn).mono
      (image_preimage_subset _ _)
  | infty =>
    let K : Set (X × J) := (OnePoint.some ⁻¹' U)ᶜ
    have hk : IsCompact K := ((OnePoint.isOpen_iff_of_mem hx).mp hu).2
    let lift : (X × J) × I → X × J := fun a ↦
      (a.1.1, ⟨max a.1.2.val a.2, lt_of_lt_of_le a.1.2.property (le_max_left _ _)⟩)
    have hl : Continuous lift := by
      unfold lift
      fun_prop
    let D := lift '' (K ×ˢ univ)
    have hd : IsCompact D := (hk.prod isCompact_univ).image hl
    have hclosed := OnePoint.isClosed_image_coe.mpr ⟨hd.isClosed, hd⟩
    refine Filter.mem_of_superset
      (hclosed.isOpen_compl.mem_nhds OnePoint.infty_notMem_image_coe) ?_
    intro y hy
    induction y using OnePoint.rec with
    | infty => exact mem_pathComponentIn_self hx
    | coe v =>
      let p : Path (∞ : OnePoint (X × J)) (OnePoint.some v) :=
        { toFun := fun s ↦ column v.1 (s * v.2.val)
          continuous_toFun := (continuous_column _).comp (continuous_id.mul continuous_const)
          source' := by simp [column]
          target' := by simp only [one_mul, column_pos] }
      refine ⟨p, fun s ↦ ?_⟩
      change column v.1 (s * v.2.val) ∈ U
      by_cases h : 0 < s * v.2.val
      · let u : J := ⟨s * v.2.val, h⟩
        change column v.1 u.val ∈ U
        rw [column_pos]
        by_contra hbad
        apply hy
        refine ⟨v, ⟨((v.1, u), v.2.val), ⟨hbad, trivial⟩, ?_⟩, rfl⟩
        exact Prod.ext rfl (Subtype.ext (max_eq_right unitInterval.mul_le_right))
      · simpa [column, h] using hx

end VerticalCompactification

open FrontierMined VerticalCompactification

/-- The Lindelöf, weakly locally compact profile and its compact T₁ counterpart have
equivalent existence assertions in ZFC. -/
public theorem tbeOp5252_iff_tbeOp5013 :
    OtherPropertiesRowMUA5x124PerfectlyNormalAndLocallyPathConnectedAndNotSecH0310F6 ↔
      ConnectednessSeparationCoveringRowMUA5x005T1AndPerfectlyNormalAndLocallyPH1D43BF := by
  constructor
  · rintro ⟨Y, t, hl, hp, hn, hb, hw⟩
    let X := SeparationQuotient Y
    have : LindelofSpace X := KolmogorovQuotient.lindelofSpace_iff.mpr hl
    have : LocallyPathConnectedSpace X := KolmogorovQuotient.locallyPathConnectedSpace_iff.mpr hp
    have : PerfectlyNormalSpace X := KolmogorovQuotient.perfectlyNormalSpace_iff.mpr hn
    have : WeaklyLocallyCompactSpace X :=
      KolmogorovQuotient.weaklyLocallyCompactSpace_iff.mpr hw
    have : T1Space X := t1Space_of_t0Space_of_perfectlyNormalSpace
    have : SigmaCompactSpace X :=
      sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace
    have : LocallyCompactSpace J := isOpen_Ioi.locallyCompactSpace
    have : PerfectlyNormalSpace (X × J) :=
      Morita.perfectlyNormalSpace_prod_of_metrizable X J
    refine ⟨OnePoint (X × J), inferInstance, inferInstance, ?_, locallyPathConnected,
      perfectlyNormal_onePoint_of_sigmaCompact, inferInstance⟩
    intro hc
    let := metrizableSpaceMetric (OnePoint (X × J))
    apply hb
    apply KolmogorovQuotient.secondCountableTopology_iff.mp
    exact (OnePoint.isOpenEmbedding_coe.isEmbedding.comp
      (isEmbedding_prodMkLeft (⟨1, zero_lt_one⟩ : J))).secondCountableTopology
  · rintro ⟨X, t, hc, hm, hp, hn, h1⟩
    refine ⟨X, t, inferInstance, hp, hn, ?_, inferInstance⟩
    intro hs
    have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
    exact hm isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Resolved
