/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Extend
public import Mathlib.LinearAlgebra.BilinearMap

/-!
# Attaching a coefficient to an integral chain

To read a coefficient at a specified lift, sample an integral
chain on the entire orbit. Transport by inverse group elements
before adding the sampled values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {G S A : Type} [Group G] [MulAction G S] [AddCommGroup A] (a : Rep G A)

/-- Attach a fixed coefficient to each summand before projection. -/
def put : Ch S →ₗ[ℤ] A →ₗ[ℤ] Orb G S A := lin (single a)

theorem put_atom (s : S) : put a (atom s) = single a s := lin_atom _ _

theorem put_add (z w : Ch S) (x) : put a (z + w) x = put a z x + put a w x := by
  rw [map_add, LinearMap.add_apply]

theorem put_sub (z w : Ch S) (x) : put a (z - w) x = put a z x - put a w x := by
  rw [map_sub, LinearMap.sub_apply]

theorem put_smul (m : ℤ) (z : Ch S) (x) : put a (m • z) x = m • put a z x := by
  rw [map_smul, LinearMap.smul_apply]

theorem put_zero (x) : put a (0 : Ch S) x = 0 := by rw [map_zero, LinearMap.zero_apply]

variable [IsCancelSMul G S]

theorem put_translate (g : G) (z : Ch S) (x) :
    put a (push (g • ·) z) x = put a z (a g⁻¹ x) := by
  suffices ((put a).flip x).comp (push (fun s : S ↦ g • s)) = (put a).flip (a g⁻¹ x) from
    DFunLike.congr_fun this z
  apply on_atoms
  intro s
  rw [LinearMap.comp_apply, LinearMap.flip_apply, LinearMap.flip_apply, push_atom,
    put_atom, put_atom, single_smul]

theorem read_put (s : S) (z : Ch S) (x) :
    read a s (put a z x) = lin (fun g : G ↦ a g⁻¹ x) (sample G s z) := by
  suffices (read a s).comp ((put a).flip x) =
      (lin (fun g : G ↦ a g⁻¹ x)).comp (sample G s) from DFunLike.congr_fun this z
  apply on_atoms
  intro y
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.flip_apply, put_atom]
  by_cases h : orbitOf G y = orbitOf G s
  · obtain ⟨g, rfl⟩ := (orbitOf_eq G _ _).mp h
    have he : sample G s (atom (g • s)) = atom g :=
      Finsupp.comapDomain_single (fun k : G ↦ k • s) g 1 (orbit_injective G s).injOn
    rw [he, lin_atom, single_smul, read_single]
  have hn : y ∉ Set.range (fun g : G ↦ g • s) := mt (orbitOf_eq G y s).mpr h
  have he : sample G s (atom y) = 0 :=
    Finsupp.comapDomain_single_of_notMem_range hn 1 (orbit_injective G s).injOn
  rw [he, map_zero, read_apply, single_other _ _ _ (Ne.symm h), map_zero]

end TopologyByExample.TriangleGroups.Dual.Twisted
