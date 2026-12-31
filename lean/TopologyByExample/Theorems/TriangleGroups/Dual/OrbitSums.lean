/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Orbits

/-!
# Summing incidence relations over free orbits

Enumerate the coefficients along an orbit by group elements. Since
the action is free this gives every coefficient exactly once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

variable (G : Type) [Group G] {S : Type} [MulAction G S] [IsCancelSMul G S]

theorem orbit_injective (x : S) : Function.Injective (fun g : G ↦ g • x) :=
  fun a b ↦ IsCancelSMul.right_cancel a b x

/-- All coefficients in a specified orbit. -/
def sample (x : S) : Ch S →ₗ[ℤ] Ch G :=
  (Finsupp.comapDomain.addMonoidHom (M := ℤ) (orbit_injective G x)).toIntLinearMap

theorem sample_apply (x : S) (z : Ch S) (g : G) : sample G x z g = z (g • x) := rfl

private theorem coeff_atom (x y : S) :
    coeff G (atom y) x = aug _ (sample G x (atom y)) := by
  classical
  rw [coeff, descend, push_atom]
  by_cases h : orbitOf G y = orbitOf G x
  · rw [h]
    obtain ⟨g, rfl⟩ := (orbitOf_eq G _ _).mp h
    have e : sample G x (atom (g • x)) = atom g :=
      Finsupp.comapDomain_single (fun k : G ↦ k • x) g 1 (orbit_injective G x).injOn
    rw [e, aug_atom]
    exact Finsupp.single_eq_same
  · have he : y ∉ Set.range (fun g : G ↦ g • x) := mt (orbitOf_eq G y x).mpr h
    have e : sample G x (atom y) = 0 :=
      Finsupp.comapDomain_single_of_notMem_range he 1 (orbit_injective G x).injOn
    rw [e, map_zero]
    exact Finsupp.single_eq_of_ne (Ne.symm h)

theorem coeff_sample (z : Ch S) (x : S) : coeff G z x = aug _ (sample G x z) := by
  induction z using chain_induction with
  | zero => simp [coeff]
  | add a b ha hb =>
    rw [map_add, map_add, ← ha, ← hb]
    simp only [coeff, map_add, Finsupp.add_apply]
  | term s k =>
    rw [map_smul, map_smul, ← coeff_atom]
    simp only [coeff, map_smul, Finsupp.smul_apply]

end TopologyByExample.TriangleGroups.Dual
