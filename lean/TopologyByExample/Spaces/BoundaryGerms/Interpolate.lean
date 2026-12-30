/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Square
import Mathlib.Tactic.Linarith

/-!
# Simple paths above the lower edge

Between distinct points of the square a vertical segment or
a graph over the first coordinate avoids the lower edge except
possibly at the endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open scoped unitInterval

theorem mix_injective {x y : I} (h : x ≠ y) : Injective (Icc.convexComb x y) := by
  intro s t he
  have hs := congrArg (fun a : I ↦ a.val) he
  change (1 - s.val) * x.val + s.val * y.val =
    (1 - t.val) * x.val + t.val * y.val at hs
  have hz : (s.val - t.val) * (x.val - y.val) = 0 := by linarith
  exact Subtype.ext (sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_right
    (fun e ↦ h (Subtype.ext (sub_eq_zero.mp e)))))

private theorem mix_positive {x y t : I} (h : x ≠ y) (h₀ : t ≠ 0) (h₁ : t ≠ 1) :
    0 < (Icc.convexComb x y t).val := by
  have ha : 0 < t.val := lt_of_le_of_ne t.property.1 (unitInterval.coe_ne_zero.mpr h₀).symm
  have hb : 0 < 1 - t.val :=
    sub_pos.mpr (lt_of_le_of_ne t.property.2 (unitInterval.coe_ne_one.mpr h₁))
  change 0 < (1 - t.val) * x.val + t.val * y.val
  by_cases hx : x = 0
  · subst x
    exact add_pos_of_nonneg_of_pos (mul_nonneg hb.le le_rfl)
      (mul_pos ha (lt_of_le_of_ne y.property.1 (unitInterval.coe_ne_zero.mpr h.symm).symm))
  exact add_pos_of_pos_of_nonneg
    (mul_pos hb (lt_of_le_of_ne x.property.1 (unitInterval.coe_ne_zero.mpr hx).symm))
    (mul_nonneg ha.le y.property.1)

/-- The height `t(1 - t)`, which vanishes only at the two endpoints. -/
def arch (t : I) : I := t * σ t

theorem continuous_arch : Continuous arch := by unfold arch; fun_prop

theorem arch_positive {t : I} (h₀ : t ≠ 0) (h₁ : t ≠ 1) : 0 < (arch t).val :=
  mul_pos (lt_of_le_of_ne t.property.1 (unitInterval.coe_ne_zero.mpr h₀).symm)
    (sub_pos.mpr (lt_of_le_of_ne t.property.2 (unitInterval.coe_ne_one.mpr h₁)))

theorem simple_path (x y : Base) (h : x ≠ y) :
    ∃ p : I → Base, Continuous p ∧ Injective p ∧ p 0 = x ∧ p 1 = y ∧
      ∀ t, t ≠ 0 → t ≠ 1 → 0 < (p t).2.val := by
  by_cases h₁ : x.1 = y.1
  · have h₂ : x.2 ≠ y.2 := fun e ↦ h (Prod.ext h₁ e)
    refine ⟨fun t ↦ (x.1, Icc.convexComb x.2 y.2 t), by fun_prop,
      fun _ _ e ↦ mix_injective h₂ (congrArg Prod.snd e), ?_, ?_, fun _ ↦ mix_positive h₂⟩
    · simp
    simp [h₁]
  refine ⟨fun t ↦ (Icc.convexComb x.1 y.1 t, max (Icc.convexComb x.2 y.2 t) (arch t)),
    (Icc.continuous_convexComb _ _).prodMk
      ((Icc.continuous_convexComb _ _).max continuous_arch),
    fun _ _ e ↦ mix_injective h₁ (congrArg Prod.fst e), ?_, ?_, ?_⟩
  · simp [arch]
  · simp [arch]
  exact fun t h₀ h₁ ↦ lt_of_lt_of_le (arch_positive h₀ h₁)
    (le_max_right (Icc.convexComb x.2 y.2 t).val _)

end TopologyByExample.BoundaryGerms
