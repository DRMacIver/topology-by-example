/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Model.Functions

/-!
# Finite flips of a set of ordinals

Sets of positions act on binary branches by symmetric difference. The action
of the finite sets will extend to all conditions of a finite support iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I g h k x : ZFSet.{u}}

/-- Toggle the bits in the second set. -/
@[expose] def add (g h : ZFSet.{u}) : ZFSet.{u} := (g \ h) ∪ (h \ g)

theorem mem_add : x ∈ add g h ↔ (x ∈ g ∧ x ∉ h) ∨ (x ∈ h ∧ x ∉ g) := by
  rw [add, ZFSet.mem_union, ZFSet.mem_sdiff, ZFSet.mem_sdiff]

theorem add_comm (g h : ZFSet.{u}) : add g h = add h g :=
  ZFSet.ext fun _ ↦ by rw [mem_add, mem_add, or_comm]

theorem add_assoc (g h k : ZFSet.{u}) : add (add g h) k = add g (add h k) := by
  refine ZFSet.ext fun x ↦ ?_
  simp only [mem_add]
  tauto

theorem add_empty (g : ZFSet.{u}) : add g ∅ = g := by
  refine ZFSet.ext fun x ↦ ?_
  simp [mem_add]

theorem empty_add (g : ZFSet.{u}) : add ∅ g = g := by rw [add_comm, add_empty]

theorem add_self (g : ZFSet.{u}) : add g g = ∅ := by
  refine ZFSet.ext fun x ↦ ?_
  simp [mem_add]

theorem add_left_cancel (g h : ZFSet.{u}) : add g (add g h) = h := by
  rw [← add_assoc, add_self, empty_add]

theorem add_right_cancel (g h : ZFSet.{u}) : add (add g h) h = g := by
  rw [add_assoc, add_self, add_empty]

theorem add_sdiff (g h k : ZFSet.{u}) : add g h \ k = add (g \ k) (h \ k) := by
  refine ZFSet.ext fun x ↦ ?_
  simp only [ZFSet.mem_sdiff, mem_add]
  tauto

theorem add_mem (hg : g ∈ V) (hh : h ∈ V) : add g h ∈ V :=
  union_mem (sdiff_mem hg hh) (sdiff_mem hh hg)

theorem add_sub (hg : g ⊆ I) (hh : h ⊆ I) : add g h ⊆ I := by
  intro x hx
  exact (mem_add.mp hx).elim (fun hg' ↦ hg hg'.1) (fun hh' ↦ hh hh'.1)

theorem add_fin (hi : I ∈ V) (hg : g ∈ finSubsetsIn V I) (hh : h ∈ finSubsetsIn V I) :
    add g h ∈ finSubsetsIn V I :=
  mem_finSubsetsIn_of_subset hi (union_mem_finSubsetsIn hi hg hh) fun _ hx ↦
    ZFSet.mem_union.mpr ((mem_add.mp hx).imp And.left And.left)

end TopologyByExample.Forcing.Orbit
