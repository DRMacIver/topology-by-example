/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceSeparation

/-!
# Separable and nonseparable fans

For countably many rows, use a dense set in every cell and add
limits of finite directions. Uncountably many open rows violate
the countable chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space TopologicalSpace

variable {X F : Type} [TopologicalSpace F] (M : Data X F)

/-- Finite directions supply isolated limits. -/
def short (X : Type) : Set (Direction X) := {d | d.cells.Finite}

theorem short_countable [Countable X] : (short X).Countable := by
  have hi : Function.Injective (Direction.cells (X := X)) := fun _ _ h ↦ Direction.ext h
  exact Countable.ofPred_finite.preimage hi

theorem separable [Countable X] [SeparableSpace F] : SeparableSpace M.Space := by
  obtain ⟨S, hc, hs⟩ := exists_countable_dense F
  let A : Set M.Space := (⋃ u, site u '' S) ∪ (limit '' short X)
  have ha : A.Countable := (countable_iUnion fun _ ↦ hc.image _).union
    (short_countable.image _)
  refine ⟨A, ha, fun p ↦ mem_closure_iff.mpr fun U ho hp ↦ ?_⟩
  have hs' (u : X × ℕ) (h : (site (M := M) u ⁻¹' U).Nonempty) : (U ∩ A).Nonempty := by
    obtain ⟨a, ha, has⟩ := hs.inter_open_nonempty _ ((M.site_continuous u).isOpen_preimage _ ho) h
    exact ⟨_, ha, Or.inl (mem_iUnion.mpr ⟨u, mem_image_of_mem _ has⟩)⟩
  cases p with
  | tip x =>
    obtain ⟨k, hk⟩ := row_of_open ho hp
    obtain ⟨a, _⟩ := M.inhabited default k
    exact hs' (x, k) ⟨a, hk (site_row.mpr ⟨rfl, le_rfl⟩)⟩
  | limit d =>
    by_cases hd : d ∈ short X
    · exact ⟨_, hp, Or.inr (mem_image_of_mem _ hd)⟩
    obtain ⟨k, hk⟩ := ray_of_open ho hp
    obtain ⟨u, hu, hk'⟩ := not_subset.mp
      (show ¬ d.cells ⊆ {u ∈ d.cells | u.2 < k} from fun h ↦ hd ((d.low k).subset h))
    obtain ⟨a, ha⟩ := M.inhabited d u.2
    exact hs' u ⟨a, hk (site_ray.mpr ⟨hu, le_of_not_gt fun h ↦ hk' ⟨hu, h⟩, ha⟩)⟩
  | site u a => exact hs' u ⟨a, hp⟩

theorem not_ccc [Uncountable X] :
    ¬ (∀ S : Set (Set M.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hc
  let f : X → Set M.Space := fun x ↦ M.row x 0
  have hi : Function.Injective f := by
    intro x y he
    exact tip_row.mp (show tip x ∈ f y by rw [← he]; exact rfl)
  have hs : (range f).Countable := by
    apply hc
    · rintro _ ⟨x, rfl⟩
      exact ⟨(M.row_clopen x 0).2, tip x, rfl⟩
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
    exact row_apart fun h ↦ hne (congrArg f h)
  exact not_countable_univ (α := X) ((hs.preimage hi).mono fun x _ ↦ mem_range_self (f := f) x)

end TopologyByExample.SplitSequences.Data
