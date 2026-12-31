/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.SeparationMore
public import Mathlib.Topology.Baire.Lemmas

/-!
# The countable chain condition for weakly Lindelöf Baire spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BaireWeakLindelof

noncomputable section

variable {X : Type*} [TopologicalSpace X]

/-- A disjoint family of open sets in a weakly Lindelöf Baire space
is countable whenever its union is Fσ. -/
theorem countable_of_union [hw : WeaklyLindelofSpace X] [BaireSpace X]
    (S : Set (Set X)) (ho : ∀ U ∈ S, IsOpen U ∧ U.Nonempty)
    (hd : S.PairwiseDisjoint id) (hg : IsGδ (⋃₀ S)ᶜ) : S.Countable := by
  obtain ⟨V, hv, he⟩ := hg.eq_iInter_nat
  have hs : IsOpen (⋃₀ S) := isOpen_sUnion fun U h ↦ (ho U h).1
  let F (i : ℕ) := (⋃₀ S)ᶜ ∪ (V i)ᶜ
  have cov : ⋃ i, F i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases h : x ∈ ⋃₀ S
    · have hx : x ∉ ⋂ i, V i := by rw [← he]; exact fun hn ↦ hn h
      rw [mem_iInter, not_forall] at hx
      obtain ⟨i, hi⟩ := hx
      exact mem_iUnion.mpr ⟨i, Or.inr hi⟩
    · exact mem_iUnion.mpr ⟨0, Or.inl h⟩
  have dense : Dense (⋃ i, interior (F i)) :=
    dense_iUnion_interior_of_closed (fun i ↦ hs.isClosed_compl.union (hv i).isClosed_compl) cov
  have cover (i : ℕ) : ⋃₀ insert (V i) S = univ := by
    rw [sUnion_insert]
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases h : x ∈ ⋃₀ S
    · exact Or.inr h
    · exact Or.inl (mem_iInter.mp (he ▸ (show x ∈ (⋃₀ S)ᶜ from h)) i)
  choose T hT ht hdense using fun i ↦ hw.out _ (fun U h ↦
    (mem_insert_iff.mp h).elim (fun e ↦ e.symm ▸ hv i) (fun h ↦ (ho U h).1)) (cover i)
  refine (countable_iUnion ht).mono fun U hu ↦ ?_
  obtain ⟨a, ha⟩ := (ho U hu).2
  obtain ⟨x, hxu, hx⟩ := mem_closure_iff.mp (dense a) _ (ho U hu).1 ha
  obtain ⟨i, hxi⟩ := mem_iUnion.mp hx
  obtain ⟨y, ⟨hyu, hyi⟩, hy⟩ := mem_closure_iff.mp (hdense i x) _
    ((ho U hu).1.inter (isOpen_interior (s := F i))) ⟨hxu, hxi⟩
  obtain ⟨W, hw', hyw⟩ := mem_sUnion.mp hy
  refine mem_iUnion.mpr ⟨i, ?_⟩
  rcases mem_insert_iff.mp (hT i hw') with h | h
  · have hy' : y ∉ V i := (interior_subset hyi).resolve_left fun he' ↦
      he' (mem_sUnion.mpr ⟨U, hu, hyu⟩)
    exact (hy' (h ▸ hyw)).elim
  · have e : U = W := by
      by_contra hn
      exact disjoint_left.mp (hd hu h hn) hyu hyw
    exact e.symm ▸ hw'

/-- The countable chain condition under the global Gδ assumption. -/
theorem ccc [WeaklyLindelofSpace X] [BaireSpace X] [hg : GDeltaSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  fun S ho hd ↦ countable_of_union S ho hd
    (hg.out (isOpen_sUnion fun U h ↦ (ho U h).1).isClosed_compl)

end

end TopologyByExample.BaireWeakLindelof
