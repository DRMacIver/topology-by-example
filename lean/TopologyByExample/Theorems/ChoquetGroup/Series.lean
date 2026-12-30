/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetGroup.Systems
public import TopologyByExample.Spaces.OmegaOne

/-!
# A sequence of countable systems with prescribed labels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ChoquetGroup

noncomputable section

variable {G : Type*} [TopologicalSpace G] [Group G]
  [IsTopologicalGroup G] [LindelofSpace G] [StronglyChoquetSpace G]

/-- A closed set with a discrete labelling. At each point every label
can be forced on a whole neighbourhood by moving within the equivalence
class for A. -/
structure Label (A : Set (Window G)) (U : Window G) (S : Set G) (O : ℕ → Set G) : Prop where
  closed : IsClosed S
  covered : S ⊆ ⋃ n, O n
  opened : ∀ n, IsOpen (O n)
  apart : Pairwise fun i j => Disjoint (O i) (O j)
  force : ∀ x : G, ∀ n : ℕ, ∃ y, Near A y x ∧ left y U ⊆ S ∩ O n

end

noncomputable section

variable {G : Type*} [TopologicalSpace G] [Group G]
  [IsTopologicalGroup G] [LindelofSpace G] [StronglyChoquetSpace G]

/-- Each labelling preserves all the earlier systems. Adding a single
scale secures the new label against every subsequent move. -/
structure Series (G : Type*) [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
    [LindelofSpace G] [StronglyChoquetSpace G] where
  /-- The good system of windows after each step. -/
  system : OmegaOne → Set (Window G)
  /-- The good system available before each step. -/
  prior : OmegaOne → Set (Window G)
  good : ∀ i, Good (system i)
  before : ∀ i, Good (prior i)
  earlier : ∀ {i j}, i < j → system i ⊆ prior j
  limit : ∀ i [Nonempty (Iio i)], prior i = ⋃ j : Iio i, system j
  /-- The window added at each step. -/
  scale : OmegaOne → Window G
  /-- The closed set labelled at each step. -/
  closedSet : OmegaOne → Set G
  /-- The disjoint open sets giving the labels at each step. -/
  colours : OmegaOne → ℕ → Set G
  chosen : ∀ i, scale i ∈ system i
  label : ∀ i, Label (prior i) (scale i) (closedSet i) (colours i)

/-- At each step include the new scale and close under the countably
many operations. At nonzero stages the preceding union is already good. -/
theorem exists_series (hl : ∀ A : Set (Window G), Good A → ∃ U S O, Label A U S O) :
    Nonempty (Series G) := by
  classical
  let Sys := {A : Set (Window G) // Good A}
  obtain ⟨A₀, ha₀, -⟩ := extend (∅ : Set (Window G)) countable_empty
  let prev (i : OmegaOne) (t : ∀ j : OmegaOne, j < i → Sys) : Set (Window G) :=
    A₀ ∪ ⋃ j : Iio i, (t j j.property).val
  have pick (i : OmegaOne) (t : ∀ j : OmegaOne, j < i → Sys) : ∃ D : Sys,
      prev i t ⊆ D.val ∧ (Good (prev i t) → ∃ U ∈ D.val, ∃ S O, Label (prev i t) U S O) := by
    let := (OmegaOne.countable_Iio i).to_subtype
    have hc : (prev i t).Countable :=
      ha₀.countable.union (countable_iUnion fun j => (t _ j.property).property.countable)
    by_cases h : Good (prev i t)
    · obtain ⟨U, S, O, hl⟩ := hl _ h
      obtain ⟨D, hg, hs⟩ := extend _ (hc.insert U)
      exact ⟨⟨D, hg⟩, (subset_insert _ _).trans hs, fun _ => ⟨U, hs (mem_insert _ _), S, O, hl⟩⟩
    obtain ⟨D, hg, hs⟩ := extend _ hc
    exact ⟨⟨D, hg⟩, hs, fun hg => (h hg).elim⟩
  choose nxt hnxt using pick
  let D : OmegaOne → Sys := wellFounded_lt.fix nxt
  let prior (i : OmegaOne) := prev i (fun j _ => D j)
  have dd (i : OmegaOne) : prior i ⊆ (D i).val ∧
      (Good (prior i) → ∃ U ∈ (D i).val, ∃ S O, Label (prior i) U S O) := by
    rw [show D i = nxt i (fun j _ => D j) from WellFounded.fix_eq _ _ _]
    exact hnxt i (fun j _ => D j)
  have earlier {i j : OmegaOne} (hij : i < j) : (D i).val ⊆ prior j :=
    fun u hu => Or.inr (mem_iUnion.mpr ⟨⟨i, hij⟩, hu⟩)
  have mono : Monotone (fun i => (D i).val) :=
    monotone_iff_forall_lt.mpr fun _ j h => (earlier h).trans (dd j).1
  have prev_eq (i : OmegaOne) [Nonempty (Iio i)] :
      prior i = ⋃ j : Iio i, (D j).val := by
    obtain ⟨j⟩ := ‹Nonempty (Iio i)›
    exact union_eq_self_of_subset_left (fun u hu =>
      mem_iUnion.mpr ⟨j, (dd j).1 (Or.inl hu)⟩)
  have pg (i : OmegaOne) : Good (prior i) := by
    let := (OmegaOne.countable_Iio i).to_subtype
    rcases isEmpty_or_nonempty (Iio i) with h | h
    · have heq : prior i = A₀ := union_eq_self_of_subset_right
        (iUnion_subset fun j : Iio i => isEmptyElim j)
      exact heq.symm ▸ ha₀
    rw [prev_eq]
    refine good_union (fun j : Iio i => (D j).val) ?_ (fun j => (D j).property)
    intro j k
    rcases le_total j k with h | h
    · exact ⟨k, mono (show j.val ≤ k.val from h), subset_rfl⟩
    exact ⟨j, subset_rfl, mono (show k.val ≤ j.val from h)⟩
  choose U hU S O ho using fun i => (dd i).2 (pg i)
  exact ⟨fun i => (D i).val, prior, fun i => (D i).property, pg, earlier, prev_eq,
    U, S, O, hU, ho⟩

end

end TopologyByExample.ChoquetGroup
