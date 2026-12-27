/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Fundamental
public import TopologyByExample.Theorems.CellLike.Cross

/-!
# The relative product with a simplex

Crossing with the fundamental relative cochain identifies the cohomology
of a pair with the cohomology of its product with a simplex relative to
the boundary. Prove both directions by lifting through the acyclic horn
pair. No finiteness of the second space or its cohomology is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Cell

variable {X : SSet.{0}} {A : X.Subcomplex} {a : Co X} {p : ℕ}

theorem snd_along_zero (X : SSet.{0}) :
    snd (Simplex 0) X ≫ along (0 : Fin 1) X = 𝟙 _ := by
  apply CartesianMonoidalCategory.hom_ext
  · exact SSet.stdSimplex.ext₀
  · rfl

theorem rel_along_zero {z : Co (Simplex 0 ⊗ X)} (h : Rel (wall 0 A) z) :
    Rel A (pull (along (0 : Fin 1) X) z) :=
  rel_iff.mpr fun t ht ↦ rel_iff.mp h (t.map _) (Or.inl ⟨Set.mem_univ _, ht⟩)

theorem pull_fund_zero (a : Co X) :
    pull (along (0 : Fin 1) X) (cross (fund 0) a) = a := by
  rw [fund_zero, cross_unit_left, ← pull_comp, along_snd, pull_id]

theorem pull_opposite_facet (p : ℕ) (a : Co X) :
    pull (opposite p X) (cross (facet p) a) = cross (fund p) a := by
  rw [opposite, pull_cross_left, facet_pull]

theorem d_cross_facet (p : ℕ) (ha : d a = 0) :
    d (cross (facet p) a) = cross (fund (p + 1)) a := by
  rw [d_cross, d_facet, ha, map_zero, add_zero]

/-- Every relative cocycle is cohomologous, relatively, to an external product. -/
theorem decompose {z : Co (Simplex p ⊗ X)} (h : Rel (wall p A) z) (hz : d z = 0) :
    ∃ a, Rel A a ∧ d a = 0 ∧ ∃ u, Rel (wall p A) u ∧ z = cross (fund p) a + d u := by
  induction p with
  | zero =>
    refine ⟨_, rel_along_zero h, by rw [d_pull, hz, map_zero], 0, Rel.zero _, ?_⟩
    rw [fund_zero, cross_unit_left, ← pull_comp, snd_along_zero, pull_id, map_zero, add_zero]
  | succ p ih =>
    obtain ⟨w, hw, hwz⟩ := side_acyclic (side_of_wall h) hz
    obtain ⟨a, ha, hda, v, hv, hvw⟩ := ih (side_pull hw)
      (by rw [d_pull, hwz, opposite_zero h])
    obtain ⟨t, ht, htv⟩ := side_extend hv
    refine ⟨a, ha, hda, w + (cross (facet p) a + d t), ?_, ?_⟩
    · apply wall_of_side (hw.add (((rel_facet p).cross_pair ha).add ht.on_d))
      rw [map_add, map_add, pull_opposite_facet, ← d_pull, htv, hvw, twice_zero]
    · rw [map_add, map_add, hwz, d_cross_facet p hda, d_d, add_zero, add_comm z, cancel_left]

/-- If an external product bounds relatively, then so does the other factor. -/
theorem reflect (h : Rel A a) (ha : d a = 0) {u : Co (Simplex p ⊗ X)}
    (hu : Rel (wall p A) u) (he : d u = cross (fund p) a) : ∃ v, Rel A v ∧ d v = a := by
  induction p with
  | zero =>
    refine ⟨_, rel_along_zero hu, ?_⟩
    rw [d_pull, he, pull_fund_zero]
  | succ p ih =>
    obtain ⟨t, ht, he'⟩ := side_acyclic
      ((side_of_wall hu).add ((rel_facet p).cross_pair h))
      (by rw [map_add, he, d_cross_facet p ha, twice_zero])
    apply ih (side_pull ht)
    rw [d_pull, he', map_add, opposite_zero hu, pull_opposite_facet, zero_add]

/-- Uniqueness of the class of the second factor. -/
theorem unique (h : Rel A a) (ha : d a = 0) {b : Co X} (g : Rel A b) (hb : d b = 0)
    {u : Co (Simplex p ⊗ X)} (hu : Rel (wall p A) u)
    (he : cross (fund p) a = cross (fund p) b + d u) :
    ∃ v, Rel A v ∧ a = b + d v := by
  obtain ⟨v, hv, hv'⟩ := reflect (h.add g) (by rw [map_add, ha, hb, add_zero]) hu
    (by rw [map_add, he, add_comm _ (d u), cancel_right])
  exact ⟨v, hv, by rw [hv', add_comm a b, cancel_left]⟩

end Cell

end TopologyByExample.CellLike
