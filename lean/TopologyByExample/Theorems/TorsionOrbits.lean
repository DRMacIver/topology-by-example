/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Open orbits and periodic homeomorphisms

An open orbit contains every point specialising to any of its elements. A finite-order
homeomorphism cannot carry a point strictly up the specialisation preorder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology

namespace TopologyByExample

/-- Open orbits and a torsion homeomorphism group imply symmetric specialisation. -/
theorem r0Space_of_openOrbits_torsion {X : Type*} [TopologicalSpace X]
    [OpenOrbitsSpace X] [TorsionHomeomorphismGroup X] : R0Space X := by
  refine ⟨⟨fun x y h ↦ ?_⟩⟩
  obtain ⟨e, he⟩ := specializes_iff_forall_open.mp h _ (OpenOrbitsSpace.out y)
    ⟨Homeomorph.refl X, rfl⟩
  obtain ⟨n, hn, hp⟩ := TorsionHomeomorphismGroup.out e
  have hs : e y ⤳ y := he.symm ▸ h
  have iter (k : ℕ) : (e : X → X)^[k] y ⤳ y := by
    induction k with
    | zero => exact specializes_rfl
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      exact (ih.map e.continuous).trans hs
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  have back := (iter k).map e.continuous
  rw [← Function.iterate_succ_apply' (e : X → X) k y, hp, he] at back
  exact back

end TopologyByExample
