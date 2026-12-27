/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Suspension

/-!
# Transport of realizations along a suspension isomorphism

A free system has independent choices of generator values.
On passing from the looped system to the original system, set
the missing degree-zero coordinates to zero. The relation in
degree one pairs only zero to zero.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Generators

namespace Suspension

variable {X Y : SSet.{0}} {P : Generators}
  (T : Suspension X Y) {A : P.loop.Values X} {B : P.Values Y}

theorem gen_source (B : P.Values Y) (j : P.loop.I) :
    ∃ x, Pure (P.loop.deg j) x.val ∧ (P.loop.deg j = 0 → x = 0) ∧
      T.rel (P.loop.deg j) x (B.gen.val j.val) := by
  apply T.source
  rw [loop_deg]
  exact B.gen.pure _

theorem lower (hb : B.Based) : ∃ A : P.loop.Values X, A.Based ∧ T.Pair A B := by
  choose v hv hz he using T.gen_source B
  let A := Values.of P.loop v
  have ha (i : P.loop.I) : A.gen.val i = v i := Values.of_gen v hv i
  refine ⟨A, Values.based_of_generators ?_, T.of_generators hb ?_⟩
  · intro i hi
    rw [ha, hz i hi]
  · intro i
    rw [ha]
    exact he i

theorem gen_target (ha : A.Based) (i : P.I) :
    ∃ y, Pure (P.deg i) y.val ∧ (P.deg i = 0 → y = 0) ∧
      ∀ hi, T.rel (P.deg i - 1) (A.gen.val (retain i hi)) y := by
  by_cases h : 0 < P.deg i
  · let j := retain i h
    obtain ⟨y, hy, he⟩ := T.target _ (A.gen.val j) (A.gen.pure j) (ha.generator j)
    change Pure (P.loop.deg j + 1) _ at hy
    rw [loop_deg] at hy
    exact ⟨y, hy, fun e ↦ (h.ne' e).elim, fun _ ↦ he⟩
  · exact ⟨0, fun _ _ ↦ rfl, fun _ ↦ rfl, fun hi ↦ (h hi).elim⟩

theorem upper (ha : A.Based) : ∃ B : P.Values Y, B.Based ∧ T.Pair A B := by
  choose v hv hz he using T.gen_target ha
  let B := Values.of P v
  have hb (i : P.I) : B.gen.val i = v i := Values.of_gen v hv i
  have h : B.Based := Values.based_of_generators fun i hi ↦ by rw [hb, hz i hi]
  refine ⟨B, h, T.of_generators h ?_⟩
  intro j
  rw [hb]
  exact he j.val j.property

end Suspension

end TopologyByExample.CellLike
