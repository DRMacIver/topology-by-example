/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Examples
public import TopologyByExample.Theorems.AlphaOverlap.Middle
public import TopologyByExample.Theorems.AlphaOverlap.Profile
import all TopologyByExample.Theorems.AlphaInjection
import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# The spectrum of the first failure of cofinite selection

An α₁.₅ point that fails compact-incidence selection has a unique
first failing rank, necessarily a positive countable power of ω.
Under 𝔭 = 𝔠 each such power occurs in a countable Hausdorff almost
discrete space with strongly Fréchet countable power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Cardinal
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

open CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X] {x : X} {κ ξ : Ordinal.{0}}

/-- The ZFC restriction on first failures at α₁.₅ points. -/
theorem FirstFailure.exponent (h : FirstFailure κ x) (hx : Selects .half x) :
    ∃ ξ : Ordinal.{0}, 0 < ξ ∧ ξ < ω₁ ∧ ω ^ ξ = κ := by
  obtain ⟨ξ, rfl⟩ := h.power
  have hh := h.omega_le hx
  refine ⟨ξ, ?_, (Ordinal.right_le_opow ξ Ordinal.one_lt_omega0).trans_lt h.countable, rfl⟩
  apply pos_iff_ne_zero.mpr
  intro he
  rw [he, Ordinal.opow_zero] at hh
  exact Ordinal.one_lt_omega0.not_ge hh

/-- Remove the first factor of ω in a positive power above ω.
The remaining factor is an infinite additively principal ordinal. -/
private theorem factor (hξ : 1 < ξ) (hc : ξ < ω₁) :
    ∃ δ : Scale, ω ^ ξ = ω * δ.bound := by
  have hp : 0 < ξ - 1 := pos_iff_ne_zero.mpr (Ordinal.sub_ne_zero_iff_lt.mpr hξ)
  have hl : ω ^ (ξ - 1) < ω₁ := Ordinal.isPrincipal_opow_omega 1
    Ordinal.omega0_lt_omega_one ((Ordinal.sub_le_self _ _).trans_lt hc)
  refine ⟨⟨_, Ordinal.left_le_opow ω hp, hl, Ordinal.isPrincipal_add_omega0_opow _⟩, ?_⟩
  change ω ^ ξ = ω * ω ^ (ξ - 1)
  rw [← Ordinal.opow_one_add, Ordinal.add_sub_cancel_of_le hξ.le]

/-- Every positive countable power of ω can be the first failing
rank in the first gap. The lower ranks work at every point. -/
theorem realize_power (h : pseudoIntersectionNumber = 𝔠) (hξ : 0 < ξ) (hc : ξ < ω₁) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Witness Y ∧
      (∀ y : Y, ∀ α < ω ^ ξ, HalfFor y (Ranked α)) ∧
      ∃ y : Y, FirstFailure (ω ^ ξ) y := by
  rcases (Order.one_le_iff_pos.mpr hξ).eq_or_lt with he | hl
  · subst ξ
    rw [Ordinal.opow_one]
    obtain ⟨Y, t, hw, y, hn⟩ := lower_separation h
    have hp (z : Y) : Selects .half z := hw.half.out z
    refine ⟨Y, t, hw, fun z _ h ↦ finite_success (hp z) h,
      y, fun _ h ↦ finite_success (hp y) h, fun hh ↦ ?_⟩
    exact hn (· + 1) Nat.succ_pos (tendsto_add_atTop_nat 1) (halfFor_omega.mp hh _)
  obtain ⟨δ, he⟩ := factor hl hc
  rw [he]
  obtain ⟨Y, t, hw, hp, y, hn⟩ := realize_scale h δ
  have hs (z : Y) (α : Ordinal.{0}) (hα : α < ω * δ.bound) : HalfFor z (Ranked α) :=
    (hp z).mono fun _ hr ↦ short_iff.mpr ⟨α, hα, hr⟩
  exact ⟨Y, t, hw, hs, y, hs y, hn⟩

/-- Exact classification of the ordinals realized as first failures
in countable first-gap spaces with strongly Fréchet countable power. -/
theorem spectrum (h : pseudoIntersectionNumber = 𝔠) (κ : Ordinal.{0}) :
    (∃ (Y : Type) (_ : TopologicalSpace Y), Witness Y ∧ ∃ y : Y, FirstFailure κ y) ↔
      ∃ ξ : Ordinal.{0}, 0 < ξ ∧ ξ < ω₁ ∧ ω ^ ξ = κ := by
  constructor
  · rintro ⟨Y, t, hw, y, hy⟩
    exact hy.exponent (hw.half.out y)
  rintro ⟨ξ, hξ, hc, rfl⟩
  obtain ⟨Y, t, hw, -, y, hy⟩ := realize_power h hξ hc
  exact ⟨Y, t, hw, y, hy⟩

/-- Every two distinct countable powers of ω give different
selection conditions, even inside the first gap. -/
theorem distinct_powers (h : pseudoIntersectionNumber = 𝔠) {η : Ordinal.{0}}
    (hl : η < ξ) (hc : ξ < ω₁) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Witness Y ∧
      (∀ y : Y, HalfFor y (Ranked (ω ^ η))) ∧ ∃ y : Y, ¬ HalfFor y (Ranked (ω ^ ξ)) := by
  obtain ⟨Y, t, hw, hp, y, hy⟩ := realize_power h (zero_le.trans_lt hl) hc
  exact ⟨Y, t, hw, fun z ↦ hp z _ ((Ordinal.opow_lt_opow_iff_right
    Ordinal.one_lt_omega0).mpr hl), y, hy.2⟩

end TopologyByExample.Alpha.Overlap
