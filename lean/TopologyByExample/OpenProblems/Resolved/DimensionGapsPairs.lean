/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsGauge
public import Mathlib.Data.Multiset.Replicate
import Mathlib.Tactic

/-!
# Matched words and greedy pairings

A perturbation is a multiset with a specified matching of small total length.
A greedy pairing repeatedly deletes a cheapest pair of positions and records
the sum of the rounded lengths. Repeated letters are allowed.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.Pairing


open Multiset

namespace Gauge

variable {X : Type} (D : Gauge X)

/-- A matched word of total unrounded length `e`. -/
inductive Noise : Multiset X → ℝ → Prop
  | nil : Noise 0 0
  | pair (x y : X) {m e} : Noise m e → Noise (x ::ₘ y ::ₘ m) (D.q x y + e)

/-- The edge has least rounded length among all pairs of positions. -/
def Least (s : Multiset X) (x y : X) : Prop :=
  ∀ a b u, s = a ::ₘ b ::ₘ u → D.w x y ≤ D.w a b

/-- A complete greedy pairing of rounded cost `c`. -/
inductive Sweep : Multiset X → ℝ → Prop
  | nil : Sweep 0 0
  | pair (x y : X) {m c} : D.Least (x ::ₘ y ::ₘ m) x y → Sweep m c →
    Sweep (x ::ₘ y ::ₘ m) (D.w x y + c)

variable {D} {m s : Multiset X} {x y : X} {e c : ℝ}

/-- Rounded costs are nonnegative. -/
theorem wn (D : Gauge X) (x y : X) : 0 ≤ D.w x y :=
  (D.nonneg x y).trans (D.lower x y)

/-- A pair of equal letters costs nothing. -/
@[simp] theorem self (D : Gauge X) (x : X) : D.w x x = 0 :=
  le_antisymm ((D.upper _ _).trans (by rw [(D.zero x x).mpr rfl, mul_zero])) (D.wn x x)

/-- Only a pair of equal letters costs nothing. -/
theorem positive (D : Gauge X) {x y : X} (h : x ≠ y) : 0 < D.w x y :=
  ((D.nonneg _ _).lt_of_ne (Ne.symm (mt (D.zero x y).mp h))).trans_le (D.lower _ _)

/-- Lengths of matchings are nonnegative. -/
theorem Noise.nonneg (h : D.Noise m e) : 0 ≤ e := by
  induction h with
  | nil => exact le_rfl
  | pair x y _ ih => exact add_nonneg (D.nonneg _ _) ih

/-- Matchings concatenate. -/
theorem Noise.add (h : D.Noise m e) (k : D.Noise s c) : D.Noise (m + s) (e + c) := by
  induction h with
  | nil => simpa using k
  | pair x y _ ih => rw [cons_add, cons_add, add_assoc]; exact .pair x y ih

/-- Expose the partner of any prescribed letter. -/
theorem Noise.pop (h : D.Noise m e) (hx : x ∈ m) :
    ∃ a u b, m = x ::ₘ a ::ₘ u ∧ e = D.q x a + b ∧ D.Noise u b := by
  induction h with
  | nil => simp at hx
  | @pair y z t r ht ih =>
    simp only [mem_cons] at hx
    rcases hx with rfl | rfl | hx
    · exact ⟨z, t, r, rfl, rfl, ht⟩
    · exact ⟨y, t, r, cons_swap _ _ _, D.symm _ _ ▸ rfl, ht⟩
    · obtain ⟨a, u, b, rfl, rfl, hu⟩ := ih hx
      refine ⟨a, _, _, ?_, ?_, .pair y z hu⟩
      · rw [cons_swap z x, cons_swap y x, cons_swap z a, cons_swap y a]
      · ac_rfl

/-- A greedy pairing is in particular a matching. -/
theorem Sweep.noise (h : D.Sweep m c) : ∃ e ≤ c, D.Noise m e := by
  induction h with
  | nil => exact ⟨0, le_rfl, .nil⟩
  | pair x y _ _ ih =>
    obtain ⟨e, he, hn⟩ := ih
    exact ⟨_, add_le_add (D.lower x y) he, .pair x y hn⟩

/-- A greedy edge exists as soon as the word contains two positions. -/
theorem greedy (D : Gauge X) (x y : X) (m : Multiset X) :
    ∃ a b u, x ::ₘ y ::ₘ m = a ::ₘ b ::ₘ u ∧ D.Least (x ::ₘ y ::ₘ m) a b := by
  classical
  let s := x ::ₘ y ::ₘ m
  let P := {p : X × X | ∃ u, s = p.1 ::ₘ p.2 ::ₘ u}
  have hf : P.Finite := (s.toFinset.finite_toSet.prod s.toFinset.finite_toSet).subset (by
    rintro ⟨a,b⟩ ⟨u, h⟩
    change s = a ::ₘ b ::ₘ u at h
    simp [h])
  obtain ⟨⟨a,b⟩, ⟨u, hu⟩, hmin⟩ :=
    P.exists_min_image (fun p ↦ D.w p.1 p.2) hf ⟨(x, y), m, rfl⟩
  refine ⟨a, b, u, hu, fun i j r hr ↦ ?_⟩
  exact hmin (i, j) ⟨r, hr⟩

/-- Lift a pair of positions through a map of letters. -/
theorem lift_pair {f : X → X} (h : s.map f = x ::ₘ y ::ₘ m) :
    ∃ a b u, s = a ::ₘ b ::ₘ u ∧ f a = x ∧ f b = y ∧ u.map f = m := by
  classical
  obtain ⟨a, ha, rfl, ht⟩ := (map_eq_cons _ _ _ _).mpr h
  obtain ⟨b, hb, rfl, hu⟩ := (map_eq_cons _ _ _ _).mpr ht
  exact ⟨a, b, _, by rw [cons_erase hb, cons_erase ha], rfl, rfl, hu⟩

/-- Preserving all costs on the word preserves all possible greedy sums. -/
theorem sweep_map {f : X → X} (h : ∀ x ∈ s, ∀ y ∈ s, D.w (f x) (f y) = D.w x y) :
    D.Sweep (s.map f) c ↔ D.Sweep s c := by
  have least {t : Multiset X} {a b : X} (H : ∀ x ∈ t, ∀ y ∈ t, D.w (f x) (f y) = D.w x y)
      (ha : a ∈ t) (hb : b ∈ t) :
      D.Least (t.map f) (f a) (f b) ↔ D.Least t a b := by
    constructor
    · intro k i j r hr
      rw [← H a ha b hb, ← H i (by simp [hr]) j (by simp [hr])]
      exact k _ _ (r.map f) (by simp [hr])
    · intro k i j r hr
      obtain ⟨p, q, u, hu, rfl, rfl, -⟩ := lift_pair hr
      rw [H a ha b hb, H p (by simp [hu]) q (by simp [hu])]
      exact k p q u hu
  constructor
  · intro k
    generalize he : s.map f = t at k
    induction k generalizing s with
    | nil => simp only [map_eq_zero] at he; subst s; exact .nil
    | @pair x y u c hm _ ih =>
      obtain ⟨a, b, v, rfl, rfl, rfl, rfl⟩ := lift_pair he
      rw [h a (by simp) b (by simp)]
      apply Sweep.pair
      · exact (least h (by simp) (by simp)).mp (by simpa using hm)
      · exact ih (fun x hx y hy ↦ h x (by simp [hx]) y (by simp [hy])) rfl
  · intro k
    induction k with
    | nil => simpa using (show D.Sweep (0 : Multiset X) 0 from .nil)
    | pair a b hm _ ih =>
      rw [← h a (by simp) b (by simp), map_cons, map_cons]
      apply Sweep.pair
      · simpa using (least h (by simp) (by simp)).mpr hm
      · exact ih (fun x hx y hy ↦ h x (by simp [hx]) y (by simp [hy]))

end Gauge
end TopologyByExample.OpenProblems.Resolved.Pairing
