/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4000.KFive
import Mathlib.Tactic

/-!
# The graph of two three-armed stars and a triangle

Two stars on opposite sides of a marked curve, its three arcs, and a short path between
the stars' centers would form a drawing of the complete graph on five vertices.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public section

open Function Set
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

private def three {P : Fin 3 → Sort*} (a : P 0) (b : P 1) (c : P 2) :
    (i : Fin 3) → P i :=
  Fin.cases a (Fin.cases b (Fin.cases c (fun i => Fin.elim0 i)))

private theorem pairs_list : ∀ i j k l : Fin 5, i < j → k < l → i < k → i ≠ l →
    j ≠ k → j ≠ l → (i, j, k, l) ∈
      [(0, 1, 2, 3), (0, 2, 1, 3), (0, 3, 1, 2), (0, 1, 2, 4),
       (0, 2, 1, 4), (0, 4, 1, 2), (0, 1, 3, 4), (0, 3, 1, 4),
       (0, 4, 1, 3), (0, 2, 3, 4), (0, 3, 2, 4), (0, 4, 2, 3),
       (1, 2, 3, 4), (1, 3, 2, 4), (1, 4, 2, 3)] := by decide

/-- A path between the centers of two three-armed stars must meet their enclosing triangle
if its three edges avoid the opposite arms and the opposite pairs of arms are disjoint. -/
theorem theta_obstruction {x y : ℂ} (m : Fin 3 → ℂ) (hxy : x ≠ y)
    (hx : ∀ i, x ≠ m i) (hy : ∀ i, y ≠ m i) (hm : Injective m)
    (short : Path x y) (inner : ∀ i, Path x (m i)) (outer : ∀ i, Path y (m i))
    (arc : ∀ i : Fin 3, Path (m (i + 1)) (m (i + 2)))
    (harc : ∀ i, Disjoint (range short) (range (arc i)))
    (hin : ∀ i, Disjoint (range (inner i)) (range (arc i)))
    (hout : ∀ i, Disjoint (range (outer i)) (range (arc i)))
    (hpair : ∀ i j, i ≠ j → Disjoint (range (inner i)) (range (outer j))) : False := by
  let tri : (i j : Fin 3) → Path (m i) (m j) := three
    (three (Path.refl _) (arc 2) (arc 1).symm)
    (three (arc 2).symm (Path.refl _) (arc 0))
    (three (arc 1) (arc 0).symm (Path.refl _))
  let p : Fin 5 → ℂ := Fin.cases x (Fin.cases y m)
  let edge : (i j : Fin 5) → Path (p i) (p j) := fun i => Fin.cases
    (Fin.cases (Path.refl x) (Fin.cases short inner))
    (Fin.cases
      (Fin.cases short.symm (Fin.cases (Path.refl y) outer))
      (fun k => Fin.cases (inner k).symm (Fin.cases (outer k).symm (tri k)))) i
  apply no_kFive_almost_embedding p edge
  · intro i j he
    by_contra hij
    fin_cases i <;> fin_cases j <;> first
      | exact hij rfl | exact hxy he | exact hxy he.symm | exact hx _ he | exact hx _ he.symm
      | exact hy _ he | exact hy _ he.symm
      | exact (hm.ne (by decide)) he
  · intro i j k l hij hkl hik hil hjk hjl s t
    have hd {a b c d : ℂ} {f : Path a b} {g : Path c d}
        (h : Disjoint (range f) (range g)) : f s ≠ g t :=
      fun e => Set.disjoint_left.mp h (mem_range_self s) (e ▸ mem_range_self t)
    have checked (i j k l : Fin 5) (hij : i < j) (hkl : k < l) (hik : i < k)
        (hil : i ≠ l) (hjk : j ≠ k) (hjl : j ≠ l) :
        Disjoint (range (edge i j)) (range (edge k l)) := by
      have h := pairs_list i j k l hij hkl hik hil hjk hjl
      simp only [List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h
      rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h <;>
        obtain ⟨rfl, rfl, rfl, rfl⟩ := h
      · exact harc 2
      · exact hpair 0 1 (by decide)
      · exact hpair 1 0 (by decide)
      · change Disjoint (range short) (range (arc 1).symm)
        simpa only [Path.symm_range] using harc 1
      · exact hpair 0 2 (by decide)
      · exact hpair 2 0 (by decide)
      · exact harc 0
      · exact hpair 1 2 (by decide)
      · exact hpair 2 1 (by decide)
      · exact hin 0
      · change Disjoint (range (inner 1)) (range (arc 1).symm)
        simpa only [Path.symm_range] using hin 1
      · exact hin 2
      · exact hout 0
      · change Disjoint (range (outer 1)) (range (arc 1).symm)
        simpa only [Path.symm_range] using hout 1
      · exact hout 2
    rcases lt_or_gt_of_ne hik with h | h
    · exact hd (checked i j k l hij hkl h hil hjk hjl)
    · exact hd (checked k l i j hkl hij h hjk.symm hil.symm hjl.symm).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp4000
