/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Loops.Turns
public import TopologyByExample.Spaces.PolygonCover.Loops.Polar

/-!
# Lifts from separated supports

If no direction in the first support is adjacent to one in the second,
the two coordinate products cannot vanish together. Their arguments
supply the required crossed homomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

/-- Two disjoint sets of directions with no edges between them. -/
def Separated (A B : Finset V) : Prop :=
  ∀ i ∈ A, ∀ j ∈ B, i ≠ j ∧ ¬graph i j

/-- The sum of sign bits on a support. -/
def parity (A : Finset V) (g : Loops base) : F := ∑ i ∈ A, read g i

theorem parity_char (A : Finset V) : Character (parity A) := by
  intro g h
  simp only [parity, read_mul, Pi.add_apply, Finset.sum_add_distrib]

/-- The coordinate product on a support. -/
def coords (A : Finset V) : C(Full, ℝ) where
  toFun x := ∏ i ∈ A, x.val i
  continuous_toFun := continuous_finsetProd _ fun i _ ↦
    (continuous_apply i).comp continuous_subtypeVal

theorem coords_shift (A : Finset V) (g : Loops base) (x : Full) :
    coords A (shift (deck g) x) = sign (parity A g) * coords A x := by
  induction A using Finset.induction_on with
  | empty => simp [coords, parity, sign_zero]
  | @insert i A hi ih =>
    simp only [coords, ContinuousMap.coe_mk] at ih ⊢
    simp only [Finset.prod_insert hi, ih]
    have h : parity (insert i A) g = read g i + parity A g := Finset.sum_insert hi
    rw [h, sign_add, Int.cast_mul]
    change ((deck g).val • x).val i * _ = _
    rw [CubeManifold.smul_val, read, sign_bits]
    ring

/-- The two coordinate products as a complex number. -/
def coordsPair (A B : Finset V) : C(Full, ℂ) where
  toFun x := pair (coords A x) (coords B x)
  continuous_toFun := by unfold pair; fun_prop

variable {A B : Finset V}

theorem Separated.nonzero (h : Separated A B) (x : Full) : coordsPair A B x ≠ 0 := by
  apply pair_ne_zero
  change (∏ i ∈ A, x.val i) ≠ 0 ∨ (∏ i ∈ B, x.val i) ≠ 0
  by_contra! he
  obtain ⟨i, hi, ei⟩ := Finset.prod_eq_zero_iff.mp he.1
  obtain ⟨j, hj, ej⟩ := Finset.prod_eq_zero_iff.mp he.2
  obtain ⟨e, hij⟩ := h i hi j hj
  exact hij (x.property.2.2 i j e (by simp [ei]) (by simp [ej]))

theorem Separated.lifts (h : Separated A B) : Lifts (parity A + parity B) (parity A) := by
  let m := polar (coordsPair A B) h.nonzero
  apply lifts_of_circle (m := m) ((parity_char A).add (parity_char B))
  intro g
  apply ContinuousMap.ext
  intro x
  apply Subtype.ext
  let z := m x
  change pair (coords A _) (coords B _) / (‖pair (coords A _) (coords B _)‖ : ℂ) =
    (reflect (parity A g + parity B g) (parity A g) z : ℂ)
  rw [coords_shift, coords_shift]
  exact reflect_pair _ _ rfl

end TopologyByExample.PolygonCover
