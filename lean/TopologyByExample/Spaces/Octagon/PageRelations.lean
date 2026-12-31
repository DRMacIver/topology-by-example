/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Free
public import TopologyByExample.Spaces.Octagon.SumMaps

/-!
# First homology and boundary maps of the books

The two complementary pages already kill all of the first homology
of the common surface. In higher degrees the boundary map is injective
because every class on the surface lifts to the disjoint union of cuffs
and the spines have no higher homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon

attribute [local instance high] Prod.instModule

open Bridge

namespace Pages

variable {ι : Type} (u : ι → Bool)

/-- Attach all the boundaries to the common surface. -/
abbrev enter (ι : Type) := collect (walls ι)

/-- Attach to the disjoint family of spines. -/
abbrev exitMap := family fun i ↦ attaching (u i)

/-- The boundary map with values in the disjoint union of surfaces. -/
abbrev connecting (n : ℕ) := delta (enter ι) (exitMap u) n

theorem enter_surjective (ι : Type) [Nonempty ι] (n : ℕ) :
    Surjective (hmap (enter ι) n) := by
  let i : ι := Classical.arbitrary _
  intro z
  exact ⟨hmap (summand (fun _ ↦ Surface) i) n z,
    (hmap_collect (walls ι) n i z).trans (hmap_id n z)⟩

theorem complementary (i j : ι) (hi : u i = false) (hj : u j = true)
    (z : H Surface 1) : Bridge.relation (enter ι) (exitMap u) 1 z := by
  obtain ⟨x, y, rfl, hx, hy⟩ := project_span z
  have hi' : hmap (attaching (u i)) 1 x = 0 := by rw [hi]; exact hx
  have hj' : hmap (attaching (u j)) 1 y = 0 := by rw [hj]; exact hy
  refine ⟨hmap (summand (fun _ ↦ Surface) i) 1 x + hmap (summand (fun _ ↦ Surface) j) 1 y,
    ?_, ?_⟩
  · rw [enter, map_add, hmap_collect, hmap_collect, walls, walls, hmap_id, hmap_id]
  rw [exitMap, map_add, hmap_family, hmap_family, hi', hj', map_zero, map_zero, add_zero]

end Pages

namespace Double

open Pages

theorem vanish_one : Subsingleton (H Double 1) :=
  vanish_first (enter Bool) (exitMap id)
    (two_injective _ 0 fun _ ↦ (hmap_zero_bijective _).1)
    (two_surjective _ 1 fun i ↦ project_surjective i)
    (complementary id false true rfl rfl)

theorem cores_vanish (n : ℕ) : Subsingleton (H (Σ b, Core b) (n + 2)) := by
  have := core_vanish false n
  have := core_vanish true n
  exact (twoH Core (n + 2)).surjective.subsingleton

theorem connecting_injective (n : ℕ) : Injective (connecting (id : Bool → Bool) (n + 1)) := by
  have : Subsingleton (H (Σ i : Bool, Core (id i)) (n + 1 + 1)) := cores_vanish n
  exact delta_injective_of_span _ _ _ (enter_surjective _ _)

theorem vanish (n : ℕ) : Subsingleton (H Double (n + 4)) := by
  have := Surface.vanish n
  have : Subsingleton (H (Σ _ : Bool, Surface) (n + 3)) :=
    (twoH (fun _ ↦ Surface) (n + 3)).surjective.subsingleton
  exact (connecting_injective (n + 2)).subsingleton

theorem vanish_two : Subsingleton (H Double 2) := by
  have hz (z : H Double 2) : z = 0 := by
    obtain ⟨⟨x, y⟩, he⟩ := (twoH (fun _ ↦ Surface) 1).surjective (connecting id 1 z)
    obtain ⟨hl, hr⟩ := delta_zero (enter Bool) (exitMap id) 1 z
    rw [← he, enter, two_collect, walls, walls, hmap_id, hmap_id] at hl
    rw [← he, exitMap, two_family, map_eq_zero_iff _ (twoH _ _).injective] at hr
    have hx : project false x = 0 := congrArg Prod.fst hr
    have hy : project true y = 0 := congrArg Prod.snd hr
    obtain rfl : y = -x := eq_neg_of_add_eq_zero_right hl
    rw [map_neg, neg_eq_zero] at hy
    apply connecting_injective 0
    rw [← he, project_vanish x hx hy, neg_zero, map_zero]
    exact map_zero _
  exact ⟨fun x y ↦ (hz x).trans (hz y).symm⟩

end Double

namespace Book

open Pages

theorem vanish_one : Subsingleton (H Book 1) :=
  vanish_first (enter Side) (exitMap Prod.fst)
    (four_injective _ 0 fun _ ↦ (hmap_zero_bijective _).1)
    (four_surjective _ 1 fun i ↦ project_surjective i.1)
    (complementary Prod.fst (false, false) (true, false) rfl rfl)

theorem cores_vanish (n : ℕ) : Subsingleton (H (Σ i : Side, Core i.1) (n + 2)) := by
  have := core_vanish false n
  have := core_vanish true n
  exact (fourH (fun i ↦ Core i.1) (n + 2)).surjective.subsingleton

theorem connecting_injective (n : ℕ) :
    Injective (connecting (Prod.fst : Side → Bool) (n + 1)) := by
  have := cores_vanish n
  exact delta_injective_of_span _ _ _ (enter_surjective _ _)

theorem vanish (n : ℕ) : Subsingleton (H Book (n + 4)) := by
  have := Surface.vanish n
  have : Subsingleton (H (Σ _ : Side, Surface) (n + 3)) :=
    (fourH (fun _ ↦ Surface) (n + 3)).surjective.subsingleton
  exact (connecting_injective (n + 2)).subsingleton

theorem free_two : Module.Free ℤ (H Book 2) := by
  have := Surface.free 1
  have := Surface.finite_one
  have : Module.Free ℤ (H (Σ _ : Side, Surface) 1) :=
    Module.Free.of_equiv (fourH (fun _ ↦ Surface) 1)
  have : Module.Finite ℤ (H (Σ _ : Side, Surface) 1) :=
    Module.Finite.equiv (fourH (fun _ ↦ Surface) 1)
  exact free_of_injective _ (connecting_injective 0)

end Book

end TopologyByExample.CWOctagon
