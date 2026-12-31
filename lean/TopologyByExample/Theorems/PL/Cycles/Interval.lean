/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Cone
public import Mathlib.Topology.Path
public import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# An arc as a cone on its endpoints

The midpoint of an interval is the apex of a conical parametrization with its two
endpoints as the base. Transporting this parametrization along a simple path gives
the corresponding statement for an arc.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.PL

open scoped unitInterval

private def ray (p : I × I) : I :=
  ⟨(1 - p.1.val) / 2 + p.1.val * p.2.val, by
    have hp := p.1.property
    have hq := p.2.property
    refine ⟨add_nonneg (div_nonneg (sub_nonneg.mpr hp.2) zero_le_two)
      (mul_nonneg hp.1 hq.1), ?_⟩
    linarith only [hp.2, mul_le_of_le_one_right hp.1 hq.2]⟩

private theorem continuous_ray : Continuous ray := by
  have ht := continuous_subtypeVal.comp (continuous_fst (X := I) (Y := I))
  have hu := continuous_subtypeVal.comp (continuous_snd (X := I) (Y := I))
  exact Continuous.subtype_mk (((continuous_const.sub ht).div_const _).add (ht.mul hu)) _

private theorem ray_at_zero (t : I) : (ray (t, 0)).val = (1 - t.val) / 2 := by
  change (1 - t.val) / 2 + t.val * 0 = _
  rw [mul_zero, add_zero]

private theorem ray_at_one (t : I) : (ray (t, 1)).val = (1 + t.val) / 2 := by
  change (1 - t.val) / 2 + t.val * 1 = _
  ring

private theorem ray_inj {t u x y : I} (hx : x ∈ ({0, 1} : Set I))
    (hy : y ∈ ({0, 1} : Set I)) (ht : t ≠ 0)
    (he : ray (t, x) = ray (u, y)) : t = u ∧ x = y := by
  have he' := congrArg Subtype.val he
  have htp : 0 < t.val := lt_of_le_of_ne t.property.1 (unitInterval.coe_ne_zero.mpr ht).symm
  rw [mem_insert_iff, mem_singleton_iff] at hx hy
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
  · rw [ray_at_zero, ray_at_zero] at he'
    exact ⟨Subtype.ext (by linarith only [he']), rfl⟩
  · rw [ray_at_zero, ray_at_one] at he'
    linarith only [htp, u.property.1, he']
  · rw [ray_at_one, ray_at_zero] at he'
    linarith only [htp, u.property.1, he']
  · rw [ray_at_one, ray_at_one] at he'
    exact ⟨Subtype.ext (by linarith only [he']), rfl⟩

/-- The interval is a cone on its endpoints. -/
theorem isCone_unitInterval : IsCone ({0, 1} : Set I) := by
  refine ⟨ray (0, 0), fun p ↦ ray (p.1, p.2.val),
    continuous_ray.comp (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)),
    ?_, ?_, ?_, ?_, ?_⟩
  · intro x
    refine Subtype.ext ?_
    change (1 - (0 : ℝ)) / 2 + 0 * x.val.val = (1 - 0) / 2 + 0 * 0
    rw [zero_mul, zero_mul]
  · intro x
    refine Subtype.ext ?_
    change (1 - (1 : ℝ)) / 2 + 1 * x.val.val = _
    rw [sub_self, zero_div, zero_add, one_mul]
  · intro t x ht he
    exact ht (ray_inj x.property (mem_insert 0 _) ht he).1
  · intro t u x y ht _ he
    obtain ⟨htu, hxy⟩ := ray_inj x.property y.property ht he
    exact ⟨htu, Subtype.ext hxy⟩
  · intro z
    right
    rcases le_or_gt z.val (1 / 2) with h | h
    · let t : I := ⟨1 - 2 * z.val, by linarith only [h], by linarith only [z.property.1]⟩
      refine ⟨t, ⟨0, mem_insert _ _⟩, Subtype.ext ?_⟩
      change (ray (t, 0)).val = _
      rw [ray_at_zero]
      change (1 - (1 - 2 * z.val)) / 2 = _
      ring
    · let t : I := ⟨2 * z.val - 1, by linarith only [h], by linarith only [z.property.2]⟩
      refine ⟨t, ⟨1, mem_insert_of_mem _ (mem_singleton 1)⟩, Subtype.ext ?_⟩
      change (ray (t, 1)).val = _
      rw [ray_at_one]
      change (1 + (2 * z.val - 1)) / 2 = _
      ring

/-- A bijective path in a Hausdorff space exhibits it as the cone on the two
endpoints of the path. -/
theorem isCone_of_bijective_path {X : Type*} [TopologicalSpace X] [T2Space X]
    {x y : X} (p : Path x y) (hp : Function.Bijective p) : IsCone ({x, y} : Set X) := by
  let e : I ≃ₜ X := Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ hp) p.continuous
  refine isCone_unitInterval.congr e fun t ↦ ?_
  change p t ∈ ({x, y} : Set X) ↔ _
  rw [mem_insert_iff, mem_singleton_iff, mem_insert_iff, mem_singleton_iff]
  exact or_congr
    ⟨fun h ↦ hp.1 (h.trans p.source.symm), by rintro rfl; exact p.source⟩
    ⟨fun h ↦ hp.1 (h.trans p.target.symm), by rintro rfl; exact p.target⟩

end TopologyByExample.PL
