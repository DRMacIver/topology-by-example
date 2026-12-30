/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Shells

/-!
# Freely indexed dense orbits with mixing translations

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open RigidTraces

variable {G : Type} [Group G]

/-- A mixing action on Baire space with a free dense orbit. We retain
the distinguished point to choose directions equivariantly. -/
structure Action (G : Type) [Group G] where
  /-- The homeomorphisms of the action. -/
  move : G → Branch ≃ₜ Branch
  /-- The action is unital. -/
  unit : ∀ x, move 1 x = x
  /-- Actions are on the left. -/
  mul : ∀ g k x, move (g * k) x = move g (move k x)
  /-- All but finitely many translates of one open set meet the other. -/
  mixing : ∀ U V : Set Branch, IsOpen U → U.Nonempty → IsOpen V → V.Nonempty →
    ∀ᶠ g in cofinite, ∃ x ∈ U, move g x ∈ V
  /-- The starting point of the orbit. -/
  centre : Branch
  /-- The orbit has no repetitions. -/
  free : Injective (fun g ↦ move g centre)
  /-- The orbit is dense in Baire space. -/
  dense : DenseRange (fun g ↦ move g centre)

/-- Coordinates in the ordinary orbit. -/
def Action.orbit (a : Action G) (g : G) : Branch := a.move g a.centre

theorem Action.orbit_mul (a : Action G) (g k : G) :
    a.orbit (g * k) = a.move g (a.orbit k) := a.mul _ _ _

@[simp] theorem Action.orbit_one (a : Action G) : a.orbit 1 = a.centre := a.unit _

variable (e : G ≃ ℕ)

/-- A coordinate shift, after enumerating the vertices by natural numbers. -/
def shift (g : G) : Branch ≃ₜ Branch where
  toFun x i := x (e (e.symm i * g))
  invFun x i := x (e (e.symm i * g⁻¹))
  left_inv x := by funext i; simp
  right_inv x := by funext i; simp
  continuous_toFun := continuous_pi fun _ ↦ continuous_apply _
  continuous_invFun := continuous_pi fun _ ↦ continuous_apply _

theorem shift_apply (g : G) (x : Branch) (i : ℕ) : shift e g x i = x (e (e.symm i * g)) := rfl

theorem shift_one (x : Branch) : shift e 1 x = x := by
  funext i
  simp [shift_apply]

theorem shift_mul (g k : G) (x : Branch) : shift e (g * k) x = shift e g (shift e k x) := by
  funext i
  simp [shift_apply, mul_assoc]

/-- Only a finite set of group elements can cause a collision between
two prescribed finite blocks of coordinates. -/
theorem shift_mixing (U V : Set Branch) (ho : IsOpen U) (hn : U.Nonempty)
    (hv : IsOpen V) (hm : V.Nonempty) :
    ∀ᶠ g in cofinite, ∃ x ∈ U, shift e g x ∈ V := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨y, hy⟩ := hm
  obtain ⟨m, hu⟩ := cyl_basis (ho.mem_nhds hx)
  obtain ⟨n, hw⟩ := cyl_basis (hv.mem_nhds hy)
  apply eventually_cofinite.mpr
  refine ((finite_Iio n).image2 (fun i j ↦ (e.symm i)⁻¹ * e.symm j) (finite_Iio m)).subset ?_
  intro g hg
  by_contra h
  let z : Branch := fun i ↦ if i < m then x i else shift e g⁻¹ y i
  apply hg
  refine ⟨z, hu (PiNat.mem_cylinder_iff.mpr fun i hi ↦ ite_eq_left hi),
    hw (PiNat.mem_cylinder_iff.mpr fun i hi ↦ ?_)⟩
  have hj : ¬ e (e.symm i * g) < m := by
    intro hj
    exact h ⟨i, hi, _, hj, by simp⟩
  simp [shift_apply, z, hj]

end TopologyByExample.ShiftOrbit
