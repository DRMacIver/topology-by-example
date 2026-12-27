/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
import Mathlib.Data.Nat.Find

/-!
# Disjoint open families from bounded multiplicity

An infinite indexed family of nonempty open sets of uniformly bounded
multiplicity yields a disjoint open family of the same cardinality. For
each index take a largest intersection containing that index. Distinct
maximal patterns are disjoint, and each pattern accounts for only
finitely many indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal

namespace TopologyByExample

universe u v

/-- There is a disjoint family of nonempty open subsets indexed by I.
This remembers whether a supremum in the definition of cellularity is attained. -/
def HasCellularFamily (X : Type u) [TopologicalSpace X] (I : Type v) : Prop :=
  ∃ U : I → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, (U i).Nonempty) ∧
    Pairwise fun i j ↦ Disjoint (U i) (U j)

namespace HasCellularFamily

variable {X : Type u} [TopologicalSpace X] {I : Type v}

/-- Restrict an indexed disjoint open family along an injection. -/
theorem of_embedding {J : Type*} (h : HasCellularFamily X I) (e : J ↪ I) :
    HasCellularFamily X J := by
  obtain ⟨U, ho, hn, hd⟩ := h
  exact ⟨U ∘ e, fun j ↦ ho _, fun j ↦ hn _, fun _ _ h ↦ hd (e.injective.ne h)⟩

/-- A family of finite sets each containing its index has as many distinct
members as indices, provided the index set is infinite. -/
theorem mk_le_mk_range_finset [Infinite I] {t : I → Finset I} (h : ∀ i, i ∈ t i) :
    #I ≤ #(range t) := by
  let A (s : range t) := (s.val : Set I)
  have hf (s) : (A s).Finite := s.val.finite_toSet
  have he : (⋃ s, A s) = Set.univ :=
    eq_univ_of_forall fun i ↦ mem_iUnion.mpr ⟨⟨t i, mem_range_self _⟩, h i⟩
  have : Infinite (range t) := by
    by_contra! hfin
    exact infinite_univ (α := I) (he ▸ finite_iUnion hf)
  calc
    #I = #(⋃ s, A s) := by rw [he, mk_univ]
    _ ≤ #(range t) * ⨆ s, #(A s) := mk_iUnion_le A
    _ ≤ #(range t) * ℵ₀ := mul_le_mul_right (ciSup_le fun s ↦
      le_aleph0_iff_set_countable.mpr (hf s).countable) _
    _ = #(range t) := mk_mul_aleph0_eq

omit [TopologicalSpace X] in
/-- A largest finite intersection involving one specified member of the family. -/
theorem exists_maximal_intersection {U : I → Set X} (hn : ∀ i, (U i).Nonempty)
    {M : ℕ} (hm : ∀ s : Finset I, (⋂ i ∈ s, U i).Nonempty → s.card ≤ M) (i : I) :
    ∃ s : Finset I, i ∈ s ∧ (⋂ j ∈ s, U j).Nonempty ∧
      ∀ t : Finset I, s ⊆ t → (⋂ j ∈ t, U j).Nonempty → t ⊆ s := by
  classical
  let P (n : ℕ) := ∃ s : Finset I, s.card = n ∧ i ∈ s ∧ (⋂ j ∈ s, U j).Nonempty
  have h : (⋂ j ∈ ({i} : Finset I), U j).Nonempty := by simpa using hn i
  obtain ⟨s, hs, hi, hs'⟩ := Nat.findGreatest_spec (P := P) (hm _ h) ⟨_, rfl, by simp, h⟩
  refine ⟨s, hi, hs', fun t hst ht ↦ ?_⟩
  have hle : t.card ≤ s.card := by
    rw [hs]
    exact Nat.le_findGreatest (hm t ht) ⟨_, rfl, hst hi, ht⟩
  exact (Finset.eq_of_subset_of_card_le hst hle).symm.subset

/-- Bounded overlap of infinitely many open sets gives a disjoint open family
of the same cardinality, without separation assumptions. -/
theorem of_bounded_multiplicity [Infinite I] {U : I → Set X}
    (ho : ∀ i, IsOpen (U i)) (hn : ∀ i, (U i).Nonempty)
    {M : ℕ} (hm : ∀ s : Finset I, (⋂ i ∈ s, U i).Nonempty → s.card ≤ M) :
    HasCellularFamily X I := by
  classical
  choose t hi ht hmax using exists_maximal_intersection hn hm
  obtain ⟨e⟩ := mk_le_mk_range_finset hi
  refine of_embedding (I := range t) ?_ e
  refine ⟨fun s ↦ ⋂ j ∈ s.val, U j, fun s ↦ isOpen_biInter_finset fun j _ ↦ ho j,
    ?_, ?_⟩
  · rintro ⟨_, i, rfl⟩
    exact ht i
  rintro ⟨_, i, rfl⟩ ⟨_, j, rfl⟩ h
  refine disjoint_left.mpr fun x hx hy ↦ h (Subtype.ext ?_)
  have hu : (⋂ k ∈ t i ∪ t j, U k).Nonempty := by
    refine ⟨x, mem_iInter₂.mpr fun k hk ↦ ?_⟩
    exact (Finset.mem_union.mp hk).elim (mem_iInter₂.mp hx k) (mem_iInter₂.mp hy k)
  exact Finset.Subset.antisymm
    (Finset.Subset.trans Finset.subset_union_left (hmax j _ Finset.subset_union_right hu))
    (Finset.Subset.trans Finset.subset_union_right (hmax i _ Finset.subset_union_left hu))

/-- The cardinality of an indexed cellular family is bounded by the cellularity. -/
theorem mk_le_cellularity {J : Type u} (h : HasCellularFamily X J) :
    #J ≤ Cardinals.cellularity X := by
  obtain ⟨U, ho, hn, hd⟩ := h
  have hi : Injective U := by
    intro i j he
    by_contra hne
    have hh : Disjoint (U i) (U j) := hd hne
    rw [he] at hh
    exact (hn j).ne_empty (disjoint_self.mp hh)
  rw [← mk_range_eq U hi]
  apply Cardinals.mk_le_cellularity
  · rintro _ ⟨i, rfl⟩
    exact ⟨ho i, hn i⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
  exact hd (ne_of_apply_ne U h)

end HasCellularFamily

end TopologyByExample
