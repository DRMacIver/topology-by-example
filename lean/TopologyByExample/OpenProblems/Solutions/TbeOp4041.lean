/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp4041.WedgeRefinement
public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.Main

/-!
# A commuting involution need not force a fixed point

Take three copies of a tree-like continuum with a fixed-point-free self-map, and
identify one point in all three copies. Exchange the second and third branches.
Collapsing those branches onto the base point and applying the given map on the
first branch gives a fixed-point-free self-map commuting with the exchange.

The input is the periodic-point-free continuum constructed in the module
`TreeLike.PeriodicPointFree.Main`. The commuting-map question is Problem 34 in
Wayne Lewis, *Continuum theory problems*, Topology Proceedings 8 (1983), p. 370.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology TopologicalSpace TopologyByExample.TreeLike
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4041

open Wedge

private def swap : Fin 3 ≃ Fin 3 := Equiv.swap 1 2

private def exchange {X : Type} (p : X) : Space p → Space p
  | none => none
  | some (i, a) => some (swap i, a)

private theorem exchange_put {X : Type} (p : X) (i : Fin 3) (x : X) :
    exchange p (put p i x) = put p (swap i) x := by
  classical
  by_cases h : x = p
  · subst x
    rw [put_root, put_root]
    rfl
  · simp only [put, dite_eq_right h, exchange]
    rfl

private theorem exchange_twice {X : Type} (p : X) (z : Space p) :
    exchange p (exchange p z) = z := by
  obtain ⟨i, x, rfl⟩ := exists_put (p := p) z
  rw [exchange_put, exchange_put]
  exact congrArg (fun j => put p j x) (Equiv.swap_apply_self (1 : Fin 3) 2 i)

private theorem continuous_exchange {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] (p : X) : Continuous (exchange p) := by
  apply (quotient_branchMap p).continuous_iff.mpr
  apply continuous_prod_of_discrete_left.mpr
  intro i
  convert continuous_put p (swap i) using 1
  funext x
  exact exchange_put p i x

private def involution {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (p : X) : Space p ≃ₜ Space p where
  toFun := exchange p
  invFun := exchange p
  left_inv := exchange_twice p
  right_inv := exchange_twice p
  continuous_toFun := continuous_exchange p
  continuous_invFun := continuous_exchange p

private theorem swap_zero : swap 0 = 0 := by decide
private theorem swap_one : swap 1 = 2 := by decide

private theorem exchange_coord {X : Type} (p : X) (z : Space p) :
    coords p (exchange p z) 0 = coords p z 0 := by
  obtain ⟨i, x, rfl⟩ := exists_put (p := p) z
  rw [exchange_put, coords_put, coords_put]
  have h : 0 = swap i ↔ 0 = i := by
    simpa only [swap_zero] using (swap.injective.eq_iff (a := 0) (b := i))
  simp only [h]

/-- A tree-like continuum can have a fixed-point-free map commuting with a nontrivial involution. -/
theorem disproved :
    ¬ PearlTopologyProceedings2.Lewis34BellamyTreeLikeMapCommutingPeriodicHomeoFpp := by
  let X := PeriodicPointFree.Xm
  let hX := PeriodicPointFree.isTreeLikeContinuum_Xm
  let _ : Nontrivial X := hX.1.1.1
  let _ : ConnectedSpace X := hX.1.1.2.2.1
  let p : X := Classical.arbitrary X
  let f (z : Space p) : Space p := branch p 0 (PeriodicPointFree.fm (coords p z 0))
  have hf : Continuous f := (continuous_put p 0).comp (PeriodicPointFree.fm.continuous.comp
    ((continuous_apply 0).comp (coords_embedding p).continuous))
  have htc := PeriodicPointFree.isTreeLikeContinuum_of_hasTreeCovers
    (Wedge.hasTreeCovers p PeriodicPointFree.hasTreeCovers_Xm)
  intro h
  obtain ⟨z, hz⟩ := h (Space p) f (involution p) 2 htc hf (by decide)
    (fun z => exchange_twice p z) (by
      obtain ⟨x, hx⟩ := exists_ne p
      refine ⟨put p 1 x, fun he => ?_⟩
      change exchange p (put p 1 x) = put p 1 x at he
      rw [exchange_put, swap_one] at he
      exact ((put_eq.mp he).2.elim (by decide : (2 : Fin 3) ≠ 1) hx)) (by
      intro z
      change put p 0 (PeriodicPointFree.fm (coords p (exchange p z) 0)) =
        exchange p (put p 0 (PeriodicPointFree.fm (coords p z 0)))
      rw [exchange_coord, exchange_put, swap_zero])
  have hx := congrArg (fun a : Space p => coords p a 0) hz
  change coords p (put p 0 (PeriodicPointFree.fm (coords p z 0))) 0 = _ at hx
  simp only [coords_put, ite_true] at hx
  exact PeriodicPointFree.fm_no_periodic 1 (by decide) _ hx

end TopologyByExample.OpenProblems.Solutions.TbeOp4041
