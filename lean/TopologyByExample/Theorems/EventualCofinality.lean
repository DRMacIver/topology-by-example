/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EventualGroupable
public import TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Eventual selections below the bounding number

Enumerate countable subcovers and bound the first indices covering members
of a cofinal family. In particular failure of groupability entails a lower
bound on the size of every cofinal family of compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter
open scoped Cardinal

namespace TopologyByExample.CoverGames

open CardinalCharacteristics SelectionPrinciples

variable {X : Type*} [TopologicalSpace X] {ι : Type}

/-- Below the bounding number, a cofinal family of compact sets suffices
to make eventual finite selections from sequences of k-covers. -/
theorem EventualCompactSelection.of_small_cofinality (h : CountableSubcover .compact X)
    (C : ι → Set X) (hc : ∀ i, IsCompact (C i))
    (hco : ∀ K : Set X, IsCompact K → ∃ i, K ⊆ C i) (hι : #ι < boundingNumber) :
    EventualCompactSelection X := by
  intro U hu
  have thin (n : ℕ) : ∃ V : ℕ → Set X, range V ⊆ U n ∧ Covers .compact (range V) := by
    obtain ⟨W, hw, hct, hcov⟩ := h.out _ (hu n)
    obtain ⟨v, hv, -⟩ := hcov _ isCompact_empty
    obtain ⟨V, rfl⟩ := hct.exists_eq_range ⟨v, hv⟩
    exact ⟨V, hw, hcov⟩
  choose V hv hcov using thin
  have index (i : ι) (n : ℕ) : ∃ j, C i ⊆ V n j := by
    obtain ⟨_, ⟨j, rfl⟩, hs⟩ := hcov n _ (hc i)
    exact ⟨j, hs⟩
  choose f hf using index
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (F := range f) (Cardinal.mk_range_le.trans_lt hι)
  refine ⟨fun n ↦ V n '' Iic (g n),
    fun n ↦ ⟨(image_subset_range _ _).trans (hv n), (finite_Iic _).image _⟩, fun K hk ↦ ?_⟩
  obtain ⟨i, hi⟩ := hco K hk
  filter_upwards [hg _ (mem_range_self i)] with n hn
  exact ⟨_, mem_image_of_mem (V n) (mem_Iic.mpr hn), hi.trans (hf i n)⟩

/-- In a k-Lindelöf space with a bad ω-cover, every family of compacta
cofinal under inclusion has size at least the bounding number. -/
theorem bounding_le_of_not_groupable (h : CountableSubcover .compact X)
    (hn : ¬OmegaChooseGroupable X) (C : ι → Set X) (hc : ∀ i, IsCompact (C i))
    (hco : ∀ K : Set X, IsCompact K → ∃ i, K ⊆ C i) : boundingNumber ≤ #ι :=
  le_of_not_gt fun hι ↦ hn (EventualCompactSelection.of_small_cofinality h C hc hco hι).groupable

end TopologyByExample.CoverGames
