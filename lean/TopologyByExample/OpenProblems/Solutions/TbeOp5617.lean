/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI

/-!
# TBE-OP-5617: Hart's modified cocountable topology is not core-compact

We prove `¬ FrontierMined.PartialMatchHartModifiedCocountableHasCoreCompact`. Every nonempty open
set `V` is cocountable, so it contains infinitely many distinct real points `f 0, f 1, ...`. The
sets `W n`, the complements of `{f k | k ≥ n}`, are open (their complements are countable and miss
the attached sequence), increase with `n`, and cover the space; a finite subfamily lies in one
`W N`, which misses `f N ∈ V`. So no nonempty open set is way below the whole space. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5617

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems HartModifiedCocountable

/-- TBE-OP-5617: Hart's modified cocountable topology is not core-compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchHartModifiedCocountableHasCoreCompact := by
  intro h
  obtain ⟨V, hV, hxV, -, hway⟩ := h.exists_wayBelowOpen univ isOpen_univ (left 0) (mem_univ _)
  have hVc : Vᶜ.Countable := ((isOpen_iff.1 hV) ⟨_, hxV⟩).1
  have hT : (left ⁻¹' V).Infinite := by
    intro hfin
    have : (univ : Set ℝ).Countable := by
      have h2 : (left ⁻¹' Vᶜ).Countable := hVc.preimage Sum.inl_injective
      rw [← union_compl_self (left ⁻¹' V)]
      exact hfin.countable.union h2
    exact not_countable_univ this
  let f : ℕ → ℝ := fun k ↦ (hT.natEmbedding _ k : ℝ)
  have hfinj : Function.Injective f := fun a b hab ↦
    (hT.natEmbedding _).injective (Subtype.ext hab)
  have hfV : ∀ k, left (f k) ∈ V := fun k ↦ (hT.natEmbedding _ k).property
  let W : ℕ → Set HartModifiedCocountable := fun n ↦ (left '' (f '' Ici n))ᶜ
  have hWo : ∀ n, IsOpen (W n) := fun n ↦ isOpen_iff.2 fun _ ↦ by
    refine ⟨by simpa [W] using ((countable_range f).mono (image_subset_range _ _)).image left,
      ?_⟩
    convert isOpen_univ
    ext z
    simp only [mem_univ, iff_true, W, right, left]
    rintro ⟨_, -, he⟩
    exact Sum.inl_ne_inr he
  have hWinj : Function.Injective W := by
    intro m n hmn
    have h1 : left '' (f '' Ici m) = left '' (f '' Ici n) := compl_inj_iff.1 hmn
    have h2 := Sum.inl_injective.image_injective h1
    exact Ici_inj.1 (hfinj.image_injective h2)
  have hcov : univ ⊆ ⋃₀ range W := by
    rintro (r | p) -
    · by_cases hr : r ∈ range f
      · obtain ⟨k, rfl⟩ := hr
        refine ⟨W (k + 1), mem_range_self _, ?_⟩
        rintro ⟨_, ⟨j, hj, hjk⟩, he⟩
        have := hfinj (Sum.inl_injective he ▸ hjk)
        simp only [mem_Ici] at hj
        omega
      · refine ⟨W 0, mem_range_self _, ?_⟩
        rintro ⟨_, ⟨j, -, rfl⟩, he⟩
        exact hr ⟨j, Sum.inl_injective he⟩
    · refine ⟨W 0, mem_range_self _, ?_⟩
      rintro ⟨_, -, he⟩
      exact Sum.inl_ne_inr he
  obtain ⟨ℱ, hℱW, hℱ, hVℱ⟩ := hway (range W) (by rintro _ ⟨n, rfl⟩; exact hWo n) hcov
  obtain ⟨N, hN⟩ := (hℱ.preimage hWinj.injOn).bddAbove
  obtain ⟨A, hAℱ, hA⟩ := hVℱ (hfV (N + 1))
  obtain ⟨n, rfl⟩ := hℱW hAℱ
  have hn : n ≤ N := hN hAℱ
  exact hA ⟨f (N + 1), ⟨N + 1, by simp only [mem_Ici]; omega, rfl⟩, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5617
