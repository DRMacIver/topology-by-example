/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DavisCategory
public import TopologyByExample.Spaces.FinitePrefixBounds
public import TopologyByExample.Theorems.CompletelyBairePieces
import all TopologyByExample.Spaces.FinitePrefixBounds
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Complete Baireness for two spaces of branches

The product of the discrete alphabets is completely metrizable. In one
space it is open with discrete complement. In the other it is closed
with isolated complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Davis

/-- The tips are relatively discrete and the branches form an open completely
metrizable subspace. -/
theorem completelyBaire : CompletelyBaire Point := by
  have hd : IsDiscrete (range tip) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨t, rfl⟩
    refine ⟨tail t 0, open_tail _ _, subset_antisymm ?_
      (singleton_subset_iff.mpr ⟨tip_mem_tail.mpr rfl, mem_range_self _⟩)⟩
    rintro _ ⟨h, s, rfl⟩
    rw [tip_mem_tail.mp h]
    rfl
  have := isDiscrete_iff_discreteTopology.mp hd
  refine CompletelyBaire.of_open_outside (f := (Subtype.val : range tip → Point))
    IsEmbedding.subtypeVal CompletelyBaire.of_complete fun p hp ↦ ?_
  rw [Subtype.range_val] at hp
  cases p with
  | inl x =>
    exact ⟨range leaf, mem_range_self x, leaf_openEmbedding.isOpen_range,
      (CompletelyBaire.invariant leaf_openEmbedding.isEmbedding.toHomeomorph).mp
        CompletelyBaire.of_complete⟩
  | inr t => exact (hp (mem_range_self t)).elim

end TopologyByExample.Davis

namespace TopologyByExample.FinitePrefixBounds

open Space
open BoundedPrefixes (Agree)

/-- The subspace of branches is the countable power of the discrete alphabet.
All remaining points are isolated. -/
theorem completelyBaire : CompletelyBaire Space := by
  let _ : TopologicalSpace OmegaOne := ⊥
  let _ : DiscreteTopology OmegaOne := ⟨rfl⟩
  have he : IsEmbedding path := by
    refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm ?_ ?_, fun _ _ h ↦ path.inj h⟩
    · rw [← map_le_iff_le_comap]
      intro U hu
      obtain ⟨W, hs, hw, hx⟩ := mem_nhds_iff.mp hu
      obtain ⟨n, hn⟩ := hw x hx
      change path ⁻¹' U ∈ 𝓝 x
      exact mem_of_superset ((PiNat.isOpen_cylinder _ x n).mem_nhds
        (PiNat.self_mem_cylinder x n)) fun y hy ↦
          hs (hn (show path y ∈ cylinder x n from
            fun i h ↦ (PiNat.mem_cylinder_iff.mp hy i h).symm))
    intro U hu
    obtain ⟨_, ⟨y, n, rfl⟩, hxy, hs⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ ↦ OmegaOne)).mem_nhds_iff.mp hu
    rw [← PiNat.mem_cylinder_iff_eq.mp hxy] at hs
    refine mem_comap.mpr ⟨cylinder x n, (isOpen_cylinder _ _).mem_nhds (self_mem x n),
      fun z hz ↦ hs (PiNat.mem_cylinder_iff.mpr ?_)⟩
    exact fun i hi ↦ ((show Agree n x z from hz) i hi).symm
  have hi (p : Space) (hp : p ∉ range path) : IsOpen ({p} : Set Space) := by
    cases p with
    | path x => exact (hp (mem_range_self _)).elim
    | dot b m => exact isOpen_dot b m
  have hc : IsClosed (range path) :=
    isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun p hp ↦
      mem_of_superset ((hi p hp).mem_nhds rfl) (singleton_subset_iff.mpr hp))
  exact (CompletelyBaire.iff_isolated_complement ⟨he, hc⟩ hi).mpr CompletelyBaire.of_complete

end TopologyByExample.FinitePrefixBounds
