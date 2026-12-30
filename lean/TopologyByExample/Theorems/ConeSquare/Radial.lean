/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Flags
public import TopologyByExample.Theorems.ConeSquare.ConeMap
public import TopologyByExample.Slices.FiniteT0.BundlePart03

/-!
# Radial coordinates on a cubical order cone

The cubical cone uses the largest coordinate as radius. The realization
of the order complex instead has total mass one. Dividing by these two
positive quantities gives the two changes of coordinates on the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open McCord

namespace OrderCone

variable {α : Type*} [PartialOrder α] [Fintype α]

/-- The cubical radius is the largest coordinate. -/
def radius (p : OrderCone α) : I := Finset.univ.sup p.val

/-- The cubical radius is continuous. -/
theorem continuous_radius : Continuous (radius (α := α)) :=
  Continuous.finset_sup_apply (f := fun i (p : OrderCone α) ↦ p.val i)
    fun i _ ↦ (continuous_apply i).comp continuous_subtypeVal

/-- The zero set of the radius consists of the apex. -/
theorem radius_zero (p : OrderCone α) : radius p = 0 ↔ p = flags.origin univ := by
  constructor
  · intro h
    refine Subtype.ext (funext fun i ↦ le_antisymm ?_ bot_le)
    exact (Finset.le_sup (f := p.val) (Finset.mem_univ i)).trans_eq h
  · rintro rfl
    exact le_antisymm (Finset.sup_le fun _ _ ↦ le_rfl) bot_le

variable [Nonempty α]

/-- The largest barycentric weight. -/
def peak (k : Realization α) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty k.weight

private theorem continuous_peak : Continuous (peak (α := α)) :=
  Continuous.finset_sup'_apply (f := fun i (k : Realization α) ↦ k.weight i)
    Finset.univ_nonempty fun i _ ↦ Realization.continuous_weight i

/-- Each weight is bounded by the peak. -/
theorem weight_le (k : Realization α) (i : α) : k.weight i ≤ peak k :=
  Finset.le_sup' _ (Finset.mem_univ i)

/-- Total mass one forces a positive peak. -/
theorem peak_pos (k : Realization α) : 0 < peak k := by
  obtain ⟨i, hi⟩ := k.exists_pos_weight
  exact hi.trans_le (weight_le k i)

/-- From the barycentric section to the cubical section, by rescaling
to make the largest coordinate one. -/
def face (k : Realization α) (i : α) : I :=
  ⟨k.weight i / peak k, unitInterval.div_mem (k.weight_nonneg i) (peak_pos k).le (weight_le k i)⟩

/-- Scaling a face vector by the chosen radius gives a point of the cone. -/
def ray (z : I × Realization α) : OrderCone α := by
  have hp (i : α) (h : z.1 * face z.2 i ≠ 0) : 0 < z.2.weight i := by
    refine lt_of_le_of_ne (z.2.weight_nonneg i) fun he ↦ h ?_
    have hz : face z.2 i = 0 := Subtype.ext (by
      change z.2.weight i / peak z.2 = 0
      rw [← he, zero_div])
    rw [hz, mul_zero]
  exact ⟨fun i ↦ z.1 * face z.2 i, fun _ _ ↦ mem_univ _,
    fun i j hi hj ↦ z.2.weight_comparable (hp i hi) (hp j hj)⟩

/-- The radial parametrisation is continuous even at height zero. -/
theorem continuous_ray : Continuous (ray (α := α)) := by
  have hf (i : α) : Continuous (fun k : Realization α ↦ face k i) :=
    ((Realization.continuous_weight i).div continuous_peak
      (fun k ↦ (peak_pos k).ne')).subtype_mk _
  refine (continuous_pi fun i ↦ ?_).subtype_mk _
  exact (continuous_fst.subtypeVal.mul ((hf i).comp continuous_snd).subtypeVal).subtype_mk _

/-- Radial coordinates recover the interval parameter. -/
theorem radius_ray (z : I × Realization α) : radius (ray z) = z.1 := by
  obtain ⟨i, hi, he⟩ := Finset.exists_mem_eq_sup' Finset.univ_nonempty z.2.weight
  have hu : face z.2 i = 1 :=
    Subtype.ext (show z.2.weight i / peak z.2 = 1 by
      rw [show z.2.weight i = peak z.2 from he.symm, div_self (peak_pos _).ne'])
  refine le_antisymm (Finset.sup_le fun _ _ ↦ unitInterval.mul_le_left)
    (le_trans ?_ (Finset.le_sup (f := (ray z).val) hi))
  change z.1 ≤ z.1 * face z.2 i
  rw [hu, mul_one]

private theorem ray_coeff (z : I × Realization α) (i : α) :
    ((ray z).val i : ℝ) = ((z.1 : ℝ) / peak z.2) * z.2.weight i := by
  change (z.1 : ℝ) * (z.2.weight i / peak z.2) = _
  rw [← mul_div_assoc, div_mul_eq_mul_div]

/-- A point away from the apex determines its level and direction. -/
theorem ray_unique (z w : I × Realization α)
    (he : ray z = ray w) (hz : z.1 ≠ 0) : z = w := by
  have hs (u : I × Realization α) : ∑ i, ((ray u).val i : ℝ) = (u.1 : ℝ) / peak u.2 := by
    simp only [ray_coeff, ← Finset.mul_sum, Realization.sum_weight, mul_one]
  have hc : (z.1 : ℝ) / peak z.2 = (w.1 : ℝ) / peak w.2 := by rw [← hs, he, hs]
  have hn : (z.1 : ℝ) / peak z.2 ≠ 0 :=
    div_ne_zero (unitInterval.coe_ne_zero.mpr hz) (peak_pos _).ne'
  refine Prod.ext ((radius_ray z).symm.trans ((congrArg radius he).trans (radius_ray w)))
    (Subtype.ext (funext fun i ↦ ?_))
  exact mul_left_cancel₀ hn (show (z.1 : ℝ) / peak z.2 * z.2.weight i =
    (z.1 : ℝ) / peak z.2 * w.2.weight i by rw [← ray_coeff, he, ray_coeff, hc])

/-- Every nonzero vector gives a direction by dividing by the sum. -/
theorem ray_onto : Surjective (ray (α := α)) := by
  intro p
  obtain ⟨j, hj, hr⟩ := Finset.univ.exists_mem_eq_sup Finset.univ_nonempty p.val
  change radius p = p.val j at hr
  by_cases hp : radius p = 0
  · let k := Realization.vertex (Classical.choice (inferInstance : Nonempty α))
    exact ⟨(0, k), ((radius_zero _).mp (radius_ray _)).trans ((radius_zero _).mp hp).symm⟩
  let m := ∑ i, (p.val i : ℝ)
  have hm : 0 < m := by
    have ht : (0 : ℝ) < p.val j := lt_of_le_of_ne (p.val j).property.1
      (fun he ↦ hp (hr.trans (Subtype.ext he.symm)))
    exact ht.trans_le (Finset.single_le_sum (fun i _ ↦ (p.val i).property.1) hj)
  have hv (i : α) (hi : 0 < (p.val i : ℝ) / m) : p.val i ≠ 0 := by
    rintro he
    rw [he, Icc.coe_zero, zero_div] at hi
    exact lt_irrefl _ hi
  let k : Realization α :=
    ⟨fun i ↦ (p.val i : ℝ) / m, fun i ↦ div_nonneg (p.val i).property.1 hm.le,
      by rw [← Finset.sum_div]; exact div_self hm.ne',
      fun {a b} ha hb ↦ p.property.2 a b (hv a ha) (hv b hb)⟩
  have hk (i : α) : k.weight i = (p.val i : ℝ) / m := rfl
  have he : peak k = (radius p : ℝ) / m := by
    refine le_antisymm (Finset.sup'_le _ _ (fun i hi ↦ ?_)) ?_
    · exact div_le_div_of_nonneg_right (Finset.le_sup (f := p.val) hi) hm.le
    · rw [hr, ← hk]
      exact weight_le _ _
  have hc : (radius p : ℝ) / peak k = m := by
    rw [div_eq_iff (peak_pos _).ne', he, mul_div_cancel₀ _ hm.ne']
  refine ⟨(radius p, k), Subtype.ext (funext fun i ↦ Subtype.ext ?_)⟩
  rw [ray_coeff]
  change (radius p : ℝ) / peak k * k.weight i = _
  rw [hc, hk, mul_div_cancel₀ _ hm.ne']

/-- The cubical model is the topological cone on the order complex. -/
def presentation (α : Type*) [PartialOrder α] [Fintype α] [Nonempty α] :
    ConeMap (Realization α) (flags.origin (univ : Set α)) where
  point := ray
  continuous := continuous_ray
  onto := ray_onto
  apex z := by rw [← radius_zero, radius_ray]
  unique := ray_unique

end OrderCone

end TopologyByExample.ConeSquare
