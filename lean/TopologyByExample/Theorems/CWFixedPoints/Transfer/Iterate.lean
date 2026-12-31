/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Process
public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Outgoing
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Advancing a balanced assignment through all cells

The change in Euler characteristic and the incoming charges must add
to the outgoing charge at every cell. Processing cells in attachment
order converts each incoming charge into the prescribed outgoing family.
At the end there are no possible recipients, so the last map has no
fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.FixedPointIndex.Tower

variable {X : Type} [TopologicalSpace X] {n : ℕ} (T : Tower X n)

/-- Change in the Euler characteristic on attaching cell i. -/
def increment (i : Fin n) : ℤ := (T.stage (i.val + 1)).χ - (T.stage i.val).χ

theorem sum_increment : ∑ i, T.increment i = (T.stage n).χ - (T.stage 0).χ := by
  unfold increment
  rw [Fin.sum_univ_eq_sum_range (fun k ↦ (T.stage (k + 1)).χ - (T.stage k).χ)]
  exact Finset.sum_range_sub (fun k ↦ (T.stage k).χ) n

private def incoming (F : Fin n → Fin n → ℤ) (k : ℕ) (i : Fin n) : ℤ :=
  ∑ j, if k ≤ j.val then F j i else 0

private theorem incoming_step (F : Fin n → Fin n → ℤ) (i l : Fin n) :
    incoming F i.val l = F i l + incoming F (i.val + 1) l := by
  have he (j : Fin n) : (if i.val ≤ j.val then F j l else 0) =
      (if j = i then F i l else 0) + if i.val + 1 ≤ j.val then F j l else 0 := by
    by_cases h : j = i
    · subst j
      simp
    have h' : i.val ≤ j.val ↔ i.val + 1 ≤ j.val := by omega
    simp [h, h']
  unfold incoming
  simp_rw [he]
  rw [Finset.sum_add_distrib]
  simp

variable [T2Space X]

private theorem advance_many (F : Fin n → Fin n → ℤ)
    (hF : ∀ i j, F i j ≠ 0 → T.linked i j)
    (P : Plan (T.stage 0).incl T.accepts) (hP : P.Realized)
    (h : ∀ i, T.increment i + P.charge i + (∑ j, F j i) - (∑ j, F i j) = 0)
    (k : ℕ) (hk : k ≤ n) :
    ∃ Q : Plan (T.stage k).incl T.accepts, Q.Realized ∧ (∀ a, k ≤ (Q.target a).val) ∧
      ∀ i : Fin n, k ≤ i.val →
        T.increment i + Q.charge i + incoming F k i - (∑ j, F i j) = 0 := by
  induction k with
  | zero =>
    exact ⟨P, hP, fun _ ↦ Nat.zero_le _, fun i _ ↦ by simpa [incoming] using h i⟩
  | succ k ih =>
    obtain ⟨Q, hQ, ht, hq⟩ := ih (by omega)
    let i : Fin n := ⟨k, hk⟩
    have hz : incoming F k i = 0 := by
      refine Finset.sum_eq_zero fun j _ ↦ ?_
      split
      · rename_i hj
        by_contra hn
        exact (not_lt_of_ge (show i ≤ j from hj)) (hF _ _ hn).1
      rfl
    obtain ⟨R, B, hr, hr', hd, hs, hp⟩ := T.outgoing i (F i) (hF i)
    have he : (T.stage i.val).χ - Q.charge i + (∑ l, R.charge l) =
        (T.stage (i.val + 1)).χ := by
      have hi := hq i le_rfl
      rw [hz, increment] at hi
      rw [hr']
      linarith
    obtain ⟨S, hS, hst, hsq⟩ := T.process i Q hQ ht R hr B hd hs hp he
    refine ⟨S, hS, fun a ↦ hst a, ?_⟩
    intro l hl
    have hl' := hq l (by omega)
    have hstep : incoming F k l = F i l + incoming F (k + 1) l := incoming_step F i l
    have hne : l ≠ i := (show i < l from hl).ne'
    rw [hsq, ite_eq_right hne, hr']
    linarith

/-- A balanced system of assignments gives a fixed-point-free map. -/
theorem move (F : Fin n → Fin n → ℤ) (hF : ∀ i j, F i j ≠ 0 → T.linked i j)
    (P : Plan (T.stage 0).incl T.accepts) (hP : P.Realized)
    (h : ∀ i, T.increment i + P.charge i + (∑ j, F j i) - (∑ j, F i j) = 0) :
    ¬ FixedPointProperty (T.stage n).carrier := by
  obtain ⟨Q, ⟨f, -, -, hf⟩, ht, -⟩ := T.advance_many F hF P hP h n le_rfl
  intro hm
  obtain ⟨x, hx⟩ := hm.out f f.continuous
  obtain ⟨a, -⟩ := hf x hx
  exact (Q.target a).isLt.not_ge (ht a)

assert_standard_axioms move

end TopologyByExample.FixedPointIndex.Tower
