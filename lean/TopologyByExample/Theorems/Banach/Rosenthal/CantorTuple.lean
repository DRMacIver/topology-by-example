/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.CantorColour
import Mathlib.Tactic.FinCases

/-!
# Independent clopen colourings

A finite family of colourings is independent over a prefix if the joint
colouring is full at the corresponding level. One may extend such a family
by any colouring which is full at a sufficiently deep level. Explicit
independent ternary colourings are obtained by reading pairs of tail bits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Banach.CantorColour

variable {A : Type*} [TopologicalSpace A] {n m : ℕ}

/-- Read all the colours of a tuple at once. -/
def tuple (p : Fin m → C(K, A)) : C(K, Fin m → A) :=
  ⟨fun x i ↦ p i x, continuous_pi fun i ↦ (p i).continuous⟩

variable [DiscreteTopology A]

/-- A colouring full sufficiently deep is independent of any given finite
family already full at the chosen depth. -/
theorem FullAt.exists_extension_depth {p : Fin m → C(K, A)} (hp : FullAt n (tuple p)) :
    ∃ k, ∀ q : C(K, A), FullAt k q → FullAt n (tuple (Fin.cons q p)) := by
  obtain ⟨k, hk⟩ := exists_segment (tuple p)
  refine ⟨max k n, fun q hq x a ↦ ?_⟩
  obtain ⟨y, hy, he⟩ := hp x fun i ↦ a i.succ
  obtain ⟨z, hz, hd⟩ := hq y (a 0)
  refine ⟨z, (segment_eq_of_le (le_max_right _ _) hz).trans hy, funext ?_⟩
  intro i
  cases i using Fin.cases with
  | zero => simpa [tuple] using hd
  | succ i =>
    have h := congrFun ((hk z y (segment_eq_of_le (le_max_left _ _) hz)).trans he) i
    simpa [tuple] using h

/-- Relations which can be realized at arbitrary depth can be realized
simultaneously, with each of the two families independent. -/
theorem exists_full_pairs (n : ℕ) (R : Fin m → C(K, A) → C(K, A) → Prop)
    (h : ∀ i k, ∃ p q, FullAt k p ∧ FullAt k q ∧ R i p q) :
    ∃ p q : Fin m → C(K, A), FullAt n (tuple p) ∧ FullAt n (tuple q) ∧
      ∀ i, R i (p i) (q i) := by
  induction m with
  | zero =>
    let p : Fin 0 → C(K, A) := Fin.elim0
    have hp : FullAt n (tuple p) := fun x _ ↦ ⟨x, rfl, funext fun i ↦ i.elim0⟩
    exact ⟨p, p, hp, hp, fun i ↦ i.elim0⟩
  | succ m ih =>
    obtain ⟨p, q, hp, hq, he⟩ := ih (fun i ↦ R i.succ) fun i ↦ h i.succ
    obtain ⟨j, hj⟩ := hp.exists_extension_depth
    obtain ⟨k, hk⟩ := hq.exists_extension_depth
    obtain ⟨a, b, ha, hb, hab⟩ := h 0 (max j k)
    refine ⟨Fin.cons a p, Fin.cons b q, hj _ (ha.mono (le_max_left _ _)),
      hk _ (hb.mono (le_max_right _ _)), ?_⟩
    intro i
    cases i using Fin.cases with
    | zero => simpa using hab
    | succ i => simpa using he i

/-- A ternary symbol coded by two bits. -/
def decode (z : Bool × Bool) : Fin 3 := if z.1 then 2 else if z.2 then 1 else 0

/-- A sequence of ternary colourings using disjoint pairs of tail bits. -/
def trit (n i : ℕ) : C(K, Fin 3) :=
  ⟨fun x ↦ decode (x (n + 2 * i), x (n + 2 * i + 1)),
    (continuous_of_discreteTopology (f := decode)).comp
      ((continuous_apply _).prodMk (continuous_apply _))⟩

/-- Tail colourings are independent over the chosen initial segment. -/
theorem fullAt_tuple_trit (n m : ℕ) :
    FullAt n (tuple fun i : Fin m ↦ trit n i.val) := by
  intro x a
  let b (j : ℕ) : Fin 3 := if h : j < m then a ⟨j, h⟩ else 0
  let y (i : ℕ) : Bool := if i < n then x i else
    if (i - n) % 2 = 0 then decide (b ((i - n) / 2) = 2) else decide (b ((i - n) / 2) = 1)
  refine ⟨y, funext fun i ↦ ite_eq_left i.isLt, funext fun i ↦ ?_⟩
  have hy : y (n + 2 * i.val) = decide (a i = 2) := by
    simp only [y, ite_eq_right (show ¬ n + 2 * i.val < n by omega),
      ite_eq_left (show (n + 2 * i.val - n) % 2 = 0 by omega),
      show (n + 2 * i.val - n) / 2 = i.val by omega, b, dite_eq_left i.isLt]
  have hz : y (n + 2 * i.val + 1) = decide (a i = 1) := by
    simp only [y, ite_eq_right (show ¬ n + 2 * i.val + 1 < n by omega),
      ite_eq_right (show ¬ (n + 2 * i.val + 1 - n) % 2 = 0 by omega),
      show (n + 2 * i.val + 1 - n) / 2 = i.val by omega, b, dite_eq_left i.isLt]
  change decode (y _, y _) = a i
  rw [hy, hz]
  generalize a i = k
  fin_cases k <;> decide

/-- A ternary colouring full at any given depth. -/
theorem fullAt_trit (n i : ℕ) : FullAt n (trit n i) := by
  intro x a
  obtain ⟨y, hy, he⟩ := fullAt_tuple_trit n (i + 1) x fun _ ↦ a
  exact ⟨y, hy, congrFun he ⟨i, i.lt_succ_self⟩⟩

end TopologyByExample.Banach.CantorColour
