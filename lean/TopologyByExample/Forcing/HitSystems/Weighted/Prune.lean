/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Step
import TopologyByExample.Forcing.CreatureQSet.Escape.Prune
import TopologyByExample.Forcing.PartitionForcing.Different.Fusion
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Pruning a finite block to good successors

Assume every node at a given level is good, and up to a later level
each good node has enough good immediate successors. Prune to such
successors. Only finitely many sets of labels change, so the condition
still belongs to the model even when goodness is specified externally.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel TreePoset CreatureQSet PartitionForcing PartitionForcing.Different

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {D : Params M} {T Y p a q : ZFSet.{u}} {n l L : ℕ} {A : ZFSet.{u} → Prop}

/-- A step all of whose nodes at level `L` are good, at a cost of one unit
of the exponent in the original step. -/
theorem exists_prune (hq : D.Step T Y p a (n + 1) l q) (hqV : q ∈ V) (hl : l ≤ L)
    (ha : ∀ t ∈ q, lh t = l → A t)
    (hs : ∀ t ∈ q, l ≤ lh t → lh t < L → A t →
      ∃ O : Set ℕ, O.Nonempty ∧ O ⊆ nums (lab q t) ∧
        (∀ d ∈ O, A (snoc t (zfNat d))) ∧ (zfNat (lh t) ∈ T → D.BigAt (lh t) n O)) :
    ∃ r ∈ V, D.Step T Y p a n l r ∧ r ⊆ q ∧ ∀ t ∈ r, lh t = L → A t := by
  classical
  choose! O hne hsub hg hb using hs
  let B (t : ZFSet.{u}) := if l ≤ lh t ∧ lh t < L ∧ A t then O t else nums (lab q t)
  have hB (t) (ht : t ∈ q) : (B t).Nonempty ∧ B t ⊆ nums (lab q t) := by
    unfold B
    split
    · next h => exact ⟨hne t ht h.1 h.2.1 h.2.2, hsub t ht h.1 h.2.1 h.2.2⟩
    · obtain ⟨d, hd⟩ := hq.cond.next t ht
      exact ⟨⟨d, mem_nums_lab.mpr hd⟩, Set.Subset.rfl⟩
  obtain ⟨θ, N, hm, hN⟩ := exists_model_list (V := V) [q] (by simp [hqV])
  obtain ⟨r, hrN, hr, hrq, hlow, hlabels⟩ :=
    hq.cond.prune_finite (l := l) (K := L) hm (hN q (by simp)) B hB fun t _ ht ↦
      ite_eq_right fun h ↦ by omega
  have hstep := hq.trans hr hrq hlow (n' := n) fun t ht hlt hT ↦ by
    rw [hlabels t ht]
    unfold B
    split
    · next h => exact hb t (hrq ht) h.1 h.2.1 h.2.2 hT
    · exact (hq.big t (hrq ht) hlt hT).mono (Nat.le_succ _)
  have hall : ∀ t ∈ r, l ≤ lh t → lh t ≤ L → A t := by
    refine hr.tree.induction (Q := fun t ↦ l ≤ lh t → lh t ≤ L → A t) ?_ ?_
    · exact fun h _ ↦ ha _ (hrq hr.ne) (by rw [lh_empty] at h ⊢; omega)
    intro t ht d hd ih h₁ h₂
    rcases h₁.eq_or_lt with he | hlt
    · exact ha _ (hrq hd) he.symm
    rw [Params.lh_snoc (hr.tree.seq ht)] at hlt h₂
    have htl : l ≤ lh t := by omega
    have htL : lh t < L := by omega
    have hA := ih htl htL.le
    have hd' := mem_nums_lab.mpr hd
    rw [hlabels _ ht] at hd'
    rw [show B t = O t from ite_eq_left ⟨htl, htL, hA⟩] at hd'
    exact hg t (hrq ht) htl htL hA d hd'
  exact ⟨r, hm.trans hrN, hstep, hrq, fun t ht he ↦ hall t ht (he ▸ hl) he.le⟩

end TopologyByExample.Forcing.SubOstaszewski.Weighted
