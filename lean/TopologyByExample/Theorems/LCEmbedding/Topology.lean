/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LCEmbedding.Group
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Algebra.Group.Pointwise

/-!
# The topology of the almost height-preserving permutation group

Tail subgroups form a neighbourhood base at the identity. Their intersection is trivial
and every group element normalizes all sufficiently late tail subgroups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Equiv Set

namespace TopologyByExample.LCEmbedding

open Filter Topology
open scoped Pointwise

/-- The decreasing family of tail subgroups as a group filter basis. -/
@[instance_reducible] def basis : GroupFilterBasis S where
  sets := Set.range fun n ↦ (tail n : Set S)
  nonempty := ⟨_, 0, rfl⟩
  inter_sets := by
    rintro _ _ ⟨m, rfl⟩ ⟨n, rfl⟩
    exact ⟨_, ⟨max m n, rfl⟩, fun _ h ↦
      ⟨tail_mono (le_max_left m n) h, tail_mono (le_max_right m n) h⟩⟩
  one' := by
    rintro _ ⟨n, rfl⟩
    exact (tail n).one_mem
  mul' := by
    rintro _ ⟨n, rfl⟩
    refine ⟨_, ⟨n, rfl⟩, ?_⟩
    rintro _ ⟨x, hx, y, hy, rfl⟩
    exact (tail n).mul_mem hx hy
  inv' := by
    rintro _ ⟨n, rfl⟩
    exact ⟨_, ⟨n, rfl⟩, fun _ h ↦ (tail n).inv_mem h⟩
  conj' := by
    rintro p _ ⟨n, rfl⟩
    obtain ⟨m, hm⟩ := p.property
    exact ⟨_, ⟨max m n, rfl⟩, fun _ h ↦ tail_mono (le_max_right m n)
      (conj_tail (hm.mono (le_max_left m n)) h)⟩

instance : TopologicalSpace S := basis.topology

instance : IsTopologicalGroup S := basis.isTopologicalGroup

theorem tail_mem (n : ℕ) : (tail n : Set S) ∈ 𝓝 (1 : S) :=
  basis.mem_nhds_one ⟨n, rfl⟩

theorem exists_tail {V : Set S} (hV : V ∈ 𝓝 (1 : S)) :
    ∃ n, (tail n : Set S) ⊆ V := by
  obtain ⟨_, ⟨n, rfl⟩, h⟩ := basis.nhds_one_hasBasis.mem_iff.mp hV
  exact ⟨n, h⟩

/-- To land in a neighbourhood of a given permutation, it suffices to differ on the
right by an element of a sufficiently late tail. -/
theorem tail_at {p : S} {V : Set S} (hV : V ∈ 𝓝 p) :
    ∃ n, ∀ q : S, p⁻¹ * q ∈ tail n → q ∈ V := by
  obtain ⟨_, ⟨n, rfl⟩, h⟩ := (basis.nhds_hasBasis p).mem_iff.mp hV
  exact ⟨n, fun q hq ↦ h ⟨p⁻¹ * q, hq, mul_inv_cancel_left _ _⟩⟩

instance : T2Space S := by
  refine IsTopologicalGroup.t2Space_of_one_sep fun p hp ↦ ?_
  by_contra! h
  apply hp
  apply Subtype.ext
  apply Equiv.ext
  intro x
  exact (h _ (tail_mem x.1) x).2 le_rfl

end TopologyByExample.LCEmbedding
