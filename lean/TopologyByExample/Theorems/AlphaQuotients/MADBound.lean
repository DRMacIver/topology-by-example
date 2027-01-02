/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.Nowhere
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# The almost disjointness number bounds the first failure of α₄

Below this cardinal, every family is nowhere maximal. A maximal
restriction on a set with infinitely many infinite traces could
be completed by the complement to give a small maximal family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

namespace Psi

open Orthogonal

variable {A B : Set (Set ℕ)} {T : Set ℕ}

open CardinalCharacteristics

/-- Maximality on a set supporting infinitely many infinite traces
gives a MAD family of at most one more member than the original. -/
theorem mad_of_trace (ha : TopologyByExample.IsAlmostDisjointFamily A)
    (ht : (trace A T).Infinite) (hm : ∀ Y ⊆ T, Y.Infinite → ¬Avoids A Y) :
    ∃ M, IsMADFamily M ∧ #M ≤ #A + 1 := by
  let r (a : Set ℕ) := a ∩ T
  let C := r '' trace A T
  let M := {U ∈ insert Tᶜ C | U.Infinite}
  have hi : InjOn r (trace A T) := by
    intro a h b h' he
    by_contra hn
    apply h.2
    exact (ha.finite_inter h.1 h'.1 hn).subset fun z hz ↦
      ⟨hz.1, (show z ∈ r b from he ▸ (show z ∈ r a from hz)).1⟩
  have hc (a) (h : a ∈ trace A T) : r a ∈ M :=
    ⟨.inr (mem_image_of_mem r h), h.2⟩
  have hinf : M.Infinite := (ht.image hi).mono (image_subset_iff.mpr hc)
  have had : CardinalCharacteristics.IsAlmostDisjointFamily M := by
    refine ⟨fun _ h ↦ h.2, ?_⟩
    rintro a ⟨rfl | ⟨u, hu, rfl⟩, -⟩ b ⟨rfl | ⟨v, hv, rfl⟩, -⟩ hn
    · exact (hn rfl).elim
    · exact finite_empty.subset fun _ h ↦ (h.1 h.2.2).elim
    · exact finite_empty.subset fun _ h ↦ (h.2 h.1.2).elim
    exact (ha.finite_inter hu.1 hv.1 (fun he ↦ hn (congrArg r he))).subset
      fun _ h ↦ ⟨h.1.1, h.2.1⟩
  have hs : #M ≤ #A + 1 := by
    have hc' : #C ≤ #A := mk_image_le.trans
      (mk_le_mk_of_subset (show trace A T ⊆ A from fun _ h ↦ h.1))
    exact (mk_le_mk_of_subset (show M ⊆ insert Tᶜ C from fun _ h ↦ h.1)).trans
      (mk_insert_le.trans (add_le_add_left hc' _))
  refine ⟨M, ⟨hinf, had, fun N hN hS ↦ Subset.antisymm ?_ hS⟩, hs⟩
  intro U hu
  by_contra hn
  have hf (V) (hv : V ∈ M) : (U ∩ V).Finite :=
    hN.2 _ hu _ (hS hv) (fun he ↦ hn (he ▸ hv))
  have hfin : (U \ T).Finite := by
    by_cases hh : Tᶜ.Finite
    · exact hh.subset fun _ h ↦ h.2
    exact hf Tᶜ ⟨.inl rfl, hh⟩
  have hy : (U ∩ T).Infinite := by
    apply ((hN.1 _ hu).sdiff hfin).mono
    exact fun _ h ↦ ⟨h.1, not_not.mp fun h' ↦ h.2 ⟨h.1, h'⟩⟩
  apply hm _ inter_subset_right hy
  intro a h
  by_cases hh : (a ∩ T).Finite
  · exact hh.subset fun _ hz ↦ ⟨hz.2, hz.1.2⟩
  exact (hf _ (hc a ⟨h, hh⟩)).subset fun _ hz ↦ ⟨hz.1.1, hz.2, hz.1.2⟩

/-- Fewer than 𝔞 almost disjoint traces ensure the strong
Fréchet–Urysohn property of the compactification. -/
theorem strong_of_lt_almostDisjoint (ha : TopologyByExample.IsAlmostDisjointFamily A)
    (hs : #A < almostDisjointNumber) :
    StronglyFrechetUrysohn (OnePoint (PsiSpace A)) := by
  apply strong_subfamily ha _ Subset.rfl
  apply (frechet_iff_nowhere ha).mpr
  intro T ht
  by_contra! hn
  obtain ⟨M, hm, hc⟩ := mad_of_trace ha ht hn
  exact (add_one_lt_of_lt (aleph0_lt_aleph_one.le.trans aleph_one_le_almostDisjointNumber)
    hs).not_ge ((almostDisjointNumber_le_of_witness hm).trans hc)

end Psi

end TopologyByExample.Alpha
