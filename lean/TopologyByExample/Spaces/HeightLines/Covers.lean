/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeightLines.Compact
public import TopologyByExample.Spaces.SplitBranchProfile
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Basic.Denumerable

/-!
# A compact cover with no countable compact subcover

The complements of the upper sides at a fixed cut form an open k-cover
because compacta are countable. A single compact branch meets every upper
side on any prescribed countable list, defeating the list of complements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.HeightLines

open SplitBranch CoverGames

/-- A countable set misses an entire upper side at each cut. -/
theorem missing_label {K : Set Point} (hk : K.Countable) (t : Cut) :
    ∃ i, K ⊆ (upper t i)ᶜ := by
  obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp (hk.image tag)
  let i : Label := fun n ↦ g n n + 1
  refine ⟨i, fun x hx h ↦ ?_⟩
  obtain ⟨m, rfl⟩ := h
  obtain ⟨n, hn⟩ := hg (mem_image_of_mem _ hx)
  exact Nat.ne_of_lt (Nat.lt_succ_self (g n n)) (congrFun hn n)

/-- The space is uncountable. -/
theorem uncountable : ¬(univ : Set Point).Countable := by
  intro h
  obtain ⟨i, hi⟩ := missing_label h ⟨0, le_rfl⟩
  exact hi (mem_univ _) (mem_range_self 0)

/-- The space cannot be covered by countably many compacta. -/
theorem not_sigmaCompact : ¬SigmaCompactSpace Point := by
  intro h
  apply uncountable
  rw [← iUnion_compactCovering Point]
  exact countable_iUnion fun n ↦ compact_countable (isCompact_compactCovering _ n)

private theorem list_of_countable {s : Set Label} (hs : s.Countable) :
    ∃ f : ℕ ↪ Label, s ⊆ range f := by
  let g : ℕ → Label := fun n _ ↦ n
  let S := s ∪ range g
  have hS : S.Infinite :=
    (infinite_range_of_injective (f := g) fun i j h ↦ congrFun h 0).mono subset_union_right
  have := hS.to_subtype
  have := (hs.union (countable_range g)).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ S) := nonempty_equiv_of_countable
  refine ⟨e.toEmbedding.trans (Function.Embedding.subtype _), fun i hi ↦ ?_⟩
  obtain ⟨n, hn⟩ := e.surjective ⟨i, .inl hi⟩
  exact ⟨n, congrArg Subtype.val hn⟩

/-- A compact set meeting all the upper sides on a prescribed countable list. -/
theorem compact_transversal (t : Cut) {s : Set Label} (hs : s.Countable) :
    ∃ K : Set Point, IsCompact K ∧ ∀ i ∈ s, (K ∩ upper t i).Nonempty := by
  obtain ⟨f, hf⟩ := list_of_countable hs
  obtain ⟨i, hi⟩ := meets_list t f
  refine ⟨_, compact_support (branch_mem t i), fun j hj ↦ ?_⟩
  obtain ⟨n, rfl⟩ := hf hj
  exact hi n

/-- The complements of the upper sides form a k-cover that cannot be
thinned to a countable k-cover. -/
theorem not_kLindelof : ¬CountableSubcover .compact Point := by
  classical
  intro ⟨h⟩
  let t : Cut := ⟨0, le_rfl⟩
  let U : Label → Set Point := fun i ↦ (upper t i)ᶜ
  have hl : Legal .compact (range U) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr ?_, ?_, fun K hk ↦ ?_⟩
    · exact fun i ↦ (isClosed_upper (branch_mem t i)).isOpen_compl
    · rintro _ ⟨i, hi⟩
      have hx : above t i 0 ∈ U i := hi ▸ mem_univ _
      exact hx (mem_range_self 0)
    obtain ⟨i, hi⟩ := missing_label (compact_countable hk) t
    exact ⟨_, mem_range_self i, hi⟩
  obtain ⟨V, hv, hc, hcov⟩ := h _ hl
  choose! g hg using fun v (h : v ∈ V) ↦ show ∃ i, U i = v from hv h
  obtain ⟨K, hk, ht⟩ := compact_transversal t (hc.image g)
  obtain ⟨v, hv, hsub⟩ := hcov K hk
  obtain ⟨x, hx, hu⟩ := ht _ (mem_image_of_mem _ hv)
  rw [← hg v hv] at hsub
  exact hsub hx hu

end TopologyByExample.HeightLines
