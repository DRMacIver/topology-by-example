/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PerfectApproximation
public import Mathlib.Dynamics.OmegaLimit

/-!
# Dense tails and omega limits in perfect sets

Deleting any finite prefix preserves the closure of a sequence
if that closure has no isolated points. In particular an orbit
with perfect closure has the entire closure as its omega limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X A : Type*} [TopologicalSpace X] [T1Space X] {K : Set X}

/-- Deleting any finite part of the domain of a map preserves its
range closure if that closure has no isolated points. -/
theorem closure_image_eq_of_perfect_of_finite_compl {u : A → X}
    (hk : Perfect K) (hu : closure (range u) = K) {s : Set A} (hs : sᶜ.Finite) :
    closure (u '' s) = K := by
  refine Subset.antisymm ((closure_mono (image_subset_range u s)).trans hu.subset) ?_
  apply subset_closure_of_preperfect hk.preperfect (hs.image u)
  have hc : K ⊆ closure (u '' s) ∪ u '' sᶜ := by
    rw [← hu]
    apply closure_minimal _ (isClosed_closure.union (hs.image u).isClosed)
    rintro _ ⟨i, rfl⟩
    by_cases hi : i ∈ s
    · exact Or.inl (subset_closure (mem_image_of_mem _ hi))
    · exact Or.inr (mem_image_of_mem _ hi)
  exact fun _ h ↦ (hc h.1).resolve_right h.2

/-- An orbit with perfect closure accumulates at every point of its closure. -/
theorem omegaLimit_eq_of_perfect_closure {f : ℕ → A → X} {a : A}
    (hk : Perfect K) (hf : closure (range fun n ↦ f n a) = K) :
    omegaLimit atTop f {a} = K := by
  ext x
  rw [mem_omegaLimit_singleton_iff_mapClusterPt, mapClusterPt_atTop_iff_forall_mem_closure]
  have ht (n : ℕ) : closure ((fun i ↦ f i a) '' Ici n) = K :=
    closure_image_eq_of_perfect_of_finite_compl hk hf (by rw [compl_Ici]; exact finite_Iio n)
  simp only [ht, forall_const]

end TopologyByExample
