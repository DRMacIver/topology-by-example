/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Resolved.ConeMap
import TopologyByExample.OpenProblems.Resolved.SmallComplexes
import Mathlib.Tactic

/-!
# A two-dimensional complex with trivial first homology group

The complex has thirteen vertices and thirty-eight triangles. It consists of the complete graph with
the vertices `0`, …, `4`, of cones over six closed paths of five edges in this graph, and of two
cones over the closed path `5`, `0`, `1`, `4`. A function on the pairs of vertices with values in a
commutative group which satisfies the cocycle equation on each triangle is trivial on the edges if
it is trivial on the edges at `0`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.ThirteenVertices

open QagtPartQ1 Cocycle ConeMap

/-- The triangles of the complex, with ordered vertices. -/
@[expose] public def trl : List (Fin 13 × Fin 13 × Fin 13) :=
  [(0, 1, 5), (1, 4, 5), (2, 4, 5), (2, 3, 5), (0, 3, 5), (0, 2, 6), (2, 3, 6), (1, 3, 6),
    (1, 4, 6), (0, 4, 6), (0, 1, 7), (1, 2, 7), (2, 3, 7), (3, 4, 7), (0, 4, 7), (0, 2, 8),
    (1, 2, 8), (1, 4, 8), (3, 4, 8), (0, 3, 8), (0, 3, 9), (1, 3, 9), (1, 2, 9), (2, 4, 9),
    (0, 4, 9), (0, 1, 10), (1, 3, 10), (3, 4, 10), (2, 4, 10), (0, 2, 10), (0, 5, 11),
    (0, 1, 11), (1, 4, 11), (4, 5, 11), (0, 5, 12), (0, 1, 12), (1, 4, 12), (4, 5, 12)]

/-- A triangle as a set. -/
@[expose] public def fin (p : Fin 13 × Fin 13 × Fin 13) : Finset (Fin 13) := {p.1, p.2.1, p.2.2}

/-- The triangles of the complex. -/
def trs : Finset (Finset (Fin 13)) := (trl.map fin).toFinset

theorem mem_trs {t : Finset (Fin 13)} : t ∈ trs ↔ ∃ p ∈ trl, fin p = t := by
  simp [trs]

/-- The complex. -/
public def cpl : Set (Finset (Fin 13)) := complexOf trs

theorem mem_cpl {s : Finset (Fin 13)} : s ∈ cpl ↔ ∃ t ∈ trs, s ⊆ t :=
  ⟨decide_of_mem_complexOf, mem_complexOf_of⟩

public theorem mem_cpl_of {s : Finset (Fin 13)} (h : ∃ p ∈ trl, s ⊆ fin p) : s ∈ cpl := by
  obtain ⟨p, hp, hs⟩ := h
  exact mem_cpl.2 ⟨_, mem_trs.2 ⟨p, hp, rfl⟩, hs⟩

public theorem exists_of_mem_cpl {s : Finset (Fin 13)} (h : s ∈ cpl) : ∃ p ∈ trl, s ⊆ fin p := by
  obtain ⟨t, ht, hs⟩ := mem_cpl.1 h
  obtain ⟨p, hp, rfl⟩ := mem_trs.1 ht
  exact ⟨p, hp, hs⟩

public theorem mem_fin {p : Fin 13 × Fin 13 × Fin 13} {i : Fin 13} :
    i ∈ fin p ↔ i = p.1 ∨ i = p.2.1 ∨ i = p.2.2 := by
  simp [fin]

public theorem isSimplicialComplex_cpl : IsSimplicialComplex 13 cpl :=
  isSimplicialComplex_complexOf (by norm_num) fun i ↦ by
    have h : ∀ i, ∃ p ∈ trl, i ∈ fin p := by decide +kernel
    obtain ⟨p, hp, hi⟩ := h i
    exact ⟨_, mem_trs.2 ⟨p, hp, rfl⟩, hi⟩

public theorem card_le {s : Finset (Fin 13)} (hs : s ∈ cpl) : s.card ≤ 3 :=
  card_le_of_mem_complexOf (T := trs) (fun t ht ↦ by
    obtain ⟨p, -, rfl⟩ := mem_trs.1 ht
    exact Finset.card_le_three) s hs

public theorem star_mem (i : Fin 13) : {0, i} ∈ cpl :=
  mem_cpl_of (by revert i; decide +kernel)

/-! ### Commutative groups -/

theorem additive {A : Type} [AddCommGroup A] {g : Fin 13 → Fin 13 → A}
    (h : ∀ p ∈ trl, g p.1 p.2.1 + g p.2.1 p.2.2 = g p.1 p.2.2) (h0 : ∀ j, g 0 j = 0) :
    ∀ p ∈ trl, g p.1 p.2.1 = 0 ∧ g p.2.1 p.2.2 = 0 ∧ g p.1 p.2.2 = 0 := by
  have k_0_1 := h0 1
  have k_0_2 := h0 2
  have k_0_3 := h0 3
  have k_0_4 := h0 4
  have k_0_5 := h0 5
  have k_0_6 := h0 6
  have k_0_7 := h0 7
  have k_0_8 := h0 8
  have k_0_9 := h0 9
  have k_0_10 := h0 10
  have k_0_11 := h0 11
  have k_0_12 := h0 12
  simp only [trl, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true,
    and_true] at h
  obtain ⟨t_0_1_5, t_1_4_5, t_2_4_5, t_2_3_5, t_0_3_5, t_0_2_6, t_2_3_6, t_1_3_6, t_1_4_6,
    t_0_4_6, t_0_1_7, t_1_2_7, t_2_3_7, t_3_4_7, t_0_4_7, t_0_2_8, t_1_2_8, t_1_4_8, t_3_4_8,
    t_0_3_8, t_0_3_9, t_1_3_9, t_1_2_9, t_2_4_9, t_0_4_9, t_0_1_10, t_1_3_10, t_3_4_10, t_2_4_10,
    t_0_2_10, t_0_5_11, t_0_1_11, t_1_4_11, t_4_5_11, t_0_5_12, t_0_1_12, t_1_4_12, t_4_5_12⟩ := h
  have k_1_5 : g 1 5 = 0 := by
    linear_combination (norm := module) t_0_1_5 - k_0_1 + k_0_5
  have k_3_5 : g 3 5 = 0 := by
    linear_combination (norm := module) t_0_3_5 - k_0_3 + k_0_5
  have k_2_6 : g 2 6 = 0 := by
    linear_combination (norm := module) t_0_2_6 - k_0_2 + k_0_6
  have k_4_6 : g 4 6 = 0 := by
    linear_combination (norm := module) t_0_4_6 - k_0_4 + k_0_6
  have k_1_7 : g 1 7 = 0 := by
    linear_combination (norm := module) t_0_1_7 - k_0_1 + k_0_7
  have k_4_7 : g 4 7 = 0 := by
    linear_combination (norm := module) t_0_4_7 - k_0_4 + k_0_7
  have k_2_8 : g 2 8 = 0 := by
    linear_combination (norm := module) t_0_2_8 - k_0_2 + k_0_8
  have k_3_8 : g 3 8 = 0 := by
    linear_combination (norm := module) t_0_3_8 - k_0_3 + k_0_8
  have k_3_9 : g 3 9 = 0 := by
    linear_combination (norm := module) t_0_3_9 - k_0_3 + k_0_9
  have k_4_9 : g 4 9 = 0 := by
    linear_combination (norm := module) t_0_4_9 - k_0_4 + k_0_9
  have k_1_10 : g 1 10 = 0 := by
    linear_combination (norm := module) t_0_1_10 - k_0_1 + k_0_10
  have k_2_10 : g 2 10 = 0 := by
    linear_combination (norm := module) t_0_2_10 - k_0_2 + k_0_10
  have k_5_11 : g 5 11 = 0 := by
    linear_combination (norm := module) t_0_5_11 - k_0_5 + k_0_11
  have k_1_11 : g 1 11 = 0 := by
    linear_combination (norm := module) t_0_1_11 - k_0_1 + k_0_11
  have k_5_12 : g 5 12 = 0 := by
    linear_combination (norm := module) t_0_5_12 - k_0_5 + k_0_12
  have k_1_12 : g 1 12 = 0 := by
    linear_combination (norm := module) t_0_1_12 - k_0_1 + k_0_12
  have k_1_2 : g 1 2 = 0 := by
    linear_combination (norm := module) t_1_4_5 - t_2_4_5 + t_2_3_5 - t_2_3_6 + t_1_3_6 - t_1_4_6
      - t_1_3_9 + t_1_2_9 + t_2_4_9 + k_1_5 - k_3_5 - k_2_6 + k_4_6 + k_3_9 - k_4_9
  have k_1_3 : g 1 3 = 0 := by
    linear_combination (norm := module) -t_2_3_6 + t_1_3_6 - t_1_4_6 + t_1_2_7 + t_2_3_7 + t_3_4_7
      - t_1_2_8 + t_1_4_8 - t_3_4_8 - k_2_6 + k_4_6 + k_1_7 - k_4_7 + k_2_8 - k_3_8
  have k_1_4 : g 1 4 = 0 := by
    linear_combination (norm := module) -t_1_2_8 + t_1_4_8 - t_3_4_8 - t_1_3_9 + t_1_2_9 + t_2_4_9
      + t_1_3_10 + t_3_4_10 - t_2_4_10 + k_2_8 - k_3_8 + k_3_9 - k_4_9 + k_1_10 - k_2_10
  have k_1_6 : g 1 6 = 0 := by
    linear_combination (norm := module) -t_1_4_6 - t_1_2_8 + t_1_4_8 - t_3_4_8 - t_1_3_9 + t_1_2_9
      + t_2_4_9 + t_1_3_10 + t_3_4_10 - t_2_4_10 + k_4_6 + k_2_8 - k_3_8 + k_3_9 - k_4_9 + k_1_10
      - k_2_10
  have k_1_8 : g 1 8 = 0 := by
    linear_combination (norm := module) t_1_4_5 - t_2_4_5 + t_2_3_5 - t_2_3_6 + t_1_3_6 - t_1_4_6
      - t_1_2_8 - t_1_3_9 + t_1_2_9 + t_2_4_9 + k_1_5 - k_3_5 - k_2_6 + k_4_6 + k_2_8 + k_3_9
      - k_4_9
  have k_1_9 : g 1 9 = 0 := by
    linear_combination (norm := module) -t_2_3_6 + t_1_3_6 - t_1_4_6 + t_1_2_7 + t_2_3_7 + t_3_4_7
      - t_1_2_8 + t_1_4_8 - t_3_4_8 - t_1_3_9 - k_2_6 + k_4_6 + k_1_7 - k_4_7 + k_2_8 - k_3_8
      + k_3_9
  have k_2_3 : g 2 3 = 0 := by
    linear_combination (norm := module) t_1_2_7 + t_2_3_7 + t_3_4_7 + t_1_3_9 - t_1_2_9 - t_2_4_9
      - t_1_3_10 - t_3_4_10 + t_2_4_10 + k_1_7 - k_4_7 - k_3_9 + k_4_9 - k_1_10 + k_2_10
  have k_2_4 : g 2 4 = 0 := by
    linear_combination (norm := module) -t_1_4_5 + t_2_4_5 - t_2_3_5 + t_1_2_7 + t_2_3_7 + t_3_4_7
      - t_1_2_8 + t_1_4_8 - t_3_4_8 - k_1_5 + k_3_5 + k_1_7 - k_4_7 + k_2_8 - k_3_8
  have k_2_5 : g 2 5 = 0 := by
    linear_combination (norm := module) -t_2_3_5 + t_1_2_7 + t_2_3_7 + t_3_4_7 + t_1_3_9 - t_1_2_9
      - t_2_4_9 - t_1_3_10 - t_3_4_10 + t_2_4_10 + k_3_5 + k_1_7 - k_4_7 - k_3_9 + k_4_9 - k_1_10
      + k_2_10
  have k_2_7 : g 2 7 = 0 := by
    linear_combination (norm := module) -t_1_4_5 + t_2_4_5 - t_2_3_5 + t_2_3_6 - t_1_3_6 + t_1_4_6
      + t_1_2_7 + t_1_3_9 - t_1_2_9 - t_2_4_9 - k_1_5 + k_3_5 + k_2_6 - k_4_6 + k_1_7 - k_3_9
      + k_4_9
  have k_2_9 : g 2 9 = 0 := by
    linear_combination (norm := module) -t_1_4_5 + t_2_4_5 - t_2_3_5 + t_1_2_7 + t_2_3_7 + t_3_4_7
      - t_1_2_8 + t_1_4_8 - t_3_4_8 - t_2_4_9 - k_1_5 + k_3_5 + k_1_7 - k_4_7 + k_2_8 - k_3_8
      + k_4_9
  have k_3_4 : g 3 4 = 0 := by
    linear_combination (norm := module) -t_1_4_5 + t_2_4_5 - t_2_3_5 + t_2_3_6 - t_1_3_6 + t_1_4_6
      + t_1_3_10 + t_3_4_10 - t_2_4_10 - k_1_5 + k_3_5 + k_2_6 - k_4_6 + k_1_10 - k_2_10
  have k_3_6 : g 3 6 = 0 := by
    linear_combination (norm := module) t_2_3_6 - t_1_2_7 - t_2_3_7 - t_3_4_7 - t_1_3_9 + t_1_2_9
      + t_2_4_9 + t_1_3_10 + t_3_4_10 - t_2_4_10 + k_2_6 - k_1_7 + k_4_7 + k_3_9 - k_4_9 + k_1_10
      - k_2_10
  have k_3_7 : g 3 7 = 0 := by
    linear_combination (norm := module) -t_1_4_5 + t_2_4_5 - t_2_3_5 + t_2_3_6 - t_1_3_6 + t_1_4_6
      - t_3_4_7 + t_1_3_10 + t_3_4_10 - t_2_4_10 - k_1_5 + k_3_5 + k_2_6 - k_4_6 + k_4_7 + k_1_10
      - k_2_10
  have k_3_10 : g 3 10 = 0 := by
    linear_combination (norm := module) t_2_3_6 - t_1_3_6 + t_1_4_6 - t_1_2_7 - t_2_3_7 - t_3_4_7
      + t_1_2_8 - t_1_4_8 + t_3_4_8 + t_1_3_10 + k_2_6 - k_4_6 - k_1_7 + k_4_7 - k_2_8 + k_3_8
      + k_1_10
  have k_4_5 : g 4 5 = 0 := by
    linear_combination (norm := module) t_1_4_5 + t_1_2_8 - t_1_4_8 + t_3_4_8 + t_1_3_9 - t_1_2_9
      - t_2_4_9 - t_1_3_10 - t_3_4_10 + t_2_4_10 + k_1_5 - k_2_8 + k_3_8 - k_3_9 + k_4_9 - k_1_10
      + k_2_10
  have k_4_8 : g 4 8 = 0 := by
    linear_combination (norm := module) t_1_4_5 - t_2_4_5 + t_2_3_5 - t_2_3_6 + t_1_3_6 - t_1_4_6
      + t_3_4_8 - t_1_3_10 - t_3_4_10 + t_2_4_10 + k_1_5 - k_3_5 - k_2_6 + k_4_6 + k_3_8 - k_1_10
      + k_2_10
  have k_4_10 : g 4 10 = 0 := by
    linear_combination (norm := module) t_1_4_5 - t_2_4_5 + t_2_3_5 - t_1_2_7 - t_2_3_7 - t_3_4_7
      + t_1_2_8 - t_1_4_8 + t_3_4_8 + t_2_4_10 + k_1_5 - k_3_5 - k_1_7 + k_4_7 - k_2_8 + k_3_8
      + k_2_10
  have k_4_11 : g 4 11 = 0 := by
    linear_combination (norm := module) t_1_2_8 - t_1_4_8 + t_3_4_8 + t_1_3_9 - t_1_2_9 - t_2_4_9
      - t_1_3_10 - t_3_4_10 + t_2_4_10 + t_1_4_11 - k_2_8 + k_3_8 - k_3_9 + k_4_9 - k_1_10
      + k_2_10 + k_1_11
  have k_4_12 : g 4 12 = 0 := by
    linear_combination (norm := module) t_1_2_8 - t_1_4_8 + t_3_4_8 + t_1_3_9 - t_1_2_9 - t_2_4_9
      - t_1_3_10 - t_3_4_10 + t_2_4_10 + t_1_4_12 - k_2_8 + k_3_8 - k_3_9 + k_4_9 - k_1_10
      + k_2_10 + k_1_12
  simp only [trl, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
  exact ⟨⟨k_0_1, k_1_5, k_0_5⟩, ⟨k_1_4, k_4_5, k_1_5⟩, ⟨k_2_4, k_4_5, k_2_5⟩,
    ⟨k_2_3, k_3_5, k_2_5⟩, ⟨k_0_3, k_3_5, k_0_5⟩, ⟨k_0_2, k_2_6, k_0_6⟩, ⟨k_2_3, k_3_6, k_2_6⟩,
    ⟨k_1_3, k_3_6, k_1_6⟩, ⟨k_1_4, k_4_6, k_1_6⟩, ⟨k_0_4, k_4_6, k_0_6⟩, ⟨k_0_1, k_1_7, k_0_7⟩,
    ⟨k_1_2, k_2_7, k_1_7⟩, ⟨k_2_3, k_3_7, k_2_7⟩, ⟨k_3_4, k_4_7, k_3_7⟩, ⟨k_0_4, k_4_7, k_0_7⟩,
    ⟨k_0_2, k_2_8, k_0_8⟩, ⟨k_1_2, k_2_8, k_1_8⟩, ⟨k_1_4, k_4_8, k_1_8⟩, ⟨k_3_4, k_4_8, k_3_8⟩,
    ⟨k_0_3, k_3_8, k_0_8⟩, ⟨k_0_3, k_3_9, k_0_9⟩, ⟨k_1_3, k_3_9, k_1_9⟩, ⟨k_1_2, k_2_9, k_1_9⟩,
    ⟨k_2_4, k_4_9, k_2_9⟩, ⟨k_0_4, k_4_9, k_0_9⟩, ⟨k_0_1, k_1_10, k_0_10⟩,
    ⟨k_1_3, k_3_10, k_1_10⟩, ⟨k_3_4, k_4_10, k_3_10⟩, ⟨k_2_4, k_4_10, k_2_10⟩,
    ⟨k_0_2, k_2_10, k_0_10⟩, ⟨k_0_5, k_5_11, k_0_11⟩, ⟨k_0_1, k_1_11, k_0_11⟩,
    ⟨k_1_4, k_4_11, k_1_11⟩, ⟨k_4_5, k_5_11, k_4_11⟩, ⟨k_0_5, k_5_12, k_0_12⟩,
    ⟨k_0_1, k_1_12, k_0_12⟩, ⟨k_1_4, k_4_12, k_1_12⟩, ⟨k_4_5, k_5_12, k_4_12⟩⟩

/-- The relations of the triangles are rigid. -/
public theorem rigid : Rigid cpl 0 := by
  intro Γ _ g h h0 i j hij
  have key := additive (A := Additive Γ) (g := fun i j ↦ Additive.ofMul (g i j))
    (fun p hp ↦ congrArg Additive.ofMul (h _ _ _ (mem_cpl_of ⟨p, hp, Finset.Subset.refl _⟩)))
    fun j ↦ congrArg Additive.ofMul (h0 j)
  have hself : ∀ i, g i i = 1 := fun i ↦ by
    have := h i i i (by simpa using isSimplicialComplex_cpl.2.1 i)
    exact mul_eq_left.1 this
  have hsymm : ∀ i j, {i, j} ∈ cpl → g i j = 1 → g j i = 1 := fun i j hij h2 ↦ by
    have h3 := h i j i (by
      convert hij using 1
      ext x
      simp only [Finset.mem_insert, Finset.mem_singleton]
      tauto)
    rwa [h2, one_mul, hself] at h3
  obtain ⟨p, hp, hs⟩ := exists_of_mem_cpl hij
  obtain ⟨h1, h2, h3⟩ := key p hp
  have h1' : g p.1 p.2.1 = 1 := congrArg Additive.toMul h1
  have h2' : g p.2.1 p.2.2 = 1 := congrArg Additive.toMul h2
  have h3' : g p.1 p.2.2 = 1 := congrArg Additive.toMul h3
  have hji : {j, i} ∈ cpl := Finset.pair_comm i j ▸ hij
  rcases mem_fin.1 (hs (by simp : i ∈ _)) with rfl | rfl | rfl <;>
    rcases mem_fin.1 (hs (by simp : j ∈ _)) with rfl | rfl | rfl
  exacts [hself _, h1', h3', hsymm _ _ hji h1', hself _, h2', hsymm _ _ hji h3',
    hsymm _ _ hji h2', hself _]

end TopologyByExample.OpenProblems.Resolved.ThirteenVertices
