/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Faces
public import TopologyByExample.Theorems.TriangleGroups.Dual.Compatible
import Mathlib.Tactic.Abel

/-!
# Exactness for weights on the edges of the triangle tiling

Assigning arbitrary local primitives on each triangle gives transition
weights on the chamber graph. Around each vertex these telescope,
allowing a correction by a constant on each triangle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

variable {t : Signature} {A : Type*}

theorem finite_rot (t : Signature) (i : Fin 3) : IsOfFinOrder (t.rot i) :=
  isOfFinOrder_iff_pow_eq_one.mpr ⟨t.n i, lt_of_lt_of_le (by decide) (t.two i), t.rot_pow i⟩

private theorem vertex_constant (p : t.W → Fin 3 → A)
    (h : ∀ w i j, i ≠ j → p (w * t.s j) i = p w i)
    (d e : t.D) (i : Fin 3) (he : vertex d.val i = vertex e.val i) :
    p d.val i = p e.val i := by
  have hk := (finite_rot t i).mem_powers_iff_mem_zpowers.mpr (vertex_eq.mp he)
  obtain ⟨k, hk⟩ := hk
  dsimp only at hk
  have he' : e = d * t.rot i ^ k := by rw [hk, mul_inv_cancel_left]
  rw [he']
  clear he he' hk
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, ← mul_assoc, Subgroup.coe_mul]
    change _ = p (_ * (t.s (i + 1) * t.s (i + 2))) i
    rw [← mul_assoc, h _ _ _ ((by decide : ∀ j : Fin 3, j ≠ j + 2) i),
      h _ _ _ ((by decide : ∀ j : Fin 3, j ≠ j + 1) i)]
    exact ih

theorem vertex_lift (p : t.W → Fin 3 → A)
    (h : ∀ w i j, i ≠ j → p (w * t.s j) i = p w i) :
    ∃ f : Vertex t → A, ∀ w i, f (vertex w i) = p w i := by
  refine ⟨fun v ↦ p v.chambers.out.val v.index, fun w i ↦ ?_⟩
  let d := pos w (i + 1)
  have eq : vertex ((vertex w i).chambers.out).val i = vertex d.val i := by
    rw [vertex_even, vertex_even]
    exact congrArg (Vertex.mk i) (QuotientGroup.out_eq' (vertex w i).chambers)
  have hp := vertex_constant p h _ _ _ eq
  change p _ i = _
  rw [hp]
  obtain e | e := pos_cases w (i + 1)
  · exact congrArg (fun x ↦ p x i) e
  · exact (congrArg (fun x ↦ p x i) e).trans
      (h _ _ _ ((by decide : ∀ j : Fin 3, j ≠ j + 1) i))

variable [AddCommGroup A]

private def localValue (L : Edge t → A) (w : t.W) : Fin 3 → A :=
  ![0, L (edge w 2), -L (edge w 1)]

private theorem local_diff (L : Edge t → A)
    (h : ∀ w, L (edge w 0) + L (edge w 1) + L (edge w 2) = 0)
    (w : t.W) (i : Fin 3) :
    localValue L w (i + 2) - localValue L w (i + 1) = L (edge w i) := by
  fin_cases i
  · change -L (edge w 1) - L (edge w 2) = L (edge w 0)
    rw [sub_eq_iff_eq_add, neg_eq_iff_add_eq_zero]
    rw [← h w]
    abel
  · change 0 - -L (edge w 1) = _
    simp
  · change L (edge w 2) - 0 = _
    simp

/-- A weight on edges that sums to zero around each triangle is exact. -/
theorem primitive (L : Edge t → A)
    (h : ∀ w, L (edge w 0) + L (edge w 1) + L (edge w 2) = 0) :
    ∃ f : Vertex t → A, ∀ w i,
      f (vertex w (i + 2)) - f (vertex w (i + 1)) = L (edge w i) := by
  let p := localValue L
  let U : Weight t A := {
    val w i := p (w * t.s i) (i + 1) - p w (i + 1)
    rev w i := by rw [t.cancel', neg_sub] }
  have hu (w : t.W) (i j : Fin 3) (hij : i ≠ j) :
      U.val w i = p (w * t.s i) j - p w j := by
    rcases ((by decide : ∀ i j : Fin 3,
      i ≠ j → j = i + 1 ∨ j = i + 2) i j hij) with rfl | rfl
    · rfl
    · have eq : p (w * t.s i) (i + 2) - p (w * t.s i) (i + 1) =
          p w (i + 2) - p w (i + 1) := by
        rw [show p = localValue L from rfl, local_diff L h, local_diff L h, edge_step]
      rw [sub_eq_iff_eq_add.mp eq]
      change p (w * t.s i) (i + 1) - p w (i + 1) = _
      abel
  obtain ⟨q, -, hq⟩ := U.integrate (U.local_closed p hu)
  have compat (w : t.W) (i j : Fin 3) (hij : i ≠ j) :
      q (w * t.s j) + p (w * t.s j) i = q w + p w i := by
    have he := (hq w j).trans (hu w j i hij.symm)
    rw [sub_eq_iff_eq_add.mp he]
    abel
  obtain ⟨f, hf⟩ := vertex_lift (fun w i ↦ q w + p w i) compat
  refine ⟨f, fun w i ↦ ?_⟩
  simp only [hf, add_sub_add_left_eq_sub, p, local_diff L h]

end TopologyByExample.TriangleGroups.Dual
