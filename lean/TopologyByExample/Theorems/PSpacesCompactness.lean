/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PSpaces

/-!
# Countable P-spaces and core-compact T₁ P-spaces

A countable P-space is Alexandrov-discrete: an intersection of open sets is the intersection of
countably many of them, one for each point left out. Consequently it is first and second
countable, locally compact and locally path connected.

In the other direction, a core-compact T₁ P-space is discrete. (Every compact subset of a T₁
P-space is finite, by `TopologyByExample.anticompactSpace_of_pSpace_of_t1Space`.)

These are standard facts.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-! ### Countable P-spaces -/

/-- A countable P-space is Alexandrov-discrete. -/
theorem PSpace.alexandrovDiscrete_of_countable [PSpace X] [Countable X] :
    AlexandrovDiscrete X where
  isOpen_sInter S hS := by
    have h : ∀ y : X, ∃ t : Set X, IsOpen t ∧ ⋂₀ S ⊆ t ∧ (y ∉ ⋂₀ S → y ∉ t) := by
      intro y
      by_cases hy : y ∈ ⋂₀ S
      · exact ⟨univ, isOpen_univ, subset_univ _, fun h ↦ absurd hy h⟩
      · obtain ⟨s, hs, hys⟩ : ∃ s ∈ S, y ∉ s := by simpa using hy
        exact ⟨s, hS s hs, sInter_subset_of_mem hs, fun _ ↦ hys⟩
    choose t hto hSt hty using h
    have heq : ⋂₀ S = ⋂ y, t y := by
      refine Subset.antisymm (subset_iInter hSt) fun x hx ↦ ?_
      by_contra hxS
      exact hty x hxS (mem_iInter.1 hx x)
    rw [heq]
    exact PSpace.isOpen_iInter t hto

/-! ### Core-compact T₁ P-spaces -/

/-- A core-compact T₁ P-space is discrete. -/
theorem PSpace.discreteTopology_of_coreCompactSpace [PSpace X] [T1Space X] [CoreCompactSpace X] :
    DiscreteTopology X :=
  discreteTopology_iff_isOpen_singleton.2 fun x ↦ by
    obtain ⟨V, hVo, hxV, -, hV⟩ :=
      CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
    have hfin : V.Finite := by
      by_contra hinf
      obtain ⟨D, hDV, hDc, hDi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
      obtain ⟨ℱ, hℱ, hℱfin, hcov⟩ := hV (range fun d : X ↦ (D \ {d})ᶜ)
        (by
          rintro _ ⟨d, rfl⟩
          exact (PSpace.isClosed_of_countable (hDc.mono sdiff_subset)).isOpen_compl)
        (fun z _ ↦ ⟨_, ⟨z, rfl⟩, fun h ↦ h.2 rfl⟩)
      have : Nonempty X := ⟨x⟩
      choose! g hg using fun W (hW : W ∈ ℱ) ↦ hℱ hW
      have hsub : D ⊆ g '' ℱ := by
        intro d hd
        obtain ⟨W, hW, hdW⟩ := hcov (hDV hd)
        refine ⟨W, hW, ?_⟩
        by_contra hne
        rw [← hg W hW] at hdW
        exact hdW ⟨hd, fun h ↦ hne h.symm⟩
      exact hDi ((hℱfin.image g).subset hsub)
    exact isOpen_singleton_of_finite_mem_nhds x (hVo.mem_nhds hxV) hfin

end TopologyByExample
