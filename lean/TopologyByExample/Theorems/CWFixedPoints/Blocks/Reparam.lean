/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.Gaps
public import TopologyByExample.Theorems.CWFixedPoints.Graph.Reach

/-!
# Reparametrizing an edge segment

The affine parametrization of a gap transports accessible intervals.
Only agreement on the open edge is needed for the new parametrization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

namespace Grid.Gap

variable {D : Grid} (J : D.Gap)

/-- Affine rescaling of the unit interval to the gap. -/
def coord : ℝ ≃ₜ ℝ where
  toFun t := J.l + (J.r - J.l) * t
  invFun x := (x - J.l) / (J.r - J.l)
  left_inv t := by
    dsimp
    rw [add_sub_cancel_left, mul_div_cancel_left₀ _ (sub_pos.mpr J.lt).ne']
  right_inv x := by
    dsimp
    rw [mul_div_cancel₀ _ (sub_pos.mpr J.lt).ne', add_sub_cancel]
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

theorem zero : J.coord 0 = J.l := by simp [coord]

theorem one : J.coord 1 = J.r := by simp [coord]

theorem mono : StrictMono J.coord := fun _ _ h ↦
  add_lt_add_right (mul_lt_mul_of_pos_left h (sub_pos.mpr J.lt)) _

theorem mem_region {t : ℝ} : J.coord t ∈ J.region ↔ t ∈ Ioo (0 : ℝ) 1 := by
  change J.l < J.coord t ∧ J.coord t < J.r ↔ _
  rw [← J.zero, ← J.one, J.mono.lt_iff_lt, J.mono.lt_iff_lt]
  rfl

theorem mem_I {t : ℝ} (ht : t ∈ I) : J.coord t ∈ I :=
  ⟨J.nonneg.trans (J.zero.symm.trans_le (J.mono.monotone ht.1)),
    ((J.mono.monotone ht.2).trans_eq J.one).trans J.le⟩

theorem image : J.coord '' Ioo (0 : ℝ) 1 = J.region := by
  ext t
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact J.mem_region.mpr hx
  intro ht
  exact ⟨J.coord.symm t, J.mem_region.mp (by simpa using ht), J.coord.apply_symm_apply _⟩

end Grid.Gap

theorem reach_reparam {X S : Type} [TopologicalSpace X] [TopologicalSpace S]
    {e f : C(ℝ, X)} {w : C(S, X)} (p : ℝ ≃ₜ ℝ)
    (he : ∀ t ∈ Ioo (0 : ℝ) 1, f t = e (p t))
    {x : ℝ} (hx : x ∈ Ioo (0 : ℝ) 1) (hr : p x ∈ reach e w) :
    x ∈ reach f w := by
  refine ⟨hx, mem_interior_iff_mem_nhds.mpr ?_⟩
  filter_upwards [isOpen_Ioo.mem_nhds hx,
    ((open_reach _ _).preimage p.continuous).mem_nhds hr] with t ht ht'
  intro U hu
  have hs : p.symm ⁻¹' (U ∩ Ioo (0 : ℝ) 1) ∈ 𝓝 (p t) :=
    p.symm.continuous.continuousAt.preimage_mem_nhds (by
      rw [p.symm_apply_apply]
      exact inter_mem hu (isOpen_Ioo.mem_nhds ht))
  obtain ⟨b, s, hb, hm, hw⟩ := runs_of_mem ht' hs
  refine ⟨⟨fun u ↦ p.symm (b u), by fun_prop⟩, s, p.symm.injective.ne hb,
    fun u ↦ (hm u).1, ?_⟩
  intro u
  change w (s u) = f (p.symm (b u))
  rw [he _ (hm u).2, p.apply_symm_apply, hw]

end TopologyByExample.FixedPointIndex
