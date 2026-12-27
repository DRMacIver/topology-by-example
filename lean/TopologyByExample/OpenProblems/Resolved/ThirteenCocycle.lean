/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ThirteenVertices
import TopologyByExample.OpenProblems.Resolved.GroupCocycle
import Mathlib.Tactic

/-!
# A cocycle with values in the permutations of five letters

On the complex with thirteen vertices there is a function on the pairs of vertices with values in
the permutations of five letters which satisfies the cocycle equation on each triangle and has a
nontrivial product along a closed path of three edges. So the realization of the complex is not an
absolute extensor for the square.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.ThirteenVertices

open QagtPartQ1 Cocycle

/-- The permutations on some of the edges, as functions. -/
def tab : Fin 13 → Fin 13 → Fin 5 → Fin 5
  | 1, 2 => ![1, 2, 3, 4, 0]
  | 1, 3 => ![3, 0, 4, 2, 1]
  | 1, 4 => ![4, 3, 1, 0, 2]
  | 1, 6 => ![4, 3, 1, 0, 2]
  | 1, 8 => ![1, 2, 3, 4, 0]
  | 1, 9 => ![3, 0, 4, 2, 1]
  | 2, 1 => ![4, 0, 1, 2, 3]
  | 2, 3 => ![1, 3, 0, 4, 2]
  | 2, 4 => ![2, 4, 3, 1, 0]
  | 2, 5 => ![1, 3, 0, 4, 2]
  | 2, 7 => ![4, 0, 1, 2, 3]
  | 2, 9 => ![2, 4, 3, 1, 0]
  | 3, 1 => ![1, 4, 3, 0, 2]
  | 3, 2 => ![2, 0, 4, 1, 3]
  | 3, 4 => ![3, 2, 0, 4, 1]
  | 3, 6 => ![2, 0, 4, 1, 3]
  | 3, 7 => ![3, 2, 0, 4, 1]
  | 3, 10 => ![1, 4, 3, 0, 2]
  | 4, 1 => ![3, 2, 4, 1, 0]
  | 4, 2 => ![4, 3, 0, 2, 1]
  | 4, 3 => ![2, 4, 1, 0, 3]
  | 4, 5 => ![3, 2, 4, 1, 0]
  | 4, 8 => ![2, 4, 1, 0, 3]
  | 4, 10 => ![4, 3, 0, 2, 1]
  | 4, 11 => ![3, 2, 4, 1, 0]
  | 4, 12 => ![3, 2, 4, 1, 0]
  | 5, 2 => ![2, 0, 4, 1, 3]
  | 5, 4 => ![4, 3, 1, 0, 2]
  | 6, 1 => ![3, 2, 4, 1, 0]
  | 6, 3 => ![1, 3, 0, 4, 2]
  | 7, 2 => ![1, 2, 3, 4, 0]
  | 7, 3 => ![2, 4, 1, 0, 3]
  | 8, 1 => ![4, 0, 1, 2, 3]
  | 8, 4 => ![3, 2, 0, 4, 1]
  | 9, 1 => ![1, 4, 3, 0, 2]
  | 9, 2 => ![4, 3, 0, 2, 1]
  | 10, 3 => ![3, 0, 4, 2, 1]
  | 10, 4 => ![2, 4, 3, 1, 0]
  | 11, 4 => ![4, 3, 1, 0, 2]
  | 12, 4 => ![4, 3, 1, 0, 2]
  | _, _ => id

theorem tab_inv : ∀ u v x, tab v u (tab u v x) = x := by
  decide +kernel

/-- The permutations on the pairs of vertices. -/
def prm (u v : Fin 13) : Equiv.Perm (Fin 5) := ⟨tab u v, tab v u, tab_inv u v, tab_inv v u⟩

theorem prm_self (u : Fin 13) : prm u u = 1 := by
  have h : ∀ u x, tab u u x = x := by decide +kernel
  exact Equiv.ext fun x ↦ h u x

theorem prm_symm (u v : Fin 13) : prm v u = (prm u v)⁻¹ := rfl

theorem prm_mul {u v w : Fin 13} (h : {u, v, w} ∈ cpl) : prm u v * prm v w = prm u w := by
  have key : ∀ p ∈ trl, ∀ x, tab p.1 p.2.1 (tab p.2.1 p.2.2 x) = tab p.1 p.2.2 x := by
    decide +kernel
  obtain ⟨p, hp, hs⟩ := exists_of_mem_cpl h
  have h1 : prm p.1 p.2.2 = prm p.1 p.2.1 * prm p.2.1 p.2.2 :=
    Equiv.ext fun x ↦ (key p hp x).symm
  have h2 := prm_symm p.1 p.2.1
  have h3 := prm_symm p.2.1 p.2.2
  have h4 := prm_symm p.1 p.2.2
  rcases mem_fin.1 (hs (by simp : u ∈ _)) with rfl | rfl | rfl <;>
    rcases mem_fin.1 (hs (by simp : v ∈ _)) with rfl | rfl | rfl <;>
    rcases mem_fin.1 (hs (by simp : w ∈ _)) with rfl | rfl | rfl <;>
    simp [h1, h2, h3, h4, prm_self]

/-- The realization of the complex is not an absolute extensor for the square. -/
public theorem not_isAbsExtensor_square :
    ¬ IsAbsExtensor (Fin 2 → unitInterval) (GeomRealization cpl) := by
  refine GroupCocycle.not_isAbsExtensor_square (g := prm) (θ := ![0, 1, 2])
    isSimplicialComplex_cpl (fun u v w h ↦ prm_mul h) (fun u v ↦ mem_cpl_of ?_) fun h ↦ ?_
  · revert u v
    decide +kernel
  · have h1 := congrArg (fun p : Equiv.Perm (Fin 5) ↦ p 0) h
    revert h1
    change ¬ tab 0 1 (tab 1 2 (tab 2 0 0)) = 0
    decide +kernel

end TopologyByExample.OpenProblems.Resolved.ThirteenVertices
