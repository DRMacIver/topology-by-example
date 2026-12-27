/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeletionChoquetGame
public import TopologyByExample.Spaces.ThinDeletionBasic
public import TopologyByExample.Theorems.SparseTwin022

/-!
# Strong Choquet at the countable and unrestricted deletion bounds

Countable deletions split into closed singletons. With no size
restriction, taking the closure gives just one closed envelope.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ThinDeletion

open Set Cardinal TopologicalSpace


variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem countable_covered [T1Space X] (h : κ ≤ ℵ₀) :
    DeletionChoquet.Covered (ideal X κ) := by
  intro E he
  have hc : E.Countable :=
    le_aleph0_iff_set_countable.mp ((mem_ideal.mp he).2.trans (max_le le_rfl h))
  rcases E.eq_empty_or_nonempty with rfl | hn
  · exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨isClosed_empty, IdealRefinement.empty_mem⟩, empty_subset _⟩
  obtain ⟨e, heq⟩ := hc.exists_eq_range hn
  subst E
  exact ⟨fun n ↦ {e n}, fun n ↦ ⟨isClosed_singleton,
    IdealRefinement.mem_mono he (singleton_subset_iff.mpr (mem_range_self n))⟩, by simp⟩

theorem full_covered (h : #X ≤ κ) :
    DeletionChoquet.Covered (ideal X κ) := by
  intro E he
  exact ⟨fun _ ↦ closure E, fun _ ↦ ⟨isClosed_closure, mem_ideal.mpr
    ⟨(mem_ideal.mp he).1.closure, (mk_set_le _).trans (h.trans (le_max_right _ _))⟩⟩,
    fun _ hx ↦ mem_iUnion.mpr ⟨0, subset_closure hx⟩⟩

/-- The two extremes of nowhere dense deletion admit a winning strategy. -/
theorem choquet_extremes [IsCompletelyMetrizableSpace X] (h : κ ≤ ℵ₀ ∨ #X ≤ κ) :
    StronglyChoquetSpace (Space X κ) :=
  DeletionChoquet.strongly_choquet (h.elim countable_covered full_covered)

theorem choquet_countable [IsCompletelyMetrizableSpace X] (h : κ = ℵ₀) :
    StronglyChoquetSpace (Space X κ) :=
  choquet_extremes (.inl h.le)

theorem choquet_full [PolishSpace X] (h : 𝔠 ≤ κ) :
    StronglyChoquetSpace (Space X κ) :=
  choquet_extremes (.inr (cardinal_mk_le_continuum_of_secondCountable_t0.trans h))

end TopologyByExample.ThinDeletion
