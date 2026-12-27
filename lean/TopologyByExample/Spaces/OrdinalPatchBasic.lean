/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# Coherent compact neighbourhoods on the first uncountable ordinal

Each ordinal carries a compact patch ending there. Inside a patch the
relative neighbourhoods at each of its points are required to agree with
those in the patch assigned to the point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches

open Set Filter Topology

/-- Compact ordinal neighbourhoods with coherent relative neighbourhood filters. -/
structure System where
  /-- The patch assigned to each countable ordinal. -/
  patch : OmegaOne → Set OmegaOne
  mem : ∀ a, a ∈ patch a
  bounded : ∀ a, patch a ⊆ Iic a
  compact : ∀ a, IsCompact (patch a)
  coherent : ∀ a, ∀ x ∈ patch a, 𝓝[patch a] x = 𝓝[patch x] x

namespace System

/-- The first uncountable ordinal with the refined topology. -/
@[ext]
structure Space (M : System) where
  /-- The point's ordinal coordinate. -/
  val : OmegaOne

variable (M : System)

/-- The identity from the ordinary ordinal to its refinement as a bijection. -/
def point : OmegaOne ≃ M.Space :=
  ⟨Space.mk, Space.val, fun _ ↦ rfl, fun _ ↦ rfl⟩

instance : TopologicalSpace M.Space where
  IsOpen U := ∀ a, M.point a ∈ U → M.point ⁻¹' U ∈ 𝓝[M.patch a] a
  isOpen_univ := fun _ _ ↦ univ_mem
  isOpen_inter _ _ hu hv a ha := inter_mem (hu a ha.1) (hv a ha.2)
  isOpen_sUnion U hu a ha := by
    obtain ⟨V, hv, ha⟩ := mem_sUnion.mp ha
    exact mem_of_superset (hu V hv a ha) (preimage_mono (subset_sUnion_of_mem hv))

variable {M}

theorem open_iff {U : Set M.Space} :
    IsOpen U ↔ ∀ a, M.point a ∈ U → M.point ⁻¹' U ∈ 𝓝[M.patch a] a :=
  Iff.rfl

theorem continuous_val : Continuous (Space.val : M.Space → OmegaOne) := by
  refine continuous_def.mpr fun U hu ↦ open_iff.mpr fun a ha ↦ ?_
  exact mem_nhdsWithin_of_mem_nhds (hu.mem_nhds ha)

variable (M)

theorem open_patch (a : OmegaOne) : IsOpen (M.point '' M.patch a) := by
  rw [open_iff]
  intro x hx
  rw [← mem_preimage, preimage_image_eq _ M.point.injective] at hx
  rw [preimage_image_eq _ M.point.injective, ← M.coherent a x hx]
  exact self_mem_nhdsWithin

theorem open_piece (a : OmegaOne) {V : Set OmegaOne} (hv : IsOpen V) :
    IsOpen (M.point '' (M.patch a ∩ V)) := by
  have he : M.point '' V = Space.val ⁻¹' V := M.point.image_eq_preimage_symm _
  rw [Set.image_inter M.point.injective, he]
  exact (M.open_patch a).inter (hv.preimage continuous_val)

end System

end TopologyByExample.OrdinalPatches
