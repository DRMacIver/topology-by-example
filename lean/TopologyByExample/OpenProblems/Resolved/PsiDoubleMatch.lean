/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiDoubleTests
public import TopologyByExample.OpenProblems.Resolved.PsiDoubleRows
import TopologyByExample.OpenProblems.Resolved.PsiDoubleCode
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.Choose

/-!
# Passing a matching property through two pointwise function spaces

For a family of functions gᵢ and a reference z, we require the following.
At each index give a list of points, a list of tests and a real code.
For some i < j the codes agree, the lists of points agree on the tests
at i, and gⱼ agrees with z on all points listed at i.

For the double function space use evaluations at gᵢ and z. Each new
point can be coded by a countable list of old points and a real number.
Each new test can be decided at all the listed points using countably
many old tests. The same matching property therefore applies again.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology
open Cardinal hiding univ
open TopologyByExample.OpenProblems.Solutions.TbeOp0838

namespace TopologyByExample.OpenProblems.Resolved.PsiDouble

variable {X : Type} [TopologicalSpace X]

/-- Matching earlier lists while keeping a later functional indistinguishable
from the reference on all earlier entries. -/
@[expose] public def Matches (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (g : Index → CpSpace X) (z : CpSpace X), (∀ i, ∃ x, (g i).val x ≠ z.val x) ∧
    ∀ (u : Index → ℕ → X) (v : Index → ℕ → CpSpace X) (c : Index → ℝ),
      ∃ i j, i < j ∧ c i = c j ∧
        (∀ n m, (v i m).val (u j n) = (v i m).val (u i n)) ∧
        ∀ n, (g j).val (u i n) = z.val (u i n)

/-- The asymmetric matrix of rows supplies the initial space. -/
public theorem initial : ∃ (X : Type) (_ : TopologicalSpace X), T35Space X ∧ Matches X := by
  classical
  obtain ⟨r, hr, hz, hm⟩ := rows
  let X := range r
  let x (i : Index) : X := rangeFactorization r i
  let g (i : Index) : CpSpace X := ⟨fun y ↦ (y.val i : ℝ),
    continuous_subtypeVal.comp ((continuous_apply _).comp continuous_subtypeVal)⟩
  let z : CpSpace X := ⟨fun _ ↦ 0, continuous_const⟩
  refine ⟨X, inferInstance, inferInstance, g, z, fun i => ⟨x i, ?_⟩, ?_⟩
  · change (r i i : ℝ) ≠ 0
    simp [hr]
  intro u v c
  choose a ha using fun i n ↦ (show ∃ j, r j = (u i n).val from (u i n).property)
  choose b hb using fun i ↦ columns (u i) (v i)
  obtain ⟨i, j, hij, he, hlt, hs⟩ := hm a b c
  refine ⟨i, j, hij, he, fun n m => hb i n m _ fun k => ?_, fun n => ?_⟩
  · rw [← ha j n, ← ha i n]
    exact hs n k
  · change ((u i n).val j : ℝ) = 0
    rw [← ha i n, hz _ _ (hlt n)]
    rfl

private theorem pack : Nonempty ((ℝ × (ℕ → ℝ)) ↪ ℝ) := by
  apply (le_def _ _).mp
  simp only [mk_prod, mk_arrow, lift_id, mk_nat, mk_real,
    continuum_power_aleph0]
  exact mul_le_of_le aleph0_lt_continuum.le le_rfl le_rfl

private def eval (g : CpSpace X) : CpSpace (CpSpace (CpSpace X)) :=
  ⟨fun f => f.val g, (continuous_apply _).comp continuous_subtypeVal⟩

/-- The matching property survives two applications of Cₚ. -/
public theorem Matches.step [T35Space X] (h : Matches X) :
    Matches (CpSpace (CpSpace X)) := by
  classical
  obtain ⟨g, z, hne, hm⟩ := h
  have : Nonempty X := ⟨(hne (Classical.arbitrary Index)).choose⟩
  have : Nonempty (CpSpace X) := ⟨z⟩
  refine ⟨fun i => eval (g i), eval z, fun i => ?_, ?_⟩
  · obtain ⟨x, hx⟩ := hne i
    exact ⟨⟨fun f => f.val x, (continuous_apply _).comp continuous_subtypeVal⟩, hx⟩
  intro u v c
  obtain ⟨s, d, hd⟩ := codes (X := X)
  obtain ⟨e⟩ := pack
  choose b hb using fun i => columns (A := CpSpace X)
    (X := {f : CpSpace X → ℝ | Continuous f}) (u i) (v i)
  let a (i : Index) (n : ℕ) := s (u i n.unpair.1) n.unpair.2
  obtain ⟨i, j, hij, he, ht, hz⟩ := hm a b fun i => e (c i, fun n => d (u i n))
  obtain ⟨hcode, hd'⟩ := Prod.mk.inj (e.injective he)
  refine ⟨i, j, hij, hcode, fun n m => ?_, fun n => ?_⟩
  · apply hb i n m
    intro k
    refine hd _ _ _ _ (congrFun hd' n).symm fun l => ?_
    simpa only [a, Nat.unpair_pair] using ht (Nat.pair n l) k
  · change (u i n).val (g j) = (u i n).val z
    refine hd _ _ _ _ rfl fun l => ?_
    simpa only [a, Nat.unpair_pair] using hz (Nat.pair n l)

end TopologyByExample.OpenProblems.Resolved.PsiDouble
