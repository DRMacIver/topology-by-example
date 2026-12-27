/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases

/-!
# Countable covers by homomorphism kernels

For a continuous homomorphism on a separable group, a kernel with
interior forces countable image. A countable kernel cover on a Baire
group must have such a member.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

variable {P Q : Type*} [AddGroup P] [TopologicalSpace P]
  [IsTopologicalAddGroup P] [SeparableSpace P] [AddGroup Q]

theorem countable_range_of_kernel_interior (f : P →+ Q)
    (h : (interior {x | f x = 0}).Nonempty) : (range f).Countable := by
  obtain ⟨z, hz⟩ := h
  have hz' : f z = 0 := interior_subset hz
  obtain ⟨D, hD, hd⟩ := exists_countable_dense P
  refine (hD.image f).mono ?_
  rintro _ ⟨x, rfl⟩
  have hc : Continuous (fun y ↦ y - x + z) :=
    (continuous_id.sub continuous_const).add continuous_const
  obtain ⟨y, hy, he⟩ := hd.exists_mem_open
    (isOpen_interior.preimage hc) ⟨x, show x - x + z ∈ interior {a | f a = 0} by
      simpa only [sub_self, zero_add] using hz⟩
  have hy' : f (y - x + z) = 0 := interior_subset he
  rw [map_add, map_sub, hz', add_zero] at hy'
  exact ⟨y, hy, sub_eq_zero.mp hy'⟩

theorem countable_image_of_kernel_cover [BaireSpace P] [TopologicalSpace Q] [T1Space Q]
    {ι : Type*} [Countable ι] (f : ι → P →+ Q) (hc : ∀ i, Continuous (f i))
    (h : ∀ x, ∃ i, f i x = 0) : ∃ i, (range (f i)).Countable := by
  have he : ⋃ i, {x | f i x = 0} = univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr (h x)
  obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed
    (fun i ↦ (isClosed_singleton (x := (0 : Q))).preimage (hc i))
    (f := fun i ↦ {x | f i x = 0}) he
  exact ⟨i, countable_range_of_kernel_interior _ hi⟩

end TopologyByExample.ConnectedCuts
