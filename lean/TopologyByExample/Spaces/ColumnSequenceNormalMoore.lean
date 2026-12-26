/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceExpansionCover
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.Develop

/-!
# Normal σ-discrete collectionwise Hausdorff Moore spaces

Refine each discrete set to countably many closed discrete sets using
the development. Normality makes pairwise disjoint open expansions
locally finite after shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences

open Set Filter Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X]

/-- In a T₁ developable space a discrete set is covered by countably many
closed discrete subsets of itself. -/
theorem discrete_decomposition [T1Space X] [Develop.Developable X]
    {D : Set X} (hd : IsDiscrete D) :
    ∃ F : ℕ → Set X, (∀ k, IsClosed (F k) ∧ IsDiscrete (F k)) ∧ ⋃ k, F k = D := by
  obtain ⟨V, ho, hs⟩ := Develop.Developable.out (X := X)
  let F (k : ℕ) := {x ∈ D | ∀ y, x ∈ V k y → V k y ∩ D ⊆ {x}}
  have hf (k : ℕ) : F k ⊆ D := fun _ h ↦ h.1
  refine ⟨F, fun k ↦ ⟨?_, hd.mono (hf k)⟩, Subset.antisymm (iUnion_subset hf) ?_⟩
  · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    have hv := (ho k x).1.mem_nhds (ho k x).2
    by_cases he : (V k x ∩ F k).Nonempty
    · obtain ⟨p, hp, hh⟩ := he
      have hx' : x ≠ p := fun h ↦ hx (h.symm ▸ hh)
      refine mem_of_superset (inter_mem hv (isClosed_singleton.isOpen_compl.mem_nhds hx')) ?_
      exact fun y hy hm ↦ hy.2 (hh.2 x hp ⟨hy.1, (hf k) hm⟩)
    exact mem_of_superset hv fun y hy hm ↦ he ⟨y, hy, hm⟩
  intro x hx
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  have hxu : x ∈ U := (show x ∈ U ∩ D by rw [he]; rfl).1
  obtain ⟨k, hk⟩ := hs x U (hu.mem_nhds hxu)
  exact mem_iUnion.mpr ⟨k, hx, fun y hy ↦ (inter_subset_inter_left D (hk y hy)).trans_eq he⟩

/-- In a normal collectionwise Hausdorff space the open expansions of
closed discrete sets can be chosen locally finite. -/
theorem expanded_of_normal [NormalSpace X] [CollectionwiseHausdorffSpace X]
    {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D) : LocallyExpanded D := by
  obtain ⟨U, ho, hx, hp⟩ := CollectionwiseHausdorffSpace.expand D hc hd
  obtain ⟨W, hw, hs, ht⟩ := normal_exists_closure_subset hc (isOpen_iUnion ho)
    (fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx ⟨x, h⟩⟩)
  refine ⟨fun p ↦ U p ∩ W, fun p ↦ ⟨(ho p).inter hw, hx p, hs p.property⟩, fun x ↦ ?_⟩
  by_cases h : x ∈ closure W
  · obtain ⟨p, h⟩ := mem_iUnion.mp (ht h)
    refine ⟨_, (ho p).mem_nhds h, (finite_singleton p).subset ?_⟩
    rintro q ⟨y, ⟨hy, _⟩, hy'⟩
    exact by_contra fun hn ↦ disjoint_left.mp (hp hn) hy hy'
  refine ⟨_, isClosed_closure.isOpen_compl.mem_nhds h, finite_empty.subset ?_⟩
  rintro _ ⟨y, ⟨_, hy⟩, hy'⟩
  exact (hy' (subset_closure hy)).elim

/-- Normal σ-discrete collectionwise Hausdorff Moore spaces are metrizable. -/
theorem metrizable_of_normal_sigma_discrete [NormalSpace X] [CollectionwiseHausdorffSpace X]
    [Develop.Moore X] (h : ∃ D : ℕ → Set X, (∀ n, IsDiscrete (D n)) ∧ ⋃ n, D n = univ) :
    MetrizableSpace X := by
  obtain ⟨hr, ht⟩ := Develop.regular (X := X)
  have := Develop.developable (X := X)
  have := Develop.first (X := X)
  obtain ⟨D, hd, he⟩ := h
  choose F hf hs using fun n ↦ discrete_decomposition (hd n)
  refine metrizable_of_expansion_cover (fun p : ℕ × ℕ ↦ F p.1 p.2) ?_ fun p ↦
    expanded_of_normal (hf p.1 p.2).1 (hf p.1 p.2).2
  intro x
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃ i, D i)
  obtain ⟨k, hk⟩ := mem_iUnion.mp ((hs n).symm ▸ hn : x ∈ ⋃ i, F n i)
  exact ⟨(n, k), hk⟩

end TopologyByExample.ColumnSequences
