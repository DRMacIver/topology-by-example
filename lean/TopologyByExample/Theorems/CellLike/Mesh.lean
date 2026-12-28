/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Average
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Mesh estimates for a barycentric map

A bound on the distances of comparable vertex images
holds on each simplex. Two points sharing a positive
coordinate enjoy a strictly better bound, measured by
the product of their masses there.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

/-- Positive vertices of x are comparable with positive vertices of y. -/
def Common (x y : Poly P) : Prop :=
  ∀ i, 0 < x.weight i → ∀ j, 0 < y.weight j → i ≤ j ∨ j ≤ i

/-- Closed star of a vertex. -/
def star (p : P) : Set (Poly P) :=
  {x | ∀ i, 0 < x.weight i → i ≤ p ∨ p ≤ i}

theorem star_of_pos {x : Poly P} {p : P} (h : 0 < x.weight p) : x ∈ star p :=
  fun _ hi ↦ x.weight_comparable hi h

theorem common_pt {x : Poly P} {p : P} (h : x ∈ star p) : Common x (pt p) := by
  intro i hi j hj
  rw [pt_pos.mp hj]
  exact h i hi

/-- The maximum distance across an edge is at most d. -/
def Mesh (f : Poly P → Poly Q) (d : ℝ) : Prop :=
  ∀ i j, i ≤ j → gap (f (pt i)) (f (pt j)) ≤ d

namespace Mesh

variable {f : Poly P → Poly Q} {x y : Poly P} {d : ℝ}

theorem two (f : Poly P → Poly Q) : Mesh f 2 := fun _ _ _ ↦ gap_le_two _ _

theorem comparable (h : Mesh f d) {i j : P} (e : i ≤ j ∨ j ≤ i) :
    gap (f (pt i)) (f (pt j)) ≤ d := by
  rcases e with e | e
  · exact h i j e
  · rw [gap_comm]
    exact h j i e

theorem one (h : Mesh f d) (hf : Bary f) (hc : Common x y)
    (i : P) (hi : 0 < x.weight i) : gap (f (pt i)) (f y) ≤ d := by
  rw [gap_comm]
  refine (hf.gap_avg _ _).trans (avg_le ?_)
  intro j hj
  exact h.comparable (hc i hi j hj).symm

theorem pair (h : Mesh f d) (hf : Bary f) (hc : Common x y) :
    gap (f x) (f y) ≤ d :=
  (hf.gap_avg _ _).trans (avg_le (h.one hf hc))

theorem same_star (h : Mesh f d) (hf : Bary f) {p : P} (hx : x ∈ star p) (hy : y ∈ star p) :
    gap (f x) (f y) ≤ d + d :=
  (gap_triangle _ (f (pt p)) _).trans (add_le_add (h.pair hf (common_pt hx))
    ((gap_comm _ _).trans_le (h.pair hf (common_pt hy))))

theorem improve (h : Mesh f d) (hf : Bary f) (hc : Common x y)
    (p : P) (hp : 0 < x.weight p) :
    gap (f x) (f y) ≤ (1 - x.weight p * y.weight p) * d := by
  have e : gap (f (pt p)) (f y) ≤ d - y.weight p * d := by
    have hb (i : P) (hi : 0 < y.weight i) : gap (f (pt i)) (f (pt p)) ≤ d :=
      h.comparable (hc p hp i hi).symm
    have he := avg_le_at hb p
    rw [gap_self, sub_zero] at he
    rw [gap_comm]
    exact (hf.gap_avg _ _).trans he
  refine ((hf.gap_avg _ _).trans (avg_le_at (h.one hf hc) p)).trans ?_
  have he := mul_le_mul_of_nonneg_left (show y.weight p * d ≤ d - gap (f (pt p)) (f y)
    from by linarith) hp.le
  linarith

end Mesh

end Poly

end TopologyByExample.CellLike
