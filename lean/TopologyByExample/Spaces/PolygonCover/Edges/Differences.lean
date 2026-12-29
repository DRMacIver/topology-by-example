/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Edges.Stability

/-!
# The square relations modulo four

The parity of a crossed integer is independent of the starting corner.
Halve the change in its value and then reduce it modulo two. Reversals
and squares give equations for the new differences with the products
of the two binary characters as their right hand sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

theorem half_exact {x y : ℤ} (h : (x : F) = y) :
    2 * ((x - y) / 2) = x - y := by
  have hd : 2 ∣ x - y :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd (x - y) 2).mp (by rw [Int.cast_sub, h, sub_self])
  omega

namespace Edges

variable {H : Type*} [Group H] (E : Edges H) {s : H → F} (t : Crossed s)

/-- Change in the value of an edge, divided by two. -/
def half (i : V) (x : Corner) : ℤ :=
  (t.val (E.step x i) - t.val (E.step 0 i)) / 2

/-- Its low bit. -/
def diff (i : V) (x : Corner) : F := E.half t i x

theorem half_cast (i : V) (x : Corner) : (E.half t i x : F) = E.diff t i x := rfl

theorem parity_val (g : H) : (t.val g : F) = t.parity g := rfl

theorem diff_zero (i : V) : E.diff t i 0 = 0 := by
  rw [diff, half, sub_self, Int.zero_ediv, Int.cast_zero]

theorem diff_pivot {j : V} (hj : j ∈ pivots) (x : Corner) : E.diff t j x = 0 := by
  rw [diff, half, E.frame _ _ hj, E.frame _ _ hj, sub_self, Int.zero_ediv, Int.cast_zero]

theorem period_diff {i j : V} (hi : graph i j) (hj : j ∈ pivots) :
    Period (E.diff t i) (label j) := by
  intro x
  rw [diff, half, E.shift hi hj]
  rfl

theorem twice (i : V) (x : Corner) :
    2 * E.half t i x = t.val (E.step x i) - t.val (E.step 0 i) :=
  half_exact (E.stable t.character i x)

variable (hs : Character s)
include hs

theorem diff_reverse (i : V) (x : Corner) :
    E.diff t i x + E.diff t i (x + label i) =
      t.parity (E.step 0 i) * (s (E.step 0 i) + t.parity (E.step 0 i)) := by
  have h := t.mul (E.step x i) (E.step (x + label i) i)
  rw [E.reverse, t.one hs, E.stable hs i x, sign, sub_mul, one_mul, mul_assoc] at h
  have he : E.half t i x - E.half t i (x + label i) =
      (s (E.step 0 i)).val * t.val (E.step (x + label i) i) -
        t.val (E.step (x + label i) i) := by
    have h₁ := E.twice t i x
    have h₂ := E.twice t i (x + label i)
    omega
  have hc := congrArg (fun z : ℤ ↦ (z : F)) he
  simp only [Int.cast_sub, Int.cast_mul, Int.cast_natCast, ZMod.natCast_zmod_val,
    half_cast, parity_val, E.stable t.character i (x + label i)] at hc
  have sq (u : F) : u * u = u := by revert u; decide
  rw [mul_add, sq]
  grind

theorem diff_swap {i j : V} (hij : graph i j) (x : Corner) :
    E.diff t i x + E.diff t i (x + label j) + (E.diff t j x + E.diff t j (x + label i)) =
      t.parity (E.step 0 i) * (s (E.step 0 j) + t.parity (E.step 0 j)) +
        t.parity (E.step 0 j) * (s (E.step 0 i) + t.parity (E.step 0 i)) := by
  have h := congrArg t.val (E.swap x i j hij)
  rw [t.mul, t.mul, E.stable hs i x, E.stable hs j x, sign, sign,
    sub_mul, sub_mul, one_mul, one_mul, mul_assoc, mul_assoc] at h
  have he : E.half t i x - E.half t i (x + label j) +
      (E.half t j (x + label i) - E.half t j x) =
      (s (E.step 0 i)).val * t.val (E.step (x + label i) j) -
        (s (E.step 0 j)).val * t.val (E.step (x + label j) i) := by
    have h₁ := E.twice t i x
    have h₂ := E.twice t i (x + label j)
    have h₃ := E.twice t j x
    have h₄ := E.twice t j (x + label i)
    omega
  have hc := congrArg (fun z : ℤ ↦ (z : F)) he
  simp only [Int.cast_sub, Int.cast_add, Int.cast_mul, Int.cast_natCast, ZMod.natCast_zmod_val,
    half_cast, parity_val, E.stable t.character i (x + label j),
    E.stable t.character j (x + label i)] at hc
  grind

end Edges

end TopologyByExample.PolygonCover
