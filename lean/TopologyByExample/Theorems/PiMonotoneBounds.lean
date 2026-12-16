/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiMonotoneStars
public import TopologyByExample.Theorems.PiInterleaving

/-!
# Finite bounds on iterated inverse stars

At each depth choose neighborhoods with inverse stars covered by finitely
many neighborhoods at the previous depth. Crossing then gives bounds on
each rank cut locally, using two levels per iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*} [LinearOrder ι]

private theorem local_bound (r : X → ι) (W : X → ℕ → Set X)
    (hd : ∀ x, Antitone (W x))
    (cross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hr : ∀ x y, y ∈ W x 0 → r y ≤ r x)
    (hf : ∀ n x, ∃ s : Set X, s.Finite ∧ ∀ y, x ∈ W y (n + 1) → ∃ z ∈ s, y ∈ W z n)
    (j : ℕ) (x : X) : ∃ i, ∀ y ∈ W x (2 * j), ∀ a ∈ D r W j y, a ≤ i := by
  induction j generalizing x with
  | zero =>
    refine ⟨r x, fun y hy a ha ↦ ?_⟩
    rw [D_zero, mem_Iic] at ha
    exact ha.trans (hr x y hy)
  | succ j ih =>
    choose b hb using ih
    obtain ⟨s, hs, hsub⟩ := hf (2 * j) x
    have : Nonempty ι := ⟨r x⟩
    obtain ⟨i, hi⟩ := ((hs.insert x).image b).bddAbove
    rw [Nat.mul_succ]
    refine ⟨i, fun y hy a ha ↦ ?_⟩
    obtain ⟨z, hz, ha'⟩ := D_succ_iff.mp ha (2 * j+2)
    rcases cross y x z (2 * j + 1) (2 * j + 1) hy hz with h|h
    · obtain ⟨t, ht, hzt⟩ := hsub z h
      exact (hb t z hzt a ha').trans (hi (mem_image_of_mem _ (.inr ht)))
    exact (hb x z (hd x (Nat.le_succ _) h) a ha').trans
      (hi (mem_image_of_mem _ (.inl rfl)))

variable [TopologicalSpace X] [MonotonicallyNormalSpace X] [DieudonneCompleteSpace X]

/-- A well-ordered open cover admits shrinking neighborhoods with bounded
iterated inverse star ranks. -/
theorem bounds [WellFoundedLT ι] (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ (W : X → ℕ → Set X) (r : X → ι), (∀ x, Antitone (W x)) ∧
      (∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n) ∧
      (∀ x y, y ∈ W x 0 → r y ≤ r x) ∧
      (∀ x n, IsOpen (W x n) ∧ x ∈ W x n) ∧ (∀ x, x ∈ U (r x)) ∧
      ∀ j x, BddAbove (D r W j x) := by
  classical
  let A (x : X) := {i | x ∈ U i}
  let r (x : X) := wellFounded_lt.min (A x) (hc x)
  have hxr (x : X) : x ∈ U (r x) := wellFounded_lt.min_mem (A x) (hc x)
  obtain ⟨m, hm, cross⟩ := MonotonicallyNormalSpace.operator (X := X)
  let N := {V : X → Set X // ∀ x, IsOpen (V x) ∧ x ∈ V x}
  have step (V : N) : ∃ B : N, (∀ y, B.val y ⊆ m y (V.val y) ∩ V.val y) ∧
      ∀ x, ∃ s : Set X, s.Finite ∧ ∀ y, x ∈ B.val y → ∃ z ∈ s, y ∈ V.val z := by
    obtain ⟨T, ht, hft⟩ := finiteStars V.val (fun y ↦ (V.property y).1)
      (fun y ↦ ⟨y, (V.property y).2⟩)
    have hm' (y) := hm y _ (V.property y).1 (V.property y).2
    refine ⟨⟨fun y ↦ (m y (V.val y) ∩ V.val y) ∩ T y,
      fun y ↦ ⟨((hm' y).1.inter (V.property y).1).inter (ht y).1,
        ⟨(hm' y).2, (V.property y).2⟩, (ht y).2⟩⟩, fun _ ↦ inter_subset_left, ?_⟩
    intro x
    obtain ⟨s, hs, h⟩ := hft x
    exact ⟨s, hs, fun y hy ↦ h y hy.2⟩
  choose next hn hf using step
  let V : ℕ → N := Nat.rec ⟨fun x ↦ U (r x), fun x ↦ ⟨ho _, hxr x⟩⟩ fun _ v ↦ next v
  let W (x : X) (n : ℕ) := (V n).val x
  have hw (x : X) (n : ℕ) : IsOpen (W x n) ∧ x ∈ W x n := (V n).property x
  have hd (x : X) : Antitone (W x) :=
    antitone_nat_of_succ_le fun n ↦ (hn (V n) x).trans inter_subset_right
  have hm' (x y z : X) (n k : ℕ) (hy : x ∈ W y (n + 1)) (hz : x ∈ W z (k+1)) :
      y ∈ W z k ∨ z ∈ W y n :=
    cross y _ (hw y n).1 (hw y n).2 z _ (hw z k).1 (hw z k).2
      ⟨x, (hn (V n) y hy).1, (hn (V k) z hz).1⟩
  have hr (x y : X) (h : y ∈ W x 0) : r y ≤ r x :=
    le_of_not_gt (wellFounded_lt.not_lt_min (A y) (show r x ∈ A y from h))
  refine ⟨W, r, hd, hm', hr, hw, hxr, fun j x ↦ ?_⟩
  obtain ⟨i, hi⟩ := local_bound r W hd hm' hr (fun n ↦ hf (V n)) j x
  exact ⟨i, fun _ ha ↦ hi x (hw x _).2 _ ha⟩

end TopologyByExample.MonotoneCover
