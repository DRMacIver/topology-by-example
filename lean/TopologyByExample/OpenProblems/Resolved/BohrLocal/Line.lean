/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Combinatorics.HalesJewett
public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Bounds

/-!
# Monochromatic product lines

Apply Hales–Jewett to pairs of letters. Each component then varies by
adding the same letter on a common nonempty set of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Combinatorics

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

variable {X I : Type} [AddCommGroup X]

/-- Add the given letter in just the selected coordinates. -/
def vary (S : Finset I) : X →+ (I → X) := by
  classical
  exact {
    toFun := fun x i ↦ if i ∈ S then x else 0
    map_zero' := by ext; simp
    map_add' := by
      intro x y
      ext i
      by_cases h : i ∈ S <;> simp [h] }

theorem vary_apply [DecidableEq I] (S : Finset I) (x : X) (i : I) :
    vary S x i = if i ∈ S then x else 0 := by
  classical
  simp [vary]

theorem line (X C : Type) [AddCommGroup X] [Finite X] [Finite C] :
    ∃ (I : Type) (_ : Fintype I), ∀ c : (I → X) → (I → X) → C,
      ∃ (u v : I → X) (S : Finset I) (a : C), S.Nonempty ∧
        ∀ x y, c (u + vary S x) (v + vary S y) = a := by
  classical
  obtain ⟨I, hi, h⟩ := Line.exists_mono_in_high_dimension (X × X) C
  refine ⟨I, hi, fun c ↦ ?_⟩
  obtain ⟨l, a, ha⟩ := h fun z ↦ c (fun i ↦ (z i).1) (fun i ↦ (z i).2)
  let S := Finset.univ.filter (fun i ↦ l.idxFun i = none)
  let u (i) := (l (0, 0) i).1
  let v (i) := (l (0, 0) i).2
  obtain ⟨i, hi⟩ := l.proper
  refine ⟨u, v, S, a, ⟨i, by simp [S, hi]⟩, fun x y ↦ ?_⟩
  have hx : u + vary S x = fun i ↦ (l (x, y) i).1 := by
    funext j
    cases e : l.idxFun j <;> simp [u, S, e, vary_apply]
  have hy : v + vary S y = fun i ↦ (l (x, y) i).2 := by
    funext j
    cases e : l.idxFun j <;> simp [v, S, e, vary_apply]
  rw [hx, hy]
  exact ha (x, y)

end TopologyByExample.OpenProblems.Resolved.BohrLocal
