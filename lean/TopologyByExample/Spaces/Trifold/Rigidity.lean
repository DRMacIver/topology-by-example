/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Labels
public import TopologyByExample.Theorems.TriangleGroups.Rigidity

/-!
# Distinguishing both orientations in the repeated factors

The rotation product detects a single inversion. A second word of
order ten detects simultaneous inversion of the generator images.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Trifold

open Signature Letters

theorem aligned (f : second.D →* second.D) (hf : Aligned f)
    (hk : ∀ x, μ x = 1 → μ (f x) = 1) : f = MonoidHom.id _ := by
  let x := second.rot 0
  let y := second.rot 1
  have hw := hk ((x⁻¹ * y⁻¹ * y⁻¹ * x * y) ^ 10) (by
    simp only [x, y, μ, map_pow, map_mul, map_inv, Realizes.left, Realizes.right]
    apply Equiv.ext
    decide +kernel)
  have hm := hk ((x * y) ^ 13) (by
    simp only [x, y, μ, map_pow, map_mul, Realizes.left, Realizes.right]
    apply Equiv.ext
    decide +kernel)
  rcases hf.1 with h | h <;> rcases hf.2 with k | k
  · exact second.hom_ext h k
  · simp only [x, y, μ, map_pow, map_mul, map_inv, h, k, Realizes.left, Realizes.right] at hm
    exact (by decide +kernel : ((A * B⁻¹) ^ 13) 0 ≠ 0)
      (Equiv.congr_fun hm 0) |>.elim
  · simp only [x, y, μ, map_pow, map_mul, map_inv, h, k, Realizes.left, Realizes.right] at hm
    exact (by decide +kernel : ((A⁻¹ * B) ^ 13) 0 ≠ 0)
      (Equiv.congr_fun hm 0) |>.elim
  · simp only [x, y, μ, map_pow, map_mul, map_inv, h, k, Realizes.left, Realizes.right,
      inv_inv] at hw
    exact (by decide +kernel : ((A * B * B * A⁻¹ * B⁻¹) ^ 10) 3 ≠ 3)
      (Equiv.congr_fun hw 3) |>.elim

end TopologyByExample.TriangleGroups.Trifold
