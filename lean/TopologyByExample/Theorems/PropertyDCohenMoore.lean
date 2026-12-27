/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PropertyDCohenSeparation
public import TopologyByExample.Spaces.ColumnSequenceNormalMoore
public import TopologyByExample.Spaces.ColumnSequenceCollectionwise

/-!
# Property D for countable unions of closed discrete sets

Collectionwise Hausdorffness separates each closed discrete piece from
another closed discrete set. For a countable discrete set the reverse
separating cover follows from regularity. This is the argument of Reed
reported by van Douwen and Wage in Section 3.4 of Small subsets of first
countable spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.PropertyDCohen

open Set Topology TopologicalSpace ColumnSequences

variable {X : Type} [TopologicalSpace X]

/-- A countable union of closed discrete sets in a regular collectionwise
Hausdorff space has property D when the union is the whole space. -/
theorem separates_of_discrete_cover [RegularSpace X] [h : CollectionwiseHausdorffSpace X]
    {J : Type} [Countable J] [Nonempty J] (U : J → Set X)
    (hu : ∀ j, IsClosed (U j) ∧ IsDiscrete (U j)) (hs : ∀ x, ∃ j, x ∈ U j) :
    SeparatesDiscrete X := by
  intro D hd hi hc F hf hdf
  apply hasSeparatingCovers_iff_separatedNhds.mp
  constructor
  · rcases D.eq_empty_or_nonempty with he | he
    · rw [he]
      exact Set.hasSeparatingCover_empty_left _
    obtain ⟨q, rfl⟩ := hc.exists_eq_range he
    choose V hv hv' using fun n ↦ (hasBasis_opens_closure (q n)).mem_iff.mp
      (hf.isOpen_compl.mem_nhds (Set.disjoint_left.mp hdf (mem_range_self n)))
    refine ⟨V, ?_, fun n ↦ ⟨(hv n).2, Set.disjoint_left.mpr fun _ hx ↦ hv' n hx⟩⟩
    rintro _ ⟨n, rfl⟩
    exact mem_iUnion.mpr ⟨n, (hv n).1⟩
  have hsep (j : J) : SeparatedNhds (F ∩ U j) D := by
    have ha := hf.inter (hu j).1
    have hb : IsDiscrete (F ∩ U j) := (hu j).2.mono inter_subset_right
    exact Data.separated_of_union_discrete h (ha.union hd) (hb.union hi ha hd)
      (hdf.symm.mono_left inter_subset_left)
  choose V W hv hw hv' hw' hh using fun j ↦ show SeparatedNhds _ _ from hsep j
  obtain ⟨e, he⟩ := exists_surjective_nat J
  refine ⟨V ∘ e, ?_, fun n ↦ ⟨hv _, ((hh _).closure_left (hw _)).mono_right (hw' _)⟩⟩
  intro x hx
  obtain ⟨j, hj⟩ := hs x
  obtain ⟨n, rfl⟩ := he j
  exact mem_iUnion.mpr ⟨n, hv' _ ⟨hx, hj⟩⟩

/-- In a σ-discrete collectionwise Hausdorff Moore space, a development
refines the discrete pieces to closed discrete pieces, giving property D. -/
theorem separates_in_moore [Develop.Moore X] [CollectionwiseHausdorffSpace X]
    (h : ∃ D : ℕ → Set X, (∀ n, IsDiscrete (D n)) ∧ ⋃ n, D n = univ) :
    SeparatesDiscrete X := by
  obtain ⟨hr, ht⟩ := Develop.regular (X := X)
  have := Develop.developable (X := X)
  obtain ⟨D, hd, he⟩ := h
  choose F hf hs using fun n ↦ discrete_decomposition (hd n)
  apply separates_of_discrete_cover (fun p : ℕ × ℕ ↦ F p.1 p.2) (fun p ↦ hf _ _)
  intro x
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃ i, D i)
  obtain ⟨k, hk⟩ := mem_iUnion.mp ((hs n).symm ▸ hn : x ∈ ⋃ i, F n i)
  exact ⟨(n, k), hk⟩

/-- The countable test principle implies pseudonormality for every
σ-discrete collectionwise Hausdorff Moore space. -/
theorem Principle.pseudonormal_moore [Develop.Moore X] [CollectionwiseHausdorffSpace X]
    (h : Principle) (hs : ∃ D : ℕ → Set X, (∀ n, IsDiscrete (D n)) ∧ ⋃ n, D n = univ) :
    PseudonormalSpace X := by
  obtain ⟨hr, ht⟩ := Develop.regular (X := X)
  have := Develop.developable (X := X)
  have := Develop.first (X := X)
  exact h.pseudonormal_iff.mpr (separates_in_moore hs)

end TopologyByExample.Forcing.PropertyDCohen
