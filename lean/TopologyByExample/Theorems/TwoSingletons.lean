/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.SmallClasses
public import Mathlib.SetTheory.Cardinal.Basic
import Mathlib.Tactic.TypeStar

/-!
# Two bounds from open and closed singletons

In an ultraconnected space there is at most one closed point. Hyperconnectedness
limits the remaining points under either of two separation hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X] [UltraconnectedSpace X]

private theorem small_of_unique_nonclosed
    (h : ∀ x y : X, ¬ IsClosed ({x} : Set X) → ¬ IsClosed ({y} : Set X) → x = y) :
    ¬ 3 ≤ Cardinal.mk X := by
  classical
  let code (x : X) : ULift.{u} (Fin 2) := ⟨if IsClosed ({x} : Set X) then 1 else 0⟩
  have inj : Function.Injective code := by
    intro x y e
    by_cases hx : IsClosed ({x} : Set X) <;> by_cases hy : IsClosed ({y} : Set X)
    · obtain ⟨z, hz, hz'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
      rw [hx.closure_eq, mem_singleton_iff] at hz
      rw [hy.closure_eq, mem_singleton_iff] at hz'
      exact hz.symm.trans hz'
    · simp [code, hx, hy] at e
    · simp [code, hx, hy] at e
    · exact h x y hx hy
  have hle : Cardinal.mk X ≤ 2 := by simpa using Cardinal.mk_le_of_injective inj
  exact fun h3 ↦ (by norm_num : ¬ (3 : Cardinal.{u}) ≤ 2) (h3.trans hle)

variable [PreirreducibleSpace X]

/-- Open and closed singletons each account for at most one point. -/
theorem THalfSpace.small_of_preirreducible_ultraconnected (h : THalfSpace X) :
    ¬ 3 ≤ Cardinal.mk X := by
  apply small_of_unique_nonclosed
  intro x y hx hy
  have hd := ((h x).resolve_right hx).dense (singleton_nonempty _)
  obtain ⟨z, hz, hz'⟩ := hd.inter_open_nonempty {y} ((h y).resolve_right hy)
    (singleton_nonempty _)
  exact (mem_singleton_iff.mp hz').symm.trans (mem_singleton_iff.mp hz)

/-- Under nodec every nonclosed singleton is dense, and T₀ makes such a point unique. -/
theorem NodecSpace.small_of_preirreducible_ultraconnected [T0Space X] (h : NodecSpace X) :
    ¬ 3 ≤ Cardinal.mk X := by
  have hd (x : X) (hx : ¬ IsClosed ({x} : Set X)) : Dense ({x} : Set X) := by
    have hn : (interior (closure ({x} : Set X))).Nonempty :=
      ne_empty_iff_nonempty.mp fun he ↦ hx (h _ he)
    simpa only [dense_iff_closure_eq, closure_closure] using
      (isOpen_interior.dense hn).mono interior_subset
  apply small_of_unique_nonclosed
  intro x y hx hy
  have hxy : x ⤳ y := specializes_iff_mem_closure.mpr (hd x hx y)
  exact (hxy.antisymm (specializes_iff_mem_closure.mpr (hd y hy x))).eq

end TopologyByExample
