/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousOn
public import Mathlib.Data.Set.Countable

/-!
# Countable covers by domains of local selections

We work with open subsets of an ambient space, including when covering
a closed subspace. Countable unions keep this covering property, as do
arbitrary disjoint unions of open sets. This permits countably many
rounds of pairwise disjoint open expansions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach

variable {X E ι : Type*} [TopologicalSpace X] [TopologicalSpace E] [Nonempty E]
  {F : X → Set E} {s t : Set X}

/-- An open domain carrying a continuous selection. -/
def SelectionDomain (F : X → Set E) (s : Set X) : Prop :=
  IsOpen s ∧ ∃ f : X → E, ContinuousOn f s ∧ ∀ x ∈ s, f x ∈ F x

/-- A set covered by countably many open domains of continuous selections. -/
def HasSelectionCover (F : X → Set E) (s : Set X) : Prop :=
  ∃ U : ℕ → Set X, (∀ n, SelectionDomain F (U n)) ∧ s ⊆ ⋃ n, U n

namespace SelectionDomain

theorem empty (F : X → Set E) : SelectionDomain F ∅ :=
  ⟨isOpen_empty, fun _ ↦ Classical.arbitrary E, continuousOn_const, fun _ h ↦ h.elim⟩

omit [Nonempty E] in
theorem mono (h : SelectionDomain F s) (ht : IsOpen t) (hs : t ⊆ s) :
    SelectionDomain F t := by
  obtain ⟨_, f, hf, hmem⟩ := h
  exact ⟨ht, f, hf.mono hs, fun _ hx ↦ hmem _ (hs hx)⟩

/-- Local selections on disjoint open sets can be combined. -/
theorem iUnion {U : ι → Set X} (hU : ∀ i, SelectionDomain F (U i))
    (hd : Pairwise fun i j ↦ Disjoint (U i) (U j)) : SelectionDomain F (⋃ i, U i) := by
  classical
  choose f hf hm using fun i ↦ (hU i).2
  let g (x : X) := if h : ∃ i, x ∈ U i then f h.choose x else Classical.arbitrary E
  have he (i : ι) : EqOn g (f i) (U i) := by
    intro x hx
    have h : ∃ j, x ∈ U j := ⟨i, hx⟩
    have heq : h.choose = i := by
      by_contra hne
      exact disjoint_left.mp (hd hne) h.choose_spec hx
    unfold g
    rw [dite_eq_left h, heq]
  refine ⟨isOpen_iUnion (fun i ↦ (hU i).1), g,
    (continuousOn_iUnion_iff_of_isOpen (fun i ↦ (hU i).1)).mpr
      (fun i ↦ (hf i).congr (he i)), fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  rw [he i hi]
  exact hm i x hi

end SelectionDomain

namespace HasSelectionCover

omit [Nonempty E] in
theorem mono (h : HasSelectionCover F s) (ht : t ⊆ s) : HasSelectionCover F t := by
  obtain ⟨U, hu, hs⟩ := h
  exact ⟨U, hu, ht.trans hs⟩

theorem empty (F : X → Set E) : HasSelectionCover F ∅ :=
  ⟨fun _ ↦ ∅, fun _ ↦ SelectionDomain.empty _, empty_subset _⟩

/-- Any countably indexed family of domains suffices. -/
theorem of_countable [Countable ι] {U : ι → Set X}
    (hU : ∀ i, SelectionDomain F (U i)) (hs : s ⊆ ⋃ i, U i) : HasSelectionCover F s := by
  rcases isEmpty_or_nonempty ι with he | hn
  · rw [iUnion_of_empty] at hs
    exact (empty _).mono hs
  obtain ⟨a, ha⟩ := exists_surjective_nat ι
  refine ⟨U ∘ a, fun n ↦ hU _, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hs hx)
  obtain ⟨n, rfl⟩ := ha i
  exact mem_iUnion.mpr ⟨n, hi⟩

/-- A countable union of sets with selection covers has a selection cover. -/
theorem iUnion [Countable ι] {U : ι → Set X} (hU : ∀ i, HasSelectionCover F (U i)) :
    HasSelectionCover F (⋃ i, U i) := by
  choose V hv hh using hU
  refine of_countable (U := fun p : ι × ℕ ↦ V p.1 p.2) (fun p ↦ hv _ _) fun x hx ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hh i hi)
  exact mem_iUnion.mpr ⟨(i, n), hn⟩

theorem union (hs : HasSelectionCover F s) (ht : HasSelectionCover F t) :
    HasSelectionCover F (s ∪ t) := by
  rw [union_eq_iUnion]
  exact iUnion (by rintro (_ | _) <;> assumption)

omit [Nonempty E] in
/-- Enlarge a covered set to an open one without losing the cover. -/
theorem exists_open (h : HasSelectionCover F s) :
    ∃ t : Set X, IsOpen t ∧ s ⊆ t ∧ HasSelectionCover F t := by
  obtain ⟨U, hu, hs⟩ := h
  exact ⟨_, isOpen_iUnion (fun i ↦ (hu i).1), hs, U, hu, Set.Subset.rfl⟩

/-- Disjoint open unions combine even uncountably many selection covers. -/
theorem disjoint_iUnion {U : ι → Set X} (ho : ∀ i, IsOpen (U i))
    (hd : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (hU : ∀ i, HasSelectionCover F (U i)) : HasSelectionCover F (⋃ i, U i) := by
  choose V hv hh using hU
  refine ⟨fun n ↦ ⋃ i, U i ∩ V i n, fun n ↦ SelectionDomain.iUnion
    (fun i ↦ (hv i n).mono ((ho i).inter (hv i n).1) inter_subset_right)
    (fun _ _ h ↦ (hd h).mono inter_subset_left inter_subset_left), fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hh i hi)
  exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨i, hi, hn⟩⟩

end HasSelectionCover

end TopologyByExample.Banach
