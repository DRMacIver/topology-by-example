/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Avoid

/-!
# Countable tests for nowhere density

Index the convergent sets by the interior of the closure of a
somewhere dense set. To test against a new nowhere dense set, choose
a limit outside its closure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

open Set Filter Topology TopologicalSpace Function

namespace Nowhere

variable {G : Type} [TopologicalSpace G] [T2Space G] [FrechetUrysohnSpace G]
  (hs : ∀ a : G, IsNowhereDense {a})

include hs

theorem tests [Countable G] {X : Set G} (hx : ¬ IsNowhereDense X)
    (F : ℕ → Set G) (hf : ∀ j, IsNowhereDense (F j)) :
    ∃ E : ℕ → Set G,
      (∀ i, (E i).Infinite ∧ E i ⊆ X ∧ ∀ j, (E i ∩ F j).Finite) ∧
      ∀ Y : Set G, IsNowhereDense Y → ∃ i, (E i ∩ Y).Finite := by
  let U := interior (closure X)
  have hu : U.Nonempty := ne_empty_iff_nonempty.mp hx
  have : Nonempty U := hu.to_subtype
  obtain ⟨u, he⟩ := exists_surjective_nat U
  choose E hi he' hc hfin using fun i ↦ avoid hs (X := X) (u i).property F hf
  refine ⟨E, fun i ↦ ⟨hi i, he' i, hfin i⟩, fun Y hy ↦ ?_⟩
  have hn : ¬ U ⊆ closure Y := by
    intro h
    have h' : U ⊆ interior (closure Y) := interior_maximal h isOpen_interior
    rw [show interior (closure Y) = ∅ from hy] at h'
    exact hu.ne_empty (eq_empty_of_subset_empty h')
  obtain ⟨x, hx, hn⟩ := not_subset.mp hn
  obtain ⟨i, h⟩ := he ⟨x, hx⟩
  have h' : (u i).val ∉ closure Y := by simpa [h] using hn
  refine ⟨i, (hc i _ (isClosed_closure.isOpen_compl.mem_nhds h')).subset fun y hy ↦ ?_⟩
  exact ⟨hy.1, fun h ↦ h (subset_closure hy.2)⟩

/-- A convergent set at a prescribed point avoiding any given countable
family of nowhere dense sets. -/
theorem avoid_family {ι : Type} [Countable ι] [Nonempty ι]
    (x : G) (F : ι → Set G) (hf : ∀ j, IsNowhereDense (F j)) :
    ∃ E : Set G, E.Infinite ∧ Converges x E ∧ ∀ j, (E ∩ F j).Finite := by
  obtain ⟨u, he⟩ := exists_surjective_nat ι
  obtain ⟨E, hi, -, hc, hfin⟩ := avoid hs (X := univ) (x := x)
    (by simp) (F ∘ u) fun _ ↦ hf _
  refine ⟨E, hi, hc, fun j ↦ ?_⟩
  obtain ⟨i, rfl⟩ := he j
  exact hfin i

end Nowhere

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
