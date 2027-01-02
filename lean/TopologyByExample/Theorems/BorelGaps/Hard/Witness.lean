/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Hard.Prune
public import TopologyByExample.Theorems.BorelGaps.Hard.Labels
public import TopologyByExample.Theorems.Transversal.Separation.Ideals

/-!
# An injectively labelled tree in the two ideals

Refinement gives a finite-to-one labelling. Pruning gives a copy of
the entire tree on which branch sets are members of one ideal and
well-founded subtrees are members of the orthogonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

open Direct.Hard Function

/-- Each branch belongs to the family and the orthogonal detects
well-foundedness on all parent-closed sets of nodes. -/
def TreeWitness {X : Type} (I : Set (Set X)) : Prop :=
  ∃ d : List ℕ → X, Injective d ∧ (∀ p : ℕ → ℕ, range (d ∘ node p) ∈ I) ∧
    ∀ T : Set (List ℕ), (∀ s m, m :: s ∈ T → s ∈ T) →
      (d '' T ∈ orth I ↔ ¬ ∃ p, ∀ n, node p n ∈ T)

/-- A refinement always gives an injection witnessing the two
opposite behaviours, on branches and on well-founded trees. -/
theorem Direct.tree_of_refinement {X : Type} [Countable X] {f : (ℕ → ℕ) → Set X}
    (hf : ∀ x, IsClosed {a | x ∈ f a})
    (hi : Bipolar (range f)) (P : Set (ℕ → ℕ) → Set X → Prop)
    (h₀ : ∃ U K, P U K) (hn : ∀ U K, P U K → U.Nonempty)
    (hs : ∀ U K, P U K → ∀ L : Set X, L.Finite → ∀ n : ℕ,
      ∃ d ∈ K, d ∉ L ∧ ∃ (k : ℕ) (D : ℕ → Set X),
        (∀ m, D m ⊆ K ∧ P {a ∈ U | a n = k ∧ d ∈ f a} (D m)) ∧
        ∀ B : ℕ → Set X, (∀ m, B m ∈ orth (range f)) → (∀ m, B m ⊆ D m) →
          insert d (⋃ m, B m) ∈ orth (range f)) :
    TreeWitness (range f) := by
  obtain ⟨d, hd, hc, hl⟩ := exists_labels hf P h₀ hn hs
  obtain ⟨r, hr⟩ := injective_pruning hd
  have hv : Injective (prune r) := fun _ _ h ↦ hr (congrArg d h)
  refine ⟨d ∘ prune r, hr, fun p ↦ ?_, fun T ht ↦ ?_⟩
  · obtain ⟨q, hq⟩ := prune_branch r p
    obtain ⟨a, ha⟩ := hc q
    refine hi.lower (mem_range_self a) (range_subset_iff.mpr fun n ↦ ?_)
    change d (prune r (node p n)) ∈ f a
    rw [hq n]
    exact ha n
  rw [image_comp, hl _ (prune_tree r ht)]
  refine not_congr ⟨lift_branch r hv, ?_⟩
  rintro ⟨p, hp⟩
  obtain ⟨q, hq⟩ := prune_branch r p
  exact ⟨q, fun n ↦ ⟨_, hp n, hq n⟩⟩

end TopologyByExample.Alpha.Transversal.Separation
