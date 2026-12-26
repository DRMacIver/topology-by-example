/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SmallComplexes
public import Mathlib.Data.ZMod.Defs
import Mathlib.Tactic

/-!
# The projective plane with six vertices

The triangulation of the projective plane with six vertices has a nontrivial edge cocycle modulo two
and only trivial edge cocycles modulo three.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Cocycle

open TopologyByExample.OpenProblems.QagtPartQ1

/-- The triangles of the projective plane with six vertices. -/
def projectiveFaces : Finset (Finset (Fin 6)) := {{0, 1, 2}, {0, 2, 3}, {0, 3, 4}, {0, 4, 5}, {0,
  1, 5}, {1, 2, 4}, {2, 3, 5}, {1, 3, 4}, {2, 4, 5}, {1, 3, 5}}

/-- The projective plane with six vertices. -/
def projective : Set (Finset (Fin 6)) := complexOf projectiveFaces

theorem isSimplicialComplex_projective : IsSimplicialComplex 6 projective :=
  isSimplicialComplex_complexOf (by norm_num) (by decide)

theorem card_le_of_mem_projective : ∀ s ∈ projective, s.card ≤ 3 :=
  card_le_of_mem_complexOf (by decide)

theorem edgeConnected_projective : EdgeConnected projective :=
  edgeConnected_complexOf 0 (by decide)

/-- An edge cocycle modulo 2. -/
def projectiveCocycle : Fin 6 → Fin 6 → ZMod 2 :=
  ![![0, 0, 1, 1, 0, 0],
    ![0, 0, 1, 0, 1, 0],
    ![1, 1, 0, 0, 0, 0],
    ![1, 0, 0, 0, 1, 0],
    ![0, 1, 0, 1, 0, 0],
    ![0, 0, 0, 0, 0, 0]]

theorem edgeCocycle_projective : EdgeCocycle projective projectiveCocycle :=
  edgeCocycle_complexOf (by decide)

theorem projective_loop : {0, 1} ∈ projective ∧ {1, 3} ∈ projective ∧ {3, 0} ∈ projective ∧
    projectiveCocycle 0 1 + projectiveCocycle 1 3 + projectiveCocycle 3 0 ≠ 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact mem_complexOf_of (by decide)
  · exact mem_complexOf_of (by decide)
  · exact mem_complexOf_of (by decide)
  · decide

theorem edgeAcyclic_projective : EdgeAcyclic (ZMod 3) projective := by
  intro g hg
  have hp : ∀ x : ZMod 3, 3 * x = 0 := by decide
  have h : ∀ u v w, {u, v, w} ∈ projectiveFaces → g u v + g v w - g u w = 0 := fun u v w h ↦
    sub_eq_zero.2 (hg u v w ⟨_, h, Finset.Subset.rfl⟩)
  have h0 := h 0 1 2 (by decide)
  have h1 := h 0 2 3 (by decide)
  have h2 := h 0 3 4 (by decide)
  have h3 := h 0 4 5 (by decide)
  have h4 := h 0 1 5 (by decide)
  have h5 := h 1 2 4 (by decide)
  have h6 := h 2 3 5 (by decide)
  have h7 := h 1 3 4 (by decide)
  have h8 := h 2 4 5 (by decide)
  have h9 := h 1 3 5 (by decide)
  have e12 : g 1 2 = g 0 2 - g 0 1 := by
    linear_combination h0
  have e13 : g 1 3 = g 0 3 - g 0 1 := by
    linear_combination -h0 - h1 + h2 + h3 - h4 + h5 + h6 - h7 - h8 - h9 + hp (g 0 1 - g 0 3 + g
      1 3)
  have e14 : g 1 4 = g 0 4 - g 0 1 := by
    linear_combination -h0 - h1 - h2 + h3 - h4 + h5 + h6 + h7 - h8 - h9 + hp (g 0 1 - g 0 4 + g
      1 4)
  have e15 : g 1 5 = g 0 5 - g 0 1 := by
    linear_combination h4
  have e23 : g 2 3 = g 0 3 - g 0 2 := by
    linear_combination h1
  have e24 : g 2 4 = g 0 4 - g 0 2 := by
    linear_combination h0 - h1 - h2 + h3 - h4 - h5 + h6 + h7 - h8 - h9 + hp (g 0 2 - g 0 4 + g 2
      4)
  have e25 : g 2 5 = g 0 5 - g 0 2 := by
    linear_combination h0 - h1 - h2 - h3 - h4 - h5 + h6 + h7 + h8 - h9 + hp (g 0 2 - g 0 5 + g 2
      5)
  have e34 : g 3 4 = g 0 4 - g 0 3 := by
    linear_combination h2
  have e35 : g 3 5 = g 0 5 - g 0 3 := by
    linear_combination h0 + h1 - h2 - h3 - h4 - h5 - h6 + h7 + h8 - h9 + hp (g 0 3 - g 0 5 + g 3
      5)
  have e45 : g 4 5 = g 0 5 - g 0 4 := by
    linear_combination h3
  refine edgeCoboundary_complexOf isSimplicialComplex_projective hg 0 (fun u v hu huv _ ↦ ?_)
  fin_cases u <;> fin_cases v <;> first
    | exact absurd huv (by decide)
    | exact absurd hu (by decide)
    | exact e12
    | exact e13
    | exact e14
    | exact e15
    | exact e23
    | exact e24
    | exact e25
    | exact e34
    | exact e35
    | exact e45

end TopologyByExample.OpenProblems.Resolved.Cocycle
