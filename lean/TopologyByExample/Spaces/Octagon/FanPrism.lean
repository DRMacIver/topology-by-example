/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.FanBands
public import TopologyByExample.Spaces.Octagon.FanAngles

/-!
# The sectors around a core

A spoke contributes three sectors, one per annular band. Compensate
for winding in the middle band by moving the angular coordinate of the
lift backwards. This makes the limiting angle constant on a transverse
disk, and matches the next spoke on the last seam.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Page

open Bridge Triangle Thirds Spine

variable (b : Bool) (i : Fin 3) (K : Set Turn)

/-- Sectors transverse to the core, using a chosen arc of lift parameters. -/
def sector (l : Root b i × Fin 3) (r s : I) (y : K) : Page b :=
  prism b i l.2 (rise l.2 r s) (drift l.2 r s) (y.val - shift b i l.1 (pace l.2 s))

theorem sector_cont (l : Root b i × Fin 3) :
    Continuous fun a : I × I × K ↦ sector b i K l a.1 a.2.1 a.2.2 := by
  rcases l with ⟨j, k⟩
  refine (prism_cont b i k).comp (f := fun a : I × I × K ↦
    (rise k a.1 a.2.1, drift k a.1 a.2.1, a.2.2.val - shift b i j (pace k a.2.1))) ?_
  rcases bands_cases k with rfl | rfl | rfl
  · change Continuous fun a : I × I × K ↦
      (radius a.1 * a.2.1, radius a.1 * σ a.2.1, a.2.2.val - shift b i j 0)
    fun_prop
  · change Continuous fun a : I × I × K ↦
      (radius a.1, a.2.1, a.2.2.val - shift b i j a.2.1)
    unfold shift
    fun_prop
  change Continuous fun a : I × I × K ↦
    (radius a.1 * σ a.2.1, radius a.1 * a.2.1, a.2.2.val - shift b i j 1)
  fun_prop

theorem along_shift (j : Root b i) (k : Fin 3) (r s : I) (y : Turn) :
    along b i k (drift k r s) (y - shift b i j (pace k s)) = wind (mult b i) y := by
  rcases bands_cases k with rfl | rfl | rfl
  · change wind (mult b i) (y - shift b i j 0) = _
    rw [wind_sub, wind_shift, Path.source, sub_zero]
  · change wind (mult b i) (y - shift b i j s) + turnPath (twist i) s = _
    rw [wind_sub, wind_shift, sub_add_cancel]
  change wind (mult b i) (y - shift b i j 1) = _
  rw [wind_sub, wind_shift, Path.target, sub_zero]

theorem sector_angle (l : Root b i × Fin 3) (r s : I) (y : K) :
    coreAngle b (projection b (sector b i K l r s y)) = ⟨i, wind (mult b i) y.val⟩ := by
  rw [sector, along_prism b i _ _ _ _ (distance_lt _ _ _), along_shift]

theorem sector_radius (l : Root b i × Fin 3) (r s : I) (y : K) :
    (σ (height (sector b i K l r s y))).val +
      (σ (height (projection b (sector b i K l r s y)))).val = (radius r).val := by
  rw [sector, height_prism, distance_prism, radial_sum]

theorem sector_zero (l : Root b i × Fin 3) (s : I) (y : K) :
    sector b i K l 0 s y = axis b i (wind (mult b i) y.val) := by
  rcases l with ⟨j, k⟩
  rcases bands_cases k with rfl | rfl | rfl
  · change prism b i 0 (leg 0 s) (leg 0 (σ s)) (y.val - shift b i j 0) = _
    rw [zero_leg, zero_leg, prism_base, projection_low, unitInterval.symm_zero, spoke_one,
      wind_sub, wind_shift, Path.source, sub_zero]
    rfl
  · change prism b i 1 (radius 0) s (y.val - shift b i j s) = _
    rw [radius_zero, prism_base, projection_mid, wind_sub, wind_shift, sub_add_cancel]
    rfl
  change prism b i 2 (leg 0 (σ s)) (leg 0 s) (y.val - shift b i j 1) = _
  rw [zero_leg, zero_leg, prism_base, projection_high, unitInterval.symm_zero, spoke_one,
    wind_sub, wind_shift, Path.target, sub_zero]
  rfl

theorem sector_seam (l : Root b i × Fin 3) (r : I) (y : K) :
    sector b i K l r 1 y = sector b i K ((cycle b i).next l) r 0 y := by
  rcases l with ⟨j, k⟩
  rcases bands_cases k with rfl | rfl | rfl
  · change prism b i 0 (leg r 1) (leg r (σ 1)) (y.val - shift b i j 0) =
      prism b i 1 (radius r) 0 (y.val - shift b i j 0)
    rw [unitInterval.symm_one, leg_one, leg_zero, prism, prism, band_low,
      unitInterval.symm_zero, band_mid, central_zero]
  · change prism b i 1 (radius r) 1 (y.val - shift b i j 1) =
      prism b i 2 (leg r (σ 0)) (leg r 0) (y.val - shift b i j 1)
    rw [unitInterval.symm_zero, leg_one, leg_zero, prism, prism, band_high,
      unitInterval.symm_zero, band_mid, central_one]
  change prism b i 2 (leg r (σ 1)) (leg r 1) (y.val - shift b i j 1) =
    prism b i 0 (leg r 0) (leg r (σ 0)) (y.val - shift b i (advance b i j) 0)
  rw [unitInterval.symm_zero, unitInterval.symm_one, leg_zero, leg_one, shift_advance,
    prism_base, prism_base b i 0, projection_high, projection_low]

end TopologyByExample.CWOctagon.Page
