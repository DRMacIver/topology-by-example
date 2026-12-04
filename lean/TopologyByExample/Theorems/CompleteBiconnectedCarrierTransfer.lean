/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionPoint
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Data.Set.Finite.Basic

/-!
# Transfer from a carrier with a common connected-set core

A continuous map with totally disconnected fibers transfers biconnectedness
when connected images meet in a core over which the fibers are singletons.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Function

namespace TopologyByExample

variable {X M : Type*} [TopologicalSpace X] [TopologicalSpace M]

omit [TopologicalSpace M] in
/-- A nondegenerate connected set has nondegenerate image under a continuous map
whose fibers are totally disconnected. -/
theorem not_subsingleton_image_of_totallyDisconnected_fibers {f : X → M}
    (hf : ∀ m, IsTotallyDisconnected (f ⁻¹' {m})) {A : Set X}
    (hA : IsPreconnected A) (hAn : ¬A.Subsingleton) : ¬(f '' A).Subsingleton := by
  intro h
  obtain ⟨x, hx, y, hy, hxy⟩ := not_subsingleton_iff.mp hAn
  have hsub : A ⊆ f ⁻¹' {f x} := by
    intro z hz
    exact h (mem_image_of_mem f hz) (mem_image_of_mem f hx)
  exact hxy (hf (f x) A hsub hA hx hy)

/-- A light map transfers pairwise intersection of connected sets when the
intersection occurs over singleton fibers. -/
theorem biconnectedSpace_of_core_intersection [PreconnectedSpace X] {f : X → M}
    (hcont : Continuous f) (hf : ∀ m, IsTotallyDisconnected (f ⁻¹' {m}))
    (D : Set M) (hD : ∀ m ∈ D, (f ⁻¹' {m}).Subsingleton)
    (hinter : ∀ A B : Set M, IsPreconnected A → IsPreconnected B →
      ¬A.Subsingleton → ¬B.Subsingleton → (A ∩ B ∩ D).Nonempty) :
    BiconnectedSpace X where
  partition_subsingleton A B hA hB hdis _ := by
    by_cases hAn : A.Subsingleton
    · exact Or.inl hAn
    by_cases hBn : B.Subsingleton
    · exact Or.inr hBn
    obtain ⟨m, ⟨⟨x, hx, hxm⟩, ⟨y, hy, hym⟩⟩, hmD⟩ :=
      hinter (f '' A) (f '' B) (hA.image f hcont.continuousOn)
        (hB.image f hcont.continuousOn)
        (not_subsingleton_image_of_totallyDisconnected_fibers hf hA hAn)
        (not_subsingleton_image_of_totallyDisconnected_fibers hf hB hBn)
    have hxy : x = y := hD m hmD hxm hym
    exact False.elim (disjoint_left.mp hdis hx (hxy ▸ hy))

/-- An infinite space with preconnected punctures has no dispersion point. -/
theorem not_hasDispersionPoint_of_preconnected_punctures [Infinite X]
    (h : ∀ x : X, IsPreconnected ({x}ᶜ : Set X)) : ¬HasDispersionPoint X := by
  intro hd
  obtain ⟨x, hx⟩ := hd.exists_point
  exact (finite_singleton x).infinite_compl (hx _ subset_rfl (h x)).finite

end TopologyByExample
