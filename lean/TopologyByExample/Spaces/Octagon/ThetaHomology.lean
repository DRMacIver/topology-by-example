/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.GraphBoundary

/-!
# The three cycles of the theta graph

The oriented two-edge circles generate its integral first homology.
The only relation is that their sum vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Bridge Parallel

/-- Oriented class of the circle omitting the specified edge. -/
def alpha (i : Fin 3) : H Theta 1 := hmap (cuff i) 1 generator

theorem count_alpha (i : Fin 3) :
    count (Fin 3) (alpha i) = tag (next i false) - tag (next i true) := by
  let a := collect fun j ↦ summand (fun _ : Fin 3 ↦ Unit) (next i j)
  have h : hmap a 0 (count Bool generator) = count (Fin 3) (alpha i) :=
    delta_map (f := pole Bool) (g := pole Bool) (f' := pole (Fin 3)) (g' := pole (Fin 3))
      (.id _) (.id _) a (fun _ ↦ rfl) (fun _ ↦ rfl) 0 generator
  rw [← h, count_generator, map_sub, tag, tag, ← hmap_comp, ← hmap_comp]
  rfl

theorem count_alpha₀ : count (Fin 3) (alpha 0) =
    tag (1 : Fin 3) - tag (2 : Fin 3) := count_alpha 0
theorem count_alpha₁ : count (Fin 3) (alpha 1) =
    tag (2 : Fin 3) - tag (0 : Fin 3) := count_alpha 1
theorem count_alpha₂ : count (Fin 3) (alpha 2) =
    tag (0 : Fin 3) - tag (1 : Fin 3) := count_alpha 2

theorem alpha_sum : alpha 0 + (alpha 1 + alpha 2) = 0 := by
  apply count_inj
  rw [map_add, map_add, count_alpha₀, count_alpha₁, count_alpha₂, map_zero]
  abel

theorem count_triple (a b c : ℤ) :
    count (Fin 3) (a • alpha 0 + (b • alpha 1 + c • alpha 2)) =
      threeH (fun _ ↦ Unit) 0 ((c - b) • pointClass Unit,
        (a - c) • pointClass Unit, (b - a) • pointClass Unit) := by
  rw [map_add, map_add, map_zsmul, map_zsmul, map_zsmul, count_alpha₀, count_alpha₁,
    count_alpha₂, threeH_apply, map_zsmul, map_zsmul, map_zsmul]
  simp only [tag, zsmul_sub, sub_zsmul]
  abel

theorem alpha_relation (a b c : ℤ) :
    a • alpha 0 + (b • alpha 1 + c • alpha 2) = 0 ↔ a = b ∧ b = c := by
  constructor
  · intro h
    have he := count_triple a b c
    rw [h, map_zero, eq_comm, map_eq_zero_iff _ (threeH _ _).injective] at he
    have h₀ : (c - b) • pointClass Unit = 0 := congrArg Prod.fst he
    have h₂ : (b - a) • pointClass Unit = 0 := congrArg (fun z ↦ z.2.2) he
    exact ⟨(sub_eq_zero.mp ((point_generator Unit).cancel h₂)).symm,
      (sub_eq_zero.mp ((point_generator Unit).cancel h₀)).symm⟩
  rintro ⟨rfl, rfl⟩
  rw [← zsmul_add, ← zsmul_add, alpha_sum, zsmul_zero]

theorem alpha_span (z : H Theta 1) : ∃ a b : ℤ, a • alpha 0 + b • alpha 1 = z := by
  obtain ⟨⟨x, y, w⟩, he⟩ := (threeH (fun _ ↦ Unit) 0).surjective (count (Fin 3) z)
  obtain ⟨a, rfl⟩ := (point_generator Unit).2 x
  obtain ⟨b, rfl⟩ := (point_generator Unit).2 y
  obtain ⟨c, rfl⟩ := (point_generator Unit).2 w
  dsimp only at he
  have h := count_zero z
  rw [← he, threeH_apply, map_add, map_add, ← hmap_comp, ← hmap_comp, ← hmap_comp,
    map_zsmul, map_zsmul, map_zsmul, point_map, point_map, point_map, ← add_zsmul, ← add_zsmul] at h
  have h' := (point_generator Unit).cancel h
  have hm := count_triple b (-a) 0
  rw [zero_zsmul, add_zero, show 0 - -a = a by omega, sub_zero, show -a - b = c by omega, he] at hm
  exact ⟨b, -a, count_inj _ hm⟩

end TopologyByExample.CWOctagon
