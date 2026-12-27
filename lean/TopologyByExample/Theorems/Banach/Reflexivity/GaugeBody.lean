/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.Gauge
public import Mathlib.Analysis.Normed.Operator.ContinuousLinearMap
public import Mathlib.Analysis.Normed.Group.Basic

/-!
# Equivalent norms from gauges

A bounded balanced convex neighborhood of zero defines a norm on a
copy of the original space. The canonical identification is a continuous
linear equivalence. A linear map preserving two such neighborhoods is
contractive between the corresponding renormings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.Banach

/-- A bounded balanced convex neighborhood of zero in a real normed space. -/
structure GaugeBody (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] where
  /-- The underlying neighborhood. -/
  carrier : Set E
  /-- The set is balanced. -/
  balanced : Balanced ℝ carrier
  /-- The set is convex. -/
  convex : Convex ℝ carrier
  /-- The origin belongs to its interior. -/
  mem_nhds : carrier ∈ 𝓝 0
  /-- The set is norm bounded. -/
  bounded : Bornology.IsBounded carrier

namespace GaugeBody

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] (D : GaugeBody E)

theorem absorbent : Absorbent ℝ D.carrier := absorbent_nhds_zero D.mem_nhds

theorem vonNBounded : Bornology.IsVonNBounded ℝ D.carrier :=
  NormedSpace.isVonNBounded_of_isBounded ℝ D.bounded

/-- The same vector space with the gauge norm. -/
def Space (_ : GaugeBody E) := E

instance : AddCommGroup D.Space := inferInstanceAs (AddCommGroup E)
instance : Module ℝ D.Space := inferInstanceAs (Module ℝ E)

instance : NormedAddCommGroup D.Space :=
  AddGroupNorm.toNormedAddCommGroup
    { toFun := gauge D.carrier
      map_zero' := gauge_zero
      neg' := gauge_neg (fun _ hx ↦ D.balanced.neg_mem_iff.mpr hx)
      add_le' := gauge_add_le D.convex D.absorbent
      eq_zero_of_map_eq_zero' := fun _ h ↦ (gauge_eq_zero D.absorbent D.vonNBounded).mp h }

instance : NormedSpace ℝ D.Space where
  norm_smul_le a x := (gauge_smul D.balanced a x).le

/-- Algebraic identification with the renormed copy. -/
def identify : E ≃ₗ[ℝ] D.Space := LinearEquiv.refl ℝ E

/-- The gauge norm induces the original topology. -/
def equiv : E ≃L[ℝ] D.Space where
  toLinearEquiv := D.identify
  continuous_toFun := by
    apply continuous_of_continuousAt_zero D.identify
    rw [ContinuousAt, map_zero, tendsto_zero_iff_norm_tendsto_zero]
    exact tendsto_gauge_nhds_zero D.mem_nhds
  continuous_invFun := by
    apply continuous_of_continuousAt_zero D.identify.symm
    rw [ContinuousAt, map_zero, ← comap_gauge_nhds_zero D.vonNBounded D.mem_nhds,
      tendsto_comap_iff]
    exact tendsto_zero_iff_norm_tendsto_zero.mp
      (show Tendsto id (𝓝 (0 : D.Space)) (𝓝 0) from tendsto_id)

theorem norm_equiv (x : E) : ‖D.equiv x‖ = gauge D.carrier x := rfl

theorem norm_equiv_le_one_iff (x : E) :
    ‖D.equiv x‖ ≤ 1 ↔ x ∈ closure D.carrier := by
  rw [norm_equiv]
  exact gauge_le_one_iff_mem_closure D.convex D.mem_nhds

/-- A linear map preserving the gauge bodies contracts the corresponding norms. -/
theorem norm_map_le {D : GaugeBody E} {D' : GaugeBody F} {L : E →ₗ[ℝ] F}
    (h : MapsTo L D.carrier D'.carrier) (x : E) : ‖D'.equiv (L x)‖ ≤ ‖D.equiv x‖ := by
  rw [norm_equiv, norm_equiv]
  apply le_of_forall_gt
  intro a ha
  obtain ⟨r, hr, hra, y, hy, rfl⟩ := exists_lt_of_gauge_lt D.absorbent ha
  exact (gauge_le_of_mem hr.le ⟨L y, h hy, (map_smul L r y).symm⟩).trans_lt hra

end GaugeBody

end TopologyByExample.Banach
