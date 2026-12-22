/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianCyclicOrder
public import TopologyByExample.Theorems.ArtinianLevelActions
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.Perm.Basic

/-!
# Symmetries of countable sums of finite chains with optional links

Disjoint rotations of the levels generate an infinite group. It is abelian
exactly when the chains are linked. Keeping the level sizes constant
bounds the order of every element, while increasing them admits an
element of infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Function

namespace TopologyByExample.ChainCycle

/-- Use constant or increasing sizes for successive levels. -/
abbrev blocks (a t : Bool) (i : ℕ) := ChainCycle a (if t then 0 else i)

variable (a t : Bool)

theorem infinite_actions : Infinite (Levels (blocks a t) ≃ₜ Levels (blocks a t)) := by
  let f (j i : ℕ) : blocks a t i ≃o blocks a t i :=
    if i = j then rotate else OrderIso.refl _
  apply Infinite.of_injective (fun j ↦ Levels.act (f j))
  intro i j h
  have e := congrFun (Levels.act_injective h) i
  by_contra hi
  simp only [f, ite_eq_left rfl, ite_eq_right hi] at e
  apply rotate_ne (a := a) (n := if t then 0 else i) 1 Nat.one_pos (by omega)
  exact congrArg (fun g : blocks a t i ≃o blocks a t i ↦ g (foot 0)) e

theorem abelian : AbelianHomeomorphismGroup (Levels (blocks a t)) ↔ a = true := by
  cases a
  · refine ⟨fun h ↦ ?_, by simp⟩
    let r := Levels.act (A := blocks false t) fun _ ↦ rotate
    let f := Levels.act (A := blocks false t) fun _ ↦ reflect
    have h0 := congrArg (fun e : Levels (blocks false t) ≃ₜ Levels (blocks false t) ↦
      e (Levels.point 0 (foot 0))) (h.out r f)
    exact False.elim (noncommute (n := if t then 0 else 0)
      (Levels.point_injective (A := blocks false t) 0 h0))
  · refine ⟨fun _ ↦ rfl, fun _ ↦ ⟨fun e f ↦ ?_⟩⟩
    obtain ⟨g, rfl⟩ := Levels.act_surjective e
    obtain ⟨h, rfl⟩ := Levels.act_surjective f
    apply Homeomorph.ext
    rintro ⟨i, x⟩
    exact congrArg (Levels.point i) (commute (h i) (g i) x)

theorem torsion : TorsionHomeomorphismGroup (Levels (blocks a t)) ↔ t = true := by
  cases t
  · refine ⟨fun h ↦ ?_, by simp⟩
    let r : ∀ i, blocks a false i ≃o blocks a false i := fun _ ↦ rotate
    obtain ⟨k, hk, he⟩ := h.out (Levels.act r)
    have h0 := congrFun he (Levels.point k (foot 0))
    rw [Levels.iterate_act, id_eq] at h0
    exact False.elim (rotate_ne (a := a) (n := k) k hk (by omega) (Levels.point_injective k h0))
  · refine ⟨fun _ ↦ rfl, fun _ ↦ ⟨fun e ↦ ?_⟩⟩
    obtain ⟨g, rfl⟩ := Levels.act_surjective e
    refine ⟨Nat.card (Equiv.Perm (ChainCycle a 0)), Nat.card_pos, ?_⟩
    funext x
    obtain ⟨i, x⟩ := x
    change (Levels.act g : Levels (blocks a true) → _)^[Nat.card (Equiv.Perm (ChainCycle a 0))]
      (Levels.point i x) = Levels.point i x
    rw [Levels.iterate_act]
    apply congrArg (Levels.point i)
    let p : Equiv.Perm (ChainCycle a 0) := (g i).toEquiv
    have h := congrArg (fun q : Equiv.Perm (ChainCycle a 0) ↦ (q : _ → _))
      (pow_card_eq_one' (x := p))
    rw [Equiv.Perm.coe_pow] at h
    exact congrFun h x

end TopologyByExample.ChainCycle
