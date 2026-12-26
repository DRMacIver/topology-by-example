/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.ProjectionBlock

/-!
# Combining Markushevich bases

A total family of projections with mutually annihilating ranges gives a
Markushevich basis if their ranges together generate the space and each
range has a Markushevich basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Banach

universe u

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Combine biorthogonal systems in subspaces using projections to extend
the coordinate functionals. -/
theorem HasMarkushevichBasis.of_projections {ι : Type u}
    (V : ι → Submodule ℝ E) (R : ∀ i, E →L[ℝ] V i)
    (hf : ∀ i (x : V i), R i x.val = x)
    (ho : ∀ i j, i ≠ j → ∀ x : V j, R i x.val = 0)
    (hd : ∀ W : Submodule ℝ E, IsClosed (W : Set E) → (∀ i, V i ≤ W) → ∀ x : E, x ∈ W)
    (ht : ∀ x : E, (∀ i, R i x = 0) → x = 0)
    (h : ∀ i, HasMarkushevichBasis (V i)) : HasMarkushevichBasis E := by
  unfold HasMarkushevichBasis at h
  choose J x f he hb hs hz using h
  let u (a : Σ i, J i) := (x a.1 a.2).val
  let g (a : Σ i, J i) := (f a.1 a.2).comp (R a.1)
  refine ⟨Σ i, J i, u, g, ?_, ?_, ?_, fun y hy ↦ ht _ fun i ↦ hz i _ fun j ↦ hy ⟨i, j⟩⟩
  · rintro ⟨i, j⟩
    exact (congrArg (f i j) (hf i (x i j))).trans (he i j)
  · rintro ⟨i, j⟩ ⟨k, l⟩ hne
    change f i j (R i (x k l).val) = 0
    by_cases hik : i = k
    · subst k
      rw [hf]
      exact hb i j l (fun hj ↦ hne (by rw [hj]))
    · rw [ho i k hik, map_zero]
  · let W := (Submodule.span ℝ (range u)).topologicalClosure
    refine hd W (Submodule.isClosed_topologicalClosure _) fun i y hy ↦ ?_
    have hs' : (V i).subtypeL '' range (x i) ⊆ range u := by
      rintro _ ⟨_, ⟨j, rfl⟩, rfl⟩
      exact ⟨⟨i, j⟩, rfl⟩
    exact Submodule.topologicalClosure_mono (Submodule.span_mono hs')
      (map_mem_closedSpan (V i).subtypeL (hs i ⟨y, hy⟩))

end TopologyByExample.Banach
