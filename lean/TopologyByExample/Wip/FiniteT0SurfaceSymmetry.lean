/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart01
public import TopologyByExample.Slices.FiniteT0.BundlePart03
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Free involutions on four sixteen-point surface orders

The incidence lists use the labelling in Case 2.1 of the proof of Theorem 6.10
of Cianci and Ottina, *Poset splitting and minimality of finite models*
(arXiv:1512.06088, pp. 29–30). In their notation the diagonal choices are
the torus orders and the two off-diagonal choices are the Klein bottle orders.
We check the symmetries of the explicit orders here. The classification of
the surface models is a separate result.

Number the points from zero in the order c₁,…,c₄, b₁,…,b₈, a₁,…,a₄.
Both involutions exchange c₁ with c₂ and c₃ with c₄. For the first upper
incidence pattern the remaining transpositions are (17)(28)(34)(56) on
the b indices and (13)(24) on the a indices. For the second they are
(12)(36)(45)(78) and (12)(34), respectively.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.SurfaceSymmetry

/-- The point bₖ covers cᵢ and cⱼ. The arguments are one-based indices. -/
def middle (k i j : ℕ) : ℕ := 2 ^ (3 + k) + 2 ^ (i - 1) + 2 ^ (j - 1)

/-- The point aₖ covers four specified middle points and dominates all four minima. -/
def upper (k i j r s : ℕ) : ℕ :=
  2 ^ (11 + k) + 2 ^ (3 + i) + 2 ^ (3 + j) + 2 ^ (3 + r) + 2 ^ (3 + s) + 15

/-- The two Boolean choices specify the upper and lower incidence patterns. -/
def rows (i j : Bool) : List ℕ :=
  [1, 2, 4, 8] ++
  (if i then
    [middle 1 1 3, middle 2 2 4, middle 3 3 4, middle 4 1 2,
     middle 5 1 2, middle 6 3 4, middle 7 1 (if j then 4 else 3),
     middle 8 2 (if j then 3 else 4)]
   else
    [middle 1 1 2, middle 2 3 4, middle 3 1 3, middle 4 2 4,
     middle 5 1 (if j then 4 else 3), middle 6 2 (if j then 3 else 4),
     middle 7 1 2, middle 8 3 4]) ++
  [upper 1 1 2 3 4, upper 2 1 2 5 6, upper 3 3 (if i then 5 else 4) 7 8,
   upper 4 (if i then 4 else 5) 6 7 8]

/-- The four surface orders in the numbering of Theorem 6.10. -/
def code (i j : Bool) : Code := ⟨rows i j, by cases i <;> cases j <;> decide +kernel⟩

theorem card (i j : Bool) : Nat.card (code i j).Space = 16 := by
  rw [Code.natCard_space]
  cases i <;> cases j <;> rfl

/-- The images of the sixteen labels. Only the first parameter matters. -/
def images (i : Bool) : List ℕ :=
  if i then [1, 0, 3, 2, 5, 4, 9, 8, 7, 6, 11, 10, 13, 12, 15, 14]
  else [1, 0, 3, 2, 10, 11, 7, 6, 9, 8, 4, 5, 14, 15, 12, 13]

/-- An involution preserving the three levels. -/
def flip (i j : Bool) (x : (code i j).Space) : (code i j).Space :=
  ⟨(images i).getD x.val 0, (show ∀ y : (code i j).Space,
    (images i).getD y.val 0 < (code i j).n by cases i <;> cases j <;> decide +kernel) x⟩

theorem flip_twice (i j : Bool) : ∀ x, flip i j (flip i j x) = x := by
  cases i <;> cases j <;> decide +kernel

theorem flip_free (i j : Bool) : ∀ x, flip i j x ≠ x := by
  cases i <;> cases j <;> decide +kernel

theorem flip_order (i j : Bool) : ∀ x y, flip i j x ≤ flip i j y ↔ x ≤ y := by
  cases i <;> cases j <;> decide +kernel

/-- The free involution as a homeomorphism of the upper-set topology. -/
def reflection (i j : Bool) : (code i j).Space ≃ₜ (code i j).Space :=
  toHomeomorph ⟨flip i j, flip i j, flip_twice i j, flip_twice i j⟩ (flip_order i j)

/-- All four orders fail the homeomorphism fixed-point property. -/
theorem not_hfpp (i j : Bool) : ¬ HomeomorphismFixedPointProperty (code i j).Space := by
  intro h
  obtain ⟨x, hx⟩ := h.out (reflection i j)
  exact flip_free i j x hx

/-- Transfer the obstruction along any identification with one of the four models. -/
theorem not_hfpp_of_homeomorph {X : Type} [TopologicalSpace X]
    (h : ∃ i j, Nonempty (X ≃ₜ (code i j).Space)) : ¬ HomeomorphismFixedPointProperty X := by
  obtain ⟨i, j, ⟨e⟩⟩ := h
  exact mt (Homeomorph.homeomorphismFixedPointProperty_iff e).mp (not_hfpp i j)

assert_standard_axioms not_hfpp
assert_standard_axioms not_hfpp_of_homeomorph

end TopologyByExample.FinitePoset.SurfaceSymmetry
