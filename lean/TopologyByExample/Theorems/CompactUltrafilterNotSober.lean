/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# A biconnected, not locally connected, non-sober space

The witness is `CompactUltrafilterDoubledCantor`, which the library shows to be biconnected and
not locally connected. Every open set meeting the copy of `ℕ` meets it in a member of the free
ultrafilter, so any two such open sets meet inside the copy of `ℕ`: that copy is preirreducible,
and its closure is an irreducible closed set with more than one point. In a T₁ space the closure
of a point is the point itself, so this closure has no generic point.

The results are in the namespace `TopologyByExample.CompactUltrafilterNotSober`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompactUltrafilterNotSober

open CompactUltrafilterDoubledCantor

/-- The copy of `ℕ` in `CompactUltrafilterDoubledCantor` is preirreducible. -/
theorem isPreirreducible_range_nat :
    IsPreirreducible (range nat : Set CompactUltrafilterDoubledCantor) := by
  rintro u v hu hv ⟨-, ⟨m, rfl⟩, hmu⟩ ⟨-, ⟨k, rfl⟩, hkv⟩
  obtain ⟨n, hnu, hnv⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hu.1 ⟨m, hmu⟩) (hv.1 ⟨k, hkv⟩))
  exact ⟨nat n, ⟨n, rfl⟩, hnu, hnv⟩

/-- `CompactUltrafilterDoubledCantor` is not quasi-sober. -/
theorem not_quasiSober : ¬ QuasiSober CompactUltrafilterDoubledCantor := by
  intro hqs
  have hirr : IsIrreducible (closure (range nat : Set CompactUltrafilterDoubledCantor)) :=
    (IsIrreducible.closure ⟨⟨nat 0, 0, rfl⟩, isPreirreducible_range_nat⟩)
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr isClosed_closure
  have hclosure : closure ({x} : Set CompactUltrafilterDoubledCantor) = {x} :=
    isClosed_singleton.closure_eq
  have h0 : nat 0 ∈ ({x} : Set CompactUltrafilterDoubledCantor) := by
    rw [← hclosure, hx.def]; exact subset_closure ⟨0, rfl⟩
  have h1 : nat 1 ∈ ({x} : Set CompactUltrafilterDoubledCantor) := by
    rw [← hclosure, hx.def]; exact subset_closure ⟨1, rfl⟩
  have : nat 0 = nat 1 := (mem_singleton_iff.1 h0).trans (mem_singleton_iff.1 h1).symm
  cases this

end TopologyByExample.CompactUltrafilterNotSober
