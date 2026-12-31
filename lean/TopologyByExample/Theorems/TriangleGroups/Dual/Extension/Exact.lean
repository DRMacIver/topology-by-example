/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Extension.Retract

/-!
# Exactness of the resolution extended by a triangle factor

A cycle differs by a boundary from the inclusion of its projection.
Use the given resolution to fill that projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Extension

open OrbitLefschetz Product CWComplexes.CyclicChains

variable {G : Type} [Group G] (R : Resolution G) (t : Signature)

theorem erase_aug (z) :
    augmentation (R.B 0) (erase R t 0 z) = augmentation (B R t 0) z := by
  rw [augmentation_eq, augmentation_eq]
  suffices (aug _).comp (erase R t 0) = aug _ from DFunLike.congr_fun this z
  apply on_atoms
  rintro (⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩)
  · rw [LinearMap.comp_apply, erase, lin_atom, aug_atom]
    exact (aug_atom _).symm
  · exact Empty.elim a
  exact Empty.elim a

theorem contraction_start (A : Contraction t) (z) :
    d R t 0 (raise R A 0 z) = z - insert R t 0 (erase R t 0 z) := by
  suffices (d R t 0).comp (raise R A 0) = LinearMap.id - (insert R t 0).comp (erase R t 0) from
    DFunLike.congr_fun this z
  apply ext R t
  · intro x y
    rw [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.id_apply,
      LinearMap.comp_apply, raise_v, d_e, A.endpoints, erase_v, map_smul,
      map_sub, map_smul, show horizontal R 1 x = 0 from rfl, map_zero,
      LinearMap.zero_apply, sub_zero]
    rfl
  · intro x y
    have : Subsingleton (Ch (H R 1)) := inferInstanceAs (Subsingleton (Ch Empty))
    rw [Subsingleton.elim x 0, map_zero, LinearMap.zero_apply, map_zero, map_zero]
  intro x y
  have : Subsingleton (Ch (H R 0)) := inferInstanceAs (Subsingleton (Ch Empty))
  rw [Subsingleton.elim x 0, map_zero, LinearMap.zero_apply, map_zero, map_zero]

variable [Infinite t.W]

theorem exact₀ (z) : z ∈ LinearMap.range (d R t 0) ↔ augmentation (B R t 0) z = 0 := by
  rw [← erase_aug, ← R.exact₀]
  constructor
  · rintro ⟨w, rfl⟩
    exact ⟨_, (erase_d R t _ _).symm⟩
  rintro ⟨w, hw⟩
  obtain ⟨A⟩ := contraction t
  exact ⟨raise R A 0 z + insert R t 1 w, by
    rw [map_add, contraction_start, d_insert, hw, sub_add_cancel]⟩

theorem exactS (n z) (hz : d R t n z = 0) : z ∈ LinearMap.range (d R t (n + 1)) := by
  have h : R.d n (erase R t (n + 1) z) = 0 := by rw [← erase_d, hz, map_zero]
  obtain ⟨w, hw⟩ := R.exactS n _ h
  obtain ⟨A⟩ := contraction t
  have hs := contraction_step R A n z
  rw [hz, map_zero, add_zero] at hs
  exact ⟨raise R A _ z + insert R t _ w, by rw [map_add, hs, d_insert, hw, sub_add_cancel]⟩

end TopologyByExample.TriangleGroups.Dual.Extension
