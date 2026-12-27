/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinWord

/-!
# Reduction in the enlarged subgroup

Right multiplication changes only the beginning of the traversal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

variable {G : Subgroup Motion} {f x : Motion}

theorem Express.old (h : Express G f x) {g : Motion} (hg : g ∈ G) :
    Express G f (x * g) := by
  obtain ⟨a, w, hw, rfl⟩ := h
  exact ⟨a * ⟨g, hg⟩, w, hw, (mul_assoc _ _ _).symm⟩

theorem cancel {b d : Bool} (h : b ≠ d) (f : Motion) : act d f * act b f = 1 := by
  cases b <;> cases d <;> simp_all

theorem Express.next (h : Express G f x) (b : Bool) : Express G f (x * act b f) := by
  obtain ⟨a, w, hw, rfl⟩ := h
  by_cases hc : Compatible b a w
  · exact ⟨1, (b, a) :: w, ⟨hc, hw⟩, by simp [word_cons]⟩
  cases w with
  | nil => exact (hc trivial).elim
  | cons letter w =>
    obtain ⟨d, g⟩ := letter
    have hn := not_or.mp (show ¬(b = d ∨ a.val ≠ 1) from hc)
    have he := not_not.mp hn.2
    refine ⟨g, w, hw.2, ?_⟩
    rw [word_cons, he, mul_one, mul_assoc, cancel hn.1, mul_one]

theorem reduced_form (h : x ∈ enlarged G f) : Express G f x := by
  refine Subgroup.closure_induction_right (s := insert f (G : Set Motion))
    (p := fun y _ ↦ Express G f y) ?_ ?_ ?_ h
  · exact ⟨1, [], trivial, by simp⟩
  · rintro y _ z (rfl | hz) hy
    · exact hy.next true
    · exact hy.old hz
  · rintro y _ z (rfl | hz) hy
    · exact hy.next false
    · exact hy.old (G.inv_mem hz)

theorem enlarged_le (G : Subgroup Motion) (f : Motion) : G ≤ enlarged G f :=
  fun _ h ↦ Subgroup.subset_closure (Or.inr h)

theorem enlarged_mem (G : Subgroup Motion) (f : Motion) : f ∈ enlarged G f :=
  Subgroup.subset_closure (Or.inl rfl)

theorem countable_enlarged [Countable G] (f : Motion) : Countable (enlarged G f) := by
  apply countable_coe_iff.mpr
  refine (Set.countable_range (fun t : G × Steps G ↦ word t.1 t.2 f)).mono ?_
  intro g hg
  obtain ⟨a, w, _, he⟩ := reduced_form hg
  exact ⟨(a, w), he⟩

end TopologyByExample.VerticalBernstein
