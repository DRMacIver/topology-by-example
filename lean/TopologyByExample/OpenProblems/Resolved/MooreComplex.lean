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
# A Moore space with nine vertices

A disc whose boundary is wrapped three times around a circle has a triangulation with nine vertices.
It has a nontrivial edge cocycle modulo three and only trivial edge cocycles modulo two.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Cocycle

open TopologyByExample.OpenProblems.QagtPartQ1

/-- The triangles of a disc whose boundary is wrapped three times around a triangle. -/
def mooreFaces : Finset (Finset (Fin 9)) := {{0, 1, 5}, {0, 1, 7}, {0, 1, 8}, {0, 2, 3}, {0, 2,
  6}, {0, 2, 8}, {0, 3, 4}, {0, 4, 5}, {0, 6, 7}, {1, 2, 3}, {1, 2, 6}, {1, 2, 7}, {1, 3, 8}, {1,
  5, 6}, {2, 7, 8}, {3, 4, 8}, {4, 5, 8}, {5, 6, 8}, {6, 7, 8}}

/-- A disc whose boundary is wrapped three times around a triangle. -/
def moore : Set (Finset (Fin 9)) := complexOf mooreFaces

theorem isSimplicialComplex_moore : IsSimplicialComplex 9 moore :=
  isSimplicialComplex_complexOf (by norm_num) (by decide)

set_option maxRecDepth 4000 in
theorem card_le_of_mem_moore : ∀ s ∈ moore, s.card ≤ 3 :=
  card_le_of_mem_complexOf (by decide)

set_option maxRecDepth 4000 in
theorem edgeConnected_moore : EdgeConnected moore :=
  edgeConnected_complexOf 0 (by decide)

/-- An edge cocycle modulo 3. -/
def mooreCocycle : Fin 9 → Fin 9 → ZMod 3 :=
  ![![0, 0, 0, 2, 2, 2, 1, 1, 0],
    ![0, 0, 1, 0, 0, 2, 2, 1, 0],
    ![0, 2, 0, 2, 0, 0, 1, 0, 0],
    ![1, 0, 1, 0, 0, 0, 0, 0, 0],
    ![1, 0, 0, 0, 0, 0, 0, 0, 0],
    ![1, 1, 0, 0, 0, 0, 0, 0, 0],
    ![2, 1, 2, 0, 0, 0, 0, 0, 0],
    ![2, 2, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0, 0, 0, 0]]

set_option maxRecDepth 4000 in
theorem edgeCocycle_moore : EdgeCocycle moore mooreCocycle :=
  edgeCocycle_complexOf (by decide)

theorem moore_loop : {0, 1} ∈ moore ∧ {1, 2} ∈ moore ∧ {2, 0} ∈ moore ∧
    mooreCocycle 0 1 + mooreCocycle 1 2 + mooreCocycle 2 0 ≠ 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact mem_complexOf_of (by decide)
  · exact mem_complexOf_of (by decide)
  · exact mem_complexOf_of (by decide)
  · decide

/-- The edges which do not contain the first vertex. -/
def mooreEdges : Finset (Fin 9 × Fin 9) :=
  {(1, 2), (1, 3), (1, 5), (1, 6), (1, 7), (1, 8), (2, 3), (2, 6), (2, 7), (2, 8), (3, 4), (3,
    8), (4, 5), (4, 8), (5, 6), (5, 8), (6, 7), (6, 8), (7, 8)}

set_option maxRecDepth 4000 in
theorem mem_mooreEdges : ∀ u v : Fin 9, u ≠ 0 → u < v →
    (∃ t ∈ mooreFaces, {u, v} ⊆ t) → (u, v) ∈ mooreEdges := by
  decide

theorem forall_edge_moore {P : Fin 9 → Fin 9 → Prop} (h12 : P 1 2) (h13 : P 1 3) (h15 : P 1 5)
    (h16 : P 1 6) (h17 : P 1 7) (h18 : P 1 8) (h23 : P 2 3) (h26 : P 2 6) (h27 : P 2 7) (h28 : P 2
    8) (h34 : P 3 4) (h38 : P 3 8) (h45 : P 4 5) (h48 : P 4 8) (h56 : P 5 6) (h58 : P 5 8) (h67 :
    P 6 7) (h68 : P 6 8) (h78 : P 7 8)
    (u v : Fin 9) (hu : u ≠ 0) (huv : u < v) (h : {u, v} ∈ moore) : P u v := by
  have h' := mem_mooreEdges u v hu huv h
  simp only [mooreEdges, Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at h'
  rcases h' with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ |
      ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ |
      ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  exacts [h12, h13, h15, h16, h17, h18, h23, h26, h27, h28, h34, h38, h45, h48, h56, h58, h67,
      h68, h78]

set_option maxRecDepth 4000 in
theorem edgeAcyclic_moore : EdgeAcyclic (ZMod 2) moore := by
  intro g hg
  have hp : ∀ x : ZMod 2, 2 * x = 0 := by decide
  have h : ∀ u v w, {u, v, w} ∈ mooreFaces → g u v + g v w - g u w = 0 := fun u v w h ↦
    sub_eq_zero.2 (hg u v w ⟨_, h, Finset.Subset.rfl⟩)
  have h0 := h 0 1 5 (by decide)
  have h1 := h 0 1 7 (by decide)
  have h2 := h 0 1 8 (by decide)
  have h3 := h 0 2 3 (by decide)
  have h4 := h 0 2 6 (by decide)
  have h5 := h 0 2 8 (by decide)
  have h6 := h 0 3 4 (by decide)
  have h7 := h 0 4 5 (by decide)
  have h8 := h 0 6 7 (by decide)
  have h9 := h 1 2 3 (by decide)
  have h10 := h 1 2 6 (by decide)
  have h11 := h 1 2 7 (by decide)
  have h12 := h 1 3 8 (by decide)
  have h13 := h 1 5 6 (by decide)
  have h14 := h 2 7 8 (by decide)
  have h15 := h 3 4 8 (by decide)
  have h16 := h 4 5 8 (by decide)
  have h17 := h 5 6 8 (by decide)
  have h18 := h 6 7 8 (by decide)
  have e15 : g 1 5 = g 0 5 - g 0 1 := by
    linear_combination h0
  have e17 : g 1 7 = g 0 7 - g 0 1 := by
    linear_combination h1
  have e18 : g 1 8 = g 0 8 - g 0 1 := by
    linear_combination h2
  have e23 : g 2 3 = g 0 3 - g 0 2 := by
    linear_combination h3
  have e26 : g 2 6 = g 0 6 - g 0 2 := by
    linear_combination h4
  have e28 : g 2 8 = g 0 8 - g 0 2 := by
    linear_combination h5
  have e34 : g 3 4 = g 0 4 - g 0 3 := by
    linear_combination h6
  have e45 : g 4 5 = g 0 5 - g 0 4 := by
    linear_combination h7
  have e67 : g 6 7 = g 0 7 - g 0 6 := by
    linear_combination h8
  have e12 : g 1 2 = g 0 2 - g 0 1 := by
    linear_combination h0 + h1 + h2 + h3 + h4 + h5 + h6 + h7 + h8 + h9 + h10 + h11 + h12 + h13 +
      h14 + h15 + h16 + h17 + h18 + hp (-g 0 1 - 2 * g 0 2 + g 0 5 + g 0 7 + g 0 8 - g 1 2 - g 1
      5 + g 1 6 - g 2 3 - g 2 6 - g 2 7 - g 3 4 - g 4 5 - g 5 6 - g 6 7 - g 7 8)
  have e13 : g 1 3 = g 0 3 - g 0 1 := by
    linear_combination -h9 + e12 + e23
  have e16 : g 1 6 = g 0 6 - g 0 1 := by
    linear_combination -h10 + e12 + e26
  have e27 : g 2 7 = g 0 7 - g 0 2 := by
    linear_combination h11 - e12 + e17
  have e38 : g 3 8 = g 0 8 - g 0 3 := by
    linear_combination h12 - e13 + e18
  have e56 : g 5 6 = g 0 6 - g 0 5 := by
    linear_combination h13 - e15 + e16
  have e78 : g 7 8 = g 0 8 - g 0 7 := by
    linear_combination h14 - e27 + e28
  have e48 : g 4 8 = g 0 8 - g 0 4 := by
    linear_combination h15 - e34 + e38
  have e58 : g 5 8 = g 0 8 - g 0 5 := by
    linear_combination h16 - e45 + e48
  have e68 : g 6 8 = g 0 8 - g 0 6 := by
    linear_combination h17 - e56 + e58
  refine edgeCoboundary_complexOf isSimplicialComplex_moore hg 0 (fun u v hu huv h ↦ ?_)
  exact forall_edge_moore (P := fun u v ↦ g u v = g 0 v - g 0 u) e12 e13 e15 e16 e17 e18 e23 e26
      e27 e28 e34 e38 e45 e48 e56 e58 e67 e68 e78 u v hu huv h

end TopologyByExample.OpenProblems.Resolved.Cocycle
