/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Completing an open ray to a path

A real ray parametrised continuously, with a limit at both ends,
gives a path between the two limits. Neither uniqueness of the
limits nor global injectivity is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

/-- Compactify the positive half-line by the substitution t/(1-t). -/
theorem joined_ray {X : Type*} [TopologicalSpace X] {x y : X} {f : ℝ → X}
    (hf : Continuous f) (hx : Tendsto f (𝓝[>] 0) (𝓝 x)) (hy : Tendsto f atTop (𝓝 y)) :
    JoinedIn (insert x (insert y (f '' Ioi 0))) x y := by
  let r (t : ℝ) := t * (1 - t)⁻¹
  have hr {t : ℝ} (h : t < 1) : ContinuousAt r t :=
    continuousAt_id.mul ((continuousAt_const.sub continuousAt_id).inv₀
      (sub_ne_zero.mpr h.ne'))
  have pos {t : ℝ} (h : t ∈ Ioo (0 : ℝ) 1) : 0 < r t :=
    mul_pos h.1 (inv_pos.mpr (sub_pos.mpr h.2))
  have l : Tendsto r (𝓝[>] 0) (𝓝[>] 0) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · simpa only [ContinuousWithinAt, show r 0 = 0 by simp [r]] using
        (hr zero_lt_one).continuousWithinAt (s := Ioi 0)
    exact mem_of_superset (Ioo_mem_nhdsGT zero_lt_one) (fun _ h ↦ pos h)
  have u : Tendsto r (𝓝[<] 1) atTop := by
    have t : Tendsto (fun t : ℝ ↦ t) (𝓝[<] 1) (𝓝 1) := tendsto_id.mono_left nhdsWithin_le_nhds
    have h : Tendsto (fun t : ℝ ↦ 1 - t) (𝓝[<] 1) (𝓝[>] 0) := by
      apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
      · simpa only [sub_self] using
          (tendsto_const_nhds (x := (1 : ℝ))).sub t
      exact mem_of_superset self_mem_nhdsWithin fun _ ht ↦ sub_pos.mpr ht
    exact t.pos_mul_atTop zero_lt_one h.inv_tendsto_nhdsGT_zero
  let p (t : ℝ) := if t ≤ 0 then x else if 1 ≤ t then y else f (r t)
  have p₀ : p 0 = x := ite_eq_left le_rfl
  have p₁ : p 1 = y := by simp [p]
  have pe : EqOn p (f ∘ r) (Ioo 0 1) := by
    intro t ht
    simp only [p, ite_eq_right ht.1.not_ge, ite_eq_right ht.2.not_ge, comp_apply]
  refine JoinedIn.ofLine ?_ p₀ p₁ ?_
  · intro t ht
    rcases ht.1.eq_or_lt with rfl | hlo
    · refine ContinuousWithinAt.mono ?_ Icc_subset_Ici_self
      rw [← insert_Ioi, continuousWithinAt_insert_self, ContinuousWithinAt, p₀]
      exact (hx.comp l).congr' (pe.eventuallyEq_of_mem (Ioo_mem_nhdsGT zero_lt_one)).symm
    rcases ht.2.eq_or_lt with ht' | hhi
    · subst t
      refine ContinuousWithinAt.mono ?_ Icc_subset_Iic_self
      rw [← insert_Iio, continuousWithinAt_insert_self, ContinuousWithinAt, p₁]
      exact (hy.comp u).congr' (pe.eventuallyEq_of_mem (Ioo_mem_nhdsLT zero_lt_one)).symm
    exact ((hf.continuousAt.comp (hr hhi)).congr (pe.eventuallyEq_of_mem
      (Ioo_mem_nhds hlo hhi)).symm).continuousWithinAt
  rintro _ ⟨t, ht, rfl⟩
  rcases ht.1.eq_or_lt with rfl | hlo
  · exact .inl p₀
  rcases ht.2.eq_or_lt with ht' | hhi
  · exact .inr (.inl (ht' ▸ p₁))
  exact .inr (.inr ⟨r t, pos ⟨hlo, hhi⟩, (pe ⟨hlo, hhi⟩).symm⟩)

end TopologyByExample.LineBridges
