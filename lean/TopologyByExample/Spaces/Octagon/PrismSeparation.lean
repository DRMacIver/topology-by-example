/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Prism

/-!
# Distinguishing the annular prisms

The upper edge of the lower band belongs to the middle band and the
upper edge of the middle band belongs to the upper band. With this
convention the annular coordinate determines both the band and the
position in it. Away from the spine the height and angle can also be read
directly from an interior point of a prism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Page

open Bridge Thirds Spine

/-- The unique band containing a point, with seams assigned upwards. -/
def bandLabel (t : I) : Fin 3 := if 3 * t.val < 1 then 0 else if 3 * t.val < 2 then 1 else 2

theorem bandLabel_band {k : Fin 3} {u : I} (hu : u < 1) (hl : k = 0 → 0 < u) :
    bandLabel (band k u) = k := by
  have hv : u.val < 1 := hu
  rcases bands_cases k with rfl | rfl | rfl
  · have h : 0 < u.val := hl rfl
    rw [bandLabel, band_low, lower_val, unitInterval.coe_symm_eq, ite_eq_left (by linarith)]
  · rw [bandLabel, band_mid, central_val, ite_eq_right (by linarith [u.property.1]),
      ite_eq_left (by linarith)]
  rw [bandLabel, band_high, upper_val, unitInterval.coe_symm_eq,
    ite_eq_right (by linarith [u.property.1]), ite_eq_right (by linarith [u.property.1])]

theorem band_injective (k : Fin 3) : Injective (band k) := by
  intro u v h
  have he := congrArg Subtype.val h
  rcases bands_cases k with rfl | rfl | rfl
  · rw [band_low, band_low, lower_val, lower_val, unitInterval.coe_symm_eq,
      unitInterval.coe_symm_eq] at he
    exact Subtype.ext (by linarith)
  · rw [band_mid, band_mid, central_val, central_val] at he
    exact Subtype.ext (by linarith)
  rw [band_high, band_high, upper_val, upper_val, unitInterval.coe_symm_eq,
    unitInterval.coe_symm_eq] at he
  exact Subtype.ext (by linarith)

theorem band_inside (k : Fin 3) {u : I} (hu : u < 1) : band k u ∈ Ioo (0 : I) 1 := by
  have hv : u.val < 1 := hu
  change 0 < (band k u).val ∧ (band k u).val < 1
  rcases bands_cases k with rfl | rfl | rfl
  · rw [band_low, lower_val, unitInterval.coe_symm_eq]
    constructor <;> linarith [u.property.1]
  · rw [band_mid, central_val]
    constructor <;> linarith [u.property.1]
  rw [band_high, upper_val, unitInterval.coe_symm_eq]
  constructor <;> linarith [u.property.1]

variable {b : Bool} {i : Fin 3}

theorem prism_interior {k l : Fin 3} {h u v : I} {x y : Turn}
    (hh : 0 < h) (hh' : h < 1) (hu : u < 1) (hv : v < 1)
    (hl : k = 0 → 0 < u) (hm : l = 0 → 0 < v)
    (he : prism b i k h u x = prism b i l h v y) : k = l ∧ u = v ∧ x = y := by
  have hn : σ h ≠ 0 := fun e ↦ hh'.ne (unitInterval.symm_eq_zero.mp e)
  have hn' : σ h ≠ 1 := fun e ↦ hh.ne' (unitInterval.symm_eq_one.mp e)
  have h₀ : line attach attach (band k u) ⟨i, x⟩ = line attach attach (band l v) ⟨i, y⟩ :=
    line_injective (f := .id Surface) (g := attaching b) hn hn' he
  have h₁ : band k u = band l v := by simpa only [height_line] using congrArg height h₀
  have h₂ := band_inside k hu
  rw [← h₁] at h₀
  have h₃ := line_injective h₂.1.ne' h₂.2.ne h₀
  have hkl : k = l := by rw [← bandLabel_band hu hl, h₁, bandLabel_band hv hm]
  subst l
  exact ⟨rfl, band_injective _ h₁, congrArg (fun a : Cuffs ↦ a.2) h₃⟩

theorem prism_spoke {u : I} {x y : Turn} (hu : 0 < u) (hu' : u < 1)
    (he : prism b i 0 0 u x = prism b i 0 0 u y) : x = y := by
  have h := congrArg (projection b) he
  rw [projection_low, projection_low, spoke_apply, spoke_apply] at h
  have hn : σ u ≠ 0 := fun e ↦ hu'.ne (unitInterval.symm_eq_zero.mp e)
  have hn' : σ u ≠ 1 := fun e ↦ hu.ne' (unitInterval.symm_eq_one.mp e)
  exact congrArg (fun a : Cuffs ↦ a.2) (line_injective hn hn' h)

end TopologyByExample.CWOctagon.Page
