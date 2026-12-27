/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Passage

/-!
# Closed extensions on a principal fibration

A fibre class has a closed extension with specified product
restriction when a representative of it is the common trace
of a cocycle on the total space and the extension class pulls
back to the given class on the second factor. Such extensions
multiply.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {S B E X : SSet.{0}} {f : E ⟶ B}

/-- A representative for a class with specified pullbacks on the total space. -/
structure ClosedPass (C : Charts f X) (ρ : S ⊗ X ⟶ E) (p : ℕ) (y : H X) where
  /-- The total cycle. -/
  b : Co E
  /-- The fibre representative. -/
  c : Co X
  extension : Normal p b
  fibre : Normal p c
  closed : d b = 0
  cycle : d c = 0
  trace : Trace C b c
  along : act ρ (cl b) = act (snd S X) y
  target : cl c = y

namespace ClosedPass

variable {C : Charts f X} {ρ : S ⊗ X ⟶ E} {p q : ℕ} {y z : H X}

/-- Extension of the unit. -/
def unit (C : Charts f X) (ρ : S ⊗ X ⟶ E) : ClosedPass C ρ 0 1 where
  b := unitCo E
  c := unitCo X
  extension := Normal.one _
  fibre := Normal.one _
  closed := d_unitCo _
  cycle := d_unitCo _
  trace := trace_unit C
  along := by rw [← H.one_def, act_one, act_one]
  target := H.one_def.symm

/-- Multiply two closed extensions. -/
def mul (u : ClosedPass C ρ p y) (v : ClosedPass C ρ q z) : ClosedPass C ρ (p + q) (y * z) where
  b := cup u.b v.b
  c := cup u.c v.c
  extension := u.extension.cup v.extension
  fibre := u.fibre.cup v.fibre
  closed := cycle_cup u.closed v.closed
  cycle := cycle_cup u.cycle v.cycle
  trace := u.trace.on_cup v.trace
  along := by rw [← H.cl_mul u.closed v.closed, act_mul, u.along, v.along, act_mul]
  target := by rw [← H.cl_mul u.cycle v.cycle, u.target, v.target]

variable {I : Type*} {U : Family X I}

theorem monomial (u : ∀ i, ClosedPass C ρ (U.deg i) (U.val i)) (s : Finset I) :
    Nonempty (ClosedPass C ρ (U.simple.deg s) (U.simple.val s)) := by
  classical
  change Nonempty (ClosedPass C ρ (∑ i ∈ s, U.deg i) (∏ i ∈ s, U.val i))
  induction s using Finset.induction_on with
  | empty => rw [Finset.sum_empty, Finset.prod_empty]; exact ⟨unit _ _⟩
  | insert i s hi ih =>
    rw [Finset.sum_insert hi, Finset.prod_insert hi]
    exact ⟨(u i).mul ih.some⟩

/-- Lifts used in the filtration calculation. -/
def lifts (u : ∀ i, ClosedPass C ρ (U.deg i) (U.val i)) : Lifts C U where
  b i := (u i).b
  v i := (u i).c
  normal i := (u i).extension
  degree i := (u i).fibre.pure
  cycle i := (u i).cycle
  trace i := (u i).trace
  weight i := by rw [(u i).closed]; exact W.zero _ _
  represents i := (u i).target

theorem lifts_closed (u : ∀ i, ClosedPass C ρ (U.deg i) (U.val i)) :
    (lifts (U := U) u).Closed := fun i ↦ (u i).closed

end ClosedPass

end TopologyByExample.CellLike
