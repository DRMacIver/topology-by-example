/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfilePairCube
import Mathlib.Tactic

/-!
# The finite-word group is meagre

Prescribing a bound on the number of negative signs per block gives a
closed set. An arbitrary neighborhood allows an entire sufficiently
late block to be negative, so such closed sets have empty interior.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SparsePairing


private def level (k : ℕ) : Set G :=
  {g | ∀ n, (onBlock {i | g.val i ≠ 1} n).card ≤ k}

private theorem closed (k) : IsClosed (level k) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro g hg
  obtain ⟨n,hn⟩ := not_forall.mp (show ¬ ∀ n, (onBlock {i | g.val i ≠ 1} n).card ≤ k from hg)
  have h : ∀ᶠ y in 𝓝 g, ∀ i ∈ onBlock {i | g.val i ≠ 1} n, y.val i ≠ 1 :=
    (eventually_all_finset _).mpr fun i hi =>
      ((coordinate i).tendsto _).eventually (isOpen_ne.mem_nhds (memOnBlock.mp hi).2)
  filter_upwards [h] with y hy h'
  refine hn ((Finset.card_le_card ?_).trans (h' n))
  exact fun i hi => memOnBlock.mpr ⟨(memOnBlock.mp hi).1,hy i hi⟩

private theorem empty (k) (x : G) : x ∉ interior (level k) := by
  intro h
  obtain ⟨F,hF⟩ := cylinder (mem_interior_iff_mem_nhds.mp h)
  let n := max k (F.sup which) + 1
  have hf (i) (hi : i ∈ F) : i ∉ block n := by
    intro hi'
    have he := Finset.le_sup (f := which) hi
    rw [whichBlock hi'] at he
    exact Nat.not_succ_le_self _ (he.trans (le_max_right _ _))
  let T := (↑F ∩ {i | x.val i = -1}) ∪ (block n : Set Index)
  let D := (↑F ∪ (block n : Set Index) : Set Index)
  have hd : D.Finite := F.finite_toSet.union (block n).finite_toSet
  obtain ⟨i,hi⟩ := rich hd.countable
    (sparseFinite (hd.subset (show T ⊆ D from union_subset_union inter_subset_left subset_rfl)))
  have hh : gen i ∈ level k := by
    apply hF
    intro j hj
    change row i j = x.val j
    rcases valueSign x j with h | h
    · rw [h]
      apply (hi _ (.inl hj)).2
      rintro (h' | h')
      · exact minusNe (h'.2.symm.trans h)
      exact hf j hj h'
    rw [h]
    exact (hi _ (.inl hj)).1 (.inl ⟨hj,h⟩)
  have hn : block n ⊆ onBlock {j | (gen i).val j ≠ 1} n := by
    intro j hj
    exact memOnBlock.mpr ⟨hj,fun he =>
      minusNe (((hi j (.inr hj)).1 (.inr hj)).symm.trans he)⟩
  have hc := (Finset.card_le_card hn).trans (hh n)
  rw [blockCard] at hc
  exact Nat.not_succ_le_self _ (hc.trans (le_max_left _ _))

/-- The word group is not a Baire space. -/
public theorem notBaire : ¬ BaireSpace G := by
  intro h
  have hc : (⋃ k, level k) = univ := eq_univ_of_forall fun x => mem_iUnion.mpr (sparse x)
  obtain ⟨k,x,hx⟩ := nonempty_interior_of_iUnion_of_closed closed hc
  exact empty k x hx

end TopologyByExample.OpenProblems.Resolved.SparsePairing
