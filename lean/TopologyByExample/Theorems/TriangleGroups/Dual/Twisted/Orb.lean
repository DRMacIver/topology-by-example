/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.OrbitAction
public import Mathlib.LinearAlgebra.Pi

/-!
# Orbit chains with coefficients in a representation

For a free action with finitely many orbits, store one value at
each orbit representative. A change of lift transports the value
by the group action. An elementary chain places a single value at
a specified lift and extends equivariantly on its orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

/-- An array of values, one at each orbit representative. -/
abbrev Orb (G S A : Type) [Group G] [MulAction G S] := Orbits G S → A

variable {G S A : Type} [Group G] [MulAction G S]

theorem orbit_smul (g : G) (s : S) : orbitOf G (g • s) = orbitOf G s :=
  (orbitOf_eq G _ _).mpr ⟨g, rfl⟩

theorem orbit_out (x : Orbits G S) : orbitOf G x.out = x := Quotient.out_eq _

theorem transport_exists (G : Type) [Group G] [MulAction G S] (s : S) :
    ∃ g : G, g • (orbitOf G s).out = s :=
  (orbitOf_eq G _ _).mp (orbit_out _).symm

/-- A group element carrying the representative to a given lift. -/
def transport (G : Type) [Group G] [MulAction G S] (s : S) : G :=
  (transport_exists G s).choose

theorem transport_apply (G : Type) [Group G] [MulAction G S] (s : S) :
    transport G s • (orbitOf G s).out = s :=
  (transport_exists G s).choose_spec

variable [AddCommGroup A] (a : Rep G A)

/-- Read an equivariant value at any lift. -/
def read (s : S) : Orb G S A →ₗ[ℤ] A :=
  (a (transport G s)).comp (LinearMap.proj (orbitOf G s))

theorem read_apply (s : S) (x) : read a s x = a (transport G s) (x (orbitOf G s)) := rfl

/-- Place a single value at a specified lift. -/
def single (s : S) : A →ₗ[ℤ] Orb G S A := by
  classical
  exact (LinearMap.single ℤ (fun _ ↦ A) (orbitOf G s)).comp (a (transport G s)⁻¹)

theorem single_apply (s : S) (x) :
    single a s x (orbitOf G s) = a (transport G s)⁻¹ x := by
  classical
  simp only [single, LinearMap.comp_apply, LinearMap.single_apply, Pi.single_eq_same]

theorem single_other (s : S) (x) {i} (h : i ≠ orbitOf G s) :
    single a s x i = 0 := by
  classical
  simp only [single, LinearMap.comp_apply, LinearMap.single_apply, Pi.single_eq_of_ne h]

theorem read_single (s : S) (x) : read a s (single a s x) = x := by
  rw [read_apply, single_apply, act_inv']

variable [IsCancelSMul G S]

theorem transport_out (x : Orbits G S) : transport G x.out = 1 := by
  have h := transport_apply G x.out
  rw [orbit_out] at h
  exact isCancelSMul_iff_eq_one_of_smul_eq.mp inferInstance _ _ h

theorem transport_smul (g : G) (s : S) : transport G (g • s) = g * transport G s := by
  have h := transport_apply G (g • s)
  rw [orbit_smul] at h
  apply IsCancelSMul.right_cancel _ _ (orbitOf G s).out
  rw [mul_smul, transport_apply, h]

theorem read_out (i : Orbits G S) (x) : read a i.out x = x i := by
  rw [read_apply, transport_out, orbit_out, act_one]

theorem read_smul (g : G) (s : S) (x) : read a (g • s) x = a g (read a s x) := by
  rw [read_apply, transport_smul, orbit_smul, act_mul, read_apply]

theorem single_out (i : Orbits G S) (x) : single a i.out x i = x := by
  rw [← read_out a i (single a i.out x), read_single]

theorem single_smul (g : G) (s : S) (x) :
    single a (g • s) x = single a s (a g⁻¹ x) := by
  classical
  simp only [single, LinearMap.comp_apply, LinearMap.single_apply, orbit_smul, transport_smul,
    mul_inv_rev, act_mul]

theorem read_ext {x y : Orb G S A} (h : ∀ s, read a s x = read a s y) : x = y := by
  funext i
  rw [← read_out a i x, ← read_out a i y, h]

end TopologyByExample.TriangleGroups.Dual.Twisted
