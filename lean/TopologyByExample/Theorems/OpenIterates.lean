/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BackwardSaturation
public import Mathlib.Topology.Compactness.Compact

/-!
# Finite covers by forward iterates

A point in the closure of each backward orbit from a compact set
has a strong covering property. Finitely many forward iterates of
any neighbourhood cover the compact set when the map is open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Topology

namespace TopologyByExample

variable {X : Type*} {f : X → X} {S : Set X}

/-- A completely invariant set is completely invariant under every iterate. -/
theorem preimage_iterate_of_preimage_eq (hf : f ⁻¹' S = S) (n : ℕ) :
    f^[n] ⁻¹' S = S := by
  rw [preimage_iterate_eq]
  exact iterate_fixed hf n

variable [TopologicalSpace X]

/-- Openness passes to iterates. -/
theorem isOpenMap_iterate (ho : IsOpenMap f) (n : ℕ) : IsOpenMap f^[n] := by
  induction n with
  | zero => exact IsOpenMap.id
  | succ n ih => exact ih.comp ho

/-- A neighbourhood meeting all backward orbits from a compact set
has finitely many forward images covering the set. -/
theorem exists_finite_cover_by_iterates (ho : IsOpenMap f) (hk : IsCompact S)
    {x : X} (hx : ∀ y ∈ S, x ∈ closure (backwardSaturation f {y}))
    {V : Set X} (hv : V ∈ 𝓝 x) :
    ∃ I : Finset ℕ, S ⊆ ⋃ i ∈ I, f^[i] '' V := by
  obtain ⟨U, hu, hu', hxu⟩ := mem_nhds_iff.mp hv
  have hcov : S ⊆ ⋃ i : ℕ, f^[i] '' U := by
    intro y hy
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (hx y hy) U hu' hxu
    obtain ⟨i, hi⟩ := mem_backwardSaturation.mp hz'
    exact mem_iUnion.mpr ⟨i, z, hz, hi⟩
  obtain ⟨I, hi⟩ := hk.elim_finite_subcover _ (fun i ↦ isOpenMap_iterate ho i _ hu') hcov
  exact ⟨I, hi.trans (iUnion₂_mono fun _ _ ↦ image_mono hu)⟩

end TopologyByExample
