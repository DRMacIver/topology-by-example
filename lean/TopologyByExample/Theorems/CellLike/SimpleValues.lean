/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.UniversalValues
public import TopologyByExample.Theorems.CellLike.SimpleTransfer
public import TopologyByExample.Theorems.CellLike.Stable

/-!
# The simple generators as linear operations

In positive generating degrees, the canonical square-free
generators of the classifying product are a basis of the image
of the free system. Any other basis of that image can serve
as square-free generators in their place.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators

variable {P : Generators} {X : SSet.{0}} {I : Type*} {n : ℕ}

theorem Values.closed {A : P.Values X} {U : Family X I}
    (h : ∀ n, U.span n = LinearMap.range (A.val n)) : U.SquareClosed := by
  intro p x hx
  rw [h] at hx ⊢
  obtain ⟨y, rfl⟩ := hx
  exact ⟨_, A.square y⟩

variable (A : EM.Frames P.deg)

theorem universal_coord (i : P.I) (a : SqOp (P.deg i) n) :
    a.run (P.universal.gen.val i) = act (EM.proj P.deg i) a.val := by
  rw [universal_gen, ← EM.proj_fundamental, SqOp.run_act, SqOp.run_fundamental]

theorem simple_value (z : Σ i, ℕ × (A i).Index) :
    A.simple.val z ∈ LinearMap.range (P.universal.val (A.simple.deg z)) := by
  obtain ⟨i, j⟩ := z
  rw [EM.parts_deg, EM.parts_val]
  refine ⟨P.apply ((A i).op j) (P.gen i), ?_⟩
  rw [Values.natural]
  rw [← (A i).op_val]
  exact universal_coord i ((A i).op j)

theorem coord_value (i : P.I) (a : SqOp (P.deg i) n) :
    a.run (P.universal.gen.val i) ∈ A.simple.span n := by
  obtain ⟨s, hs, he⟩ := (A i).expand a
  rw [universal_coord, ← he, Family.total, map_sum]
  apply Submodule.sum_mem
  intro j hj
  have he := A.simple.val_mem_of (i := ⟨i, j⟩) (hs j hj)
  simpa only [EM.parts_val] using he

theorem simple_range (n : ℕ) :
    A.simple.span n = LinearMap.range (P.universal.val n) := by
  apply le_antisymm
  · apply Family.span_le
    intro i hi
    rw [← hi]
    exact simple_value A _
  · rintro _ ⟨x, rfl⟩
    rw [Values.formula]
    exact Submodule.sum_mem _ fun i _ ↦ coord_value A i _

theorem free_basis (hp : P.Starts 1) {U : Family P.space I}
    (h : ∀ n, U.span n = LinearMap.range (P.universal.val n))
    (hu : ∀ n, U.Independent n) : U.simple.Basis := by
  let B := EM.frames (g := P.deg) hp
  exact Family.squarefree_basis (B.simple_finite P.finite) (B.simple_basis P.finite)
    (Values.closed (simple_range B)) hu (fun n ↦ (simple_range B n).trans (h n).symm)

end Generators

end TopologyByExample.CellLike
