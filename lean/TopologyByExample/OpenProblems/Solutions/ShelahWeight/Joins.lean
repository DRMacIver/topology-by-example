/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.Order.CompleteBooleanAlgebra
public import Mathlib.SetTheory.Cardinal.Basic

/-!
# Small subfamilies with the same supremum

In §2.14 of Saharon Shelah, *Remarks on the numbers of ideals of Boolean algebra
and open sets of a topology*, the chain condition on the
regular open algebra controls how many terms are needed to form its joins.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.ShelahWeight

variable {B : Type} [CompleteBooleanAlgebra B]

/-- An antichain refining a family has a maximal possible union precisely when its
supremum covers that of the family. -/
theorem disjoint_refinement_sup (S : Set B) :
    ∃ D : Set B, D.Pairwise Disjoint ∧ (∀ d ∈ D, d ≠ ⊥ ∧ ∃ x ∈ S, d ≤ x) ∧
      sSup D = sSup S := by
  let P (D : Set B) := D.Pairwise Disjoint ∧ ∀ d ∈ D, d ≠ ⊥ ∧ ∃ x ∈ S, d ≤ x
  have hmax : ∃ D, Maximal P D := by
    apply zorn_subset {D | P D}
    intro c hc hchain
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun d hd ↦ subset_sUnion_of_mem hd⟩
    · rintro x ⟨d, hd, hx⟩ y ⟨e, he, hy⟩ hne
      obtain ⟨f, hf, hdf, hef⟩ := hchain.directedOn _ hd _ he
      exact (hc hf).1 (hdf hx) (hef hy) hne
    · rintro x ⟨d, hd, hx⟩
      exact (hc hd).2 x hx
  obtain ⟨D, hD⟩ := hmax
  refine ⟨D, hD.1.1, hD.1.2, le_antisymm (sSup_le ?_) (sSup_le ?_)⟩
  · intro d hd
    obtain ⟨s, hs, hds⟩ := (hD.1.2 _ hd).2
    exact hds.trans (le_sSup hs)
  · intro s hs
    by_contra hn
    let q := s ⊓ (sSup D)ᶜ
    have hq : q ≠ ⊥ := fun h ↦ hn (disjoint_compl_right_iff.mp (disjoint_iff.mpr h))
    have hdq (d) (hd : d ∈ D) : Disjoint q d :=
      (disjoint_compl_right.symm.mono inf_le_right (le_sSup hd))
    have hh : P (insert q D) := by
      refine ⟨?_, ?_⟩
      · rintro a (rfl | ha) b (rfl | hb) hab
        · exact (hab rfl).elim
        · exact hdq _ hb
        · exact (hdq _ ha).symm
        · exact hD.1.1 ha hb hab
      · rintro d (rfl | hd)
        · exact ⟨hq, s, hs, inf_le_left⟩
        · exact hD.1.2 _ hd
    have hmem := hD.2 hh (subset_insert q D) (mem_insert q D)
    exact hq (disjoint_self.mp (hdq q hmem))

/-- If every antichain of nonzero elements has size strictly below κ, every
supremum is witnessed by a subfamily of size strictly below κ. -/
theorem small_subfamily_sup (κ : Cardinal) (hc : ∀ D : Set B, D.Pairwise Disjoint →
    (∀ d ∈ D, d ≠ ⊥) → #D < κ) (S : Set B) :
    ∃ T ⊆ S, #T < κ ∧ sSup T = sSup S := by
  obtain ⟨D, hd, hb, he⟩ := disjoint_refinement_sup S
  choose f hf hdf using fun d : D ↦ (hb _ d.property).2
  have hsub : range f ⊆ S := by rintro _ ⟨d, rfl⟩; exact hf d
  refine ⟨range f, hsub, mk_range_le.trans_lt (hc D hd fun d hm ↦ (hb d hm).1),
    le_antisymm (sSup_le_sSup hsub) ?_⟩
  rw [← he]
  exact sSup_le fun d hm ↦ (hdf ⟨d, hm⟩).trans (le_sSup (mem_range_self _))

end TopologyByExample.OpenProblems.Solutions.ShelahWeight
