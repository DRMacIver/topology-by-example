/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Patch
public import TopologyByExample.Theorems.CellLike.PureCup
public import TopologyByExample.Theorems.CellLike.RelativeEq

/-!
# Leading classes of filtered cochains

On a fixed layer the relative cohomology calculation gives one fibre
class at each nondegenerate simplex. These classes determine a cochain
modulo higher filtration and a coboundary in the same filtration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E X : SSet.{0}} {f : E ⟶ B} {p q : ℕ}
  {C : Charts f X} {a b : Co E} {u v : B.nonDegenerate p → H X}

/-- The leading classes of a cochain over the p-simplices. -/
structure Layer (C : Charts f X) (p : ℕ) (a : Co E) (u : B.nonDegenerate p → H X) : Prop where
  weight : W f p a
  chart : ∀ x, RelEq (Cell.wall p ⊥) (pull (C.chart x) a) (cross (Cell.fund p) (u x).val)

namespace Layer

theorem exists_of_weight (C : Charts f X) (h : W f p a) (hd : W f (p + 1) (d a)) :
    ∃ u, Layer C p a u := by
  choose c hc he using fun x ↦ C.chart_decomposition x h hd
  refine ⟨fun x ↦ cl (c x), h, fun x ↦ ?_⟩
  exact RelEq.trans (he x)
    (RelEq.fund_cross _ (hc x) (H.d_val _) (H.cl_val_eq _).symm)

theorem differential (h : Layer C p a u) : W f (p + 1) (d a) := by
  apply C.successor h.weight.on_d
  intro x
  rw [← d_pull, (h.chart x).differential, cycle_cross (Cell.d_fund _) (H.d_val _)]

theorem unique (h : Layer C p a u) (g : Layer C p a v) : u = v := by
  funext x
  have he := RelEq.fund_reflect (H.d_val _) (H.d_val _) ((h.chart x).symm.trans (g.chart x))
  rwa [H.cl_val_eq, H.cl_val_eq] at he

theorem degree (h : Layer C p a u) (ha : Pure (p + q) a) (x : B.nonDegenerate p) :
    Pure q (u x).val := by
  have g := (h.chart x).on_part (p + q)
  rw [(ha.pull _).part_eq, (Cell.pure_fund p).part_cross] at g
  have he := RelEq.fund_reflect (H.d_val _) (cycle_part (H.d_val _) q) ((h.chart x).symm.trans g)
  rw [H.cl_val_eq] at he
  rw [he]
  exact (pure_part q _).on_cl

theorem higher (C : Charts f X) (h : W f (p + 1) a) : Layer C p a 0 where
  weight := h.mono (Nat.le_succ _)
  chart x := RelEq.of_eq (by rw [C.chart_zero x h, Pi.zero_apply, Submodule.coe_zero, map_zero])

theorem boundary (C : Charts f X) (h : W f p a) : Layer C p (d a) 0 where
  weight := h.on_d
  chart x := ⟨_, C.chart_wall x h, by
    rw [Pi.zero_apply, Submodule.coe_zero, map_zero, zero_add, d_pull]⟩

theorem add (h : Layer C p a u) (g : Layer C p b v) : Layer C p (a + b) (u + v) where
  weight := h.weight.add g.weight
  chart x := by
    rw [Pi.add_apply, Submodule.coe_add, map_add, map_add]
    exact (h.chart x).add (g.chart x)

theorem smul (h : Layer C p a u) (r : F) : Layer C p (r • a) (r • u) where
  weight := h.weight.smul _
  chart x := by
    rw [Pi.smul_apply, Submodule.coe_smul_of_tower, map_smul, map_smul]
    exact (h.chart x).smul r

theorem sum {ι : Type*} {s : Finset ι} {t : ι → Co E} {r : ι → B.nonDegenerate p → H X}
    (h : ∀ i ∈ s, Layer C p (t i) (r i)) : Layer C p (∑ i ∈ s, t i) (∑ i ∈ s, r i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    rw [Finset.sum_empty, Finset.sum_empty]
    exact higher C (W.zero _ _)
  | @insert i s hi ih =>
    rw [Finset.sum_insert hi, Finset.sum_insert hi]
    exact (h _ (Finset.mem_insert_self _ _)).add (ih fun j hj ↦ h _ (Finset.mem_insert_of_mem hj))

theorem cancel (h : Layer C p a u) (g : Layer C p b u) : Layer C p (a + b) 0 := by
  simpa only [twice_zero] using h.add g

theorem exact_of_zero (h : Layer C p a 0) : ∃ t, W f p t ∧ W f (p + 1) (a + d t) := by
  apply C.patch_boundary h.weight
  intro x
  obtain ⟨t, ht, he⟩ := h.chart x
  rw [Pi.zero_apply, Submodule.coe_zero, map_zero, zero_add] at he
  exact ⟨t, ht, he⟩

theorem zero_of_exact (h : Layer C p a u) (hw : W f p b) (he : W f (p + 1) (a + d b)) :
    u = 0 := by
  have e := (h.add (boundary C hw)).unique (higher C he)
  rwa [add_zero] at e

end Layer

end TopologyByExample.CellLike
