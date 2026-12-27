/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaResolvable
public import TopologyByExample.Theorems.DeltaSetSpaceCategory
public import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.TypeStar

/-!
# ω-resolvable indiscrete and cofinite spaces

Infinite indiscrete or cofinite spaces are ω-resolvable. A Δ-space
with countably many disjoint dense sets is meagre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OmegaResolvableSpace

variable {X : Type*} [TopologicalSpace X]

/-- An ω-resolvable Δ-space is meagre. -/
theorem not_secondCategory (h : OmegaResolvableSpace X) (hd : DeltaSetSpace X) :
    ¬ ¬ IsMeagre (univ : Set X) := by
  obtain ⟨D, he, hp⟩ := h
  exact not_not.mpr (hd.meagre he hp)

/-- In an infinite indiscrete space distinct singletons suffice. -/
theorem of_indiscrete [IndiscreteTopology X] (h : ¬ Finite X) : OmegaResolvableSpace X := by
  have : Infinite X := not_finite_iff_infinite.mp h
  let e := Infinite.natEmbedding X
  exact ⟨fun n ↦ {e n}, fun _ ↦ dense_indiscrete (singleton_nonempty _),
    fun _ _ hij ↦ disjoint_singleton.mpr (e.injective.ne hij)⟩

/-- An infinite cofinite space has countably many disjoint dense subsets. -/
theorem of_cofinite [HasCofiniteTopology X] (h : ¬ Finite X) : OmegaResolvableSpace X := by
  have : Infinite X := not_finite_iff_infinite.mp h
  let e := Infinite.natEmbedding X
  let D (i : ℕ) := range fun j ↦ e (Nat.pair i j)
  refine ⟨D, fun i ↦ dense_iff_inter_open.mpr fun U ho hn ↦ ?_, fun i j hij ↦ ?_⟩
  · have hi : (D i).Infinite := infinite_range_of_injective fun _ _ he ↦
      (Nat.pair_eq_pair.mp (e.injective he)).2
    obtain ⟨x, hx, hu⟩ := hi.exists_notMem_finite ((HasCofiniteTopology.out _).mp ho hn)
    exact ⟨x, not_not.mp hu, hx⟩
  refine disjoint_left.mpr ?_
  rintro _ ⟨m, rfl⟩ ⟨k, he⟩
  exact hij (Nat.pair_eq_pair.mp (e.injective he)).1.symm

end TopologyByExample.OmegaResolvableSpace
