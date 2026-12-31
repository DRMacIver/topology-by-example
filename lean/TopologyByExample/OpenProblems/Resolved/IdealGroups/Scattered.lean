/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Crowded
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Data.Nat.Pairing

/-!
# Suitability of the scattered closure ideal

Collect the countable tests at every point of a perfect witness.
A set meeting all tests would contain the whole witness in its closure.
This supplies the index-test hypothesis for the invariant ideal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

variable {G : Type} [Group G] [TopologicalSpace G]

/-- The full group cannot have scattered closure unless it is discrete. -/
theorem proper_scattered [IsTopologicalGroup G] (hn : ¬ DiscreteTopology G) :
    ¬ ScatteredClosure (univ : Set G) := by
  refine not_scattered univ_nonempty ?_ subset_closure
  rw [preperfect_iff_nhds]
  intro x _ U hu
  by_contra h
  have he : U ⊆ {x} := fun y hy ↦ by_contra fun he ↦ h ⟨y, ⟨hy, mem_univ _⟩, he⟩
  apply hn
  apply (MulAction.IsPretransitive.discreteTopology_iff G x).mpr
  exact isOpen_iff_mem_nhds.mpr fun y hy ↦
    (show y = x from hy).symm ▸ mem_of_superset hu he

/-- The tests for a positive set are the combined lists for the points of
a perfect subset of its closure. -/
theorem scattered_tests {X : Type} [TopologicalSpace X] [T3Space X]
    [Countable X] [SequentialSpace X] (A : Set X) (ha : ¬ ScatteredClosure A)
    (N : ℕ → Set X) (hn : ∀ j, ScatteredClosure (N j)) (hc : A ⊆ ⋃ j, N j) :
    ∃ Z : ℕ → Set ℕ, (∀ i, (Z i).Infinite) ∧
      ∀ B, ScatteredClosure B → ∃ i, (Z i \ {j | ∃ k ∈ A \ B, k ∈ N j}).Finite := by
  obtain ⟨Y, hy, hne, hp⟩ := positive_perfect ha
  have : Nonempty Y := hne.to_subtype
  obtain ⟨y, he⟩ := exists_surjective_nat Y
  choose Z hi hz using fun i ↦ crowded_tested hy hp (y i).property N hn hc
  refine ⟨fun n ↦ Z n.unpair.1 n.unpair.2, fun _ ↦ hi _ _, fun B hb ↦ ?_⟩
  by_contra h
  apply not_scattered hne hp.preperfect _ hb
  intro x hx
  obtain ⟨i, hxi⟩ := he ⟨x, hx⟩
  have ht : (y i).val ∈ closure B := by
    apply hz i B
    intro j hj
    refine h ⟨Nat.pair i j, ?_⟩
    simp only [Nat.unpair_pair]
    refine hj.subset fun n hn ↦ ⟨hn.1, ?_⟩
    exact fun k hk ↦ by_contra fun hkb ↦ hn.2 ⟨k, ⟨hk.1, hkb⟩, hk.2⟩
  simpa only [hxi] using ht

/-- The ideal used between nowhere density and compactness. -/
theorem suitable_scattered [IsTopologicalGroup G] [T2Space G] [Countable G]
    [SequentialSpace G] (hn : ¬ DiscreteTopology G) :
    Suitable (ScatteredClosure (X := G)) where
  proper := proper_scattered hn
  small _ h := scattered_finite h
  lower _ h _ hsub := h.mono hsub
  union _ h _ h' := h.union h'
  closed _ h := h.closed
  right _ h b := h.image (Homeomorph.mulRight b)
  tests := scattered_tests

end TopologyByExample.OpenProblems.Resolved.IdealGroups
