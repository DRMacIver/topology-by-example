/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Countable dense homogeneity in the cofinite topology

On an uncountable set with the cofinite topology the countable dense sets are
precisely the countably infinite subsets. Every bijection between two of them
extends to a permutation of the whole space, hence to a homeomorphism.

This file was written by Codex (OpenAI GPT-6) working under the direction of
Evgenii Pavlov. It was factored out of `OpenProblems.Solutions.CdhCofinite`
by Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample

/-- Any two countable dense subsets of an uncountable cofinite space are equivalent. -/
theorem cofinite_cdh {X : Type*} [Uncountable X] :
    CountableDenseHomogeneousSpace (_root_.CofiniteTopology X) where
  out A B hA hdA hB hdB := by
    have hx : ℵ₀ < #(_root_.CofiniteTopology X) :=
      (aleph0_lt_mk_iff.mpr (inferInstance : Uncountable X)).trans_eq
        (mk_congr _root_.CofiniteTopology.of)
    have card (S : Set (_root_.CofiniteTopology X)) (hc : S.Countable) (hd : Dense S) :
        #S = ℵ₀ := by
      have hi : S.Infinite := by
        intro hf
        have he : S = Set.univ := hf.isClosed.closure_eq.symm.trans hd.closure_eq
        apply hx.not_ge
        simpa only [he, mk_univ] using le_aleph0_iff_set_countable.mpr hc
      have := hc.to_subtype
      have := hi.to_subtype
      exact mk_eq_aleph0 S
    obtain ⟨e⟩ := Cardinal.eq.mp ((card A hA hdA).trans (card B hB hdB).symm)
    let i : A ↪ _root_.CofiniteTopology X := ⟨fun x ↦ e x, Subtype.val_injective.comp e.injective⟩
    obtain ⟨f, hf⟩ := extend_function_of_lt i ((card A hA hdA).trans_lt hx) ⟨Equiv.refl _⟩
    let g : _root_.CofiniteTopology X ≃ₜ _root_.CofiniteTopology X :=
      ⟨f, CofiniteTopology.continuous_of_injective f.injective,
        CofiniteTopology.continuous_of_injective f.symm.injective⟩
    refine ⟨g, Subset.antisymm ?_ ?_⟩
    · rintro _ ⟨x, hxA, rfl⟩
      change f (⟨x, hxA⟩ : A) ∈ B
      rw [hf]
      exact (e ⟨x, hxA⟩).property
    · intro y hy
      refine ⟨_, (e.symm ⟨y, hy⟩).property, ?_⟩
      exact (hf (e.symm ⟨y, hy⟩)).trans
        (congrArg Subtype.val (e.apply_symm_apply ⟨y, hy⟩))

end TopologyByExample
