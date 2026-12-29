/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Differences
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Module.Pi

/-!
# Cubical summation by parts

With the pairing of edges and complementary squares, the transpose
of curl is the curl with backward steps. The transpose of divergence
is the backward gradient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Steps

variable {α : Type*} [Fintype α]

/-- Pairing of scalar arrays. -/
def scalar (v w : α → Bit) : Bit := ∑ x, v x * w x

/-- Pairing of arrays on edges and complementary faces. -/
def pair (f g : VectorBits α) : Bit := ∑ i, scalar (f i) (g i)

theorem scalar_comm (v w : α → Bit) : scalar v w = scalar w v := by
  simp only [scalar, mul_comm]

theorem scalar_add (v w z : α → Bit) :
    scalar v (w + z) = scalar v w + scalar v z := by
  simp only [scalar, Pi.add_apply, mul_add, Finset.sum_add_distrib]

theorem scalar_add' (v w z : α → Bit) :
    scalar (v + w) z = scalar v z + scalar w z := by
  simp only [scalar, Pi.add_apply, add_mul, Finset.sum_add_distrib]

variable (s : Steps α)

theorem scalar_diff (i : Axis) (v w : α → Bit) :
    scalar v (s.diff i w) = scalar (diff s⁻¹ i v) w := by
  simp only [scalar, diff, mul_add, add_mul, Finset.sum_add_distrib]
  congr 1
  exact Fintype.sum_equiv (s i) _ _ fun x ↦ by
    change _ = v ((s i).symm (s i x)) * _
    rw [Equiv.symm_apply_apply]

theorem pair_divergence (v : α → Bit) (g : VectorBits α) :
    scalar v (s.divergence g) = pair (grad s⁻¹ v) g := by
  have h (i : Axis) : scalar (grad s⁻¹ v i) (g i) = scalar v (s.diff i (g i)) :=
    (s.scalar_diff i _ _).symm
  simp only [pair, h]
  simp only [scalar, divergence, Finset.mul_sum]
  rw [Finset.sum_comm]

theorem pair_curl (f g : VectorBits α) :
    pair f (s.curl g) = pair (curl s⁻¹ f) g := by
  have hc (t : Steps α) (w : VectorBits α) (i : Axis) :
      t.curl w i = t.diff (nextAxis i) (w (prevAxis i)) +
        t.diff (prevAxis i) (w (nextAxis i)) := rfl
  simp only [pair, hc, scalar_add, scalar_add', scalar_diff s, Fin.sum_univ_three]
  change
    scalar (diff s⁻¹ 1 (f 0)) (g 2) + scalar (diff s⁻¹ 2 (f 0)) (g 1) +
    (scalar (diff s⁻¹ 2 (f 1)) (g 0) + scalar (diff s⁻¹ 0 (f 1)) (g 2)) +
    (scalar (diff s⁻¹ 0 (f 2)) (g 1) + scalar (diff s⁻¹ 1 (f 2)) (g 0)) =
    scalar (diff s⁻¹ 1 (f 2)) (g 0) + scalar (diff s⁻¹ 2 (f 1)) (g 0) +
    (scalar (diff s⁻¹ 2 (f 0)) (g 1) + scalar (diff s⁻¹ 0 (f 2)) (g 1)) +
    (scalar (diff s⁻¹ 0 (f 1)) (g 2) + scalar (diff s⁻¹ 1 (f 0)) (g 2))
  ac_rfl

end TopologyByExample.FixedPointIndex.Cubical.Steps
