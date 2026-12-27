/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HISpanZero.Stair

/-!
# From alternating closed sets to a compatible choice

Two colours on the forbidden sets give a finite form of a separator. We alternate
the colour used at consecutive positions and insert two auxiliary closed sets
between neighbours. This gives three mutually compatible choices for each step.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HISpanZero

variable {X : Type*} [TopologicalSpace X] {n : ℕ}

/-- At step i the label i is allowed on P i. Off P i two disjoint closed sets
H and J alternate their membership between positions i and i+1. -/
structure Alternating (P : Fin n → Set X) where
  /-- Closed sets with empty initial and terminal members. -/
  H : ℕ → Set X
  /-- The opposite colour at each position. -/
  J : ℕ → Set X
  hc : ∀ i, IsClosed (H i)
  jc : ∀ i, IsClosed (J i)
  sep : ∀ i, Disjoint (H i) (J i)
  start : H 0 = ∅
  finish : H n = ∅
  step : ∀ i : Fin n, ∀ x ∉ P i,
    x ∈ H i ∩ J (i.val + 1) ∨ x ∈ J i ∩ H (i.val + 1)

/-- No label can exceed a simultaneous label by more than one. -/
def Near (i j : Fin n) : Prop := i.val ≤ j.val + 1

namespace Alternating

variable {P : Fin n → Set X} (a : Alternating P) (hp : ∀ i, IsClosed (P i))

/-- On each of three successive slots, use the same single label. -/
def choice (i : Fin n) : Sheet P Near := Sheet.single i (hp i) (Nat.le_succ _)

private theorem compatibility {i j : Fin n} (h : Near i j) (h' : Near j i) (x : X) :
    x ∈ (choice hp i).compatible (choice hp j) := by
  intro k l hk hl
  have hk' : k = i := hk.2
  have hl' : l = j := hl.2
  exact hk'.symm ▸ hl'.symm ▸ And.intro h h'

private theorem exists_label (i : Fin n) (x : X) (hx : x ∈ P i) :
    ∃ j, x ∈ (choice hp i).region j :=
  ⟨i, hx, rfl⟩

include a hp

/-- A step gives three slots separated by the two intersections describing
the opposite possible orders of the alternating colours. -/
private theorem extend (i : Fin n) {V : Sheet P Near} {k : ℕ}
    (hv : a.H i ⊆ V.compatible (choice hp i))
    (ht : Stair k (a.H (i.val + 1)) (choice hp i)) :
    Stair (k + 3) (a.H i) V := by
  let B := a.J i ∩ a.H (i.val + 1)
  let C := a.H i ∩ a.J (i.val + 1)
  have hsame (E : Set X) : E ⊆ (choice hp i).compatible (choice hp i) :=
    fun x _ ↦ compatibility hp (Nat.le_succ _) (Nat.le_succ _) x
  refine ⟨choice hp i, B, (a.jc i).inter (a.hc _), (a.sep _).mono_right inter_subset_left,
    hv, ?_, choice hp i, C, (a.hc i).inter (a.jc _),
    (a.sep _).symm.mono inter_subset_left inter_subset_left, hsame _, ?_, choice hp i,
    a.H (i.val + 1), a.hc _, (a.sep _).symm.mono_left inter_subset_right, hsame _, ?_, ht⟩
  · intro x hx
    apply exists_label
    by_contra h
    exact (a.step i x h).elim (fun hc ↦ hx (.inl hc.1)) (fun hb ↦ hx (.inr hb))
  · intro x hx
    apply exists_label
    by_contra h
    exact hx (a.step i x h).symm
  · intro x hx
    apply exists_label
    by_contra h
    exact (a.step i x h).elim (fun hc ↦ hx (.inl hc)) (fun hb ↦ hx (.inr hb.2))

private theorem tail {m k : ℕ} (hm : m + k = n) (V : Sheet P Near)
    (hv : ∀ i : Fin n, i.val = m → a.H m ⊆ V.compatible (choice hp i)) :
    Stair (3 * k) (a.H m) V := by
  induction k generalizing m V with
  | zero =>
    rw [Nat.mul_zero, Nat.add_zero] at *
    exact hm.symm ▸ a.finish
  | succ k ih =>
    let i : Fin n := ⟨m, by omega⟩
    rw [Nat.mul_succ]
    refine a.extend hp i (hv i rfl) (ih (m := m + 1) (by omega) _ ?_)
    intro j hj x _
    exact compatibility hp (i := i) (j := j) (by unfold Near; dsimp [i]; omega)
      (by unfold Near; dsimp [i]; omega) x

/-- Every alternating system of n positions gives a stairwell of length 3n. -/
theorem stair : Stair (3 * n) ∅ (Sheet.empty (P := P) (R := Near)) := by
  have h := a.tail hp (m := 0) (k := n) (Nat.zero_add _) Sheet.empty
    (fun _ _ ↦ a.start.le.trans (empty_subset _))
  rwa [a.start] at h

/-- An alternating system of odd length on a compactum with nested subcontinua
admits a compatible choice available everywhere. -/
theorem select [T2Space X] [CompactSpace X] (hn : HasNestedSubcontinua X)
    (ho : n % 2 = 1) : ∃ W : Sheet P Near, W.Available ∅ := by
  have h := a.stair hp
  rw [show 3 * n = 2 * (3 * n / 2) + 1 by omega] at h
  exact h.select hn

end Alternating

end TopologyByExample.HISpanZero
