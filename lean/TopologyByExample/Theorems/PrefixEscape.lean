/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Logic.Equiv.List

/-!
# Escaping finite unions of binary branches

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.BranchMAD

/-- The length of a word together with its set of nonzero bits. -/
abbrev Node := ℕ × Finset ℕ

/-- All finite initial segments of the characteristic function of a set. -/
@[expose] noncomputable def branch (A : Set ℕ) : Set Node := by
  classical
  exact {p | p.2 = (Finset.range p.1).filter (· ∈ A)}

/-- The lengths of the words along a branch are all distinct. -/
theorem infinite_branch (A : Set ℕ) : (branch A).Infinite := by
  classical
  let f := fun n : ℕ ↦ (n, (Finset.range n).filter (· ∈ A))
  exact (infinite_range_of_injective (show Function.Injective f from
    fun _ _ h ↦ congrArg Prod.fst h)).mono (range_subset_iff.mpr fun _ ↦ rfl)

private theorem short (A : Set ℕ) (k : ℕ) : {p ∈ branch A | p.1 ≤ k}.Finite := by
  classical
  refine ((finite_Iic k).image fun n ↦ (n, (Finset.range n).filter (· ∈ A))).subset ?_
  rintro ⟨n, s⟩ ⟨h, hn⟩
  exact ⟨n, hn, Prod.ext rfl (Eq.symm h)⟩

private theorem bit {p : Node} {A : Set ℕ} (h : p ∈ branch A) {k : ℕ} (hk : k < p.1) :
    k ∈ p.2 ↔ k ∈ A := by
  classical
  change p.2 = (Finset.range p.1).filter (· ∈ A) at h
  simp [h, hk]

private theorem difference {A B : Set ℕ} (h : A ≠ B) : ∃ k, ¬ (k ∈ A ↔ k ∈ B) :=
  not_forall.mp fun he ↦ h (Set.ext he)

/-- Distinct branches meet only up to a first differing bit. -/
theorem finite_branch_inter {A B : Set ℕ} (h : A ≠ B) : (branch A ∩ branch B).Finite := by
  obtain ⟨k, hk⟩ := difference h
  exact (short A k).subset fun _ hp ↦ ⟨hp.1, le_of_not_gt fun ht ↦
    hk ((bit hp.1 ht).symm.trans (bit hp.2 ht))⟩

/-- Every set still infinite after removal of finitely many branches contains an
infinite subset meeting every branch only finitely often. -/
theorem escape {S : Set Node}
    (h : ∀ F : Set (Set ℕ), F.Finite → (S \ ⋃ A ∈ F, branch A).Infinite) :
    ∃ T ⊆ S, T.Infinite ∧ ∀ A : Set ℕ, (T ∩ branch A).Finite := by
  classical
  let D (F : Set (Set ℕ)) := S \ ⋃ A ∈ F, branch A
  let L : Filter Node := {
    sets := {U | ∃ F : Set (Set ℕ), F.Finite ∧ ∃ E : Set Node, E.Finite ∧ D F \ E ⊆ U}
    univ_sets := ⟨∅, finite_empty, ∅, finite_empty, subset_univ _⟩
    sets_of_superset := by
      rintro _ _ ⟨F, hf, E, he, ha⟩ hab
      exact ⟨F, hf, E, he, ha.trans hab⟩
    inter_sets := by
      rintro _ _ ⟨F, hf, E, he, ha⟩ ⟨G, hg, R, hr, hb⟩
      refine ⟨F ∪ G, hf.union hg, E ∪ R, he.union hr, ?_⟩
      rintro p ⟨⟨hp, havoid⟩, hout⟩
      exact ⟨ha ⟨⟨hp, fun hx ↦ havoid (iUnion₂_mono' (fun A hA ↦
        ⟨A, Or.inl hA, Subset.rfl⟩) hx)⟩, fun hx ↦ hout (.inl hx)⟩,
        hb ⟨⟨hp, fun hx ↦ havoid (iUnion₂_mono' (fun A hA ↦
        ⟨A, Or.inr hA, Subset.rfl⟩) hx)⟩, fun hx ↦ hout (.inr hx)⟩⟩ }
  have : NeBot L := by
    refine ⟨fun heq ↦ ?_⟩
    have hem : ∅ ∈ L := heq.symm ▸ (show ∅ ∈ (⊥ : Filter Node) from mem_bot)
    obtain ⟨F, hf, E, he, hu⟩ := hem
    exact h F hf (he.subset fun p hp ↦ by_contra fun hn ↦ hu ⟨hp, hn⟩)
  let u := Ultrafilter.of L
  let A := {k : ℕ | {p : Node | k ∈ p.2} ∈ u}
  have agree (k : ℕ) : {p : Node | k ∈ p.2 ↔ k ∈ A} ∈ (u : Filter Node) := by
    by_cases hk : k ∈ A
    · exact mem_of_superset (show {p : Node | k ∈ p.2} ∈ (u : Filter Node) from hk)
        fun p hp ↦ iff_of_true hp hk
    exact mem_of_superset (show {p : Node | k ∈ p.2}ᶜ ∈ (u : Filter Node) from
      Ultrafilter.compl_mem_iff_notMem.mpr hk) fun p hp ↦ iff_of_false hp hk
  obtain ⟨e, he⟩ := Countable.exists_injective_nat Node
  have pick (n : ℕ) : ∃ p ∈ S, p ∉ branch A ∧ n < e p ∧ ∀ k < n, (k ∈ p.2 ↔ k ∈ A) := by
    have big : D {A} \ e ⁻¹' Iic n ∈ (u : Filter Node) :=
      Ultrafilter.of_le L ⟨_, finite_singleton _, _, (finite_Iic _).preimage he.injOn, Subset.rfl⟩
    have bits := (biInter_mem (finite_Iio n)).mpr
      (fun k _ ↦ agree k)
    obtain ⟨p, ⟨⟨hp, hout⟩, hl⟩, hb⟩ := Filter.nonempty_of_mem (inter_mem big bits)
    exact ⟨p, hp, fun hn ↦ hout (mem_iUnion₂.mpr ⟨A, rfl, hn⟩),
      lt_of_not_ge hl, fun k hk ↦ mem_iInter₂.mp hb k hk⟩
  choose f hf hout hl hb using pick
  refine ⟨range f, range_subset_iff.mpr hf, ?_, fun B ↦ ?_⟩
  · intro hfin
    obtain ⟨n, hn⟩ := (hfin.image e).bddAbove
    exact (hl n).not_ge (hn (mem_image_of_mem _ (mem_range_self n)))
  by_cases heq : B = A
  · subst B
    refine finite_empty.subset ?_
    rintro _ ⟨⟨n, rfl⟩, hp⟩
    exact (hout n hp).elim
  obtain ⟨k, hk⟩ := difference heq
  refine ((short B k).union ((finite_Iic k).image f)).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hp⟩
  by_cases hn : n ≤ k
  · exact .inr (mem_image_of_mem _ hn)
  exact .inl ⟨hp, le_of_not_gt fun ht ↦
    hk ((bit hp ht).symm.trans (hb n k (lt_of_not_ge hn)))⟩

end TopologyByExample.BranchMAD
