/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Game

/-!
# Local confluence at an intersection of two negative half-spaces

The two braid words give legal plays starting with the two possible
reflections. Equality in the Coxeter group identifies their endpoints
with the same word label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Relation CoxeterSystem

namespace TopologyByExample.TriangleGroups

namespace Signature

variable {t : Signature}

private def Adjacent (i j k : Fin 3) : Prop :=
  (i = k + 1 ∧ j = k + 2) ∨ (j = k + 1 ∧ i = k + 2)

private theorem Adjacent.symm {i j k} (h : Adjacent i j k) : Adjacent j i k := Or.symm h

private theorem across {i j k} (h : Adjacent i j k) (x : Coord) :
    t.ref j x i = x i + 2 * x j * t.co k := by
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · have he := t.ref_last (k + 2) x
    rwa [cyc₂₂, cyc₂₁] at he
  · have he := t.ref_next (k + 1) x
    rwa [cyc₁₁, cyc₁₂] at he

private theorem progress {i j k} (h : Adjacent i j k) {x : t.Game}
    {u v : ℝ} {a : ℕ} (hs : Spin (t.angle k) (a * t.angle k) u v (x.1 j) (x.1 i)) :
    let y := t.push (t.s j) x
    Spin (t.angle k) ((a + 1 : ℕ) * t.angle k) u v (y.1 i) (y.1 j) := by
  rw [push_s]
  simpa only [across h, ref_self] using
    (show Spin (t.angle k) ((a + 1 : ℕ) * t.angle k) u v
      (x.1 i + 2 * x.1 j * t.co k) (-x.1 j) from hs.step_nat)

private theorem walk {k} {u v : ℝ} (hu : u < 0) (hv : v < 0) (r : ℕ)
    {i j a} (h : Adjacent i j k) (n : a + r ≤ t.n k) {x : t.Game}
    (hx : x.1 ∈ t.sheet)
    (hs : Spin (t.angle k) (a * t.angle k) u v (x.1 j) (x.1 i)) :
    ReflTransGen t.Step x
      (t.push (t.matrix.toCoxeterSystem.wordProd (alternatingWord i j r)) x) := by
  induction r generalizing i j x a with
  | zero =>
    simp only [alternatingWord, wordProd_nil, push_one]
    exact .refl
  | succ r ih =>
    have he := start_step (x := x) hx (i := j) (Spin.negative (by omega) hu hv hs)
    rw [alternatingWord_succ, wordProd_concat, push_mul]
    exact .head he (ih h.symm (by omega) he.mem (progress h hs))

private theorem branch {i j k} (h : Adjacent i j k) {x : t.Game} (hx : x.1 ∈ t.sheet)
    (hi : x.1 i < 0) (hj : x.1 j < 0) :
    ReflTransGen t.Step (t.push (t.s j) x)
      (t.push (t.matrix.toCoxeterSystem.wordProd (braidWord t.matrix i j)) x) := by
  have hn : t.matrix i j = t.n k := by
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact t.matrix_pair _
    · rw [t.matrix.symmetric, matrix_pair]
  obtain ⟨r, hr⟩ := Nat.exists_eq_succ_of_ne_zero (t.npos k).ne'
  unfold braidWord
  rw [hn, hr, alternatingWord_succ, wordProd_concat, push_mul]
  have hs : Spin (t.angle k) ((0 : ℕ) * t.angle k) (x.1 j) (x.1 i) (x.1 j) (x.1 i) := by
    rw [Nat.cast_zero, zero_mul]; exact Spin.start _ _ _
  exact walk hj hi r h.symm (by omega) (start_step (x := x) hx hj).mem (progress h hs)

/-- Any two legal first moves can be followed by legal moves to a common position. -/
theorem diamond {x y z : t.Game} (hy : t.Step x y) (hz : t.Step x z) :
    ∃ w, ReflTransGen t.Step y w ∧ ReflTransGen t.Step z w := by
  obtain ⟨hx, j, hj, rfl⟩ := hy
  obtain ⟨_, i, hi, rfl⟩ := hz
  by_cases he : i = j
  · subst i
    exact ⟨_, .refl, .refl⟩
  have he' : ∀ i j : Fin 3, i ≠ j → ∃ k, Adjacent i j k := by
    unfold Adjacent
    decide
  obtain ⟨k, hk⟩ := he' i j he
  refine ⟨_, branch hk hx hi hj, ?_⟩
  rw [wordProd_braidWord_eq]
  exact branch hk.symm hx hj hi

end Signature

end TopologyByExample.TriangleGroups
