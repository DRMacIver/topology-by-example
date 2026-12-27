/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakMoreDimSupports
public import TopologyByExample.Theorems.WeakProductAxes
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Countable dimension of an arbitrary weak product of T₁ spaces

Countable dimension is equivalent to the corresponding condition on
all the factors, with no cardinal restriction on the index set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

open Dimension

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

theorem countable_dimensional_iff [∀ i, T1Space (X i)] :
    CountableDimensionalSpace (Space b) ↔ ∀ i, CountableDimensionalSpace (X i) := by
  refine ⟨fun _ i ↦ PolishSpaces.countableDimensionalSpace_of_isEmbedding
    (axis_embedding b i), ?_⟩
  intro h
  have ht (F : Set I) (hf : F.Finite) : CountableDimensionalSpace (Face X F) := by
    have := hf.to_subtype
    exact finite_product fun i : F ↦ h i.val
  choose U hu hz using fun F hf ↦ (ht F hf).out
  let Y (p : ℕ × ℕ) := {x : Space b | (supp x).ncard = p.1 ∧
    project (supp x) x ∈ U (supp x) (supp_finite x) p.2}
  refine countable_cover Y (fun x ↦ ?_) fun p ↦ zero_of_clopen_pieces fun x ↦ ?_
  · have hx : project (supp x) x ∈ ⋃ n, U (supp x) (supp_finite x) n := by
      rw [hu]
      trivial
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact ⟨((supp x).ncard, n), rfl, hn⟩
  have hn : ∀ y ∈ Y p, (supp y).ncard = p.1 := fun _ hy ↦ hy.1
  have hm (F : Set I) (hf : F.Finite) (y : Space b) (hy : y ∈ Y p)
      (he : supp y = F) : project F y ∈ U F hf p.2 := by
    subst F
    exact hy.2
  exact ⟨_, constant_clopen hn (supp x.val), rfl,
    zero_piece (supp_finite x.val) (hz _ (supp_finite x.val) p.2)
      (hm _ (supp_finite x.val))⟩

end TopologyByExample.WeakProduct
