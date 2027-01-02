/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.ExactTips
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Spaces.PsiPartitions

/-!
# Detecting failures after arbitrary deletions by countable deletions

For α₂, α₃ and α₄ we may thin each input row separately.
A row either already converges before deletion or has an infinite
part in a single deleted member. Thus at most countably many
deleted tips are needed to see any failure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PsiPartitions.Data

open Alpha Alpha.Orthogonal

variable {I : Type} (A : Data I) {k : Kind} {S : Set I}


/-- A row avoiding the retained family can be thinned so that
at most one deleted trace meets it infinitely. -/
theorem thin_to_one_tip {U : Set ℕ} (hu : U.Infinite)
    (hh : Avoids (A.trace '' Sᶜ) U) :
    ∃ D ⊆ S, D.Subsingleton ∧
      ∃ V ⊆ U, V.Infinite ∧ Avoids (A.trace '' Dᶜ) V := by
  by_cases h : ∀ i ∈ S, (U ∩ A.trace i).Finite
  · refine ⟨∅, empty_subset _, subsingleton_empty, U, Subset.rfl, hu, ?_⟩
    rintro _ ⟨i, -, rfl⟩
    exact (em (i ∈ S)).elim (h i) fun hn ↦ hh _ (mem_image_of_mem _ hn)
  push Not at h
  obtain ⟨i, hi, ht⟩ := h
  refine ⟨{i}, singleton_subset_iff.mpr hi, subsingleton_singleton, U ∩ A.trace i,
    inter_subset_left, ht, ?_⟩
  rintro _ ⟨j, hj, rfl⟩
  exact (A.finite (fun he ↦ hj (mem_singleton_iff.mpr he.symm))).subset fun _ hz ↦
    ⟨hz.1.2, hz.2⟩

/-- To test a deletion for α₂, α₃ or α₄, it suffices to know
the property after every countable part of that deletion. -/
theorem alpha_delete_of_countable_parts (hk : k = .two ∨ k = .three ∨ k = .four)
    (h : ∀ D ⊆ S, D.Countable → Alpha.Space k (OnePoint (PsiSpace (A.trace '' Dᶜ)))) :
    Alpha.Space k (OnePoint (PsiSpace (A.trace '' Sᶜ))) := by
  let B := A.trace '' Sᶜ
  let := topology B
  apply (Psi.space_iff (A.image_almostDisjoint _)).mpr
  apply space_iff_zero.mpr
  intro s hs _
  choose D hd hh t ht hi he using fun n ↦ A.thin_to_one_tip (S := S)
    (hs n).2.1 ((converges_iff _ _).mp (hs n).2.2)
  let L := ⋃ n, D n
  have hl : L ⊆ S := iUnion_subset hd
  have hc : L.Countable := countable_iUnion fun n ↦ (hh n).countable
  let C := A.trace '' Lᶜ
  have hr : @Alpha.Space k ℕ (topology C) :=
    (Psi.space_iff (A.image_almostDisjoint _)).mp (h L hl hc)
  have hm (n) : @Converges ℕ (topology C) 0 (t n) := by
    apply (converges_iff _ _).mpr
    exact fun a ha ↦ he n a (image_mono (compl_subset_compl.mpr (subset_iUnion D n)) ha)
  obtain ⟨Y, hy, hY, hz, hy', hyc⟩ := hr.out 0 t (fun n ↦ ⟨to_countable _, hi n, hm n⟩)
    (by rintro rfl; simp at hk)
  refine ⟨Y, hy.trans (iUnion_mono ht), hY, hz, (converges_iff _ _).mpr
    (fun a ha ↦ (converges_iff _ _).mp hy' a (image_mono (compl_subset_compl.mpr hl) ha)), ?_⟩
  have hsub (i) : t i ∩ Y ⊆ s i ∩ Y := inter_subset_inter (ht i) Subset.rfl
  rcases hk with rfl | rfl | rfl <;> simp only [Captures] at hyc ⊢
  · exact fun i ↦ (hyc i).mono (hsub i)
  · exact hyc.mono fun i h' ↦ Set.Infinite.mono (hsub i) h'
  exact hyc.mono fun i h' ↦ Set.Nonempty.mono (hsub i) h'

/-- On a pseudonormal Ψ-space, α₂, α₃ and α₄ of the compactification
pass to the compactification of every subfamily. -/
theorem alpha_subfamily_of_pseudonormal (hn : PseudonormalSpace A.Space)
    (hk : k = .two ∨ k = .three ∨ k = .four) (h : Alpha.Space k A.compactum)
    (T : Set I) : Alpha.Space k (OnePoint (PsiSpace (A.trace '' T))) := by
  rw [← compl_compl T]
  exact A.alpha_delete_of_countable_parts hk fun _ _ hc ↦ A.alpha_of_pseudonormal hn h hc

end TopologyByExample.PsiPartitions.Data
