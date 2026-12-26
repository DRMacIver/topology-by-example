/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Delta
public import TopologyByExample.Spaces.PengWuPowers.Words

/-!
# Reducing a right-separated family to disjoint words

Use one finite set for cylinder coordinates, columns, and the ordinal index of each word.
Removing the common root leaves the separation conditions on disjoint finite supports.
Root columns vanish at every remaining row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

namespace Blocks

variable {n k : ℕ} {B : Blocks n}

private theorem basic {x : Fin k → B.group} {U : Set (Fin k → B.group)}
    (ho : IsOpen U) (hx : x ∈ U) (ξ : Ω) :
    ∃ (s : Finset Ω) (f : Ω → Fin k → coeff) (V : Ω → Set (Fin k → ℝ)), ξ ∈ s ∧
      (∀ a, rows x a = value n s f a) ∧
      (∀ a, V a ∈ countableBasis (Fin k → ℝ) ∧ rows x a ∈ V a) ∧
      ∀ y : Fin k → B.group, (∀ a ∈ s, rows y a ∈ V a) → y ∈ U := by
  obtain ⟨t, f, _, hf⟩ := word x
  obtain ⟨W, hw, rfl⟩ := rows_embedding.toIsInducing.isOpen_iff.mp ho
  obtain ⟨F, Z, hz, hs⟩ := isOpen_pi_iff.mp hw (rows x) hx
  let s := insert ξ (F ∪ t)
  have hF : F ⊆ s := Finset.subset_union_left.trans (Finset.subset_insert _ _)
  have ht : t ⊆ s := Finset.subset_union_right.trans (Finset.subset_insert _ _)
  have aux (a) : ∃ T ∈ countableBasis (Fin k → ℝ), rows x a ∈ T ∧ (a ∈ F → T ⊆ Z a) := by
    by_cases h : a ∈ F
    · obtain ⟨T, hv, hy, ht⟩ := (isBasis_countableBasis _).exists_subset_of_mem_open
        (hz a h).2 (hz a h).1
      exact ⟨T, hv, hy, fun _ ↦ ht⟩
    · obtain ⟨T, hv, hy, _⟩ := (isBasis_countableBasis _).exists_subset_of_mem_open
        (mem_univ (rows x a)) isOpen_univ
      exact ⟨T, hv, hy, fun he ↦ (h he).elim⟩
  choose V hv hy hsub using aux
  exact ⟨s, f, V, Finset.mem_insert_self _ _, hf s ht, fun a ↦ ⟨hv a, hy a⟩,
    fun _ h ↦ hs (fun a ha ↦ hsub _ ha (h _ (hF ha)))⟩

theorem clean (h : ¬HereditarilyLindelofSpace (Fin k → B.group)) :
    ∃ (S : Set Ω) (D : Ω → Finset Ω) (f : Ω → Ω → Fin k → coeff)
      (V : Ω → Ω → Set (Fin k → ℝ)), ¬BddAbove S ∧ (∀ ξ ∈ S, ξ ∈ D ξ) ∧
      (∀ ξ ∈ S, ∀ a ∈ D ξ, V ξ a ∈ countableBasis (Fin k → ℝ) ∧
        value n (D ξ) (f ξ) a ∈ V ξ a) ∧
      (∀ ξ ∈ S, ∀ η ∈ S, ξ < η → ∀ a ∈ D ξ, ∀ b ∈ D η, a < b) ∧
      ∀ ξ ∈ S, ∀ η ∈ S, ξ < η → ¬∀ a ∈ D ξ, value n (D η) (f η) a ∈ V ξ a := by
  obtain ⟨x, U, ho, hx, hsep⟩ := exists_rightSeparated_of_not_hereditarilyLindelofSpace' h
  choose G f V hm he hv hU using fun ξ ↦ basic (ho ξ) (hx ξ) ξ
  obtain ⟨T, R, ht, hr, hhi, hs⟩ := separate_remainders G hm
  let D (ξ) := G ξ \ R
  have eq (ξ) (a) (ha : R.sup id < a) :
      value n (D ξ) (f ξ) a = rows (x ξ) a := by
    rw [he]
    refine Finset.sum_subset Finset.sdiff_subset fun b hb hn ↦ ?_
    have hR : b ∈ R := by
      by_contra h
      exact hn (Finset.mem_sdiff.mpr ⟨hb, h⟩)
    have hba : b ≤ a := (Finset.le_sup (f := id) hR).trans ha.le
    rw [column_eq n hba, zero_smul]
  obtain ⟨_, _, hS⟩ := exists_not_bddAbove_fiber_of_mapsTo ht
    (f := fun ξ (j : R) ↦ V ξ j) (countable_pi fun _ ↦ countable_countableBasis _)
    (fun ξ _ j ↦ (hv ξ j).1)
  refine ⟨_, D, f, V, hS, fun _ hξ ↦ (hr _ hξ.1).2, ?_, ?_, ?_⟩
  · intro ξ hξ a ha
    rw [eq ξ _ (hhi ξ hξ.1 a ha)]
    exact hv ξ a
  · exact fun _ hξ _ hη ↦ hs _ hξ.1 _ hη.1
  · intro ξ hξ η hη hlt hh
    apply hsep ξ η hlt
    apply hU
    intro a ha
    by_cases hR : a ∈ R
    · have hv' : V ξ a = V η a :=
        (congrFun hξ.2 ⟨a, hR⟩).trans (congrFun hη.2 ⟨a, hR⟩).symm
      rw [hv']
      exact (hv _ _).2
    · have had := Finset.mem_sdiff.mpr ⟨ha, hR⟩
      rw [← eq η _ (hhi ξ hξ.1 a had)]
      exact hh a had

end Blocks

end TopologyByExample.PengWuPowers
