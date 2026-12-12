/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Evaluate

/-!
# Comparing the two pullbacks

A symmetric map of a union of squares sends the ordinary product differential
and the transposition differential to the same boundary. The resulting cocycle
pulls back along the higher diagonal to the ordinary diagonal class.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face
open Convexity
open Tate (F)

variable {α ι X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {A : ι → Set X} (m : C(Squares A, Y)) (a : Sx Y → F) {i j : Sx X}

open scoped Classical in
/-- The cochain on pairs, extended by zero outside the union of squares. -/
def phi (i j : Sx X) : F :=
  if h : Legal A i j then test a (onPair m h) (pr (top i.1, top j.1)) else 0

open scoped Classical in
/-- Primitive comparing the two diagonal pullbacks. -/
def comparePull (i : Sx X) : F :=
  if h : Legal A i i then test a (onPair m h) (ht (top i.1)) else 0

theorem phi_eq (h : Legal A i j) :
    phi m a i j = test a (onPair m h) (pr (top i.1, top j.1)) := by
  simp [phi, h]

theorem comparePull_eq (h : Legal A i i) :
    comparePull m a i = test a (onPair m h) (ht (top i.1)) := by
  simp [comparePull, h]

@[simp]
theorem change_top (s : Face α) : changeVerts (unpack s) (top (dim s)) = s := by
  simp [top]

/-- Evaluating an arbitrary pair of faces gives the corresponding value of the
cochain on the singular simplices. -/
theorem phi_ev (h : Legal A i j) (s : Face (Fin (i.1 + 1))) (t : Face (Fin (j.1 + 1))) :
    phi m a (ev i.2 s) (ev j.2 t) = test a (onPair m h) (pr (s, t)) := by
  have h' := h.change (unpack s) (unpack t)
  change phi m a ⟨dim s, i.2.comp (induced (unpack s))⟩
    ⟨dim t, j.2.comp (induced (unpack t))⟩ = _
  rw [phi_eq m a h', ← onPair_change m h, ← test_push, push_pr]
  simp only [Prod.map, change_top]

theorem comparePull_ev (h : Legal A i i) (s : Face (Fin (i.1 + 1))) :
    comparePull m a (ev i.2 s) = test a (onPair m h) (ht s) := by
  have h' := h.change (unpack s) (unpack s)
  change comparePull m a ⟨dim s, i.2.comp (induced (unpack s))⟩ = _
  rw [comparePull_eq m a h', ← onPair_change m h, ← test_push, push_ht, change_top]

/-- The product cochain preserves the upper bound on degree. -/
theorem phi_bound (n : ℕ) (ha : ∀ x : Sx Y, n < x.1 → a x = 0)
    (i j : Sx X) (hij : n < i.1 + j.1) :
    phi m a i j = 0 := by
  unfold phi
  split
  · apply form_zero
    intro s hs
    apply ha
    change n < dim s
    rw [pr_degree _ _ hs]
    simpa [sumDim, top] using hij
  rfl

/-- An invariant map yields an invariant product cochain. -/
theorem phi_swap (hm : ∀ p q : Squares A, p.val.swap = q.val → m p = m q)
    (h : Legal A i j) : phi m a j i = phi m a i j := by
  rw [phi_eq m a h.symm, ← onPair_swap m hm h, ← test_push, swap_pr, phi_eq m a h]
  rfl

theorem test_extend {I : Type} (σ : C(StdSimplex ℝ α, Y)) (v : I → Chains (Face α))
    (c : Chains I) :
    test a σ (extend v c) = form (fun i ↦ test a σ (v i)) c :=
  form_extend _ _ _

/-- Evaluating the tensor boundary amounts to the two ordinary coboundaries. -/
theorem test_tensor (h : Legal A i j) :
    test a (onPair m h) (extend pr (tensorBd (top i.1, top j.1))) =
      (sing X).d (fun x ↦ phi m a x j) i + (sing X).d (phi m a i) j := by
  rw [test_extend, tensorBd, map_add, form_push, form_push]
  change _ = form _ (push (ev i.2) _) + form _ (push (ev j.2) _)
  rw [form_push, form_push]
  refine congrArg₂ (· + ·) (form_congr ?_) (form_congr ?_)
  · intro s _
    have he := phi_ev m a h s (top j.1)
    rw [ev_top] at he
    exact he.symm
  · intro t _
    have he := phi_ev m a h (top i.1) t
    rw [ev_top] at he
    exact he.symm

/-- Pullback via the product gives a cocycle for the transposition differential. -/
theorem delta_phi (hm : ∀ p q : Squares A, p.val.swap = q.val → m p = m q)
    (ha : ∀ x, (sing Y).d a x = 0) (h : Legal A i j) :
    (sing X).delta (phi m a) i j = 0 := by
  rw [Tate.Complex.delta, phi_swap m a hm h, add_assoc, CharTwo.add_self_eq_zero,
    add_zero, ← test_tensor m a h, ← boundary_pr]
  exact test_bd ha _ _

theorem test_diag (h : Legal A i i) :
    test a (onPair m h) (extend pr (diagGen (top i.1))) = pull (phi m a) i := by
  rw [test_extend, pull, D, form_push]
  exact form_congr fun p _ ↦ (phi_ev m a h p.1 p.2).symm

theorem test_compare (h : Legal A i i) :
    test a (onPair m h) (extend ht (boundaryGen (top i.1))) =
      (sing X).d (comparePull m a) i := by
  change _ = form _ (push _ _)
  rw [test_extend, form_push]
  exact form_congr fun s _ ↦ (comparePull_ev m a h s).symm

theorem test_ordinary (g : C(X, Y))
    (hg : ∀ x (h : (x, x) ∈ Squares A), m ⟨(x, x), h⟩ = g x) (h : Legal A i i) :
    test a (onPair m h) (gen (changeVerts (fun v ↦ (v, v)) (top i.1))) =
      a ⟨i.1, g.comp i.2⟩ := by
  rw [test, form_gen, Function.comp_apply, value_change, onPair_diag m g hg h]
  exact congrArg a (ev_top (g.comp i.2))

/-- For a symmetric map the two pullbacks differ by an ordinary coboundary. -/
theorem pull_phi (g : C(X, Y))
    (hm : ∀ p q : Squares A, p.val.swap = q.val → m p = m q)
    (hg : ∀ x (h : (x, x) ∈ Squares A), m ⟨(x, x), h⟩ = g x)
    (ha : ∀ x, (sing Y).d a x = 0) (h : Legal A i i) :
    pull (phi m a) i = a ⟨i.1, g.comp i.2⟩ + (sing X).d (comparePull m a) i := by
  have hw : Invariant (test a (onPair m h)) := by
    intro c
    rw [test_push, onPair_swap m hm h]
  have he := eval_boundary_ht (top i.1) _ hw
  rw [test_bd ha, diff, map_add, map_add, test_diag, test_compare,
    test_ordinary m a g hg h] at he
  grind

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal
