/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Orbits
public import TopologyByExample.Theorems.AbelianCoinvariants

/-!
# Chain relations and orbit coefficients

A chain downstairs is zero exactly when a lift is a sum of differences
of translates. The same observation characterizes the chains that
bound after projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

open CWComplexes.CyclicChains

variable {S T : Type}

theorem augmentation_eq (S : Type) : augmentation S = aug S := by
  apply on_atoms
  intro s
  rw [aug_atom, atom, augmentation, Finsupp.lsum_single, LinearMap.id_apply]

theorem project_eq_push (f : S → T) : project f = push f := by
  apply on_atoms
  intro s
  rw [push_atom, project, atom, atom, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]

variable {G : Type} [Group G] [MulAction G S]

theorem translate_eq_push (g : G) :
    translate (A := S) g = push (fun x ↦ g • x) := project_eq_push _

theorem descend_kernel (z : Ch S) :
    descend G z = 0 ↔ z ∈ rels (⊤ : Subgroup G) S := by
  rw [descend, ← project_eq_push]
  exact project_eq_zero_iff _ (orbitOf_surjective G) (fun a b ↦ by
    simpa only [Subgroup.mem_top, true_and] using orbitOf_eq G a b) z

theorem descend_boundary (d : Ch T →ₗ[ℤ] Ch S) (z : Ch S) :
    (∃ y, descend G z = descend G (d y)) ↔
      z ∈ rels (⊤ : Subgroup G) S ⊔ LinearMap.range d := by
  constructor
  · rintro ⟨y, hy⟩
    have hz : descend G (z - d y) = 0 := by rw [map_sub, hy, sub_self]
    exact Submodule.mem_sup.mpr ⟨_, (descend_kernel _).mp hz, _, ⟨y, rfl⟩, sub_add_cancel _ _⟩
  · intro hz
    obtain ⟨a, ha, _, ⟨y, rfl⟩, rfl⟩ := Submodule.mem_sup.mp hz
    exact ⟨y, by rw [map_add, (descend_kernel _).mpr ha, zero_add]⟩

end TopologyByExample.TriangleGroups.Dual
