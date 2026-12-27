/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Base
public import TopologyByExample.Theorems.MaltsevCompact.Fill
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# The compactified representation line

The two closed disks of a compactified complex representation line are
identified by reflection in the unit circle. Both charts are equivariant
for the same scalar action and agree precisely on the equator.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped OnePoint ComplexConjugate
open Metric

variable {G : Type} [Group G]

/-- Complex representation sphere of a character. -/
abbrev sphere (χ : G →* Circle) : Base G where
  carrier := OnePoint ℂ
  act g := OnePoint.map (fun z ↦ (χ g : ℂ) * z)
  cont g := OnePoint.continuous_map (continuous_const.mul continuous_id)
    (by rw [coclosedCompact_eq_cocompact]; exact tendsto_cocompact_mul_left₀ (χ g).coe_ne_zero)
  unit z := by
    induction z using OnePoint.rec
    · rfl
    · simp
  mul g h z := by
    induction z using OnePoint.rec
    · rfl
    · simp [mul_assoc]

/-- Unit disk acted on via a character. -/
abbrev disk (χ : G →* Circle) : Base G where
  carrier := Disk
  act g z := rim (χ g) * z
  cont _ := continuous_const.mul continuous_id
  unit z := by simp
  mul g h z := by simp [mul_assoc]

/-- Unit circle acted on via a character. -/
abbrev equator (χ : G →* Circle) : Base G where
  carrier := Circle
  act g z := χ g * z
  cont _ := continuous_const.mul continuous_id
  unit z := by simp
  mul g h z := by simp [mul_assoc]

/-- The reciprocal with values in the compactified plane. -/
def recip (z : ℂ) : OnePoint ℂ := if z = 0 then ∞ else (z⁻¹ : ℂ)

@[simp]
theorem recip_zero : recip 0 = ∞ := ite_eq_left rfl

theorem recip_ne {z : ℂ} (h : z ≠ 0) : recip z = (z⁻¹ : ℂ) := ite_eq_right h

theorem continuous_recip : Continuous recip := by
  apply continuous_iff_continuousAt.mpr
  intro z
  by_cases h : z = 0
  · subst z
    rw [continuousAt_iff_punctured_nhds, recip_zero]
    have ht : Tendsto ((↑) : ℂ → OnePoint ℂ) (Bornology.cobounded ℂ) (𝓝 ∞) := by
      rw [Metric.cobounded_eq_cocompact, ← coclosedCompact_eq_cocompact]
      exact OnePoint.tendsto_coe_infty
    apply (ht.comp (tendsto_inv₀_nhdsNE_zero (α := ℂ))).congr'
    filter_upwards [self_mem_nhdsWithin] with w hw
    exact (recip_ne hw).symm
  · have hc : ContinuousAt (fun v : ℂ ↦ ((v⁻¹ : ℂ) : OnePoint ℂ)) z :=
      OnePoint.continuous_coe.continuousAt.comp (continuousAt_inv₀ h)
    apply hc.congr
    filter_upwards [isOpen_ne.mem_nhds h] with w hw
    exact (recip_ne hw).symm

/-- The chart around zero. -/
def inside (z : Disk) : OnePoint ℂ := (z : ℂ)

/-- The chart around infinity. -/
def outside (z : Disk) : OnePoint ℂ := recip (conj (z : ℂ))

theorem continuous_inside : Continuous inside :=
  OnePoint.continuous_coe.comp continuous_subtypeVal

theorem continuous_outside : Continuous outside :=
  continuous_recip.comp (Complex.continuous_conj.comp continuous_subtypeVal)

theorem inside_inj : Injective inside :=
  OnePoint.coe_injective.comp Subtype.val_injective

theorem outside_inj : Injective outside := by
  intro z w e
  have hr : Injective recip := by
    intro x y h
    by_cases hx : x = 0
    · subst x
      by_contra hy
      rw [recip_zero, recip_ne (Ne.symm hy)] at h
      exact OnePoint.infty_ne_coe _ h
    · by_cases hy : y = 0
      · subst y
        rw [recip_zero, recip_ne hx] at h
        exact (OnePoint.coe_ne_infty _ h).elim
      · rw [recip_ne hx, recip_ne hy] at h
        exact inv_injective (OnePoint.coe_injective h)
  exact Subtype.ext ((starRingEnd ℂ).injective (hr e))

theorem agree_rim (a : Circle) : inside (rim a) = outside (rim a) := by
  unfold inside outside
  rw [coe_rim, ← Circle.coe_inv_eq_conj, recip_ne (a⁻¹).coe_ne_zero,
    Circle.coe_inv, inv_inv]

theorem eq_chart {z w : Disk} (h : inside z = outside w) :
    ∃ a : Circle, z = rim a ∧ w = rim a := by
  have hw : (w : ℂ) ≠ 0 := by
    intro he
    unfold outside at h
    rw [he, map_zero, recip_zero] at h
    exact OnePoint.coe_ne_infty _ h
  have hn : 1 ≤ ‖(w : ℂ)‖ := by
    have he : (z : ℂ) = (conj (w : ℂ))⁻¹ := OnePoint.coe_injective
      (h.trans (recip_ne (by simpa using hw)))
    have hz := mem_closedBall_zero_iff.mp z.property
    rw [he, norm_inv, Complex.norm_conj] at hz
    exact (inv_le_one₀ (norm_pos_iff.mpr hw)).mp hz
  obtain ⟨a, rfl⟩ := (mem_range_rim w).mpr
    (le_antisymm (mem_closedBall_zero_iff.mp w.property) hn)
  exact ⟨a, inside_inj (h.trans (agree_rim a).symm), rfl⟩

theorem charts_cover (s : OnePoint ℂ) : (∃ z, inside z = s) ∨ ∃ z, outside z = s := by
  induction s using OnePoint.rec with
  | infty => exact Or.inr ⟨⟨0, mem_closedBall_zero_iff.mpr (by simp)⟩,
      (congrArg recip (map_zero conj)).trans recip_zero⟩
  | coe x =>
    by_cases hx : ‖x‖ ≤ 1
    · exact Or.inl ⟨⟨x, mem_closedBall_zero_iff.mpr hx⟩, rfl⟩
    have hp : 0 < ‖x‖ := zero_lt_one.trans (lt_of_not_ge hx)
    have hn : ‖conj x⁻¹‖ ≤ 1 := by
      rw [Complex.norm_conj, norm_inv]
      exact (inv_le_one₀ hp).mpr (le_of_not_ge hx)
    refine Or.inr ⟨⟨_, mem_closedBall_zero_iff.mpr hn⟩, ?_⟩
    change recip (conj (conj x⁻¹)) = (x : OnePoint ℂ)
    rw [starRingEnd_self_apply, recip_ne (inv_ne_zero (norm_pos_iff.mp hp)), inv_inv]

/-- Inclusion into the first chart. -/
def innerChart (χ : G →* Circle) : Base.Map (disk χ) (sphere χ) :=
  ⟨inside, continuous_inside, fun _ _ ↦ rfl⟩

/-- Inclusion into the second chart. -/
def outerChart (χ : G →* Circle) : Base.Map (disk χ) (sphere χ) where
  toFun := outside
  cont := continuous_outside
  equiv g z := by
    change recip (conj ((χ g : ℂ) * (z : ℂ))) = OnePoint.map _ (recip (conj (z : ℂ)))
    rw [map_mul, ← Circle.coe_inv_eq_conj]
    by_cases h : conj (z : ℂ) = 0
    · rw [h, mul_zero, recip_zero, OnePoint.map_infty]
    · rw [recip_ne (mul_ne_zero ((χ g)⁻¹).coe_ne_zero h), recip_ne h, OnePoint.map_some,
        mul_inv, Circle.coe_inv, inv_inv]

/-- Boundary inclusion of the disk. -/
def boundary (χ : G →* Circle) : Base.Map (equator χ) (disk χ) :=
  ⟨rim, continuous_rim, fun _ _ ↦ map_mul _ _ _⟩

end TopologyByExample.MaltsevCompact.K
