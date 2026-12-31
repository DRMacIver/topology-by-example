/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterRows.Assignment

/-!
# Countable lists of closure requirements at individual points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

open Cardinal

/-- One distinguished point for each simultaneous request. -/
def witness : Request ↪ Points := assignment.choose

theorem valid (q : Request) : Valid q (witness q) := assignment.choose_spec q

/-- Include every possible earlier sequence when its code belongs to
a countable initial segment below the current rank. -/
def extra (x : Points) : Set Stage :=
  {j | j < rank x ∧ (Iio (rank x)).Countable ∧
    x ∈ closure (range (code.symm j)) ∧ ∀ n, rank (code.symm j n) < rank x}

theorem extra_countable (x : Points) : (extra x).Countable := by
  rcases (extra x).eq_empty_or_nonempty with h | ⟨j, hj⟩
  · exact h.symm ▸ countable_empty
  exact hj.2.1.mono fun _ hk ↦ hk.1

/-- All row sets prescribed at a point. The seed is kept discrete.
Elsewhere one row sees the seed and the others attend to the designated
request and to the available earlier sequences. -/
def demands (x : Points) : Set (Set Points) := by
  classical
  exact if x ∈ seed then {{x}} else
    {seed} ∪ (⋃ q ∈ {q | witness q = x}, range (fun i ↦ range (q.val i))) ∪
      (fun j ↦ range (code.symm j)) '' extra x

theorem demands_countable (x : Points) : (demands x).Countable := by
  have hs : Set.Subsingleton {q | witness q = x} :=
    fun _ h _ k ↦ witness.injective (h.trans k.symm)
  unfold demands
  split
  · exact countable_singleton _
  exact ((countable_singleton _).union (hs.countable.biUnion fun _ _ ↦
    countable_range _)).union ((extra_countable x).image _)

theorem seed_mem {x : Points} (h : x ∉ seed) : seed ∈ demands x := by
  rw [demands, ite_eq_right h]
  exact .inl (.inl rfl)

theorem witness_mem (q : Request) (i : ℕ) : range (q.val i) ∈ demands (witness q) := by
  rw [demands, ite_eq_right (valid q).2.1]
  exact .inl (.inr (mem_iUnion₂.mpr ⟨q, rfl, i, rfl⟩))

theorem extra_mem {x : Points} (h : x ∉ seed) {j : Stage} (hj : j ∈ extra x) :
    range (code.symm j) ∈ demands x := by
  rw [demands, ite_eq_right h]
  exact .inr ⟨j, hj, rfl⟩

theorem listing (x : Points) : ∃ a : ℕ → Set Points, demands x = range a := by
  apply (demands_countable x).exists_eq_range
  by_cases hx : x ∈ seed
  · rw [demands, ite_eq_left hx]
    exact singleton_nonempty _
  exact ⟨seed, seed_mem hx⟩

theorem demands_spec {x : Points} {A : Set Points} (h : A ∈ demands x) :
    x ∈ closure A ∧ ∀ y ∈ A, y ≠ x → x ∉ seed ∧ (y ∈ seed ∨ rank y < rank x) := by
  unfold demands at h
  split at h
  · obtain rfl : A = {x} := h
    exact ⟨subset_closure rfl, fun _ hy he ↦ (he hy).elim⟩
  next hx =>
    rcases h with ((h | h) | ⟨j, hj, rfl⟩)
    · obtain rfl : A = seed := h
      exact ⟨dense_seed x, fun _ hy _ ↦ ⟨hx, .inl hy⟩⟩
    · obtain ⟨q, hq, i, rfl⟩ := mem_iUnion₂.mp h
      obtain rfl : witness q = x := hq
      refine ⟨mem_iInter.mp (valid q).1 i, ?_⟩
      rintro _ ⟨n, rfl⟩ _
      exact ⟨hx, .inr ((valid q).2.2 i n)⟩
    · refine ⟨hj.2.2.1, ?_⟩
      rintro _ ⟨n, rfl⟩ _
      exact ⟨hx, .inr (hj.2.2.2 n)⟩

end

end TopologyByExample.UltrafilterRows
