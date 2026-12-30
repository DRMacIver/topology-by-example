/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Finite
public import TopologyByExample.Theorems.CountableSpread
import Mathlib.Tactic.TypeStar

/-!
# Lifting countable spread through finite-to-one open maps

On a Gδ subset the projection of a discrete set is easier to
control if the subset itself is discrete. Open neighbourhoods
can then be chosen to isolate points of its image stratum by
stratum, with one stratum for each trace test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace FiniteOpen

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (ho : IsOpenMap f) (hf : ∀ y, (f ⁻¹' {y}).Finite)

include ho hf

theorem discrete [CountableSpread Y] {D : Set X} (hd : IsDiscrete D) (hg : IsGδ D) :
    D.Countable := by
  obtain ⟨V, hv, ht, hs⟩ := traces hf hg
  let S (s : Finset ℕ) := {y | y ∈ f '' D ∧ ∀ x, f x = y → x ∈ V s → x ∈ D}
  have hd' (s : Finset ℕ) : IsDiscrete (S s) := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ hy
    obtain ⟨⟨x, hx, rfl⟩, hh⟩ := hy
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ hx
    refine ⟨f '' (U ∩ V s), ho _ (hu.inter (hv s)), Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨⟨x, ⟨(he.symm.subset rfl).1, ht s hx⟩, rfl⟩,
        ⟨x, hx, rfl⟩, hh⟩)⟩
    rintro _ ⟨⟨z, ⟨hz, hz'⟩, rfl⟩, _, hh'⟩
    exact congrArg f (show z = x from he.subset ⟨hz, hh' _ rfl hz'⟩)
  have hc : (f '' D).Countable := by
    apply (countable_iUnion fun s ↦ CountableSpread.out _ (hd' s)).mono
    intro y hy
    obtain ⟨s, he⟩ := hs y
    exact mem_iUnion.mpr ⟨s, hy, he⟩
  exact (hc.biUnion fun y _ ↦ (hf y).countable).mono
    (fun x hx ↦ mem_iUnion₂.mpr ⟨f x, mem_image_of_mem _ hx, rfl⟩)

theorem spread [T1Space X] [GDeltaSpace X] [CountableSpread Y] :
    CountableSpread X := by
  constructor
  intro D hd
  obtain ⟨U, F, hu, hf', he⟩ := hd.isLocallyClosed
  apply discrete ho hf hd
  rw [he]
  exact hu.isGδ.inter (GDeltaSpace.out hf')

end FiniteOpen

end TopologyByExample.BoundaryGerms
