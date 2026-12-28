/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import Mathlib.Tactic.Choose

/-!
# Coding subsets of a closed discrete set by disjoint open sets

Use the maximal disjoint family argument of R. Levy and M. Matveev,
*Weak extent in normal spaces*, Comment. Math. Univ. Carolin. 46
(2005), 497–501, Proposition 3 and Corollary 4. We allow an arbitrary
star-Lindelöf number.

Given a subset A of a closed discrete set D, choose a neighbourhood of A
whose closure misses the rest of D. Inside the neighbourhood choose
a maximal disjoint family of basic open sets meeting A. The closure of
the union recovers A on D, and a single star cover bounds the size of
the family.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set
open Cardinal hiding univ
open TopologyByExample.OpenProblems.PearlTopologyProceedings2

namespace TopologyByExample.OpenProblems.Resolved.WeakExtent

variable {X : Type} [TopologicalSpace X]

private theorem kernel (C : Set (Set X)) (ho : ∀ V ∈ C, IsOpen V) (hc : ⋃₀ C = univ) :
    ∃ A : Set X, #A ≤ starLindelofNumber X ∧ starSet A C = univ := by
  let S := {κ : Cardinal.{0} | ∀ U : Set (Set X), (∀ V ∈ U, IsOpen V) → ⋃₀ U = univ →
    ∃ A : Set X, #A ≤ κ ∧ starSet A U = univ}
  have h : S.Nonempty := by
    refine ⟨#X, fun U _ hu ↦ ⟨univ, mk_set_le _, eq_univ_of_forall fun x ↦ ?_⟩⟩
    obtain ⟨V, hv, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hu]; trivial)
    exact mem_sUnion.mpr ⟨V, ⟨hv, x, mem_univ _, hx⟩, hx⟩
  exact csInf_mem h C ho hc

private theorem disjoint_bound {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D)
    (M : Set (Set X)) (ho : ∀ V ∈ M, IsOpen V ∧ (V ∩ D).Nonempty)
    (hp : M.PairwiseDisjoint id) : #M ≤ starLindelofNumber X := by
  classical
  let T := D ∩ ⋃₀ M
  have ht : IsClosed T := isClosed_of_subset_discrete_closed inter_subset_left hd hc
  let C := insert Tᶜ M
  have hco : ∀ V ∈ C, IsOpen V := by
    rintro V (rfl | h)
    · exact ht.isOpen_compl
    exact (ho V h).1
  have hcov : ⋃₀ C = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ T
    · exact sUnion_mono (subset_insert Tᶜ M) hx.2
    exact mem_sUnion.mpr ⟨Tᶜ, mem_insert _ _, hx⟩
  obtain ⟨A, ha, hs⟩ := kernel C hco hcov
  have hit (V : M) : ∃ a : A, a.val ∈ V.val := by
    obtain ⟨x, hx, hxd⟩ := (ho V.val V.property).2
    have hxt : x ∈ T := ⟨hxd, mem_sUnion.mpr ⟨_, V.property, hx⟩⟩
    obtain ⟨W, ⟨hw, y, hy, hy'⟩, hxw⟩ :=
      mem_sUnion.mp (show x ∈ starSet A C by rw [hs]; trivial)
    rcases hw with rfl | hw
    · exact False.elim (hxw hxt)
    have he : W = V.val := by
      by_contra hn
      exact Set.disjoint_left.mp (hp hw V.property hn) hxw hx
    exact ⟨⟨y, hy⟩, he ▸ hy'⟩
  choose f hf using hit
  refine (mk_le_of_injective (f := f) ?_).trans ha
  intro V W h
  refine Subtype.ext ?_
  by_contra hn
  exact Set.disjoint_left.mp (hp V.property W.property hn) (hf V) (h.symm ▸ hf W)

omit [TopologicalSpace X] in
private theorem maximal (C : Set (Set X)) :
    ∃ M ⊆ C, M.PairwiseDisjoint id ∧
      ∀ V ∈ C, (∀ W ∈ M, Disjoint V W) → V ∈ M := by
  obtain ⟨M, ⟨hm, hd⟩, hmax⟩ := zorn_subset
    {S : Set (Set X) | S ⊆ C ∧ S.PairwiseDisjoint id} fun c hc hchain ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun _ h ↦ (hc h).1, ?_⟩,
        fun _ h ↦ subset_sUnion_of_mem h⟩
      intro V hv W hw hne
      obtain ⟨A, ha, ha'⟩ := mem_sUnion.mp hv
      obtain ⟨B, hb, hb'⟩ := mem_sUnion.mp hw
      rcases hchain.total ha hb with h | h
      · exact (hc hb).2 (h ha') hb' hne
      exact (hc ha).2 ha' (h hb') hne
  refine ⟨M, hm, hd, fun V hv h ↦ ?_⟩
  exact hmax ⟨insert_subset hv hm,
    pairwiseDisjoint_insert.mpr ⟨hd, fun W hw _ ↦ h W hw⟩⟩ (subset_insert V M) (mem_insert V M)

/-- All subsets of D can be read from the closures of small unions of basic sets. -/
public theorem code [NormalSpace X] {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D)
    (B : Set (Set X)) (ho : ∀ V ∈ B, IsOpen V)
    (hb : ∀ x ∈ D, ∀ O : Set X, IsOpen O → x ∈ O → ∃ V ∈ B, x ∈ V ∧ V ⊆ O)
    {A : Set X} (ha : A ⊆ D) :
    ∃ M ⊆ B, #M ≤ starLindelofNumber X ∧ D ∩ closure (⋃₀ M) = A := by
  have h1 := isClosed_of_subset_discrete_closed ha hd hc
  have h2 := isClosed_of_subset_discrete_closed (show D \ A ⊆ D from sdiff_subset) hd hc
  obtain ⟨U, hu, hau, hu'⟩ := normal_exists_closure_subset h1 h2.isOpen_compl
    (fun _ hx h ↦ h.2 hx)
  let C := {V ∈ B | V ⊆ U ∧ (V ∩ A).Nonempty}
  obtain ⟨M, hm, hp, hmax⟩ := maximal C
  have hmo (V) (h : V ∈ M) : IsOpen V ∧ (V ∩ D).Nonempty := by
    obtain ⟨hb', _, x, hx, hx'⟩ := hm h
    exact ⟨ho V hb', x, hx, ha hx'⟩
  refine ⟨M, fun _ h ↦ (hm h).1, disjoint_bound hc hd M hmo hp, Subset.antisymm ?_ ?_⟩
  · rintro x ⟨hx, hx'⟩
    by_contra h
    exact hu' (closure_mono (sUnion_subset fun _ ht ↦ (hm ht).2.1) hx') ⟨hx, h⟩
  · intro x hx
    refine ⟨ha hx, mem_closure_iff.mpr fun O hO hxO ↦ ?_⟩
    obtain ⟨V, hv, hxv, hsub⟩ := hb x (ha hx) _ (hO.inter hu) ⟨hxO, hau hx⟩
    by_contra hn
    have hv' : V ∈ M := by
      refine hmax V ⟨hv, hsub.trans inter_subset_right, x, hxv, hx⟩ ?_
      intro W hw
      exact Set.disjoint_left.mpr fun y hy hy' ↦
        hn ⟨y, (hsub hy).1, mem_sUnion.mpr ⟨W, hw, hy'⟩⟩
    exact hn ⟨x, hxO, mem_sUnion.mpr ⟨V, hv', hxv⟩⟩

end TopologyByExample.OpenProblems.Resolved.WeakExtent
