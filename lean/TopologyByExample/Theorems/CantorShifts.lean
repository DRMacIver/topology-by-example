/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Discrete
import Mathlib.Basic.Denumerable

/-!
# Faithful actions by shifts on Cantor space

Given a group, let it permute a family of binary coordinates by
left multiplication. Including a natural-number coordinate makes
the index set countably infinite even for finite groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function

namespace TopologyByExample

/-- The left shift on a binary cube indexed by a group with multiplicity. -/
def binaryShift (G I : Type*) [Group G] :
    G →* ((G × I → Bool) ≃ₜ (G × I → Bool)) where
  toFun g :=
    { toFun := fun a j ↦ a (g⁻¹ * j.1, j.2)
      invFun := fun a j ↦ a (g * j.1, j.2)
      left_inv := by intro a; ext j; simp
      right_inv := by intro a; ext j; simp
      continuous_toFun := continuous_pi fun _ ↦ continuous_apply _
      continuous_invFun := continuous_pi fun _ ↦ continuous_apply _ }
  map_one' := by
    ext a j
    change a (1⁻¹ * j.1, j.2) = a j
    simp
  map_mul' g h := by
    ext a j
    change a ((g * h)⁻¹ * j.1, j.2) = a (h⁻¹ * (g⁻¹ * j.1), j.2)
    rw [mul_inv_rev, mul_assoc]

/-- The coordinate action is faithful as soon as there is one copy. -/
theorem injective_binaryShift (G I : Type*) [Group G] [Nonempty I] :
    Injective (binaryShift G I) := by
  classical
  intro g h he
  obtain ⟨i⟩ := ‹Nonempty I›
  let a := fun j : G × I ↦ decide (j.1 = 1)
  have ht := congrArg (fun e : (G × I → Bool) ≃ₜ (G × I → Bool) ↦ e a (g, i)) he
  change decide (g⁻¹ * g = 1) = decide (h⁻¹ * g = 1) at ht
  simpa [inv_mul_eq_one, eq_comm] using ht

/-- A countable group has a Cantor shift space, even if the group is finite. -/
theorem nonempty_homeomorph_binaryShift_cantor (G : Type*) [Group G] [Countable G] :
    Nonempty ((G × ℕ → Bool) ≃ₜ (ℕ → Bool)) := by
  obtain ⟨e⟩ : Nonempty (G × ℕ ≃ ℕ) := nonempty_equiv_of_countable
  exact ⟨Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) e⟩

end TopologyByExample
