/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InfiniteChainCompact

/-!
# Co-sobriety and the marked fibre

A saturated set meeting the marked fibre can be split at its least point
there. For closed residuals the other piece remains compact, because its
projection is unchanged. This leaves exactly the compact irreducibles
of the old space avoiding the mark to test for co-sobriety.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteChain

open OpenProblems.SpmAndArxivSurveys OpenProblems.Solutions.CoSober
open ChainExt

variable {Z : Type*} [TopologicalSpace Z] (o : Z)

/-- All nonempty compact irreducibles avoiding the mark are singletons.
Irreducibility here refers to unions of two compact saturated subsets. -/
def SingletonsAway : Prop :=
  ∀ K : Set Z, K.Nonempty → IsCompact K → o ∉ K → IsKIrr K → ∃ z, K = {z}

variable [PreirreducibleSpace Z] [CompactSpace Z] [T1Space Z]
  {K : Set Z} {S : Set (Space o)}

private theorem saturated_mu (ho : o ∉ K) : OpenProblems.IsSaturatedSet (mu o '' K) := by
  apply isSaturatedSet_iff.mpr
  rintro _ ⟨z, hz, rfl⟩ y hy
  have hzo : z ≠ o := fun e ↦ ho (e ▸ hz)
  rw [(specLe_mu_iff_of_ne o hzo).mp hy]
  exact ⟨z, hz, rfl⟩

private theorem singleton_away_of_coSober (h : IsCoSoberSpace (Space o)) :
    SingletonsAway o := by
  intro K hn hc ho hi
  have he : proj o '' (mu o '' K) = K := by rw [image_image]; exact image_id _
  have lift (A : Set (Space o)) (ha : A ⊆ mu o '' K) :
      A = mu o '' (proj o '' A) := by
    apply image_mu_of_proj_avoids
    exact fun hm ↦ ho (he ▸ image_mono ha hm)
  have hi' : IsKIrr (mu o '' K) := by
    intro A B _ hA _ _ hB _ hab
    have hp := congrArg (fun T ↦ proj o '' T) hab
    simp only [he, image_union] at hp
    rcases hi.eq_or_eq (hA.image (continuous_proj o)) (isSaturatedSet_of_t1Space _)
        (hB.image (continuous_proj o)) (isSaturatedSet_of_t1Space _) hp with ha | hb
    · left
      exact (congrArg (mu o '' ·) ha).trans
        (lift A (hab.symm ▸ subset_union_left)).symm
    right
    exact (congrArg (mu o '' ·) hb).trans (lift B (hab.symm ▸ subset_union_right)).symm
  obtain ⟨y, hy, _⟩ := h.2 _ (hn.image (mu o)) (hc.image (continuous_mu o))
    (saturated_mu o ho) hi'
  obtain ⟨z, hz, rfl⟩ : y ∈ mu o '' K := by rw [hy]; exact specLe_refl _
  refine ⟨z, subset_antisymm ?_ (singleton_subset_iff.mpr hz)⟩
  intro x hx
  have hx' := mem_image_of_mem (mu o) hx
  rw [hy] at hx'
  exact ((specLe_mu_mu_iff o).mp hx').symm

variable [Nontrivial Z]

private theorem singleton_image (h : SingletonsAway o) (hn : S.Nonempty)
    (hc : IsCompact S) (hi : IsKIrr S) (hm : o ∉ proj o '' S) :
    ∃! y, S = {x | SpecLe y x} := by
  have he := image_mu_of_proj_avoids o hm
  have hinj := (isEmbedding_mu o).injective
  have hir : IsKIrr (proj o '' S) := by
    intro A B _ ha _ _ hb _ hab
    have hm' : o ∉ A ∪ B := by rwa [← hab]
    have hu : S = mu o '' A ∪ mu o '' B :=
      he.trans (by rw [hab, image_union])
    rcases hi.eq_or_eq (ha.image (continuous_mu o)) (saturated_mu o fun h ↦ hm' (.inl h))
        (hb.image (continuous_mu o)) (saturated_mu o fun h ↦ hm' (.inr h)) hu with hA | hB
    · exact Or.inl (Set.image_injective.mpr hinj (he.symm.trans hA))
    exact Or.inr (Set.image_injective.mpr hinj (he.symm.trans hB))
  obtain ⟨z, hz⟩ := h _ (hn.image _) (hc.image (continuous_proj o)) hm hir
  have hzo : z ≠ o := by
    intro e
    apply hm
    rw [hz]
    exact e.symm
  rw [hz, image_singleton] at he
  apply existsUnique_of_eq_specLe (x := mu o z)
  rw [he]
  ext y
  exact (specLe_mu_iff_of_ne o hzo).symm

omit [Nontrivial Z] in
private theorem least_above_mark (hm : o ∈ proj o '' S) :
    ∃ y ∈ S, ∃ n : ℕ, y ∉ P o n ∧ SpecLe y (pt o n) ∧
      ∀ w ∈ S, proj o w = o → SpecLe y w := by
  classical
  by_cases h : mu o o ∈ S
  · refine ⟨_, h, 0, fun hh ↦ hh rfl, specLe_mu_z₀_pt o _, ?_⟩
    rintro (x | m) _ he
    · exact (specLe_mu_mu_iff o).mpr (show x = o from he).symm
    exact specLe_mu_z₀_pt o _
  have hn : ∃ n, pt o n ∈ S := by
    obtain ⟨x | n, hx, he⟩ := hm
    · exact (h ((show x = o from he) ▸ hx)).elim
    exact ⟨n, hx⟩
  refine ⟨_, Nat.find_spec hn, Nat.find hn + 1, Nat.not_succ_le_self _,
    specLe_pt_pt o (Nat.le_succ _), ?_⟩
  rintro (x | m) hx he
  · exact (h ((show x = o from he) ▸ hx)).elim
  exact specLe_pt_pt o (Nat.find_min' hn hx)

private theorem principal_above_mark (h : ClosedResiduals o) (hc : IsCompact S)
    (hs : OpenProblems.IsSaturatedSet S) (hi : IsKIrr S) (hm : o ∈ proj o '' S) :
    ∃! y, S = {x | SpecLe y x} := by
  obtain ⟨y, hy, n, hn, ht, hl⟩ := least_above_mark o hm
  have hy' : pt o n ∈ S := isSaturatedSet_iff.mp hs _ hy _ ht
  have he : proj o '' (S ∩ P o n) = proj o '' S := by
    refine subset_antisymm (image_mono inter_subset_left) ?_
    intro z hz
    by_cases e : z = o
    · subst z
      exact ⟨pt o n, ⟨hy', le_refl n⟩, rfl⟩
    rw [mem_image_proj o e] at hz ⊢
    exact ⟨hz, e⟩
  have hc' : IsCompact (S ∩ P o n) :=
    (isCompact_iff o h).mpr (he.symm ▸ hc.image (continuous_proj o))
  have hu : S = {w | SpecLe y w} ∪ (S ∩ P o n) := by
    apply subset_antisymm _ (union_subset
      (fun w hw ↦ isSaturatedSet_iff.mp hs y hy w hw) inter_subset_left)
    intro w hw
    by_cases e : proj o w = o
    · exact Or.inl (hl w hw e)
    rcases w with x | m
    · exact Or.inr ⟨hw, e⟩
    exact (e rfl).elim
  apply existsUnique_of_eq_specLe (x := y)
  rcases hi.eq_or_eq (isCompact_specLe y) (isSaturatedSet_specLe y)
    hc' (IsSaturatedSet.inter hs (isSaturatedSet_P o n)) hu with h | h
  · exact h
  exact (hn (show y ∈ S ∩ P o n from h ▸ hy).2).elim

/-- Co-sobriety depends exactly on the compact irreducibles away from the mark. -/
theorem coSober_iff (h : ClosedResiduals o) :
    IsCoSoberSpace (Space o) ↔ SingletonsAway o := by
  refine ⟨singleton_away_of_coSober o, fun h' ↦ ⟨inferInstance, ?_⟩⟩
  intro S hn hc hs hi
  by_cases hm : o ∈ proj o '' S
  · exact principal_above_mark o h hc hs hi hm
  exact singleton_image o h' hn hc hi hm

end TopologyByExample.InfiniteChain
