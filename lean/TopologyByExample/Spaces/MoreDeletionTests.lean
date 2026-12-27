/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.TinyBundle021

/-!
# Testing inversion on anticompact spaces

A compact-open neighbourhood can only test finitely many point values.
At a designated point, any sufficiently small change in its value is
allowed as long as the other tested points remain fixed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- With only finite compact sets, inversion continuity forces a
restriction on homeomorphisms fixing all but one tested point. -/
theorem inversion_test (hc : CompactOpenHomeoGroup X)
    (hf : ∀ K : Set X, IsCompact K → K.Finite) {p : X}
    {U : Set X} (hu : IsOpen U) (hp : p ∈ U) :
    ∃ (F V : Set X), F.Finite ∧ p ∈ F ∧ IsOpen V ∧ p ∈ V ∧
      ∀ g : X ≃ₜ X, (∀ z ∈ F, z ≠ p → g z = z) → g p ∈ V → g.symm p ∈ U := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let A := Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f {p} U}
  have ha : IsOpen A :=
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hu).preimage
      continuous_induced_dom
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp (ha.preimage hc.continuous_symm)
  have hi : Homeomorph.refl X ∈ Homeomorph.symm ⁻¹' A := by simp [A, MapsTo, hp]
  rw [← he] at hi
  obtain ⟨K, V, hk, hv, hx, ht⟩ := HomeoGroups.compactOpenControl p hs hi
  refine ⟨insert p K, V, (hf K hk).insert _, mem_insert _ _, hv, hx, fun g hg h ↦ ?_⟩
  have hm : g ∈ Homeomorph.symm ⁻¹' A := by
    rw [← he]
    apply ht
    intro y hy
    by_cases e : y = p
    · subst y
      exact Or.inr ⟨hx, h⟩
    exact Or.inl (hg _ (mem_insert_of_mem p hy) e)
  exact (show MapsTo g.symm {p} U from hm) (mem_singleton p)

end TopologyByExample.CountableDeletion
