/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedCantorPairs.DenseGame
import TopologyByExample.Spaces.WideDiscreteWinning

/-!
# Subspaces projecting onto every countable subproduct

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

variable {I : Type*} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- Every choice of values from a point of the full product on a countable
set of coordinates is attained in the subspace. -/
def Projects (S : Set (∀ i, Y i)) : Prop :=
  ∀ C : Set I, C.Countable → ∀ f : ∀ i, Y i, ∃ x ∈ S, ∀ i ∈ C, x i = f i

/-- A product neighbourhood contains all points agreeing with the
designated point on some finite set of coordinates. -/
theorem cylinder {x : ∀ i, Y i} {U : Set (∀ i, Y i)} (h : U ∈ 𝓝 x) :
    ∃ F : Finset I, ∀ y : ∀ i, Y i, (∀ i ∈ F, y i = x i) → y ∈ U := by
  rw [nhds_pi] at h
  obtain ⟨F, t, ht, hs⟩ := Filter.mem_pi'.mp h
  exact ⟨F, fun y hy ↦ hs (fun i hi ↦ (hy i hi).symm ▸ mem_of_mem_nhds (ht i))⟩

/-- Surjectivity on countable coordinate sets suffices to meet every
nonempty Gδ set. -/
theorem Projects.gdelta {S : Set (∀ i, Y i)} (h : Projects S)
    (D : Set (∀ i, Y i)) (hd : IsGδ D) (hn : D.Nonempty) : (S ∩ D).Nonempty := by
  obtain ⟨U, hu, rfl⟩ := hd.eq_iInter_nat
  obtain ⟨x, hx⟩ := hn
  choose F hf using fun n ↦ cylinder ((hu n).mem_nhds (mem_iInter.mp hx n))
  obtain ⟨y, hy, he⟩ := h (⋃ n, (F n : Set I))
    (countable_iUnion fun n ↦ (F n).finite_toSet.countable) x
  exact ⟨y, hy, mem_iInter.mpr fun n ↦ hf n y
    (fun i hi ↦ he i (mem_iUnion.mpr ⟨n, hi⟩))⟩

/-- A subspace of an arbitrary product of strongly Choquet spaces
is strongly Choquet if it projects onto each countable subproduct. -/
theorem Projects.strong {S : Set (∀ i, Y i)} (h : Projects S)
    (hy : ∀ i, StronglyChoquetSpace (Y i)) : StronglyChoquetSpace S := by
  have := WideDiscrete.Turns.strong hy
  exact strong_dense h.gdelta

end TopologyByExample.OrderedCantorPairs
