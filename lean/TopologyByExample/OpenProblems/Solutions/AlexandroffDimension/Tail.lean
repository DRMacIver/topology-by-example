/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimension.UpperClosure

/-!
# Combs with a tail

`Tail m c` is the partial order with minimal points `p 0, …, p m` (the teeth), a chain
`q 0 < ⋯ < q (m - 1)` (the spine) and a chain `r 0 < ⋯ < r (c - 1)` (the tail), where
`p i < q j` exactly when `i - 1 ≤ j`, and `p m < r k` for every `k`; it carries the upper-set
(Alexandroff) topology. Without the tail it is the comb used for `TBE-OP-4775` with `n = m`.

For `m ≥ 1`:

* `exactLargeInd`: `Ind (Tail m c) = m`;
* `frontier_largeInd_le`: if `F` is closed and contains the tooth `p i`, the frontier of the
  upper closure of `F` has `Ind ≤ i - 1`; it is empty if `F` contains no tooth
  (`frontier_upperClosure_eq_empty`).

The tail never meets these frontiers, so it does not change the dimension; it only multiplies
the closed sets with a given upper closure. The computations are the agents' own; they are not
claimed as new and have not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.AlexPoset

/-- The comb with a tail: teeth `p i` (`i ≤ m`), spine `q j` (`j < m`), tail `r k` (`k < c`). -/
inductive Tail (m c : ℕ) : Type
  | p : Fin (m + 1) → Tail m c
  | q : Fin m → Tail m c
  | r : Fin c → Tail m c

namespace Tail

variable {m c : ℕ}

/-- The order relation of `Tail`. -/
def le : Tail m c → Tail m c → Prop
  | .p i, .p i' => i = i'
  | .p i, .q j => (i : ℕ) - 1 ≤ j
  | .p i, .r _ => (i : ℕ) = m
  | .q _, .p _ => False
  | .q j, .q j' => j ≤ j'
  | .q _, .r _ => False
  | .r _, .p _ => False
  | .r _, .q _ => False
  | .r k, .r k' => k ≤ k'

instance : PartialOrder (Tail m c) where
  le := le
  le_refl x := by cases x <;> simp [le]
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> simp only [le] <;> intro h1 h2
    all_goals first
      | exact h1.elim
      | exact h2.elim
      | exact h1
      | exact le_trans h1 h2
      | (subst h1; exact h2)
  le_antisymm x y := by
    cases x <;> cases y <;> simp only [le] <;> intro h1 h2
    all_goals first
      | exact h1.elim
      | exact h2.elim
      | exact congrArg _ (le_antisymm h1 h2)
      | (subst h1; rfl)

/-- Two teeth are comparable only when equal. -/
@[simp] theorem p_le_p {i i' : Fin (m + 1)} : (p i : Tail m c) ≤ p i' ↔ i = i' := Iff.rfl
/-- `p i ≤ q j` iff `i - 1 ≤ j`. -/
@[simp] theorem p_le_q {i : Fin (m + 1)} {j : Fin m} :
    (p i : Tail m c) ≤ q j ↔ (i : ℕ) - 1 ≤ j := Iff.rfl
/-- `p i ≤ r k` iff `i = m`. -/
@[simp] theorem p_le_r {i : Fin (m + 1)} {k : Fin c} : (p i : Tail m c) ≤ r k ↔ (i : ℕ) = m :=
  Iff.rfl
/-- The spine is ordered as `Fin m`. -/
@[simp] theorem q_le_q {j j' : Fin m} : (q j : Tail m c) ≤ q j' ↔ j ≤ j' := Iff.rfl
/-- The tail is ordered as `Fin c`. -/
@[simp] theorem r_le_r {k k' : Fin c} : (r k : Tail m c) ≤ r k' ↔ k ≤ k' := Iff.rfl
/-- No spine point lies below a tooth. -/
@[simp] theorem not_q_le_p {j : Fin m} {i : Fin (m + 1)} : ¬ (q j : Tail m c) ≤ p i := id
/-- No spine point lies below a tail point. -/
@[simp] theorem not_q_le_r {j : Fin m} {k : Fin c} : ¬ (q j : Tail m c) ≤ r k := id
/-- No tail point lies below a tooth. -/
@[simp] theorem not_r_le_p {k : Fin c} {i : Fin (m + 1)} : ¬ (r k : Tail m c) ≤ p i := id
/-- No tail point lies below a spine point. -/
@[simp] theorem not_r_le_q {k : Fin c} {j : Fin m} : ¬ (r k : Tail m c) ≤ q j := id

instance : TopologicalSpace (Tail m c) := Topology.upperSet _
instance : Topology.IsUpperSet (Tail m c) := ⟨rfl⟩

/-- The rank `p i ↦ 0`, `q j ↦ j + 1`, `r k ↦ k + 1`. -/
def rank : Tail m c → ℕ
  | .p _ => 0
  | .q j => j + 1
  | .r k => k + 1

/-- The rank is strictly monotone. -/
theorem rank_strictMono : StrictMono (rank : Tail m c → ℕ) := by
  intro x y hxy
  cases x <;> cases y <;> simp only [lt_iff_le_not_ge, p_le_p, p_le_q, p_le_r, q_le_q, r_le_r,
    not_q_le_p, not_q_le_r, not_r_le_p, not_r_le_q, rank, false_and, Fin.le_def] at hxy ⊢
  all_goals omega

/-- Anything below a tooth is that tooth. -/
theorem eq_of_le_p {x : Tail m c} {i : Fin (m + 1)} (h : x ≤ p i) : x = p i := by
  cases x with
  | p i' => exact congrArg _ (p_le_p.1 h)
  | q j => exact absurd h not_q_le_p
  | r k => exact absurd h not_r_le_p

/-- A nonempty closed set contains a tooth. -/
theorem exists_p_mem {F : Set (Tail m c)} (hF : IsClosed F) (hne : F.Nonempty) :
    ∃ i, p i ∈ F := by
  obtain ⟨x, hx⟩ := hne
  cases x with
  | p i => exact ⟨i, hx⟩
  | q j => exact ⟨0, isClosed_iff.1 hF (show (p 0 : Tail m c) ≤ q j by simp) hx⟩
  | r k => exact ⟨Fin.last m, isClosed_iff.1 hF (show (p (Fin.last m) : Tail m c) ≤ r k by
      simp) hx⟩

/-- The frontier of the upper closure of a closed set misses the tail, and contains only spine
points `q j` with `j + 1 ≤ i - 1` for every tooth `p i` of the set. -/
theorem rank_le_of_mem_frontier {F : Set (Tail m c)} (hF : IsClosed F) {y : Tail m c}
    (hy : y ∈ frontier (upperClosure F : Set (Tail m c))) {i : Fin (m + 1)} (hi : p i ∈ F) :
    rank y ≤ (i : ℕ) - 1 := by
  obtain ⟨hyW, v, hv, hyv⟩ := (mem_frontier_iff (upperClosure F).upper).1 hy
  obtain ⟨a, ha, hav⟩ := mem_upperClosure.1 hv
  cases y with
  | p _ => simp [rank]
  | q j =>
    simp only [rank]
    by_contra hcon
    exact hyW (mem_upperClosure.2 ⟨p i, hi, by simp only [p_le_q]; omega⟩)
  | r k =>
    exfalso
    have hpm : p (Fin.last m) ∈ F := by
      cases v with
      | p _ => exact absurd hyv not_r_le_p
      | q _ => exact absurd hyv not_r_le_q
      | r _ =>
        cases a with
        | p i' =>
          have : (i' : ℕ) = m := p_le_r.1 hav
          rwa [show i' = Fin.last m from Fin.ext this] at ha
        | q _ => exact absurd hav not_q_le_r
        | r k' => exact isClosed_iff.1 hF (show (p (Fin.last m) : Tail m c) ≤ r k' by simp) ha
    exact hyW (mem_upperClosure.2 ⟨_, hpm, by simp⟩)

/-- If a closed set contains no tooth, the frontier of its upper closure is empty. -/
theorem frontier_upperClosure_eq_empty {F : Set (Tail m c)} (hF : IsClosed F)
    (h : ∀ i, p i ∉ F) : frontier (upperClosure F : Set (Tail m c)) = ∅ := by
  have : F = ∅ := by
    by_contra hne
    obtain ⟨i, hi⟩ := exists_p_mem hF (ne_empty_iff_nonempty.1 hne)
    exact h i hi
  subst this
  simp

/-- The frontier of the upper closure of a closed set containing the tooth `p i` has
`Ind ≤ h` whenever `i - 1 ≤ h`. -/
theorem frontier_largeInd_le {F : Set (Tail m c)} (hF : IsClosed F) {i : Fin (m + 1)}
    (hi : p i ∈ F) {h : ℕ} (hh : (i : ℕ) - 1 ≤ h) :
    LargeInductiveDimLe h (frontier (upperClosure F : Set (Tail m c))) :=
  largeInd_le_of_rank h (fun y => rank y.val) (fun _ _ hxy => rank_strictMono hxy)
    fun y => (rank_le_of_mem_frontier hF y.property hi).trans hh

/-- The frontier of the upper closure of a closed set without teeth has `Ind ≤ h`. -/
theorem frontier_largeInd_le_of_forall {F : Set (Tail m c)} (hF : IsClosed F)
    (h0 : ∀ i, p i ∉ F) (h : ℕ) :
    LargeInductiveDimLe h (frontier (upperClosure F : Set (Tail m c))) := by
  have : IsEmpty (frontier (upperClosure F : Set (Tail m c))) := by
    rw [frontier_upperClosure_eq_empty hF h0]
    infer_instance
  exact largeInd_of_isEmpty h _

/-- `Ind (Tail m c) ≤ m` for `m ≥ 1`. -/
theorem largeInd_le (hm : 1 ≤ m) : LargeInductiveDimLe m (Tail m c) := by
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  refine largeInd_succ_of_upperClosure fun F hF => ?_
  by_cases h : ∃ i, p i ∈ F
  · obtain ⟨i, hi⟩ := h
    exact frontier_largeInd_le hF hi (by have := i.isLt; omega)
  · exact frontier_largeInd_le_of_forall hF (fun i hi => h ⟨i, hi⟩) k

/-- `Ind (Tail m c) = m` for `m ≥ 1`. -/
theorem exactLargeInd (hm : 1 ≤ m) : ExactLargeInd m (Tail m c) := by
  refine ⟨⟨p 0⟩, largeInd_le hm, Or.inr ?_⟩
  refine not_largeInd_of_config (m - 1) (fun i => p ⟨min i m, by omega⟩)
    (fun j => q ⟨min (j - 1) (m - 1), by omega⟩) ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro i _ a ha
    exact eq_of_le_p ha
  · intro i hi j hj h
    have := congrArg Fin.val (p_le_p.1 h.le)
    simp only at this
    omega
  · intro i j h1 h2 h3
    simp only [p_le_q]
    omega
  · intro i j h1 h2 h3 h
    simp only [p_le_q] at h
    omega
  · intro j j' h1 h2 h3
    simp only [q_le_q, Fin.le_def]
    omega

end Tail

end TopologyByExample.OpenProblems.Solutions.AlexPoset
