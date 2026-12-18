/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.FiniteT0SmallSplitting
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Two colours from families of cones

Colour the maxima with the middle points assigned to upper cones and
the minima with the middle points assigned to lower cones. A single cone
always admits a potential. Potentials on two cones can be matched by left
multiplication if the cones intersect in at most one point.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset.SmallSplitting

open EdgePath Set

variable {X G : Type} [PartialOrder X] [Group G] {L : Edge X → G}

/-- Cover the middle points by initial vertices of upward stars and terminal
vertices of downward stars. On each family the labels admit a potential. -/
theorem split_of_stars (P Q : Set X)
    (cover : ∀ x, ¬ IsMax x → ¬ IsMin x → x ∈ P ∨ x ∈ Q)
    (up : ∃ u : X → G, ∀ x ∈ P, ∀ y, x ≤ y → u x * eps L x y = u y)
    (down : ∃ v : X → G, ∀ y ∈ Q, ∀ x, x ≤ y → v x * eps L x y = v y) :
    Splits L := by
  classical
  obtain ⟨u, hu⟩ := up
  obtain ⟨v, hv⟩ := down
  let c (x : X) := decide (IsMax x ∨ ¬ IsMin x ∧ x ∈ P)
  refine ⟨c, fun x ↦ if c x then u x else v x, ?_⟩
  intro x y hxy hc
  rcases hxy.eq_or_lt with rfl | h
  · simp
  have nx : ¬ IsMax x := fun hm ↦ hm.not_lt h
  have ny : ¬ IsMin y := fun hm ↦ hm.not_lt h
  dsimp only
  by_cases hx : c x = true
  · have hy := hc.symm.trans hx
    rw [ite_eq_left hx, ite_eq_left hy]
    exact hu x ((of_decide_eq_true hx).resolve_left nx).2 y h.le
  · have hy : c y ≠ true := fun hy ↦ hx (hc.trans hy)
    rw [ite_eq_right hx, ite_eq_right hy]
    have hy' : ¬ (IsMax y ∨ ¬ IsMin y ∧ y ∈ P) := mt decide_eq_true hy
    exact hv y ((cover y (fun hm ↦ hy' (.inl hm)) ny).resolve_left
      (fun hp ↦ hy' (.inr ⟨ny, hp⟩))) x h.le

/-- A common lower bound for one family of middle points and a common
upper bound for the rest suffice. -/
theorem split_of_cones (hL : IsCocycle L) (a b : X)
    (cover : ∀ x, ¬ IsMax x → ¬ IsMin x → b ≤ x ∨ x ≤ a) : Splits L := by
  apply split_of_stars (Ici b) (Iic a) cover
  · exact ⟨eps L b, fun _ hx _ h ↦ eps_mul hL hx h⟩
  · refine ⟨fun x ↦ (eps L x a)⁻¹, ?_⟩
    intro y hy x h
    rw [inv_mul_eq_iff_eq_mul, eq_mul_inv_iff_mul_eq, eps_mul hL h hy]

omit [PartialOrder X] in
private theorem glue (s t : Set X) (h : (s ∩ t).Subsingleton) (u v : X → G) :
    ∃ (w : X → G) (g : G), (∀ x ∈ s, w x = u x) ∧ ∀ x ∈ t, w x = g * v x := by
  classical
  obtain ⟨g, hg⟩ : ∃ g : G, ∀ x ∈ s ∩ t, u x = g * v x := by
    by_cases ne : (s ∩ t).Nonempty
    · obtain ⟨x, hx⟩ := ne
      refine ⟨u x * (v x)⁻¹, fun y hy ↦ ?_⟩
      rw [h hy hx, inv_mul_cancel_right]
    · exact ⟨1, fun x hx ↦ (ne ⟨x, hx⟩).elim⟩
  refine ⟨fun x ↦ if x ∈ s then u x else g * v x, g, fun _ hx ↦ ite_eq_left hx, ?_⟩
  intro x hx
  dsimp only
  split
  · exact hg x ⟨by assumption, hx⟩
  · rfl

/-- Two upper cones and two lower cones suffice when each pair of cones of
the same orientation intersects in at most one point. -/
theorem split_of_pairs (u v w z : X)
    (cover : ∀ x, ¬ IsMax x → ¬ IsMin x → x ∈ ({u, v, w, z} : Set X))
    (up : (Ici u ∩ Ici v).Subsingleton) (down : (Iic w ∩ Iic z).Subsingleton)
    (L : Edge X → G) : Splits L := by
  apply split_of_stars {u, v} {w, z}
  · intro x hx hy
    have := cover x hx hy
    simpa only [mem_insert_iff, mem_singleton_iff, or_assoc] using this
  · obtain ⟨r, g, ru, rv⟩ := glue _ _ up (eps L u) (eps L v)
    refine ⟨r, ?_⟩
    rintro x (rfl | h) y hy
    · rw [ru x le_rfl, ru y hy, eps_self, one_mul]
    · obtain rfl : x = v := h
      rw [rv x le_rfl, rv y hy, eps_self, mul_one]
  · obtain ⟨r, g, rw', rz⟩ := glue _ _ down (fun x ↦ (eps L x w)⁻¹) (fun x ↦ (eps L x z)⁻¹)
    refine ⟨r, ?_⟩
    rintro y (rfl | h) x hx
    · rw [rw' x hx, rw' y le_rfl, eps_self, inv_one, inv_mul_cancel]
    · obtain rfl : y = z := h
      rw [rz x hx, rz y le_rfl, eps_self, inv_one, inv_mul_cancel_right, mul_one]

assert_standard_axioms split_of_pairs

end TopologyByExample.FinitePoset.SmallSplitting
