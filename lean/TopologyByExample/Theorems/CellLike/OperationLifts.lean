/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Complement
public import TopologyByExample.Theorems.CellLike.DownKernel

/-!
# Splitting the looped generators of a realization

Realize the free module in cohomology. In the loop of that
module choose a basis adapted to the image of its kernel.
The basis elements in the image admit representatives with
zero realization. Representatives of the complementary basis
elements give a family one degree higher.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Generators.Values

variable {X : SSet.{0}} {P : Generators} {p : ℕ} (A : P.Values X)

/-- The vectors which lift to the kernel of the realization. -/
def surviving : P.loop.Block where
  part n := (LinearMap.ker (A.val (n + 1))).map (P.down n)

/-- A choice of homogeneous complement. -/
abbrev killed := A.surviving.other

theorem mem_surviving {y : P.loop.V p} :
    y ∈ A.surviving.part p ↔ ∃ x, A.val (p + 1) x = 0 ∧ P.down p x = y := Iff.rfl

/-- Representatives of the surviving vectors with vanishing class. -/
def survivingLift (i : A.surviving.Index) : P.V (i.1 + 1) :=
  (A.mem_surviving.mp (A.surviving.vec_mem i)).choose

theorem surviving_zero (i : A.surviving.Index) : A.val _ (A.survivingLift i) = 0 :=
  (A.mem_surviving.mp (A.surviving.vec_mem i)).choose_spec.1

theorem down_surviving (i : A.surviving.Index) :
    P.down _ (A.survivingLift i) = A.surviving.vec i :=
  (A.mem_surviving.mp (A.surviving.vec_mem i)).choose_spec.2

/-- Representatives of the complementary basis elements. -/
def killedLift (i : A.killed.Index) : P.V (i.1 + 1) :=
  (P.down_surjective _ (A.killed.vec i)).choose

theorem down_killed (i : A.killed.Index) :
    P.down _ (A.killedLift i) = A.killed.vec i :=
  (P.down_surjective _ (A.killed.vec i)).choose_spec

/-- The family transgressed to the base. -/
def transgressions : Family X A.killed.Index :=
  ⟨fun i ↦ i.1 + 1, fun i ↦ A.val _ (A.killedLift i), fun _ ↦ A.pure _ _⟩

theorem transgressions_finite : A.transgressions.LocallyFinite :=
  A.killed.classes_finite.next (fun _ ↦ rfl)

theorem transgressions_pos (i : A.killed.Index) : 0 < A.transgressions.deg i :=
  Nat.succ_pos _

theorem transgressions_zero {s : Finset A.killed.Index} (h : A.transgressions.At 0 s) :
    s = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  exact fun i hi ↦ (A.transgressions_pos i).ne' (h i hi)

/-- A sum in a fixed degree of the chosen complementary representatives. -/
def liftedSum (s : Finset (A.killed.Ind p)) : P.V (p + 1) :=
  ∑ i ∈ s, A.killedLift ⟨p, i⟩

theorem down_liftedSum (s : Finset (A.killed.Ind p)) :
    P.down p (A.liftedSum s) = (∑ i ∈ s, A.killed.basis p i).val := by
  rw [liftedSum, map_sum, Submodule.coe_sum]
  exact sum_congr rfl fun i _ ↦ A.down_killed (A.killed.embed p i)

theorem val_liftedSum (s : Finset (A.killed.Ind p)) :
    A.val (p + 1) (A.liftedSum s) =
      A.transgressions.total (s.map (A.killed.embed p)) := by
  rw [liftedSum, map_sum, Family.total, sum_map]
  rfl

theorem mem_liftedSum (s : Finset (A.killed.Ind p)) :
    A.val (p + 1) (A.liftedSum s) ∈ A.transgressions.span (p + 1) := by
  refine ⟨_, ?_, (A.val_liftedSum s).symm⟩
  intro i hi
  obtain ⟨j, _, rfl⟩ := mem_map.mp hi
  rfl

theorem down_liftedSum_empty {s : Finset (A.killed.Ind p)}
    (h : P.down p (A.liftedSum s) ∈ A.surviving.part p) : s = ∅ := by
  rw [A.down_liftedSum] at h
  apply basis_sum_zero (A.killed.basis p)
  apply Subtype.ext
  exact Submodule.disjoint_def.mp (A.surviving.isCompl p).disjoint _ h (Subtype.property _)

end Generators.Values

end TopologyByExample.CellLike
