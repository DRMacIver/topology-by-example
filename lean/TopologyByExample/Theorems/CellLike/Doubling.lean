/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ProductAxes

/-!
# Acyclicity from a section of doubling

In the first possibly nonzero positive degree all classes
are primitive. Pulling them back by doubling thus gives
zero, so no such class can exist if doubling admits a section.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X : SSet.{0}} {n : ℕ}

-- Use the projections directly. The generic constructor equality expands
-- all the equations for products of simplicial sets during simplification.
set_option genInjectivity false in
/-- A one-vertex space with unital multiplication and a section of doubling. -/
structure Halving (X : SSet.{0}) where
  /-- The vertex. -/
  pt : Simplex 0 ⟶ X
  unique : ∀ q, q = pt
  /-- A binary operation. -/
  op : X ⊗ X ⟶ X
  left : fibreAt pt X ≫ op = 𝟙 X
  right : sectionAt pt X ≫ op = 𝟙 X
  /-- A division by two. -/
  half : X ⟶ X
  twice : half ≫ lift (𝟙 X) (𝟙 X) ≫ op = 𝟙 _

namespace Halving

variable (D : Halving X)

include D in
theorem scalar : ScalarZero X := by
  apply scalarZero_of_one_vertex (SSet.yonedaEquiv D.pt)
  intro y
  rw [← D.unique (SSet.yonedaEquiv.symm y), Equiv.apply_symm_apply]

theorem constant_zero {x : H X} (h : Pure (n + 1) x.val) :
    act (toPoint X ≫ D.pt) x = 0 := by
  have hv : act D.pt x = 0 := by
    rw [act_def, Simplex.high_zero (h.pull _) (x.normal.pull _) (Nat.succ_pos _), map_zero]
  rw [act_comp, hv, map_zero]

theorem primitive (gap : Gap X (n + 1)) {x : H X} (h : Pure (n + 1) x.val) :
    act D.op x = act (fst X X) x + act (snd X X) x := by
  apply eq_of_sum_zero
  apply product_axes D.unique D.scalar gap D.pt
    ((pure_act _ h).add ((pure_act _ h).add (pure_act _ h)))
  · rw [map_add, map_add, ← act_comp, ← act_comp, ← act_comp, D.left,
      fibreAt_fst, fibreAt_snd, act_id, D.constant_zero h, zero_add, twice_zero]
  · rw [map_add, map_add, ← act_comp, ← act_comp, ← act_comp, D.right,
      sectionAt, lift_fst, lift_snd, act_id, D.constant_zero h, add_zero, twice_zero]

include D

theorem vanish (gap : Gap X (n + 1)) {x : H X} (h : Pure (n + 1) x.val) : x = 0 := by
  have he := congrArg (fun f ↦ act f x) D.twice
  rw [act_comp, act_comp, D.primitive gap h, map_add, ← act_comp, ← act_comp, lift_fst,
    lift_snd, twice_zero, map_zero, act_id] at he
  exact he.symm

theorem gap (n : ℕ) : Gap X n := by
  induction n with
  | zero => exact fun _ _ _ hn ↦ (Nat.not_lt_zero _ hn).elim
  | succ n ih =>
    intro q x hq hn hx
    rcases (Nat.lt_succ_iff.mp hn).eq_or_lt with he | he
    · subst n
      cases q with
      | zero => omega
      | succ q => exact D.vanish ih hx
    · exact ih hq he hx

theorem acyclic : Acyclic X := by
  refine ⟨⟨D.pt⟩, D.scalar, ?_⟩
  rw [positiveAcyclic_iff]
  exact fun {n _} ha _ ↦ D.vanish (D.gap (n + 1)) ha.on_cl

end Halving

end TopologyByExample.CellLike
