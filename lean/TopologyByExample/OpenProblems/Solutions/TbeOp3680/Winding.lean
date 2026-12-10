/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Data.Fin.Basic

/-!
# Winding numbers for three colors on neighboring graph layers

Two-step walks in the triangle have signed increment determined by their endpoints.
On an odd walk whose endpoint colors agree, the signed increment is nonzero.
Summing the two-step identity across successive layers contradicts contraction to an apex.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3680

private def step (a b : Fin 3) : ℤ :=
  if a = b then 0 else if b = a + 1 then 1 else -1

private theorem step_antisymm : ∀ a b : Fin 3, step b a = -step a b := by decide

private theorem step_odd : ∀ a b : Fin 3, a ≠ b → step a b % 2 = 1 := by decide

private theorem two_steps : ∀ a b c : Fin 3, a ≠ b → b ≠ c →
    step a b + step b c = -2 * step a c := by decide

variable {A : Type} (u v : ℕ → A)

private def walk (w : A → A → ℤ) : ℕ → ℤ
  | 0 => w (u 0) (v 0)
  | n + 1 => w (u (n + 1)) (u n) + walk w n + w (v n) (v (n + 1))

private def edge (p q : A → Fin 3) (a b : A) : ℤ :=
  step (p a) (q b) + step (q a) (p b)

private def crossProper (R : A → A → Prop) (p q : A → Fin 3) :=
  ∀ a b, R a b → p a ≠ q b ∧ p b ≠ q a

private theorem cross_symm {R : A → A → Prop} {p q : A → Fin 3} (h : crossProper R p q) :
    crossProper R q p := fun a b hab ↦ ⟨(h a b hab).2.symm, (h a b hab).1.symm⟩

private theorem edge_diff (p q r : A → Fin 3) (a b : A)
    (hab : p a ≠ q b ∧ p b ≠ q a) (hbc : q a ≠ r b ∧ q b ≠ r a) :
    edge p q a b - edge q r a b = -2 * step (p a) (r a) - -2 * step (p b) (r b) := by
  dsimp [edge]
  linarith [two_steps _ _ _ hab.1 hbc.2, two_steps _ _ _ hab.2 hbc.1,
    step_antisymm (p b) (q a), step_antisymm (q b) (r a)]

private theorem walk_diff (R : A → A → Prop)
    (hu : ∀ n, R (u n) (u (n + 1))) (hv : ∀ n, R (v n) (v (n + 1)))
    (huv : R (u 0) (v 0)) (p q r : A → Fin 3) (hp : crossProper R p q)
    (hq : crossProper R q r) (n : ℕ) :
    walk u v (edge p q) n - walk u v (edge q r) n =
      -2 * step (p (u n)) (r (u n)) - -2 * step (p (v n)) (r (v n)) := by
  induction n with
  | zero => exact edge_diff p q r _ _ (hp _ _ huv) (hq _ _ huv)
  | succ n ih =>
    simp only [walk]
    have left := edge_diff p q r _ _ (And.comm.mp (hp _ _ (hu n))) (And.comm.mp (hq _ _ (hu n)))
    have right := edge_diff p q r _ _ (hp _ _ (hv n)) (hq _ _ (hv n))
    linarith

private theorem signed_odd {R : A → A → Prop} (hu : ∀ n, R (u n) (u (n + 1)))
    (hv : ∀ n, R (v n) (v (n + 1))) (huv : R (u 0) (v 0)) (p : A → Fin 3)
    (h : ∀ a b, R a b → p a ≠ p b) (n : ℕ) :
    walk u v (fun a b ↦ step (p a) (p b)) n % 2 = 1 := by
  induction n with
  | zero => exact step_odd _ _ (h _ _ huv)
  | succ n ih =>
    simp only [walk]
    have := step_odd _ _ (h _ _ (hu n)).symm
    have := step_odd _ _ (h _ _ (hv n))
    omega

private theorem doubled (p : A → Fin 3) (n : ℕ) :
    walk u v (edge p p) n = 2 * walk u v (fun a b ↦ step (p a) (p b)) n := by
  induction n with
  | zero => simp only [walk, edge]; ring
  | succ n ih => simp only [walk, ih, edge]; ring

private theorem apex_sum (p : A → Fin 3) (ap : Fin 3) (n : ℕ) :
    walk u v (edge p (fun _ ↦ ap)) n = step (p (u n)) ap - step (p (v n)) ap := by
  induction n with
  | zero => simp only [walk, edge]; linarith [step_antisymm (p (v 0)) ap]
  | succ n ih =>
    simp only [walk, ih, edge]
    linarith [step_antisymm (p (u n)) ap, step_antisymm (p (v (n + 1))) ap]

/-- Two stacks joined at a common level cannot extend a proper three-coloring of the base
to neighbors of a single apex when each layer identifies the ends of the same odd walk. -/
theorem no_winding_coloring {A : Type} (R : A → A → Prop) (u v : ℕ → A)
    (hu : ∀ n, R (u n) (u (n + 1))) (hv : ∀ n, R (v n) (v (n + 1))) (huv : R (u 0) (v 0))
    (L T : ℕ → A → Fin 3) (ap : Fin 3) (base : ∀ a b, R a b → L 0 a ≠ L 0 b)
    (left : ∀ n a b, R a b → L n a ≠ L (n + 1) b ∧ L n b ≠ L (n + 1) a)
    (right : ∀ n a b, R a b → T n a ≠ T (n + 1) b ∧ T n b ≠ T (n + 1) a)
    (top : ∀ a, T 0 a ≠ ap) (K N : ℕ) (join : L K = T K)
    (endL : ∀ k, L k (u N) = L k (v N)) (endT : ∀ k, T k (u N) = T k (v N)) : False := by
  let W (p q : A → Fin 3) := walk u v (edge p q) N
  have comm (p q : A → Fin 3) : W p q = W q p := by
    have h : edge p q = edge q p := funext fun a ↦ funext fun b ↦ add_comm _ _
    exact congrArg (fun e ↦ walk u v e N) h
  have same {p q r : A → Fin 3} (hp : crossProper R p q) (hq : crossProper R q r)
      (h₁ : p (u N) = p (v N)) (h₂ : r (u N) = r (v N)) : W p q = W q r := by
    have h := walk_diff u v R hu hv huv p q r hp hq N
    rw [h₁, h₂, sub_self] at h
    exact sub_eq_zero.mp h
  have propagate (S : ℕ → A → Fin 3) (hS : ∀ n, crossProper R (S n) (S (n + 1)))
      (eS : ∀ i, S i (u N) = S i (v N)) (n : ℕ) : W (S 0) (S 1) = W (S n) (S (n + 1)) := by
    induction n with
    | zero => rfl
    | succ n ih => exact ih.trans (same (hS n) (hS (n + 1)) (eS n) (eS (n + 2)))
  have hbase : crossProper R (L 0) (L 0) := fun a b h ↦ ⟨base a b h, (base a b h).symm⟩
  let A' : A → Fin 3 := fun _ ↦ ap
  have htop : crossProper R A' (T 0) := fun a b _ ↦ ⟨(top b).symm, (top a).symm⟩
  have hj : crossProper R (L K) (T (K + 1)) := join ▸ right K
  have eq : W (L 0) (L 0) = W (T 0) A' := calc
    _ = W (L 0) (L 1) := same hbase (left 0) (endL 0) (endL 1)
    _ = W (L K) (L (K + 1)) := propagate L left endL K
    _ = W (L (K + 1)) (L K) := comm _ _
    _ = W (L K) (T (K + 1)) := same (cross_symm (left K)) hj (endL _) (endT _)
    _ = W (T K) (T (K + 1)) := by rw [join]
    _ = W (T 0) (T 1) := (propagate T right endT K).symm
    _ = W A' (T 0) := (same htop (right 0) rfl (endT 1)).symm
    _ = W (T 0) A' := comm _ _
  dsimp only [W, A'] at eq
  rw [doubled, apex_sum, endT 0, sub_self] at eq
  have hodd := signed_odd u v hu hv huv (L 0) base N
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp3680
